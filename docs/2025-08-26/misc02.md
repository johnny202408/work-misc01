

The Real-Time Messaging Protocol (RTMP) is a communication protocol designed for streaming audio, video, and data over the Internet in real time. It was originally developed by Macromedia (later acquired by Adobe) primarily for streaming between Flash Player and Flash Communication Server. RTMP works over Transmission Control Protocol (TCP) and typically uses port 1935 by default.

RTMP maintains persistent connections, enabling continuous and low-latency delivery of media content. It breaks streams into fragments for smooth transmission and supports multiplexing multiple media types (video, audio, data) over one connection. RTMP is widely used today primarily for "ingestion," meaning transmitting live streams from an encoder to an online video hosting platform. It supports adaptive bitrate streaming and low latency, optimizing live event broadcasting with minimal buffering.

There are multiple versions of RTMP, including RTMPS (RTMP over SSL), RTMPE (encrypted RTMP), RTMPT (RTMP tunneled over HTTP to bypass firewalls), and RTMFP (RTMP over UDP for peer-to-peer communication).

In summary, RTMP is a robust streaming protocol favored for live video transmission due to its real-time, low-latency capabilities and compatibility with various streaming infrastructures.

which ports are usually used with RTMP?

which ports are usually used with RTMP?
RTMP most commonly uses port 1935 as its default port for streaming over TCP. This port is dedicated to RTMP and is widely used for communication between encoders, servers, and clients.

In cases where port 1935 is blocked or unavailable, RTMP can also fall back to ports 80 (HTTP) or 443 (HTTPS/RTMPS) to traverse firewalls and enable streaming through more commonly open ports.

In summary:

Default RTMP port: 1935

Alternative fallback ports: 80 and 443

These ports ensure compatibility and accessibility for RTMP streaming in various network environments.

GStreamer, an open-source multimedia framework, supports working with RTMP by allowing both sending and receiving RTMP streams. It can be used to retrieve an RTMP stream from a server or send a stream to an RTMP server (for example, YouTube's RTMP ingest server).

GStreamer uses specific elements/plugins for RTMP:
- **rtmpsink**: This element sends media data to an RTMP streaming server. The media stream (audio and/or video) is encoded, muxed into FLV format using flvmux, and then sent via the rtmpsink element.
- **rtmpsrc**: This element reads media data from an RTMP source URL.

Typical usage involves constructing a GStreamer pipeline where media sources (e.g., videotestsrc, filesrc, webcams) are encoded (e.g., x264enc for video, voaacenc for audio), muxed into FLV with flvmux, and sent through rtmpsink. For example, sending a test video stream to an RTMP server might look like this:

```
gst-launch-1.0 videotestsrc is-live=true ! x264enc ! flvmux ! rtmpsink location="rtmp://server/app/stream live=1"
```

This pipeline captures a test video, encodes it as H.264, muxes into FLV, and streams it to the RTMP server.

Similarly, audio can be encoded and multiplexed with video before sending.

Overall, GStreamer provides flexible streaming pipelines that can integrate with RTMP for both ingesting and publishing live streams, using standard plugins and commands with customizable pipeline building blocks.[1][2][3]

[1](https://github.com/matthew1000/gstreamer-cheat-sheet/blob/master/rtmp.md)
[2](https://gstreamer.freedesktop.org/documentation/rtmp/rtmpsink.html)
[3](https://gstreamer.freedesktop.org/documentation/rtmp/index.html)
[4](https://gstreamer.freedesktop.org)
[5](https://antmedia.io/hls-rtmp-dash-cmaf-and-srt-streaming-using-gstreamer/)
[6](https://forums.developer.nvidia.com/t/rtmp-stream-cannot-open/250293)
[7](https://gstreamer.freedesktop.org/documentation/rtmp/rtmpsrc.html)
[8](https://discourse.gstreamer.org/t/rtmp-specification/3658)
[9](https://dev.to/ethand91/streaming-webcam-to-rtmp-using-gstreamer-3lo9)
[10](https://forums.developer.nvidia.com/t/gstreamer-rtsp-to-rtmp/304337)
[11](https://github.com/bluenviron/mediamtx)
[12](https://stackoverflow.com/questions/41550901/how-to-stream-via-rtmp-using-gstreamer)
[13](https://www.reddit.com/r/gstreamer/comments/zh2z40/help_need_help_with_streaming_screen_to_rtmp/)
[14](https://gstreamer.freedesktop.org/documentation/tutorials/basic/streaming.html)