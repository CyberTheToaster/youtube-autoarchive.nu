use youtube-autoarchive-core.nu *
export def main [
    channel_url: string # Url of the request channel to autoarchive.
    attempt_interval: duration # Time between server contact attempts.
]: nothing -> nothing {
    let spans = {
        channel_url: ((metadata $channel_url).span)
        attempt_interval: ((metadata $attempt_interval).span)
    }
    validate channel-url $channel_url $spans.channel_url
    while true {
    get-channel-id $channel_url | channel-id-to-rss | backup-most-recent $in;
    sleep $attempt_interval 
    }
}