Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702633;
	b=0x0h5ZcPWAP0Q/jYqwKH369G1DMZ/aLr/Ao5m6qbSzepN02XiDzpzfMdCrQp98kZJu8V
	 0YrdCAXrc4YFNzbAvts22xvpz3lQ189yTqCZ2fe5M+8YbqwzVHI3cPQqNmCFZ2QEq2f8v
	 PTC+BuYRtbzkUj/sLNxnJTEgmR6gn5jm0L5DFe077hIMWQ7ZDawe8S6UWIgSVR9TvitiR
	 MFvLv3UPkROMJ+UIJXd81/V+tnq51gzpyyBx+fR7f31ZAUOm+cBMFPocJWUdTVDfkygbm
	 tv6E3klSbeqKYZS3IU7GKSb57AnPbeH/OgdfROSeDO8rk6ifZ5z4Alm0ODwhwN44s4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+taaTx3suIj2pkftnzpaBmzh6JRTbnalPE24dKKvpFU=;
	b=XY8yc6aI+hYfCpD72qNSUTsvqtH5CK4SwTARSKFly1hpysB7QhIpJBqlYWifc+A2uoCS
	 4D5iKHSKI3azqSlt5JG2cqgPNjSXSHY+VdeCzqCa8VDqZzUmiAfjpwBH32LNhBmCrRA9O
	 YYDvP09A6+gaASPHYt33BeQ+s/581eMRHTBkcWUhGeq5/x8AQqNHGqsZY8XFokmhPBWd0
	 0q77mLGxiN/tAz+KpQYCM+Mm+nc8YxZub52eV5FjqLD/fGACN5Ws7Sn0qsYrN5LwIGskz
	 CyNSYJLuYhsplLtxYx1xPrshmbpVoY81CkbY+cEQp8vtciDwrRKTByk87h5TPG4hppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgBqWnBw;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D40C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D40C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgBqWnBw
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so1018875a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702631; x=1798307431; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+taaTx3suIj2pkftnzpaBmzh6JRTbnalPE24dKKvpFU=;
        b=lgBqWnBwrgjXzOsZn1j+lYZogokAsvuyDl/cwEz+v/S8AduypKZf/kiQr1uoHeShbq
         XjOPaZZncobV8kWTUJO9rMcubC7UPoIxp+FKY8oVR4iQf0LaE0mWmOlaA6hoVrFW5YjU
         z7/aDQ1g0975GdqS5Aco9kpsMIw/8KcIR8Bu7VrAfMqjQWycpltnDSGEX5BQ3nApG7H5
         ttefXiJJdmaTbPMj+eKbeEKUQSafSIyfDf3DqyKUudtf6lEVuaxVgYhahI7dkFXOeQob
         DKY9KLsvKoudMhA7gP6E/FBviRuC6UTh35sS0KVSSJm2vpGbodjeug/LxF0p+LPWNJ9t
         ObuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702631; x=1798307431;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+taaTx3suIj2pkftnzpaBmzh6JRTbnalPE24dKKvpFU=;
        b=zfCzOeb9eTH/39z66JdiUMvns75TYMpRWeQLUD0m/OcIasiKVOvNnjYQg8jA5GZOsh
         HKboqYdEtC9IVrmddh51CH5CEAwb9DJvdFzaLL1gKJt0afs88wi33+C1TQk2Kz7lhU2N
         0NTjVmaCjEGpiEgRqTt9VhChwNgq8U1uPamgjPYCOhxC51THNCWga+5JgSrk99QwSKLf
         ayicrlwWNYoyZhPIRUvT3xRCovafLbkaWeA5DXAaJpnn/777tdlNRAAzm4eKYL6LMnmC
         AI2KNQV7LYbQj+2NM4/jiglhdu5gIyR+cvYvP/rGnd1iZkmJP7aoUnoymHV2uwS4fYCR
         7s4g==
X-Forwarded-Encrypted: i=1; AL+hErG4xWJO5/8PLDu7NgRemDDs8PQQb6V4aHovSOLeHe76SqGHl1o5zdMkEwFSjbhWlO/0/Yn7EIoOCf3UjKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6DyvqZLI5/EmWNFEi82422o8m1M5hce7fk9MnGkzC/GhcGt01
	1c7zoaYvP9fR4y011PxSsbNcDNIlxuTw4s68t6wbOfdw8f1Qsg5eg2H1
X-Gm-Gg: AZFdTZd0CuJdfw2fAfOaviXcT+3tGOGEIf/Ua2vCtHVvlbGMYH2y8qR4Sso5Y09jHYx
	cvSlVY+tI4kWK/wxqLuH4DhSg4YoOOf/UIVOzmF6fB9k4fiAkF65Pzrp39aoTQ9O9/MHC0yzj2h
	f2l3PoUWDSTX8h/L/UVEr0M18to+FcWZXr1FabD85B9MC94fV+0hoVZiKLU+AcOBS68ZWd7cZLw
	uF5PwuJhvF9aWVOPFuzrOCRS5ta/ibI23U9WCYSZwbC1CN8j09tNm19sxXutFZ0lKHTxSjzWuYs
	WH2lzYhGGpjqNqdD1GYnrs9jQ6x02m/L8O0mv6YwBizkgjclfSZzFMfj2s+8FTFOfeouCjPFVQr
	umboz/RRmLwrxkXsN7LkDrpAQPu3QRCGNyMfbyXTahxbHHwVtGO6cOAivDpu1UzW2LzOLMXdaQY
	RoZllB5yiV0oAFu9FHX/wZ+DatQhQalgC8OfV25zyBVbnndMXNwVoPXmhFbISxhTRZGBBJHLGnv
	Tg5/JVJbmeamwDpo/o4u9V8GImNhP6Y41f0ksdOkOS1nPedbsEjTSnEUl6QkZ1yHNp0zNbmsXNP
	orjgMigSCk9wjiaLJe0UQIMQoWcMdGIIMGVU6Jpdd6JhO051ZRVR
