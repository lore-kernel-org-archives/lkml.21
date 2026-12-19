Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693374;
	b=L0KFwSmdU/lGhFnJuY4ENm9WKvq3mxCjjAHUbHULyOzM2ZqnD+tqXKiuytEmoM7kuxnq
	 C/tBt9q2s1r0tFY5g4bHKO0E6EwKwgivYIwpDsblx9Irm7HlnuAwtsPPOhO4NTLQcG550
	 bSNdNaTUmht7hrWroolus8zY5MwzkXiiBu4jyuxdHAMppkVB8byQ21QrCSm37rA2ZkvGo
	 NfoORcC37suQsd25MCl08PpRgUzaoEnUcdGyKWuDWqzd1L6EdMwPOX3MnqYbXA4wccAYP
	 LIfF4dstOt1IemWvmL2PdVJp6ohxytz0dSFN8oLKDPr8B8rdYugfzvedUthC5E0affA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wN5eIp2tqwJQ3oxe6yRugS8Wi/9x6sBF5UPqaaIx0ys=;
	b=NgKptAlCJ7ziDsFZnVhN4qtmf939bW4UPEvPuW0pFlZzWHVMz13hBtsrLcNmZcEMqQZo
	 pKZE83H+vtc7V2/VpYkdrdshZKsw0X8aBpMau6ShG8LVGBhh9ujLzrNdTAY5lmTuK+lvy
	 yVQRSRTfjlo4unAwry1cZZTATxSXoywIviaLJ6dfdzw6nFO0425bNyAs0QPEXFKVSPfap
	 9KylrUEreRO0z4s1+/xPPoICTHbkClF7X1VwiYFDirdoHkD9pieZp1c2oJthtCn1ndQ41
	 YtVqeGhXIIFjmnrVn6QrYfYZAD7hZh36qlKAVMyD8B/GgyZ3k6+ctrRrQmkEevR4AOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMBP+BqJ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6530606A6BB
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6530606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMBP+BqJ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd84544573so21835195e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693372; x=1798298172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wN5eIp2tqwJQ3oxe6yRugS8Wi/9x6sBF5UPqaaIx0ys=;
        b=DMBP+BqJ2T7IDHoXZimzKxgW4KwudlOL4P3mqqctuvxO/q+kpyw8puSfpM1+ZyiPBS
         DH+mH6KGc7NElhyOIHHCxI3D7zenLS/3wwQCJGwMGT2Si95cQdvsHgeYEE2SrFn+aq1+
         kAV8iV8V2u1yJbI2RZepcwjyDN/wpPdr5UO07/ciGr2XXKJX5G9O74Ot0Gzoe7qyQGO7
         um2P1fMPp/XMZQIoWKNWEnYsVrXKXE4Fvcqxeo5nKnwvreIz8KJ56XqXQo9TEM3dnLLS
         l+vfen6LCsPOPw9HIJHLAGSeL9Qqq/Y64FSM+0BYN7K22CEnEjcr9K0pMKBO0QlX4XHx
         +8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693372; x=1798298172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wN5eIp2tqwJQ3oxe6yRugS8Wi/9x6sBF5UPqaaIx0ys=;
        b=yjPWTKyrvO1KSjv1SoYakyZQpPiGeALnKSvHqm6WPUk7Q/hOMNxaU8BOyVFDOkdgNA
         aL5gWF1t5kQLjHQvcMJhpB9LbUmCPYmhuBCQSZakz0jTLdQbSJOLsHncmSmJtYSzpa/u
         ue/XTzu4WP/dz67eQW5Jcgcrv+4vJC57XeGa5T3QbiFNo4lMj/CRKLhS7VdZ99x9/cr/
         lpSDDcvyakn+pjfxSUSYL+yxRDm+H31CKLLYv4ZOkwsY7ZrC1r4Nz1aha/DjFpqxJx1f
         4cKguiSknXYeoX27T09cbI3DUALgmYqcsQzZ5y0t/bE5qARfJI44AeLlLyu0fgdwGrYD
         3Gyg==
