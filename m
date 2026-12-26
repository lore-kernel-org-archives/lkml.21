Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308041;
	b=dxlAI6bFA4DBHTpJvbvr1JIQ4O6yNaFIhYJNQx77LSls8i8A8TnHky8k4y9DrjwSXn9Q
	 c4XUoq966/5c2dxb+z9hNEPR2ab1JjqKvVsLytsgVYUsmNZ63BoEL8LWQWcmFomPmEoQT
	 io7YfN6QNgbjdfu6MBqk8gwROxMZ1s3Sa0vtYGWq2sewsNNkurlUy8o+sgxr6zmW/ak1x
	 vR6qXsKTRZ8e46Wbn7QbGGL94c0RGuaJX7s2/s6uVCL30V8icLvY1XwdrKdr4+7k2sESN
	 eDMvBZYfsuKPMFd8bdEfJzywLE0jLyV4ZtkJvO9XzRAzSw2ibDtmcQ5TtrJAUGKCVIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
	b=V5ffMBoSSB3O0BpPqH22efg/Lto9DXRCG3bhS1a9D02KMuRdCzUGJjQGJVKM79Je8oh3
	 mkxIvhVBsFCSq04fE/euH7HoGlv9TOtFBhh/lAMy2gQaagMBQiukrwg0EJPLiDvs84QrY
	 wWY2LhONNcPg6R0/aAIcJ+9JFKXqk61UD5KuocJuli0FS1ly/JDqQt7eb2sPZizE6/Iaq
	 y2gdwNkLsVb+6AnvQlDZBTFLvzg+EvRtNubwPFiFLpiZuebxWMaz5mMbjXgkRzpLGGkNr
	 BGRh4rslkabSbwZW75ehZZtkmiVWSKhnX4G00xF77NMX+s/qbR0LTbNcpuDVLdFRAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNcJCFkk;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1491D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1491D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNcJCFkk
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so29091655e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308038; x=1798912838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
        b=UNcJCFkkSi1nF+cd8LOwZzGpgMnY+INWTYj7igyCfYS2Mwx/aiKiR8aCncPIC75uqg
         GyA158RuNcgdOCSooMpUgrXXKo//BxiZZB6NaK9UdkTezzuZb8WW1yWfCyNawLX8W/Ky
         sxu5vkXEtNtby9Qso90OVdyyV/tqP6bqLLAA5xyNMMxIXVKa7KPOpouYbTsCW2nnR/aL
         3ieDt0lARiXz1vESgqrk7GFosSCQfqR/Zdm+X4qvvZFSZCMbL4p0SCxLVDRSfpM35xNx
         wVxaHiAh/qv6boke7RDloiGZKIramjgQ6Q9nT7Amkf2o30F5niwMaabCeadzSt+P4lLV
         W4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308038; x=1798912838;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY10HYTgcrMHbN9Z5FgqebJ51kjtRkfhDrSwa+fEwic=;
        b=03eyHgg/r4Bi6eGxERBWjzqSDmRai8cmknYwWPdS1qqT+FX1ccl8PhAYd4w4g1prwl
         r0c8bB3o0FZco/+NlNPnzB8/wCu0HHf741dfojOI/2P9kUJpox90sz006vqhV4KrxWZL
         pkSrqU8pspQ2yCx7ygrDwQ637Ups+YDfIG6mp4DDmOpxMW9K5lC177bcF8KQDsmkhVzH
         sdnh9MLiW0mttbkleOSNyRjq1CAATYnbskjJoawr6PlQEEqon0Ni0N5w2ZnLgkid34VD
         9ejNArwsTB8zB6V0wnBz40b4XH+p0OuCJdWZj0YfLxmXljSX8tSL8sTBReN7WK/J/Hgc
         90lg==
X-Forwarded-Encrypted: i=1; AL+hErESuAZVFB0S9wG7zME+7hMDeHEFgy1yGRcwMm7YiXmzQwkA+7h1NKW346C1rC1S1RNeFHP6WMZz2jrpxsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEWRgwwxO3xP9LuUTYVSdyRWaGfvCrA7c1jkcOaFBiL4qWJLj2
	yaUk+B7eFQFcC8yDZnSxcRQLxEMLLLQodog8iBCz3fMoqdYsZf07TSjZNfPf9Mg6
