Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317986;
	b=v4BCl1AqqGjwEcHKbgDAIIZyQKoeo1oSpCMHW3I4WfwDqS/l3DM2Evl19IRCqmWWKXvD
	 E0+pzdoOqZBk4qIzM3mZvWyx180A/QTVP1zEKq3EFqOXNIYdGWv9PVIOoSxu38bFwd5UR
	 gVr1CyGUQCTdbwKuHQW/TxDnbGUo66AfiEK9NyFkYAu+P4nfyXAadGM9PfKsUA6GnFfyh
	 gnIyEFfCnBv9q2N0gAKtTdDM8cuQvPxr+RqPMBXS3vs5WuiT+lk+L2H3puuzVMTty8m3m
	 lQzXr/7px+QOlMD6UeoCEBCxYsI2JRQNLwzKWEjGGF/El1f5JsxrbqkMxJ2AUFjSiZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yQDvC3HdUzopw8UW7gTtQ11S3fFcp/ZO0PR9ixx4hkI=;
	b=F0r75AwzgyyHGmuHTT5i9Gu3Ar+5maSqoBDyoafu978VEdvfHdP/6QZH3+5wXYp1rdWe
	 3oaIWvkrUBh0w4U4Wo8cSyYWwPrFlH9dKPAJIw3dUtBriZbaVpZV6O09DgzCe2SUkNjEo
	 Dl78F5ez/puv3b4xpGNv3q0OVCq9hdOJAQdQwXt/rPALazYgUmBjyD6WS/yZq9RlTuHFJ
	 Xd/KxHvF0m68XAMx2XPHQfc+Tn2hqnd++sNCSlVxotBJG05K14MEo+kkt7z59d2phswWJ
	 e8Vi6qKoxUqKg7Zq8Sbvc6dwfrdXenm/KekqPxrGq+Y5koIKt7YrK8Htbq0KdtOtowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySHZFxXn;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1BE606A336
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1BE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySHZFxXn
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b9638d228cso2158667b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798317985; x=1798922785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQDvC3HdUzopw8UW7gTtQ11S3fFcp/ZO0PR9ixx4hkI=;
        b=ySHZFxXnMJXWltp6vDPvI+5YYXubWOH5HK8MoRa8oYr3GG+o/GUR0EUzVFUfUqcoWH
         GbeYoql0DLGU4f4+K4dOW1Jlritl4SZVfqph5/9sVapvadW4oW/Yc5eFuOgqOr9Y51EL
         NkdUVa7at5PydUgAYKusLs1VCx4muMLa+m4a0ax8CCXMaR8kxIolcy6r5EIR6jNDJZjn
         pGGgIKQ9TJ43z8l3zI+OG402LPs35kFpEF/0sD/juzfaeVcQdJoT+E46Gh9j1DqcfuXg
         jT1gH/Q6Wv8acgPiS6mO9TbmN3DWUrQZGxHO0hnSQl/u+Bg170AR2Vy7U+Q9e3OZh7IE
         xOng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317985; x=1798922785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQDvC3HdUzopw8UW7gTtQ11S3fFcp/ZO0PR9ixx4hkI=;
        b=FLSziGEtEeU/A75YUCLIQb1/HJKQYFR2O9ePf4tITwlsxDW6NDXFixIC1B7iVvGaMA
         bvdciSCUjwW6SyVpHAgQmc8wl3tSv4sKv8wywZ6tcLwhkIP45ACO6L66qE2vNdyXc2hE
         qRwhEHg0X7LEoJtRh4KUFgZYj8Py7rTY7DJWOnfRdfbgla2XizkFOpZaGjqzd9Ohy0P7
         wIY9DB4fkh4AadzuXD5NPv++cIN5MkLrLjRHGTZaGVJRfzj7tZS5AMVKN7jpuuxwEu2J
         nZ0Wd3tprTS7ZpuCFV/1IdpZVig6Q937qtW3w6Zei6BDFDz146NNYP9kabFpe/+IwHav
         ARFA==
X-Forwarded-Encrypted: i=1; AL+hErF1jVyNmnihlyv12B3DVHo7CUbjji4h4KR9+C3XncmD5IjG6jTdrlzRlQsvf69i1g9RK2ZjmYsfpvDXm3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf+Io1cIQm+MV8/9sF/hDe+0J7VrZNQK2QirIalyHUaaCPjyLM
	49jtBCxXtW+kVCl6K7REht5SRHpS48whuqfvzrAulYtUmuK3kT2LRSh4
