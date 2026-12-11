Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000415;
	b=rqNIqTk0LPaF+1DXiRyUUeIDeH84CjlvSHM/972nCcQjShHl1eHMqYV2b/Iv/IqBhYl3
	 ZIYNiK6svEgqZkeqKLU28ci42bQ1Y5UD/5MUjGC43KSGV/f2Fhy+PTGrNZR1EIICy3Fwb
	 fpqbn3YrS32h8lcL1UdE5z46l0UWsEl/LigQhqlWeklJEf6/4SakEGp8+o3uSZNYiKxer
	 xIrycU+1uX/gnIZkzAWpb4l4MNzgnTls0zg40ar//KH+rgEiqMtA441j44FkE3/Ow7a2p
	 nO4syeat0QtuvtUbrfWSXFP6wjrWq4IGzGkwZgH50APi4T1M+jpQ2tbkjf20OKDhBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
	b=myxquyih/9rlVpI2SEp5W9+vnvosZPzel2XkDGKejYzy3KMc9yoUAIg3wJopg9sBLo3/
	 3jQubJdROEbOqAqIQWQUZfzjkSMQ3fdZ+PH6AmtmAuYInyjNMMKPN/VbSdpHpaeYeEeaT
	 8ESbpIZ6PudMwwwTMRdOjYwJTPo+fBAdo8HDbGmVg4KBKLg49kOUjpq5n/39mevpDa/pv
	 jW+l7mrnx0QWg3XGvzwEPWvqjBGBOGOtsB307tms0j7e7ZHT1qS6I4/H6BC6xvodawctr
	 0qvTOQejDXa9bHdMEumYP29h/GFOBxVxP2Won7OJTtIOhu+PwOdyc1tPigpct3TL5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=inpLnLgR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD0E606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD0E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=inpLnLgR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so8978305e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000414; x=1797605214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=inpLnLgR82+6GeD1mj94I1N8EUSqEBiZ55cvvDTbCfFgemQanieChhYO96tmia8aNW
         73b+uhLdEciDb3WdAabkrPjXGBf32ddSH2KmESnl3sW61a88nhTDCsJep0YYTp6Gge+J
         d8Fdyb3QbEviRRkv/sl0x58/9sE9btXmPfnh4sSDvBt/cN98mvNrlnJKx4WUiKg+RwlP
         5Bn4UI26LUZk/C4IraP15zm6Dp8TlQuPvTOLCw4d1TcYjbeier9ovt57lVvA4LUa0msd
         iyzIOA+BWzsQQ9pfXeAHpyEV/qL+RKArOhd18FphyywrkIB0ztltzE+MoJBrRQUW+vlD
         NsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000414; x=1797605214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=gNI3fs49Ry/G0hvXAGnqk0vPTj7H7VRfbe6wGKZoBydW3HbD6EDqYaXzanZHIR4t4I
         kQwxiqZLrDT77QpTnLWmZ17zUapfHAJum97hftekp6HfhI+43mIRW69f4HdrRIfArdF7
         HEdYt+futvOeVx2yXcYnYueJZM884VUjxyXUsArl07rtsu/rSKQkWZQCpTJmB00W6Ck/
         wq3Nv+dUS0WiQRU3Oz7N19iHnlNO8C71ASYeYyerUm0KS3VpOm++Xecue8ihNROqbky+
         zepXBrRDCX+SJcFCiI7Vb5qa6hoq3mfWVZccvp7JjFzadpkgHxfxQjrw2DDE58xNJr7e
         T1hw==
X-Forwarded-Encrypted: i=1; AL+hErFpesncIbaYTapBh8Z5XRdMoodQiQALtxDBtVO87oPQODFNeOJYTEewr9TXTXMjfJ9+MP7C0xIeiDJfLEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kZu5WNWK9jZOVCB2/HgtTtIpFOhzz8SnIELhn+k6NJ8mXCpUM
	6b2vZqxPHDxnzLM1NHdp3DRDpBeQBqyQluchhM6P3FbSh+voCEvwiLPiFhRSYZqn9mI=
