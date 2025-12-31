
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:lost_n_found/core/constants/hive_table_constants.dart';
import 'package:lost_n_found/features/batch/data/models/batch_hive_model.dart';
import 'package:path_provider/path_provider.dart';

final hiveServiceProvider = Provider<HiveService>((ref){
  return HiveService();
});
class HiveService {
  //Initialize Hive
  Future<void> init() async{
    final directory = await getApplicationDocumentsDirectory();
    final path = '${directory.path}/${HiveTableConstants.dbName}';
    Hive.init(path);
    _registerAdapters();
    await openBoxes();
    await insertDummybatches();
  }

  Future<void> insertDummybatches() async{
    final box = await Hive.openBox<BatchHiveModel>(
      HiveTableConstants.batchtTable,
    );
    final dummyBatches = [
      BatchHiveModel( batchName: '35-A'),
      BatchHiveModel(batchName: '35-B'),
      BatchHiveModel( batchName: '35-C'),
      BatchHiveModel( batchName: '36-B'),
      BatchHiveModel( batchName: '36-C'),
    ];
    for (var batch in dummyBatches){
      await box.put(batch.batchId, batch);
    }
    await box.close();
  }  

  //Register  all type adapters
  void _registerAdapters(){
    if(!Hive.isAdapterRegistered(HiveTableConstants.batchTypeId)){
      Hive.registerAdapter(BatchHiveModelAdapter());
    }
  }

  //Open all boxes
  Future<void> openBoxes() async{
    await Hive.openBox<BatchHiveModel>(HiveTableConstants.batchtTable);
  }
 //Delete all batches
  Future<void> deleteAllBatches() async{
    await _batchBox.clear();
  }

  //Close all boxes
  Future<void> close()  async {
    await Hive.close();
  }

  Future<void> deleteBatches(String batchId) async {}

  Future<void> createBatch(BatchHiveModel batch) async {}

  Future<List<BatchHiveModel>> getAllBatches() async {}

  Future<BatchHiveModel> getBatchById(String batchId) async {}

  Future<void> updateBatch(BatchHiveModel batch) async {}
}

Box<BatchHiveModel> get _batchBox =>
   Hive.box<BatchHiveModel>(HiveTableConstants.batchtTable);

   //Create a new batch
   Future<BatchHiveModel> createBatch(BatchHiveModel batch) async{
    await _batchBox.put(batch.batchId, batch);
    return batch;
   }
   // Get all batches 
   List<BatchHiveModel>getAllBatches(){
    return _batchBox.values.toList();
   }
   