X-Gm-Gg: AZFdTZej0BpOE6pJNGjK8HS29+0bgyZ7JsWF+HsoubUzgvxu3/vncHMc9nsSHxCafFs
	iOsrJcZFrvYdV0uFz0V+USLHtR4LPsXved+e+Pr4MA94W9WHBPxoHGkJCXVu5EQ40/P2pnwp8IF
	f8UreWMmkER+DEO5mhbd2YW1XjUNEN+Puqq8JAuQv/vEb6q3RQgMH4sPj+y1zn5iHtUxyE0nSqq
	T4yzL4VTKvUkQpCVEE7oHWQUP2HG+rjfdeehTgXt+rNAmR1UoRP0CDIfMphLU5Oq2jFmBtB/Bbj
	4JxPOjvJzHrtS6rcTF8n9uO+Q6BEzC3cqtmh8nFHCLB9RmYPdEya/LCoFx2NlpW9geFbpWN/I8N
	Nsis0WJKeMKN86EO5vfGNOigajfLijjMz3SuWyuPxz5ZJbuSs0mrOXlf1h8Kl5FAjCPfwkOkSwg
	c7iNhOdt5j7Sa1obPWZ48E0xx+1hIKAixW6EV/hthe3eSYqGRgmvPzUWO8N6oMp0uJLc4GFqGea
	+8SI5QH9ANY6Zsa/fYrbgJecbgCTZZN7pU/vXTOY6yIXQlmcf1M81imVpX5u32Un5awKs2QIkTR
	omMr2VabLlwX9N+0jjg0FMayR7O5D7upsBr42z/Hq1sq
X-Received: by 2002:a05:690c:3012:b0:8b5:3360:f29f with SMTP id 00721157ae682-8b911a3d3efmr63812207b3.14.1798317985488;
        Sat, 26 Dec 2026 12:46:25 -0800 (PST)
Received: from beelink ([187.13.208.246])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm10046712d50.10.2026.12.26.12.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:46:25 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] aoe: limit data frames to MAX_SKB_FRAGS sectors
Date: Sat, 26 Dec 2026 17:46:09 -0300
Message-ID: <20261226204609.1336984-3-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204609.1336984-1-qwe.aldo@gmail.com>
References: <20261226204609.1336984-1-qwe.aldo@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

skb_fillup() adds one page fragment for every segment of the bio range
that a write frame covers, without checking the number of fragments.

The frame size comes from the sector count in the config query response
and from the interface MTU. With an MTU of 9252 bytes or more a frame
can carry 18 or more sectors. A direct write made of 512-byte iovecs,
each in its own page, then needs more than MAX_SKB_FRAGS fragments and
skb_fill_page_desc() writes past the end of skb_shared_info:

  BUG: KASAN: slab-out-of-bounds in ata_rw_frameinit+0x108e/0x1620
  Write of size 8 at addr ffff888007fbcc80 by task kworker/0:0H/11

The queue has the default DMA alignment of 511, so every segment is at
least 512 bytes long. Cap the number of sectors per frame at
MAX_SKB_FRAGS. Frame sizes for MTUs up to 9000 do not change with the
default MAX_SKB_FRAGS of 17; with a larger MTU a frame now carries at
most MAX_SKB_FRAGS sectors.

Fixes: 3d5b06051cd5 ("aoe: for performance support larger packet payloads")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
Testing (QEMU, base a79543c10b20, KASAN; veth pair with MTU 65535 and a
user space AoE target that advertises 255 sectors):
 - unmodified kernel: one O_DIRECT pwritev() of 18 iovecs of 512 bytes,
   each in its own page, gives the KASAN report above.
 - with this patch: the device uses 8704 byte data frames, and writes
   of 16, 17, 18, 32, 64 and 127 such iovecs and a read of 127 complete
   without a report.
Not tested: real hardware or a real AoE target.

 drivers/block/aoe/aoecmd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/block/aoe/aoecmd.c b/drivers/block/aoe/aoecmd.c
index c7f7621..401160f 100644
--- a/drivers/block/aoe/aoecmd.c
+++ b/drivers/block/aoe/aoecmd.c
@@ -1599,6 +1599,9 @@ aoecmd_cfg_rsp(struct sk_buff *skb)
 	n /= 512;
 	if (n > ch->scnt)
 		n = ch->scnt;
+	/* skb_fillup() may need one frag per 512-byte segment of the bio */
+	if (n > MAX_SKB_FRAGS)
+		n = MAX_SKB_FRAGS;
 	n = n ? n * 512 : DEFAULTBCNT;
 	setifbcnt(t, skb->dev, n);
 
-- 
2.53.0

