Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932516;
	b=SKiAlL1D1OZtOU1Y0+5kDMxZE8MLi+OkYw/JquuVrTl0P4OrO49YPG3DjIOepxOA1hoX
	 QeMbaBv2jamzek7Ks9i0V2jXRVyNHLLROk7bMo05DcIs0rVIAvBbvFqXj9J7QxArGzkkt
	 Mqyl82jULuTpb+5q8G/W3mP2F8G5b1x3GztXTSQKEOTk1xnb6rf7ry1l//spD8X3FHaW7
	 yH5bphLqHvxgt01KVQ0NIEHF3lTh4db+S2HFsqy/5+cFptTwcP8ygXupOW4Noh+NwsFyw
	 eehAac2tCPBvJOCjUCA+iDDsSjQK1BEfK8svRe8nyeQB6sVHMpx167gSjTSnaVckB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
	b=Trc5Whfv5RmXBBhe814p9Wb46+gFnflfvAnSyJj7tTMtNg8ylyx8JnQ3et8fodSXDPoC
	 tM2+HiUUhUvRCo9h+mIQZwW2rcR6+QedlVSfAnuyeEyKKBrngvQ2eRvbXXtK1O2fjruMA
	 vaqFcV06mzyQfLxV71dbAq9TantHOUqBpKM+SyKgOAt0rc0wrx5Y1cC7zciezaYQWLHtZ
	 vbtQrYjyFHy/UHk//gwKRg0bQT/9hZdkmWFnGOWhAX5olmQsyMvToN77POoeyGGxo39YE
	 VQs+xThtK+5GbCK7V+xh3Uft5Fu1OaWbKkIFoo+75S6geZ33/GdCDqdPSdzafKKcfOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3z+7F5;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2AE606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2AE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3z+7F5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso5319675e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932515; x=1798537315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
        b=Df3z+7F5j/6V4IIOGSnkpglRcPDoL8ZRcAs8YLOuFoqZ/WGIaQH3DSNrQa/RDHZue+
         AlHaDOEYcuzfgaUyQUNFZpB++3wpsm4e7z7y6Z4qe212uZrXjAs7EWu9iXqR/tcRxO8X
         ZqAv1tuMNQVvogyNcSf7SZrcyrhHw7M/b5M3Iir6poZPTwt250dAzsBlqQ775n5LRPRP
         kREJvkCjn7OKytHRz/BInlN6YM47Mk4B88iPaNUR76IdbOhI59zrn8oSu5HNtDV6KTst
         5NAFDhHRFvTq96FIGVuQsz9zRmIG44t+owUsq5MISiekctQVDtsKzl0zewrSZwCFE29J
         sD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932515; x=1798537315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
        b=2hThtLId9Yj5K2qOKaFrDwZc1MdC/sfHGWWrFW21N98YoX5vFkfFg6z+Q5WZ9SDGS8
         z557ywm31+TMygUwsrZCcHwoOzzUinkOJRXB6jcteT7QLsY4VGVo+4kL0iGgsLvrtepR
         aL7iIto9auwyeM2LrlqBxLILTiCDn4XBa10SKafOLfu2OFR63FqF/s0LOBS8086SuuKt
         BA2InRGEddjs2NkoJRKqregmv/vnXy1jnuLs/C8wenEVve7nx6YGTJJoC385HAyQAyVy
         5VnSH0qMAkdCtDsMAkl91KQZCtGspXRQPvg4bBhR8gdszzF8MCcUfunAyjQG6BS6GcW0
         w1Zw==
X-Forwarded-Encrypted: i=1; AL+hErGOZmnzpLvt3G/W7ceII5mChDfcxfzsBjylN3awSpOJ56gRt7g0JVU64qNITD5NBuLgverlutjbx0RheK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoNWD6Ynm1PEzpW/7H2LVRGYMRMPfo/Dbt3Ktyk139cnuMVVtU
	gA5gNh/XPiorIqI6nB+/dHUnEgF2PM8u45IgqJ/qhWNw9UaNQ1EBLL1X
