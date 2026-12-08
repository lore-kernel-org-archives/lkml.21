Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694103;
	b=IRMh8bFEVxG3+6DZsVTSbssSogf6tPTuFreEj2B3o5HNNzUYV8JSsUkj6D0U9vl7LAXh
	 MH+tp36tNYfWONYaPP33fLNUkkwo/tdda1idyBJPhMQBq7IYjkDUF1TuJt3G1TF0BMe8B
	 Pmmd5SYQmFpgewOoC9GeJ0bHxxwtndmNeAOCeEk0Fs2z4HCVOFnJ5YCyfMGRRVtX17NYy
	 NlX0d83obUKNboxgPu8/AtvhM/pADaWntuaR6p5cO6KnhZkoZyXNY1phlkLSDJhFu5OdR
	 2IweRp5Rmwo93E/sSwVwLCD3GPEKflRIhlCe+e6jgw0615cbIdaMKymY+FMBclc+ZZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 Content-Language:Organization:Content-Type:Content-Transfer-Encoding;
	bh=k5vSkxMkT9pM/diMzNbLFna18sWIwUQCdProlUXB3uo=;
	b=LHlO5CkqsNb8UCDJEy9qdt/TMx4mK/JfBYMuDgOIj+mgBWh/pXYMBJia0ymiGotjcWtj
	 3jSUJjR7jKTIo2v554s+CLmTphSqoxaR5WPZlGlNvoy4gpeqEhFRoIn4mqRSz8T5cIMQF
	 LPC7LphqZqnGi2YFsQReE0ixjoKB635+h8iixkJS9qUGiURZX2gHCI7kGzRp56sdmqaDn
	 3UNxHl6mT0doRm76SHd5Qx9xhhdRPEwCvMmZCWMeUFQeB2EaxvrQczYl6ksbpshd8WDbb
	 50aaVBXPu6O3KPi92j/QC+ryTPd8t2IlglIJ/49RVX8i+B3wlgSZmQRejTI3VNO2IqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=growthpath.com.au;
	spf=pass smtp.mailfrom=growthpath.com.au;
	dkim=pass header.d=growthpath.com.au header.i=@growthpath.com.au header.a=rsa-sha256 header.s=google header.b=VW7fHv9g;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670D4606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=growthpath.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=growthpath.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=growthpath.com.au header.i=@growthpath.com.au header.a=rsa-sha256 header.s=google header.b=VW7fHv9g
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1889736a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=growthpath.com.au; s=google; t=1796694098; x=1797298898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:organization
         :content-language:subject:cc:to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k5vSkxMkT9pM/diMzNbLFna18sWIwUQCdProlUXB3uo=;
        b=VW7fHv9gUYwRRnhTMGKWvtDKZ3VZt8AQU64drM99cVN7gWC87diSjJafnYgj1F1qj9
         fDAiWDZURc90to3YJcOVjXpJgczrwylThdXhtNvehpHg9yTfyDHyiVxru4wjIJ4GTyEG
         oXWDZW7f6FYc+H4DqM2rXf41vTtQgzMd8ZW0A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694098; x=1797298898;
        h=content-transfer-encoding:content-type:organization
         :content-language:subject:cc:to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5vSkxMkT9pM/diMzNbLFna18sWIwUQCdProlUXB3uo=;
        b=xqJ9gaQaTzXKSfvnPF6tB5VtafA4AldbfbHOnNzOFhAvbxmXlSgvFAcH8/daYCIpIp
         RTsqfgaHW0NhdRPxGAhxvrb2QnMwKV5BHL5hVRt4svokefoOtS6tBuyBbye93PTYx3nd
         Bb/LHpIay+e4A+g0Tcosh8k/iSwigpCSGqEMLUuHtfAAuiShO4KMC+D1LRL39gtV6C9t
         esrKHpnM7Udm1THtBszXhdaMTNReWIcjjbOU1UXqrmXbgB+rFPpJMzSYiqVgf1/bF+Fx
         oymS05shNLbtWdsxNJHKqZv8zXbSImP2BnEg80NN//yzzdB3RPmywDu/oJEp4DT2rfKI
         +aug==
X-Forwarded-Encrypted: i=1; AL+hErE/z++tn4n7W/FfjJPXB9JKQ85LLTCqc8BccxfmWyjlg8Ah60oh7AJZ+SkEA2TBd6zP77bJgtiFuYzVctE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Nbk7xTeESDzbYDY6Gi0GrHVl3E0/h26RXwQE/XvnH/8CBiAw4
	nnw+pR5eOCbuMHnH0l+FLqTBTFFg4IzFIQErcunRgIIWhcLemflMZNXZLyJ7KNtp2euWDFpoumR
	KmtvR
