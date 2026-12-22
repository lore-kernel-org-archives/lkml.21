Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932525;
	b=KCjRiVyKa0PbhUGMcPGx7Kb/WRX09uusdeHOoVN9e7wJl/sjk0XDXa5XsJw7A91GTVkL
	 t5brQ5+YcD/owEuOduBJqN5oRQNs69tImnGg2vHBL0poEOExQhHVsKjp5FXvxJgZRU67l
	 etb2hQTNWihjxnp5iqvJLNXaUMiUZvdgTQLqn+bh15b66zDamxPwUZABUAdq2anCxymF1
	 1dvUqe2IkIwHM6Z+upMGjIrfN95Wkpief91UikGOB8o4z8j+S0hqc7BMZeFh1zH8XMgLO
	 DQC9RcZLhy5yR5yEz1dz8hh2L1OccWf2/rratLgs985MyPaWwKGkRrTHAoYHYMKZzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
	b=ydhov9AXypWKgC7kMm3iFDMud7n9Xa2sHfPpnfQ71s6NmQYidVr7KQziz1RLBJfZRmGD
	 hGQNUsYbBil75JBypVUrvzCjWfmbzJHWVvhGfR04p60n+0otgf76PfZUCSf28dji4N90F
	 rKuf25UeUi6v+/UC4EsNt85zsBsCk2zBeJV0FOAgNK16mW26s+0YvngFLeq4kH0qwKAqf
	 /B0W/QzqUgV6aPz3lsb3U0USu9G5NjbFlRr8Py0h3C76KY9X//oLSu1H5iDuiy90r9Tel
	 CPH1FINvbIddNBxvlJBea8WkjdHlh3LHcuqObpIhPn1FczWYrjd8AbLJei/b5vHW96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ioE7F6/k";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DA4606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioE7F6/k
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5164615e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932523; x=1798537323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
        b=ioE7F6/k+NwMpVvGOaka51Mv2DdXMkMAtYmJhIwQuIqzB77w6RjU/frQZok0ZpXjJc
         BtoN6+WXrjLqdiLVKLZlWmQTIqIkSBujlbWtUfcLJ9sJOwlULkNkZ1UGULsdaNDAhNtC
         z3+q9nbzMftQjHeo93iyrXt9NG4Var6AjgJGGWBaU+lmD3XEKjR9PNoSMr7K3QSMiX+g
         RFeY7wewD0HXwIaeZr7a917F8MC0gRDQQn3clWY1H0eWplgjiwpu/QwlLs/NT5Nx/I+k
         8zbX7eeYMvz5UHKApMlacW6T/f1z9WOvV1n9IzKdY7cn9d1uAfrUeAWcmMCeM/H10S+n
         f5ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932523; x=1798537323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
        b=zgLwTeYzeBkX+tu8R5zY1ErNgvRujEn1MEfZL5xqfWFTaGFnUiPywT9zjhUVUu+mPx
         UdoLjQfjPcn0lgq2NsFUiwPLYAj5l7WJfjhq5++Sik4xIYXChm+RBU0ka+1Xo/nG9COx
         l1LEc7r84VJ3UhuHArzRUgONnj+wKkL7ASfvwVYP7AR8Coh8jy268e/gUomVAOnv8IzG
         90oLVnKWsAQ8BkQiM3kdLHkft3LXonSbmgJ4ARNbR2Ge32UHnxXs20gfKcV7Z3RcLwN2
         JoSxCDDvR+/HdoVmPJm1ExDW4KhZ8W2+cmxYCdGNL3cMMbkNT1LZvn4tKfPYwzDn6pw0
         TGYw==
X-Forwarded-Encrypted: i=1; AL+hErEHTREpVmF/jTwnuSL0l/A0IjL7lMjaoq3yrUQpy0F3ZOSMlGlYoB68sQLfLwn58RuctVFsBEpTkzokQe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5tM/nzrkoySxS5W+hw9cNVbKMyK9ClbDNkj3z813uBPGchWTN
	3Yb2BGRMiEYEJQwI3vI55L+qej291t1wTkQaanQFYotL7kfaVb+u4ZyW