X-Gm-Gg: AZFdTZdFlNrHlilI4CwxiJWRW38junNPY+U4iCvQUFxJ84XsizVeu76oR+QfPwdt4UC
	Np+C6fW3izfH9Hy46DkkDyB68Skd0kBoe/AlTSaCZeYZBBsYpNTIgsMaRTWyG2iA5ZulsqJ4p4A
	E4UAuWazt9Ee7KvbZg176ZRZN31SKnjMq8hNUmu09YBt4pzKYpFD/fuX1Y+e4yvOcv4ezfDcnVb
	fvTGtUOfNAKOTB3uSKsyb5hrmsKsvg9UKUxIU6Yqm2yzpvtDRly0uvEDrTgxIr5MX+AQPKmW+Ay
	L9Bo5eGHEb/DYC7bGJqzZAjcxhaVfUzANBzzdvnnqlEu2OrWUjS+D2VxYxJo1bxuBYT+s9zhpd6
	TBcjKkruiZFSYRSoJ3uuTuMMxoVC0luYNiCAmcF4UtX+6XoWHQebc+dSbFvIJfXXrEqpXgp6o/a
	7AkNH/91UesbzeCVTwf1JE+ipm0Yz74qjd4JbmvKLtgALMxRUtyIyES6Py0aPawA9wMyWfeZebw
	INFFn/7ukh0L9fW+vyIBbrYKUcrZRzwxGQyY/reeLa0zQYAZjPXZc6ALvH6kPFevFp/VfWAODyF
	0Z6CM+REvmEgF9jll0XxLx5jouGpAaScIEMYlup28P0KOntcioE8oO9AAkmOXSM9YT6NXyfK9Yp
	OhL6NzydVyAEA
X-Received: by 2002:a05:600c:5486:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc27a33e47mr57378045e9.23.1797000413644;
        Fri, 11 Dec 2026 06:46:53 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:51 +0100
Subject: [PATCH 1/5] drbd: keep discarded packet size unsigned
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-1-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh
X-Mailer: b4 0.14.3

From: Weiming Shi <bestswngs@gmail.com>

Packet lengths are decoded into an unsigned int, but
ignore_remaining_packet() stores pi->size in an int.  Values above
INT_MAX therefore become negative; min_t(int, ...) preserves the negative
value and drbd_recv() converts it to size_t, allowing the receive to
overrun the 4 KiB rbuf.

Keep the remaining size unsigned and clamp it as an unsigned value so that
each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.

A KASAN reproducer reported:

  BUG: KASAN: slab-out-of-bounds in _copy_to_iter
  Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
  Call Trace:
   _copy_to_iter lib/iov_iter.c:197
   simple_copy_to_iter net/core/datagram.c:521
   __skb_datagram_iter net/core/datagram.c:435
   skb_copy_datagram_iter net/core/datagram.c:537
   tcp_recvmsg_locked net/ipv4/tcp.c:2846
   tcp_recvmsg net/ipv4/tcp.c:2949
   inet_recvmsg net/ipv4/af_inet.c:896
   sock_recvmsg net/socket.c:1159
   drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
   drbd_recv drivers/block/drbd/drbd_receiver.c:331
   config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
   receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
   drbd_receiver drivers/block/drbd/drbd_receiver.c:5366

Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to device in the receive handlers")
Cc: stable@vger.kernel.org
Reported-by: co+4618907cccdeffa@bugs.sh
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 9cc41bc07ae5..37ede990e714 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3623,10 +3623,10 @@ static struct crypto_shash *drbd_crypto_alloc_digest_safe(
 static int ignore_remaining_packet(struct drbd_connection *connection, struct packet_info *pi)
 {
 	void *buffer = connection->data.rbuf;
-	int size = pi->size;
+	unsigned int size = pi->size;
 
 	while (size) {
-		int s = min_t(int, size, DRBD_SOCKET_BUFFER_SIZE);
+		int s = min_t(unsigned int, size, DRBD_SOCKET_BUFFER_SIZE);
 		s = drbd_recv(connection, buffer, s);
 		if (s <= 0) {
 			if (s < 0)

-- 
2.56.0

