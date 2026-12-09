Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786169;
	b=gCrx9BEAPPhPEdiUJZ0YWLvQEmxyjZ20zAsLedM/asAOdBtRjfi8+ISDA064C9P2Owb1
	 2+3Z7Sy/1w7H4x/T+vNwFhr3CNiFcBn6iITDWHMQr2vKgFlGcDKqXHEIL2JFi02LCVvhX
	 /RnP1HkM8PgjfqTKO86iOUh+dq6qqS1mOvWilJZ74sS8dzJgxtYgi29n1yUeKKvwsjdKj
	 tkuRKjG7H2jHspCcP9VO74gzJ4MiRWH730++YGz8Hwyt0V1S2BgfjVzzyhWAmq3vKu8Ey
	 WdbGO7frt6V7o/RRkQKHXVaXBffrZPin1C4w9vnpUtuomdolNxauZqmIZq+zTXMnkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
	b=2Ywve/Su82Ikqjpk+UDJrEcs1Yv6oGXmbiAB4sAzQuWjL9C9O8P1lB64b4wI3p4+AWQW
	 ZfRZsbzgjSE3z6ATSM+62gkJ9sm+wLbx0sHroG8u56r+JzOkV8qTO6Aa7H9KS80X5r3Zc
	 Vd2w2WU8CK6SIjzEd2b2zFsxfC66DNE1AlO41I8uX7CxTqOZjjGMK4/HPYLZSvEx5Bvdq
	 RMVODsWFy7rRCZ8KuxTiQLf03xmYNyskOVjK9S5d39iLXei8IiQLvU2DdZqGk0GgGVfOj
	 TVjtT0tJfq8fjswYpEwMYcAorkpT0lrbd1QRExYyJBlFgxImujQx0LuYadXbDN/ACGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaI4jtet;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A04606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaI4jtet
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so732758eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796786168; x=1797390968; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
        b=aaI4jtetm1zkAyTSLugHEljCoG/nruTF3tbsVkg0LkkY98vdblNmRcCpXfUESU1Jyc
         +wE+d9qtmliAnSBGVaYK0yfmtN9h58CAJSxLtsH4gPPuB/JnXipMMHbDSx9zbnkmkY+D
         plb9Ey8A81VU5Ti6qGaClINoWtvnxW5NdW3Hv2XJLcM400EwuTvlDl+WEMOfx8AACcEe
         Se0txhCI1v/CnRb9ioa1XgKRX7jZ2IDBLGRm9iPGsosqFvVIV+2owdT+GI4hG7wHUoh5
         jOd0lqojSDOIbg/XfTRDq1Iu+x5zFuck/2luxYvZ/yG9yZW6dlACDar2Dcfrv8emKfqM
         0Uhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786168; x=1797390968;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
        b=b/+DIuSF3zsZugKmz8oot81cm2Kov4twt5FRqOPfvO9xI1TqRbeib/8X4sBEWL+1LT
         3xn5sx4CRhxwQmlOFCHdhv9MDRbjeEKZ2TgX6gC9WozdZFP1SquKPYAfHGPjR8sck0q0
         E39f0S8xLfZG8t64m1VVbLj+U34ehGNWbEglc19GWSYpCMKiDlBlJGX7ZzQDd2hMo8c3
         ktBTMdMfkIcXq5TVCRnsjKE1V7h+3w0iNa0QeZ3g5nkdgdLFzuXX7on5b5tkTJ07ttc9
         5TzrZPzvYeVjd29wPHNv8DqsraPiiUcXYRpNNEg02zX2EtTTOw/gITktm0U/d3lQc5HR
         putg==
X-Forwarded-Encrypted: i=1; AL+hErG1GybEneuW6DLVR3092DXlLhMScmcAXhWiFEGlSFEB7A0hT587Dv9YNG09/ntmotwm9+PGCRjAdXBxQmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlHOF7I3uTpa5anrLI+3wOSVnle8JcOF0l1Xn75ZiqqI2qzXrN
	rMXm21uCQVv5FpdUXTzf9q+t5myP85HPXFKJOgNTACujdpkN30/5nl/0