X-Received: by 2002:a17:90a:c2c4:b0:3b5:29e:11aa with SMTP id 98e67ed59e1d1-3b9b4242e93mr1360240a91.43.1797702631509;
        Sat, 19 Dec 2026 09:50:31 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm5710748a91.1.2026.12.19.09.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:50:31 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH net] ethtool: rss: don't pass an indirection table when its size is 0
Date: Sun, 20 Dec 2026 01:50:26 +0800
Message-ID: <179770262673.4150581.7324228060533641863@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Since commit 78ccf1a70c63 ("ethtool: rss: fix hkey leak when indir_size
is 0"), rss_get_data_alloc() stores the base of its allocation in
data->indir_table even when the device reports an indirection table size
of 0, and rss_prepare_get() passes that pointer to the driver as
rxfh.indir. The ioctl path only sets rxfh.indir when there is a table to
fill, and drivers rely on that: they only check rxfh->indir before
writing their full table. These drivers can report a size of 0:

  - tg3_get_rxfh_indir_size() returns 0 without SUPPORT_MSIX and there is
    no key, so the allocation is kzalloc(0). tg3_get_rxfh() writes
    TG3_RSS_INDIR_TBL_SIZE entries at ZERO_SIZE_PTR.
  - efx_ethtool_get_rxfh_indir_size() returns 0 with one RX channel, so
    the allocation holds the 40-byte key only. efx_ethtool_get_rxfh()
    copies the whole rx_indir_table, 512 bytes, into it. sfc's siena
    driver has its own copies of these two functions that behave the
    same way. falcon reports no key, so it fails like tg3.

ETHTOOL_MSG_RSS_GET requires no privileges.

Only pass the table to the driver when its size is non-zero. The base of
the allocation remains in data->indir_table, so the leak fixed by the
commit above stays fixed.

Found by a static analysis tool; the patch was written with an AI
coding assistant. Without tg3 or sfc hardware, the bug was confirmed
with a test module (not part of this patch) that registers a netdev
whose get_rxfh behaves like tg3 or like sfc: on an unpatched v7.3.9
KASAN kernel, ETHTOOL_MSG_RSS_GET sent by an unprivileged user ends in
a general protection fault (tg3-like) or a slab-out-of-bounds write
(sfc-like). With this patch both requests succeed and the key is still
reported. Kernel selftests were not run.

Fixes: 78ccf1a70c63 ("ethtool: rss: fix hkey leak when indir_size is 0")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>
---
Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. I do not have either NIC, so
tg3 and sfc were not tested directly. Instead, I used a test netdev
whose get_rxfh mimics the two callbacks above (the size callback returns
0, mode A has no key and runs a 128-entry loop like tg3, and mode B has
a 40-byte key and does a 512-byte memcpy like sfc) on v7.3.9 x86_64 with
KASAN, built with clang 21. The request was sent by uid 1000.
net/ethtool/rss.c in v7.3.9 is identical to current mainline.

	                            stock                patched
	mode A, ETHTOOL_GRSSH       indir NULL, ok       -
	mode A, RSS_GET             indir 0x10, GPF      indir NULL, ok
	mode B, ETHTOOL_GRSSH       indir NULL, ok       indir NULL, ok
	mode B, RSS_GET             KASAN, below         indir NULL, ok

	BUG: KASAN: slab-out-of-bounds in rss0_get_rxfh+0x121/0x4f0 [rss0]
	Write of size 512 at addr ff110000095f6780 by task poc/74
	 __asan_memcpy+0x40/0x70
	 rss0_get_rxfh+0x121/0x4f0 [rss0]
	 rss_prepare+0xb67/0x1350
	 ethnl_default_doit+0x6d1/0xf70
	 genl_family_rcv_msg_doit+0x1c9/0x2d0
	allocated 40-byte region [ff110000095f6780, ff110000095f67a8)

With the patch, mode B still returns its key (the reply is 96 bytes on
both kernels). I did not run kmemleak on the patched kernel since the
free path is untouched.

On Maxime's "net: rss: Require indir table size or hash key size to
support RSS" (v3), Jakub asked whether a device reporting both sizes
as 0 exists: tg3 without MSI-X and sfc/falcon do. That series would
hide those two but not sfc/siena, which have a key; this fix keeps
reporting hfunc for all of them.

I can send the test module and program if they are useful.
---
 net/ethtool/rss.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ethtool/rss.c b/net/ethtool/rss.c
index d4a1a47..bbd48e0 100644
--- a/net/ethtool/rss.c
+++ b/net/ethtool/rss.c
@@ -165,7 +165,8 @@ rss_prepare_get(const struct rss_req_info *request, struct net_device *dev,
 		goto out_unlock;
 
 	rxfh.indir_size = data->indir_size;
-	rxfh.indir = data->indir_table;
+	if (data->indir_size)
+		rxfh.indir = data->indir_table;
 	rxfh.key_size = data->hkey_size;
 	rxfh.key = data->hkey;
 