X-Gm-Gg: AZFdTZcc2KYW8IH2aO+sdmZ1FdaHK1xjBb/yShaN2U0feUVXlC1QsS5EN4t7jX3J6UE
	mUbzQm2WayMRRWLKH/GT0duODZNqPERjgyUZwbHv2m/NSNNFoqwuXhMsn7dWFhNZqi8HavVcrQS
	hj/7JRwrV0a5yy1HyfJ4LUqiGRahh4hggRmXGyXYCgfEFMs2cLmVoHKWKr1+uHfxR75rYcdglB1
	gApYnwbyd/X8s2McOGtIozYIo5XdEA41UUoxdIYl2QeFMVfjexwxbbncaVSiLTNdj1Ar2AFVgfW
	PDSiLv+y6wbR9ui/9KvWrTGmGDhuftrK3qs5O7TrR21xKzupIBceZvk0i1Vbq2WN4yzxSZuWUa9
	rZXoaFolgt38ixfoVVUgSbg1mAqM6JzhZe2lufEfvQLckwunNnCMItH+rGhrn8u9oK+YOUCv/bJ
	8lOEuewrAD2CSQ4X1WQApG/bfU25t92fzR6aN5Gkf2PmZQubfuLUVMXtH5rKBwlZubfNxG213sI
	Ug4/Jwie1Np+KhGMYYiHErR37ZfI8v0chec1TC7ByuEDDpE6495+pEjIXZrn6bhuX3kqTUYeD27
	9/3sis1mvhX1boVJ27KxVWEY7Dy44KFJaVfxX7IcFQ==
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr28439935e9.30.1797932523103;
        Tue, 22 Dec 2026 01:42:03 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:42:02 -0800 (PST)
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
Subject: [PATCH 3/3] HID: hid-sensor-hub: Fix the values of the unit constants
Date: Tue, 22 Dec 2026 10:41:23 +0100
Message-ID: <20261222094123.30757-4-igallaecus@gmail.com>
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

The HID_USAGE_SENSOR_UNITS_* constants are compared with the Unit item of
the report descriptor, which hid-core reads as little endian. All 18
multi-byte constants where byte order matters are backwards. It looks
like the bytes were copied from table 16 of HUTRR39b in the order they
appear in the descriptor. For example, Pascal is listed as 66 f1 e1, so
the value is 0xe1f1 and not 0xf1e1.

Lux and degrees/s are also wrong, but swapping the bytes doesn't explain
those two. They are defined as 0x01 and 0x15, while HUTRR39b gives
0x010000e1 and 0xf014. The old values may come from the list of unit
usages, where lux is 0x0941 and degrees/s is 0x0955.

A sensor that declares one of these units as described in HUTRR39b
doesn't match any entry in unit_conversion[], so
hid_sensor_format_scale() falls back to a scale of 1 without converting
the unit or applying the Unit Exponent. This includes the ambient light,
gyrometer and compass examples in HUTRR39b, which use lux, degrees/s and
Gauss. Sensors that leave out the unit are not affected.

Use the values from HUTRR39b.

I ran into this on a MacBookPro16,1 with a T2 chip. Its ambient light
sensor (USB 05ac:8262) declares lux with an exponent of -3. A raw reading
of 43741 was exposed with a scale of 1, which gives 43741 lux indoors.
With this patch the scale is 0.001 and the same reading gives 43.741 lux.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Link: https://usb.org/sites/default/files/hutrr39b_0.pdf#page=67
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
 include/linux/hid-sensor-ids.h | 40 +++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/include/linux/hid-sensor-ids.h b/include/linux/hid-sensor-ids.h
index 8a03d96..26fbed8 100644
--- a/include/linux/hid-sensor-ids.h
+++ b/include/linux/hid-sensor-ids.h
@@ -105,33 +105,33 @@
 
 /* Units */
 #define HID_USAGE_SENSOR_UNITS_NOT_SPECIFIED			0x00