X-Forwarded-Encrypted: i=1; AL+hErEuCsg9LTaHmKvyifdnz7wgK+7VKILAJWLedzsJqdkQt8ErbFpyAGM5zIb9XA+3RZRejDuX7yXhkYIpkTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe8kCXoTfWOIPlAF1hfdlry/cOPh04LI9CxnE+iF3jrfGeQOA3
	ibxzmnYidVo3hLmxj/Z1Hyn7irtjn2v0GiCQLnOuVjO8c8hx5+y8fpQd
X-Gm-Gg: AZFdTZfjoDmKTZNj+mjtUEW7k9DJ4qy3LLhhBORAstho1BdM38MdYpo4Z5tiVe9eD9B
	wAHhvxrbkeYsJ7Dc+fke/5pXrmInzsLK+Os2+Z6gyyVL9g/Q5EAVWzhu2wRckmyaDWh3CoJ8+Um
	gwDOZGP7FlIMpZ3Dz3j65h91LIt7AqukuD3wdWh5LTkv4gXBZlDatnEoC0IF0/fBmAHubILMp+4
	o/PJgaz80r/aKqh9CsQyhfHqBnlyX5543RC+JE+i9sVWWXL5QIug/BM1+FavILSlSaTYkmIBOxh
	Tz/u5Dh3nWPM954XZC/I0vLvJYZS3idir9+nQQrjKQ1y1B3dDLrfHM65L9N4T/YS02DcTEywLe3
	DkRGEF0/VM0Iwjc79R4cWv2ZRhkxptA+yrvAGIk0KAQLNU4UuZAlsUmmrXf/xqIp/BtHSR2aVpo
	TM3MnYnwNFKYqinIsTCfgCaeyVpL9s6yS2SvhcfSmU+3fXl07fff8G5u2K6+E5RkueQzwQEtPhF
	TUDHRa3vSwQIR9rqG4CMbZSHQj8XF/rqp4JhGW2h5xv93ygfUiP8AxLZdkpbi5qKuhh84MBmXq5
	g+1m1XBsXi/K9HONhEgrFUeX7mLpnKIYoY2a2Q2LciIAGOd1Y/m9Cp9VQWd8HqX9TE5EAoU1gVN
	B6fz6h90ALu7/Jwv9CZi9fo84FIqc3wiyrElQJj5AmwMSIoVTOALKue+NTdBvotNYZC77Quw=
X-Received: by 2002:a05:600c:1d27:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdb2576469mr27968455e9.31.1797693372326;
        Sat, 19 Dec 2026 07:16:12 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:11 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:59 +0100
Subject: [PATCH v4 5/5] media: i2c: ov5693: Use autosuspend when stopping
 the stream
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-ov5693-fixes-v4-5-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=1702;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=/Q/DCsu0aK/SaLfBrBfFzTW8eH3+1yJ3G1gf+3gL0Yo=;
 b=8hJWWHiQ+LxkLDdgwcW0IRH5PcbpQPRW2qq3JeOrrY3R4WquPwGhIvr4Q9MLqFmu1+6pAeCLf
 KctrAH72nfRAVsL/PwLxyefurAcLroLMPi5x+qjDC2VUjMl5t0cBJwe
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

The driver enables runtime PM autosuspend with a 1 second delay at
probe, but drops the usage count at stream stop with pm_runtime_put(),
which doesn't update the device's last busy time. The autosuspend
delay is then counted from the runtime resume at stream start rather
than from stream stop, so after any stream longer than the delay the
sensor is powered off right away.

Use pm_runtime_put_autosuspend(), which marks the device busy, so that
the delay counts from stream stop as intended, and a following stream
started within it doesn't power the sensor up from scratch again. Now
that the mode is programmed at every stream start, keeping the sensor
powered between streams no longer leaves it in a stale mode.

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Reported-by: D. Manresa <dmanresa@gmail.com>
Closes: https://github.com/linux-surface/kernel/pull/181#issuecomment-6436016335
Reviewed-by: Daniel Scally <dan.scally@ideasonboard.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Tested-by: Chris Simpson <chris@nilk.net>
Tested-by: Tony Garcia <tony@loafecho.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index 0124bb20e..27ba1db1e 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -1043,7 +1043,7 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
 		goto err_power_down;
 
 	if (!enable)
-		pm_runtime_put(ov5693->dev);
+		pm_runtime_put_autosuspend(ov5693->dev);
 
 	return 0;
 err_unlock:

-- 
2.56.1