X-Gm-Gg: AZFdTZeXSYwoPgdObOqLI1mypwSA0oSoU0CKoe79pLrhVgAndMS4kNee471k0bfaoWr
	Z8AfYTQefUNO7e8y9l5TWelF4Ima9IC0ij9qwLKun4FX30C2VJZSyer0X3mUYsc+LIQ9Hx/8zJC
	pqgaX8K1/UpOA6PBNwbI2QW9vygluTpbGCr6URX1KBjsp3Z6oq85y0oAay540iioO94XN0evAH9
	EQoWQNnUlYDx9NOKu8mNdajkt51OvNXwJKfAZWqjYfjiC69TeteHulR+YNvSqbtHs11vhsQQDOV
	g0TRFGnaMty+x6cdU/2+pzrx81+KyCTrbSyP/pL7u2pUdGu6A94OMamYhgb20aD0RGSamcGnHc2
	BCneb1mUVD4qE62R82m9KABK2Ne+699Xt7mxQ4PwBfpTSG38VM8gAvNMJ49+l5Rjevhwo4e/jIY
	sap6tc7qIAu+LavxPrAKqM0ofZNPkvQWAW28SalJcK1PTSnyZ9lXzHOfnAsqgwX+SVqv7al6Z6J
	Dr9iRzrBcY/iDk2jxFtkMtE46yrFh9V4BzQwlMinLpuM/2jfBbvIXW2GLTJH6wZlMvzT/miP7CE
	UJWad6sBGVXtmRu8z2xdJZe2sS2p6nh8d+4qgvOsPg==
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr21311525e9.12.1797932514779;
        Tue, 22 Dec 2026 01:41:54 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:41:54 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Tue, 22 Dec 2026 10:41:21 +0100
Message-ID: <20261222094123.30757-2-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222094123.30757-1-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a value is too large for an unsigned field, hid-core logs a warning
and sends the low bits. For signed fields hid_set_field() returns an error
instead.

Every value that the sensor drivers write goes through
sensor_hub_set_feature(), so this affects the report interval, the
sensitivity, the report latency and the custom sensors. For example,
writing a sensitivity of 70000 to a 16-bit field sets it to 4464 and
returns success. If the low bits are 0, the sensor gets a 0, which selects
the default in the case of the report interval.

Return an error for unsigned fields too. The check only looks at the size
of the field and not at its logical range, because there are sensors that
adjust values out of that range themselves.

Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
 drivers/hid/hid-sensor-hub.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 81c8e72..8ec0ba1 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -187,6 +187,17 @@ int sensor_hub_remove_callback(struct hid_sensor_hub_device *hsdev,
 }
 EXPORT_SYMBOL_GPL(sensor_hub_remove_callback);
 
+static int sensor_hub_set_field(struct hid_field *field, unsigned int offset,
+				__s32 value)
+{
+	/* hid-core rejects these for signed fields, but truncates the others */
+	if (field->logical_minimum >= 0 && field->report_size < 32 &&
+	    (u32)value >= BIT(field->report_size))
+		return -EINVAL;
+
+	return hid_set_field(field, offset, (__force __s32)cpu_to_le32(value));
+}
+
 int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 			   u32 field_index, int buffer_size, void *buffer)
 {
@@ -209,8 +220,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 	buffer_size = buffer_size / sizeof(__s32);
 	if (buffer_size) {
 		for (i = 0; i < buffer_size; ++i) {
-			ret = hid_set_field(report->field[field_index], i,
-					    (__force __s32)cpu_to_le32(*buf32));
+			ret = sensor_hub_set_field(report->field[field_index],
+						   i, *buf32);
 			if (ret)
 				goto done_proc;
 
@@ -220,8 +231,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 	if (remaining_bytes) {
 		value = 0;
 		memcpy(&value, (u8 *)buf32, remaining_bytes);
-		ret = hid_set_field(report->field[field_index], i,
-				    (__force __s32)cpu_to_le32(value));
+		ret = sensor_hub_set_field(report->field[field_index], i,
+					   value);
 		if (ret)
 			goto done_proc;
 	}
-- 
2.56.1

