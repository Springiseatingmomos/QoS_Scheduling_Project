package qos_scheduling_project.simulations;

import inet.node.inet.StandardHost;
import inet.node.inet.Router;
import inet.networklayer.configurator.ipv4.Ipv4NetworkConfigurator;

network QosNetwork
{
    @display("bgb=750,503");
    submodules:
        voipSender1: StandardHost {
            @display("p=80,60");
        }
        voipSender2: StandardHost {
            @display("p=80,140");
        }
        videoSender1: StandardHost {
            @display("p=80,220");
        }
        videoSender2: StandardHost {
            @display("p=80,300");
        }
        dataSender1: StandardHost {
            @display("p=80,380");
        }
        dataSender2: StandardHost {
            @display("p=80,460");
        }

        router1: Router {
            @display("p=253,260");
        }
        router2: Router {
            @display("p=439,255");
        }

        voipReceiver1: StandardHost {
            @display("p=681,60");
        }
        voipReceiver2: StandardHost {
            @display("p=681,140");
        }
        videoReceiver1: StandardHost {
            @display("p=681,220");
        }
        videoReceiver2: StandardHost {
            @display("p=681,300");
        }
        dataReceiver1: StandardHost {
            @display("p=681,380");
        }
        dataReceiver2: StandardHost {
            @display("p=681,460");
        }

        configurator: Ipv4NetworkConfigurator {
            @display("p=344,31");
        }

    connections:
        // Bottleneck link -> becomes router1.ppp[0]
        router1.pppg++ <--> {  datarate = 4Mbps; delay = 5ms; } <--> router2.pppg++;

        // Access links: senders -> router1
        voipSender1.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> router1.pppg++;
        voipSender2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> router1.pppg++;
        videoSender1.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> router1.pppg++;
        videoSender2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> router1.pppg++;
        dataSender1.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> router1.pppg++;
        dataSender2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> router1.pppg++;

        // Access links: router2 -> receivers
        router2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> voipReceiver1.pppg++;
        router2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> voipReceiver2.pppg++;
        router2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> videoReceiver1.pppg++;
        router2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> videoReceiver2.pppg++;
        router2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> dataReceiver1.pppg++;
        router2.pppg++ <--> {  datarate = 100Mbps; delay = 1ms; } <--> dataReceiver2.pppg++;
}
