Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043364;
	b=Vx46Hhw7C9ra8MU9MonWJ9aGKeEZKRruUl/Y/xTM/BLaax0k1rPnA4h2Jh5qigM1Ui4m
	 e7JfIU+EsNoVyN4cZn4LazOQZGPZMEQW5By7K50UYZaHgtZuXYpMQr8m+XLLEGopD7o0E
	 +gQckImyvY6bQCn5akP7v0bITaaBt3dAUVQ+OgpjeV3fGK+kdau4tnBs3FkwPhZixAUWh
	 UNXn/OsQmAURnnj2XKtAEkKv2+k7WSw/mXVztfBrAe3d/0RRpFXSFonWJ4d1Svo7QvP8p
	 Gh/lpcAugp5e2dgfvZnKgkIhoF1NIAdags7dF16oXO6uZAMRQL2tfP+SdEPRGb3vjpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DYq9qumneEywjU8kHhSWAWgP+3LMOowyg5muHN3epL0=;
	b=ovaZ66aN0OLvAw5zeXIwnOdcNXyT9AHMlSmIa1us8RzD7FM6v6LD2/VVH5qS6w3ycIrK
	 olotVD554/e0THlHZBFuDbNKK6bP8TamCs2/efKkUJLV5mIu4rkjLzL/I0v6A9uGQujF3
	 GSsRK00SfDyynjwvywTQhnqhkd/6uh+kL72GO2yRAeMV9zTClo4va+0K5Zm4PL4QUDnV5
	 Lx2vDXH5WxtkJbpwsQlT5P3B6oFpyPGXwYiJIgWbCSbIWo8yHbPalFJgE6gMyhxcDdDxT
	 S+8oFB1ZTwpCpb0qOeFW3N2T7Anuky63PfSmTw+ZuLsH6lpitOEfnxSZ8Va7a1TGIEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4fbfsdH;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343D9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4fbfsdH
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f71d900664so17436215ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043363; x=1798648163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DYq9qumneEywjU8kHhSWAWgP+3LMOowyg5muHN3epL0=;
        b=Z4fbfsdHA4qVdhOUwOeJNLPb1kecuCBoCcw00gjZSd50CWGBHxIRUxg14R0z6uF8EQ
         VU3gId8p+BvKqPRqeP4s0Xq8vcEiKx7RT4cNo8daXFMTvVWoUBuqr38F/jSC4bIq72+0
         j1Caf0gyLcldPxa6Pmwd2GrPZAdrLvggE8oX6IXUy+yyIw+gXBNmZ7526fk0RLT1J4da
         iIas+42/rbw1D9zfAs1Ecs0LmqR2rzLocZiWoYNO4YSrtukgYqKkJKjH+0xgYlQ2vp/s
         49eHeTrBIvLACctnZxZFOoOp36PmKxXj40aP+dzSH9cG6F6K835TddwKyuCcK+R96XHc
         KGQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043363; x=1798648163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DYq9qumneEywjU8kHhSWAWgP+3LMOowyg5muHN3epL0=;
        b=IkLfRLVV7EjCsXbRhebtjT7iGP9SH853T9FPp+r6t/pN4S7gU5aUpkXWSBDhgOf4mQ
         +n4xhO7czD88Y/XklY5xzNgqc4pjkjeJ7SZXM2xus+9hO7Ik5h9X/G0yk6kgoIWOjAtZ
         MYbztVYyERw3ZTIOBoT5Q5HtXsxwWMbmIKPB7mfjYLzGIq1nwhgiZ0lB95tVc6K40dx/
         XVgHKK/4UHLa/KuRP0tycbIdbV54KvK2y5T7Ucoiq3YzJHjJnTLIGPOG1uqwLRwSkPK5
         yXq5fBIPiAE1SRP1yHWdaYy7HCSs+v7o8pnYHIJ1QGOwxm53nl7Rb3CaMyYNRGza4vEr
         LHag==
X-Forwarded-Encrypted: i=1; AL+hErEY4cecuhwMs+eYwpWcov186j9SW8iEKsD8J8Oiy5Ozqd0iMKGMX8hdwPHH/usz2tAr3D8s9jatTpeFRc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLAcuG4ukxMS1zvWMBLMCBHBCx9lhONt1rkilazwcsVaO1BQz/
	NBkKWfSvvvQsy4a2NVhwLRuzakzTiX8hBEY3VNDvHLHTlqeCKrpkBz/s
