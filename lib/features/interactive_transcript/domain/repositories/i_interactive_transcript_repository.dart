import '../entities/interactive_transcript_entity.dart';

abstract class IInteractiveTranscriptRepository {
  Stream<InteractiveTranscriptEntity> getInteractiveTranscriptStream();
}