X-Gm-Gg: AZFdTZcsOmas55iHXbj4+k7QxjL2np0retnBqp/X1TUXnb+XdNFFzfb9JUOdzeo6f0l
	ciREIf/wAsI7b1KoCPgGNkRj9h7FiG7WqZ5yWtG06xcUDrR81zybbpblIYHJVE+LW3offRO1nLS
	tW0PB2zEyqgWxYohDBiSwu7gtpiiTOXbLlHjDrKDeg4jtLeijhf+8Bx20PGM6xPPBv6Z7e+7abF
	18QAIvjxCsgqsZ6Z5nPyaTJ3nd8SdJSiwQDWgd7v/6bi6z/fEPFY6uJEVsNmpnF86SIZDD+gzce
	Q9uH9NIp8AZXqPBpLoa6uCaTr0uYQ6ROv+e4mxRQPGd2NnlRCVut21D9xXc4ChZJKCBRmJXwrBt
	zwfwVEryHyykpcvn+GAFR/deLMelJng94YDdCsHJbcOOx5MZIzqypzL67gaGNUikvAyQEvhiHQx
	O2BQYyeFqz6yOfxqkFWQn6KT6xE0ZuFoCcD3fMk4mOMfxp11m8tB+zddRhYnW6C8/PPevGq8xRd
	g/PJE0hemgjFu6M0cqHUmzlHKRX2tsQAIfuoxTw5q/f4VUgXRGWHBh+RMb9RhIpo1yvMg0MOBEx
	zJbjjNkBzC2eSvzckPJ+Dsy55O733x8/z+tQXHYODlDqTGaH3Fqiv1NrxoaqMQagZmgTdtNGptn
	LleBBQbM7xuRd51MNiMgxRz5kUrieKGJgcKvXgAL+OmynSe2luPpiBrCzLPQ7d+8/oGE4On+gD9
	l/d0o+msQH3Yrw
X-Received: by 2002:a05:6a20:734a:b0:3f9:b4c0:d3cd with SMTP id adf61e73a8af0-4156173ffd2mr10851706637.20.1796694097602;
        Mon, 07 Dec 2026 17:41:37 -0800 (PST)
Received: from ?IPV6:2403:5803:575a::1ea4? (2403-5803-575a--1ea4.ip6.aussiebb.net. [2403:5803:575a::1ea4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm3965716b3a.56.2026.12.07.17.41.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 17:41:36 -0800 (PST)
Message-ID: <97d99927-5b54-431d-a670-ce4e8c413439@growthpath.com.au>
Date: Tue, 8 Dec 2026 12:41:32 +1100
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
From: Tim Richardson <tim@growthpath.com.au>
To: sukhdeeps@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: atlantic: AQC113CS RX stalls with carrier up after global OOM (7.3.5)
Content-Language: en-US, en-AU
Organization: GrowthPath Pty Ltd
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On an AQC113CS, wired RX stopped around a global OOM on December 8.
Carrier stayed up and TX continued, but the host could no longer resolve
its gateway by ARP on br0. I expected RX to resume once memory was
available. It stayed stalled until I cycled the physical interface.

Observed once in normal use. No reliable reproducer or known-good kernel
under the same conditions. The affected kernel is 7.3.5; 7.3.8 is
installed for the next boot and has not been tested for this failure.

Setup:
   Ubuntu 26.10 x86_64, 7.3.5-070305-generic (Ubuntu mainline build)
   Kernel untainted at incident; in-tree atlantic, firmware 1.3.24
   PCI 0000:0c:00.0 [1d6a:94c0] rev 03, subsystem [1043:87f5]
   eno2 on bridge br0, 1000 Mb/s full duplex, 8 data RX queues,
   2048 RX descriptors per ring

The kernel logged a global OOM at 11:03:06 AEDT and killed a userspace
process at 11:03:08. No atlantic error, link transition, PCIe AER error
or NETDEV WATCHDOG timeout was logged before the manual reset in that
window. During the stall, with ARP requests going out via br0, the
25-second deltas from ethtool -S eno2 were:

   InPackets      +64       OutPackets      +63
   InPacketsDma    +0       InDroppedDma    +63

At 11:10 sysstat recorded 38,821,168 KiB of memory available. For the
next ten minutes eno2 still averaged 0.00 RX and 2.54 TX packets/s.
The gateway neighbor remained INCOMPLETE during the ARP test.

After "ip link set eno2 down && ip link set eno2 up", the kernel logged
link down at 11:22:04 and br0 forwarding again at 11:22:10. In the
post-reset five-second sample, InPacketsDma advanced by 232,
InDroppedDma was zero, and the gateway answered on br0.

One lead: queue 6 showed AllocFails=24, SkbAllocFails=0; both were zero
on the other data queues. These are cumulative: I have no pre-OOM
baseline. The logged page-allocation warning was in userspace swap-in,
not an atlantic stack. I did not capture IRQ, NAPI poll or ring-index
deltas while stalled.

In v7.3.5, aq_vec_poll() skips hw_ring_rx_fill() if aq_ring_rx_fill()
returns an error. What retries that refill if the queue has no more RX
completions? If it recurs, which pre-reset ring state would best
distinguish a refill failure from a hardware or firmware RX stall?

Meanwhile I will run a watchdog service to report and hopefully 
intervene is this happens again.

AI assistance: I used AI assistants to help collect and interpret host
diagnostics, check the kernel source and prior reports, and draft this
email. The counter deltas come from the live incident and recovery
samples; the OOM and reset times come from the host journal. The refill
explanation is a hypothesis from that review, not a reproduced cause.
-- 
*Tim Richardson BA, BSc, MAcc*

GrowthPath.

Bookings: https://www.vyte.in/growthpath

Mobile: +61 423 091 732 Office/Reception: +61 3 8678 1850.

Time zone is Melbourne, AU. Link for international time
planning:https://www.timeanddate.com/worldclock/meeting.html?p1=152
<https://www.timeanddate.com/worldclock/meeting.html?p1=152>

GrowthPath Pty Ltd ABN 18100392326