X-Gm-Gg: AZFdTZe3+3QCBnsLWGmqN53nHlVyy8OTCVsEdoRFEh+6XCTkamKtXTX2kBp7vf6BGuu
	JlFkM002zVWoN6kgL0xxHzYo/MT2qUko82RuicI+a+KwROCYkisU+NmwCHMLSmNNHR32XmHE1yu
	/AZb38xIsecYz2k3OCVqR0SNugg43Y7pM0kRWePxBq+A2PkDduDdGfz6C768bFDNdjQHC6N6tx7
	DHzUu3GKxNd4+fN7dBeSqv/FF4VElasih+zKmWNdQs0ZAW+uf/+LMxc64tb3BK5QzNyk0cPv2Gu
	qcS/lXscsgh61LhfOkf2CRKnGD9LFAAJEWO0nioKGTA3I3rCIkHuoTzm0ao9DXp6A5nlXc2fxSb
	OuYB3PLweEr4lcYZCfWkfbjD3kTDXV3yvvcxGl78CbxWD6+O1s4QwU2fDmgTzfndWEWChn+hf0f
	atFRiA9AY8HXdSwlUvGcj6vxzrt2fGnu49+w3GbSHZCi9m1/Kl01LjSBe6imzepMAbZCRwOIvCF
	P2tVhk11Q5HGE7UjNe0wKIP+qC34xVg6/7+QGKNIPvAbb09paVoMJHjMMQe0bgsgS8R0jx6+TZq
	Uu/T/4mSF+ioxyUwBpaQqATc2DTk1lkPJCJy7n1L/BlRYr5b9d+U/dz0vqce3sQIsMPEjDztI36
	O7uf+3J4fEvJKSGA31VtM+p7c
X-Received: by 2002:a05:693c:8942:20b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-389bc5b8a46mr1342802eec.27.1796786167691;
        Tue, 08 Dec 2026 19:16:07 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2533591eec.19.2026.12.08.19.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:16:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Date: Wed, 09 Dec 2026 11:15:56 +0800
Message-ID: <179678615615.1325423.16450675304608741878@gmail.com>
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338FAA812F9E34DE6F4266588562=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
 <20261207114906.2893788-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38FAA812F9E34DE6F4266588562=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Wei,

Thank you for the review and for the reminder about the netdev 24-hour
reposting rule.

In v3 I will use the existing unlock label in fec_ptp_enable() (patch 1/3)
and switch fec_pps_interrupt() to spin_lock()/spin_unlock() (patch 2/3).
Regarding the IRQ_HANDLED return in fec_pps_interrupt(), v2 already
releases tmreg_lock right before "if (pps_enable)" (and before returning
IRQ_NONE); I'll make that unlock flow clearer in v3.

For fec_ptp_pps_disable(), the first check avoids canceling perout_timer
when the request is already disallowed, while the second handles clock or
PPS state changes during hrtimer_cancel().  Before changing clock-off
PEROUT disable to always return 0, could you confirm whether writing 0 to
FEC_ECNTRL on FEC_QUIRK_HAS_MULTI_QUEUES parts (e.g. i.MX6SX/i.MX8MQ)
guarantees that the FEC_TCSR compare-channel configuration is cleared or
disabled?  If so, skipping the MMIO write and returning 0 makes complete
sense.

Separately, Sashiko's review on 2/3 (<sashiko-outbox-256326@kernel.org>,
https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/) raised a
level-triggered PPS IRQ storm concern: during fec_enet_close() (and
fec_suspend()), fec_stop() can re-arm FEC_TCSR via fec_ptp_restore_state()
right before fec_enet_clk_enable(ndev, false) clears fep->ptp_clk_on.  On
dual-FEC SoCs sharing clk_ptp (such as i.MX6SX), the closed interface's
compare timer may still assert FEC_TCSR.TF if the shared PTP clock remains
running and the channel is not fully disarmed, leaving the level-high PPS
IRQ line active while fec_pps_interrupt() returns IRQ_NONE.

Before preparing v3 and extending my QEMU tests to model a persistently
asserted level-triggered IRQ, which direction would you prefer:
1) Managing the PPS IRQ lifecycle across PTP clock gating and restore
   (handling probe, open/close, and suspend/resume balance), or
2) Explicitly disarming FEC_TCSR before clearing fep->ptp_clk_on while
   preserving the requested PPS state in ptp_saved_state for restore on
   reopen/resume?

I will hold v3 until we align on these two points.

Thanks,
Yaohan