-#define HID_USAGE_SENSOR_UNITS_LUX				0x01
-#define HID_USAGE_SENSOR_UNITS_KELVIN				0x01000100
-#define HID_USAGE_SENSOR_UNITS_FAHRENHEIT			0x03000100
-#define HID_USAGE_SENSOR_UNITS_PASCAL				0xF1E1
-#define HID_USAGE_SENSOR_UNITS_NEWTON				0x11E1
-#define HID_USAGE_SENSOR_UNITS_METERS_PER_SECOND		0x11F0
-#define HID_USAGE_SENSOR_UNITS_METERS_PER_SEC_SQRD		0x11E0
-#define HID_USAGE_SENSOR_UNITS_FARAD				0xE14F2000
-#define HID_USAGE_SENSOR_UNITS_AMPERE				0x01001000
-#define HID_USAGE_SENSOR_UNITS_WATT				0x21d1
-#define HID_USAGE_SENSOR_UNITS_HENRY				0x21E1E000
-#define HID_USAGE_SENSOR_UNITS_OHM				0x21D1E000
-#define HID_USAGE_SENSOR_UNITS_VOLT				0x21D1F000
-#define HID_USAGE_SENSOR_UNITS_HERTZ				0x01F0
-#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SEC_SQRD		0x14E0
+#define HID_USAGE_SENSOR_UNITS_LUX				0x010000E1
+#define HID_USAGE_SENSOR_UNITS_KELVIN				0x00010001
+#define HID_USAGE_SENSOR_UNITS_FAHRENHEIT			0x00010003
+#define HID_USAGE_SENSOR_UNITS_PASCAL				0xE1F1
+#define HID_USAGE_SENSOR_UNITS_NEWTON				0xE111
+#define HID_USAGE_SENSOR_UNITS_METERS_PER_SECOND		0xF011
+#define HID_USAGE_SENSOR_UNITS_METERS_PER_SEC_SQRD		0xE011
+#define HID_USAGE_SENSOR_UNITS_FARAD				0x00204FE1
+#define HID_USAGE_SENSOR_UNITS_AMPERE				0x00100001
+#define HID_USAGE_SENSOR_UNITS_WATT				0xD121
+#define HID_USAGE_SENSOR_UNITS_HENRY				0x00E0E121
+#define HID_USAGE_SENSOR_UNITS_OHM				0x00E0D121
+#define HID_USAGE_SENSOR_UNITS_VOLT				0x00F0D121
+#define HID_USAGE_SENSOR_UNITS_HERTZ				0xF001
+#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SEC_SQRD		0xE014
 #define HID_USAGE_SENSOR_UNITS_RADIANS				0x12
-#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SECOND		0x12F0
-#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SEC_SQRD		0x12E0
-#define HID_USAGE_SENSOR_UNITS_SECOND				0x0110
-#define HID_USAGE_SENSOR_UNITS_GAUSS				0x01E1F000
+#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SECOND		0xF012
+#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SEC_SQRD		0xE012
+#define HID_USAGE_SENSOR_UNITS_SECOND				0x1001
+#define HID_USAGE_SENSOR_UNITS_GAUSS				0x00F0E101
 #define HID_USAGE_SENSOR_UNITS_GRAM				0x0101
 #define HID_USAGE_SENSOR_UNITS_CENTIMETER			0x11
 #define HID_USAGE_SENSOR_UNITS_G				0x1A
 #define HID_USAGE_SENSOR_UNITS_MILLISECOND			0x19
 #define HID_USAGE_SENSOR_UNITS_PERCENT				0x17
 #define HID_USAGE_SENSOR_UNITS_DEGREES				0x14
-#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SECOND		0x15
+#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SECOND		0xF014
 
 /* Common selectors */
 #define HID_USAGE_SENSOR_PROP_DESC				0x200300
-- 
2.56.1

