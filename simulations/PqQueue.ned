package qos_scheduling_project.simulations;

import inet.queueing.classifier.ContentBasedClassifier;
import inet.queueing.queue.PacketQueue;
import inet.queueing.scheduler.PriorityScheduler;
import inet.queueing.contract.IPacketQueue;

module PqQueue like IPacketQueue
{
    parameters:
        @display("i=block/queue");
    gates:
        input in @loose;
        output out @loose;
    submodules:
        classifier: ContentBasedClassifier {
            defaultGateIndex = 2;
            @display("p=100,100");
        }
        voiceQueue: PacketQueue {
            @display("p=250,40");
        }
        videoQueue: PacketQueue {
            @display("p=250,100");
        }
        dataQueue: PacketQueue {
            @display("p=250,160");
        }
        scheduler: PriorityScheduler {
            @display("p=400,100");
        }
    connections:
        in --> classifier.in;
        classifier.out++ --> voiceQueue.in;
        classifier.out++ --> videoQueue.in;
        classifier.out++ --> dataQueue.in;
        voiceQueue.out --> scheduler.in++;
        videoQueue.out --> scheduler.in++;
        dataQueue.out --> scheduler.in++;
        scheduler.out --> out;
}