X-Gm-Gg: AZFdTZfdGrSGspoMMO37kyQg6GkrHO6AZxahBJGK6ucgLmGBfm2KhWqbrxOTVdElTSo
	waTlQalN6czC9RBF+lGBr0YpPPDEWH3TNz7k/rf4K6ckX9uz69xo1FoFr1f8sppCjbA8AVsXhax
	SmjBJzN7V7hDOSAl+H4ZsENP5H4SskeFCzKTszqJu3Hpi4ETXEJk3ea9GgdU5jRvYVpHkv7V4Wn
	sbEagKrKJenlx8f1Vf+hDQOiETJRVF3nfiE5+u+W2cpzgGMRh/Nd+4cVpnGESSTglYQoWXvJyHv
	7/2R+ZIjS8L5Fb58sY6iOFPJ2JnthEKIGkhJEb/XkxhZSa5C/x8bqk7H9BmfNq/2YJXTYXXpHuW
	H4fsSIN0+1RM+A29Wj9mGSrsG9WMobqi9mxoV7t+7CPVfShR1zyq5h45OM7lBTJvaBrn135hJWz
	IACtwPngM6UWHtzLu2tZO7Vz2UCEo51Wg8pI6JSBNmphwdCT7+tE+glP6RoYsAKoUeM1x8EzkIm
	bvTUtpdz6Bzi30YpLrIaEw+EQ0OjWU9F1ruYsXSfhbpTFBdLGGgqX6TSuZiXedWeI0mDyVeon+2
	vEVKJtdiKB/B5uOLJM3ujwIvK207Xe3Oupzeral5BsAl0O+Jyci4MNt8Oha+gUI0lmOd1O08GRr
	4rUElLzVbFsSybmvaP4nz8XAMfYvtjzbddqRQowQDygTj4eZbboUw5rRpCA==
X-Received: by 2002:a17:903:9cc:b0:2f0:56b8:e75f with SMTP id d9443c01a7336-2f7723206c3mr63503185ad.29.1798043363475;
        Wed, 23 Dec 2026 08:29:23 -0800 (PST)
Received: from localhost.localdomain ([103.133.159.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm66686965ad.56.2026.12.23.08.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:29:23 -0800 (PST)
From: Varun Singh <varun.singh10011@gmail.com>
To: jic23@kernel.org
Cc: akhilesh.patil@linux.dev,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Varun Singh <varun.singh10011@gmail.com>
Subject: [PATCH] iio: pressure: adp810: Fix sign of pressure and temperature readings
Date: Wed, 23 Dec 2026 21:59:08 +0530
Message-Id: <20261223162908.5716-1-varun.singh10011@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The ADP810 is a differential pressure sensor that returns pressure and
temperature readings as signed 16-bit 2's complement values. But,
the driver reads them as unsigned values, causing negative readings to
appear as large positive numbers. For example, -10 Pa (raw -600) is
reported as 64936.

Sign-extend both readings to handle negative values correctly.

Tested using an emulated ADP810 on User-Mode Linux, not on real
hardware.

Fixes: bb578dd7a01e ("iio: pressure: adp810: Add driver for adp810 sensor")
Signed-off-by: Varun Singh <varun.singh10011@gmail.com>
---
 drivers/iio/pressure/adp810.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/pressure/adp810.c b/drivers/iio/pressure/adp810.c
index 82aa433548d2..46eb215b74c2 100644
--- a/drivers/iio/pressure/adp810.c
+++ b/drivers/iio/pressure/adp810.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/array_size.h>
+#include <linux/bitops.h>
 #include <linux/cleanup.h>
 #include <linux/crc8.h>
 #include <linux/delay.h>
@@ -125,10 +126,10 @@ static int adp810_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_RAW:
 		switch (chan->type) {
 		case IIO_PRESSURE:
-			*val = get_unaligned_be16(&buf.dp);
+			*val = sign_extend32(get_unaligned_be16(&buf.dp), 15);
 			return IIO_VAL_INT;
 		case IIO_TEMP:
-			*val = get_unaligned_be16(&buf.tmp);
+			*val = sign_extend32(get_unaligned_be16(&buf.tmp), 15);
 			return IIO_VAL_INT;
 		default:
 			return -EINVAL;
-- 
2.34.1

