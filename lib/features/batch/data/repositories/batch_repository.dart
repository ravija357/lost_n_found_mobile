import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lost_n_found/core/error/failures.dart';
import 'package:lost_n_found/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_n_found/features/batch/data/datasources/local/batch_local_datasource.dart';
import 'package:lost_n_found/features/batch/data/models/batch_hive_model.dart';
import 'package:lost_n_found/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_n_found/features/batch/domain/repositories/batch_repository.dart';


final batchRepositoryProvider = Provider<IBatchRepository>((ref){
  return BatchRepository(datasource: ref.read(batchLocalDataSourceProvider));
});
class BatchRepository implements IBatchRepository{
  final IBatchDataScorce _datasource;

BatchRepository ({required IBatchDataScorce datasource}): _datasource = datasource;

  @override
  Future<Either<Failure, bool>> createBatch(BatchEntity batch)async {
    try{
      final model = BatchHiveModel.fromEntity(batch);
      final result = await _datasource.createBatch(model);
      if(result){
        return const Right(true);
      }
      return const Left(LocalDatabaseFailure(message: 'Failed to create batch'));
    }catch (e){
      return Left(LocalDatabaseFailure(message: e.toString()));
    }
  }

 
  @override
  Future<Either<Failure, bool>> deleteBatch(String batchId) async{
    try{
      final result = await _datasource.deleteBatch(batchId);
      if(result){
        return const Right(true);
      }
      return const Left(LocalDatabaseFailure(message: 'Failed to delete batch.'));
    }catch (e){
      return Left(LocalDatabaseFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BatchEntity>>> getAllBactches() async{
    try{
      final models = await _datasource.getAllBactches();
      final entities = BatchHiveModel.toEntityList(models);
      return Right(entities);
    }catch (e){
      return Left(LocalDatabaseFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BatchEntity>>> getBatchById(String batchId) async{
    try{
      await _datasource.getBatchById(batchId);
      
      return const Left(LocalDatabaseFailure(message: 'Batch not found'));
    }catch (e){
      return Left(LocalDatabaseFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateBatch(BatchEntity batch) async{
    try{
      final model = BatchHiveModel.fromEntity(batch);
      final result = await _datasource.updateBatch(model);
      if(result){
        return const Right(true);
      }
      return const Left(LocalDatabaseFailure(message: 'Failed to update batch'),);

    }catch (e){
      return Left(LocalDatabaseFailure(message: e.toString()));
    }
  }
}