X-Gm-Gg: AZFdTZd0ozjzPDV0HVmDdjZA6N/2/kLpDhQhteRK55CPEjj1rAClYJqDdVlqW++J7+D
	BCz4VKdz7/azMsbh7MOtLwcvXRXydkXeej1KndaCesgB6KEGQzRoDR9PphI0Z568VbZsimcGmke
	aA0GFvGmEY9HtPz7ODLoKkIH8mk3RaKcK7I04seo25txfHP7EXjeb3NHQ9FCh9J3cChfpkJZcf+
	yVKx8cUfefnLpEFpyEobT9/7QOEa+7Gfmd4ymrhW+9sGyYr2q5ARFGEPT9P7oq/kpxpEZBHm167
	BhMLEaBf0Rdc1QWMJEhi9d4lQ9D1i1/PzzSJf/NcI2Ew5GaR0srD2IuezWqoWmKhMl+5/Tap5UP
	rTy3JHt6h7eYKQj14PBZy0nVWLaAHQDhRb1ucPASPC43LGVVnIQ6xYLDjbnb3P/M7JNiwa4X8hM
	BrMJ3j8lQfcsANhUJhTdRIVRdn/y4B1Gk0ncucajteTeuPAQXeJTtt7M9RkgrspZCw6CVfp8Xuv
	Feb0SsMrhwZwXv9PratNwyQCYqAbwuUrqOSxDpBKvKgNcztQJFx0y+VrkAT7HAjXEMCdgIOvvqK
	MechmyPrPCR1KArTj9lMB03SNKI6/dXwljHDrBiNw4MByrAU+jrGXwGVtxqaPIiACGiC7pUUKBC
	6153lfytiohgi+hQ=
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr144457905e9.32.1798308038369;
        Sat, 26 Dec 2026 10:00:38 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm24521028f8f.22.2026.12.26.10.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:00:38 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: hid-sensors: Fix divisions by zero with invalid unit exponents
Date: Sat, 26 Dec 2026 19:00:16 +0100
Message-ID: <20261226180019.184316-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Unit Exponent of a HID field goes from -8 to 7, but a report
descriptor can declare any 32-bit value and hid-core keeps it.
hid_sensor_convert_exponent() returns 0 for the ones above 15, but lets
those below -8 through.

split_micro_fraction() then divides by 10^(-exp) stored in an int, which
is 0 from an exponent of -32 down, so reading a hysteresis attribute
causes a divide error on x86. hid_sensor_format_scale() rejects exponents
that are too large, but not INT_MIN, because abs() can't represent it.
That is also a division by zero, in this case when the sensor is probed.

Return 0 for exponents below -8 too, which leaves the value unscaled as
for those above 15.

Fixes: 73c6768b710a ("iio: hid-sensors: Common attribute and trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
Commit fd4c92bbd3a6 ("iio: hid-sensors: fix a division by zero") handled
the exponents -7 and -8. This one is for those out of the valid range.

It's independent of my series for the unit constants and the report
interval, and applies with or without it.

Tested on 7.4 in a VM with an emulated accelerometer (uhid), once with
each of those exponents. Both hit the divide error without the patch and
work with it. I also ran the conversion for every 32-bit exponent in
userspace.

 include/linux/hid-sensor-hub.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-hub.h
index ab5cc8d..e0d8007 100644
--- a/include/linux/hid-sensor-hub.h
+++ b/include/linux/hid-sensor-hub.h
@@ -265,7 +265,9 @@ struct hid_sensor_common {
 /* Convert from hid unit expo to regular exponent */
 static inline int hid_sensor_convert_exponent(int unit_expo)
 {
-	if (unit_expo < 0x08)
+	if (unit_expo < -0x08)
+		return 0;
+	else if (unit_expo < 0x08)
 		return unit_expo;
 	else if (unit_expo <= 0x0f)
 		return -(0x0f-unit_expo+1);
-- 
2.56.1

