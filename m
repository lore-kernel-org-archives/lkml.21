Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303668;
	b=ZTaT8OelTkiOF7Meur1B4evoQrfCRQr1tBFK/kmurlFHMXR/Esh9N6czQzoAt14U3y9E
	 uW++OfWap4RKwigQp3DigVZEvrw/m8xoYYGP0j1ftWNAZqEBIAKOLIJSOEkBDvphT2Zqz
	 831QtDEqatDINQ4IWSrSCCksInPXrXWRws8VdOZZoiqx03XO4vxiiOAmEst/IxOoNdPYK
	 G+V4Nt1II9EwF8RfsVy6dNgG4MRZi/d9VXEU3MKmgt0KF/+/YwLGi9J6lEbeP12UB0isx
	 g/aZczmTFuxFnIKfsaM7CRxJc/3HMtlXCK8GHdtMmDCJ72DVRncGe0iAblqDMu0r+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303668;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HePh8Ib5/T6f9m4S6heW9vGI6NMDBx+s56YS0Yw10FI=;
	b=5gP0n/6DMD+pAGGcwsE5EB5F/kI2fN0aRBJHMCHAbTqugzakPYh9W1pP98IqtoChTBmj
	 QjMZ/jX4kKTY5pGwWuOleLDhCMDdCahsRcpGApYultemUPWsje1MEXm+p7IeFNgGkfOFH
	 ujY2+JUzlBGtlDFcv0S/FOShtCFBVKYePTZrFTUe6TDmv23RQG9x7d1h7uWXeHQjbxE58
	 NVpKcONnqA57QWQCwaewAMnP6m6tOt4MXf5sXe0LOgM61DlI/P3G7uEG1xzL1c+vH7fGv
	 2ckK3VYjRAs8m9LHGyNSvPFA3GMfyXDbEIN2PsO0EPSBAte3qk69uwx/TgAtdvs0Kbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MNLHrg0k;
	arc=none smtp.remote-ip=91.218.175.235
Received: from mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5066D606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5066D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MNLHrg0k
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WR5/mfYv2Mjh9kQ8MfxGennqSn8vHZ8zbZwCKLb4foI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303664; v=1; x=1797908464;
 b=MNLHrg0koA8KmZEi3synatydHEIg8n5OGNtqd/f7lrYdue3ccuc6BSrALGbP/x5GJANxC4tK
 +6qagNjkg1Rqa4oyj+HYz9Q3otjKe3FOTkW8VofZe3TLJIlDFEx4SK8dgkzQWBUZsYR37XMJgHJ
 MCtBnm0cIW16ZU7sB0OI/D/8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 98adb9f5047d0c37;
	Tue, 15 Dec 2026 03:01:04 +0000
X-Mizu-Trace-ID: 98adb9f5047d0c37
X-Migadu-Flow: FLOW_OUT
Message-ID: <fb457f62-c8c9-40a5-83bf-ad315d67eafe@linux.dev>
Date: Tue, 15 Dec 2026 11:00:51 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in
 tcp_rcv_state_process()
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S . Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
 Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 2:20 PM, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
> received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> past it.
> 
> tcp_rcv_state_process() currently only ignores segments with
> !before(seq, tp->rcv_nxt) in these states and falls through to the
> TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> 
>   after(end_seq - th->fin, tp->rcv_nxt)
> 
> An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
> payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
> tcp_data_queue() then treats it as a partial overlap, queues it after
> the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> 
> Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
> non-zero after EOF and causing __tcp_close() to see unread data and send
> an RST (LINUX_MIB_TCPABORTONCLOSE).
> 
> Per RFC 9293 section 3.10.7.4, also ignore segments with
> after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> (seq < tp->rcv_nxt and end_seq <= tp->rcv_nxt, such as retransmitted
> FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK and
> an immediate ACK.
> 
> Note that overlapping segments carrying new payload past tp->rcv_nxt in
> these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> seq >= tp->rcv_nxt segments.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> Changes:
> v2:
>   - Keep the fallthrough to TCP_FIN_WAIT1/TCP_FIN_WAIT2 instead of
>     duplicating tcp_data_queue(), and update the commit message
>     accordingly. (Suggested by Jiayuan Chen.)
> 
> v1: https://lore.kernel.org/all/20261208085242.826100-1-xuanqiang.luo@linux.dev/
> 
> This issue was flagged by Sashiko as a pre-existing bug when reviewing
> an earlier posting ("tcp: avoid a stack canary in tcp_rcv_established()"):
> https://lore.kernel.org/netdev/20261124130631.1886963-6-xuanqiang.luo@linux.dev/
> 
> Reproduced on an unmodified kernel and verified fixed with the packetdrill
> selftest in patch 2.
> 
>  net/ipv4/tcp_input.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index 61f42203dd29..deaab2efb6be 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -7485,7 +7485,11 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
>  	case TCP_CLOSE_WAIT:
>  	case TCP_CLOSING:
>  	case TCP_LAST_ACK:
> -		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt)) {
> +		/* A FIN has already been received; ignore segments at or
> +		 * extending past tp->rcv_nxt.
> +		 */
> +		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt) ||
> +		    after(TCP_SKB_CB(skb)->end_seq, tp->rcv_nxt)) {
>  			/* If a subflow has been reset, the packet should not
>  			 * continue to be processed, drop the packet.
>  			 */
> 
> base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570

