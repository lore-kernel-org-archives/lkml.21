Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639474;
	b=Cvi5mhgoYxQvUkj6rgR7+f60EiMuQujKuXqWuc8EODQDprmKWH9taFr1DyyqS0/pIU74
	 gGKRWl+IhODIi1mrcOXoWhVEZZ8j9OeIz59ik3MlgJW7v8TGzUzHFqxJvbeEf61mAg+9n
	 1L7YTz2fvJYE8jyWVglmLNw7/XMoh7UJvEOtH4VpSnK9UdIw9hCq7oHTciEsOC6Ythyz6
	 26SrM+i7jREVNVdc0Sa/J6PmEtQLc3wVPazfqcE9WPiU77YwUy86vo8K6e9AE/KzXpNkz
	 2DV5q90GMtgd3JGthKAJvJf5a5EYp30Rthw8bBQILL/jYCCDQXrqoOgDPxcykEfg0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
	b=OgJTF/C3ZfZmWvrRP7mxHt1Kvdat4UXNsL2Qb1T1A/uNpQGSwnG4HDcsw9whhQ3wbB6v
	 CIKL/2R5F7wMvPrdgpE6j0KjTB4hdkleCBlNAuqR2e6UhbwbDMobc4sFRgIjhzS5njTGN
	 JUViy2bhg5l4tImHP+J/FhUa2ykiLU2M0vt7D4D77s/OqffrE5FMN0Ai0TCFwBYQdh4SN
	 C5I2RhoIkVnWNfkVx0HXdZCvw893b7qykX5ckkiqPQu6lyho9/8Ny1TmGlfh+sFkQVNa1
	 tbkrk4hB4IN8vPz1MBtswwm9X95eQkQzR03b8AZuP2ntn9Tun/L1Kdx5yq02/Nv8DTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1C2606A696
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1C2606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso5227206f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639472; x=1799244272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=GJUAD6d5d4hJJhg+LCugEjCRHLV6eJnb/8FympYGifSFrk0o4hDF7ZJa7kPNzkK/me
         DRC4rI5Dc0IOQhoGhbAgC2AF43p/9WlLwjzvFbfF+ynZwtldpTRZYSK9Sqj2mu/oAdIi
         45f74oP5H7p+L4j2GrZa2LYuamlAjXLcZhGrH7YfNuZGtxK02RSsmnPEkzh/SmCblGbV
         iOgo7JeseIZdJDn2QhWm85PM+nmz7evit/47t/8Ds4Hwvb2svdI3TY0qA7m7B0cMRYZV
         ZHTnFga6yAsLNYvg+5IujYnnhBFahp5/Q2MRT6DldUUXg0gRsrybzyPUkro3GNyqG0TQ
         fgvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639472; x=1799244272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=w5eg0l0MTtre8wwPbFHFl6OOvJ2zUEVDUl5wZnt/IfNyoluYNPnpMIYBwyHfZUPzcr
         3hx+TADB+guPjzVm7XqdbYadmktjePNauXw01s9J3FPpNttFdVyju1oE7aHp3uKW9eyu
         w6IOCdWHtOIr7IvvDyQq/SFDa59UEaCDi/DjvBiF9Khgu9aiepwgFklWJ0cIR+KDvXbs
         jDXqw6iOOx78Er7i4XRIxt9GIdQcOGmkkmfl9+tUGlG03bQDT8gmE6HVhjv+uam05M6z
         eaQFuNVc9rzNhz+qvbbU9VmtgqzjEqHWLwa4eoEt47Uy/T/EfVXZVhgGW4JdJ52O+lV8
         7LKA==
X-Forwarded-Encrypted: i=1; AL+hErFoeSnJAJM+hvXvm5qL41rVkWnulLExAU9HMJypdxiv5TcYW5tRE5PgynFspliZdCNkcK4+/hGI4jpHkVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKSzUb+oc+3iXfL05PEMsbuRqKk/SaOb+noplRMHTnfiNs2TQr
	S2fdlpxlzALg/M6ZYrNu1Y4w/SiFvOWEySw0VxOymoHxcYPwqNrqggdv
X-Gm-Gg: AZFdTZfhgkYUE7lxBCs4PvRK7w0KCaOonE6nGf9DZVWGK8r3UWcka7TzjvzvM9ty+Yz
	q5FTYjBnB/A8eKwJ5iJrUNmNBVK8IrxsoI1X9UJ2Egq1lpJ6SyoU4byKXiKJLRC+nlIdb/IjEOZ
	G5WULomtPcmoc9QGrw6WSrpjQ9EjFQ4SilQXhzd6ZPxdRLDJSb692+sUjP59vvTTYl1eoGnFBZu
	5aNMjyhmbnW4+P7XyI2ZxIFDDyMJbewyykYWXUyYexY3aSGKF5CjfusNhYq4XlGPKsAFRL838nb
	y45H0aBWsW+mJPf+r8ZVX0Dvg14VgwYcUqPar2Qm8vdRJo4L4Q1/NLghwVavsTjy26V4MMJs740
	X2zNE5GRJWLQ5AFHaXKGHnvkBwiw21JVsXlKWdSm+6/b8GccE7G/xJVPB4XBcb9Wuq2WQZVU/7V
	kjVHAnDTTGeUWDDZp7IU1FMK72nLDE+f00+why13z7eb9nszI79lvWqOfHOekS1FArb7TVVil/x
	VFkQO+qoHwY/Mdbcd3Gtlia1BEATOEee9pvLgt3NQwYj/i08moRv3XoSio7qKT53XsHl9K0cpGG
	VP2zZXOmxzrFL/TcM6lAkaMmJHCunDq/jpgU10OcRA==
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr428461395e9.17.1798639471971;
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 2/3] media: i2c: ov13b10: add OF match support
Date: Wed, 30 Dec 2026 14:04:06 +0000
Message-ID: <20261230140407.72041-3-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Add an OF match table to allow probing the OV13B10 sensor driver

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 drivers/media/i2c/ov13b10.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
index 4910f0f77..d80dc965d 100644
--- a/drivers/media/i2c/ov13b10.c
+++ b/drivers/media/i2c/ov13b10.c
@@ -1706,11 +1706,20 @@ static const struct acpi_device_id ov13b10_acpi_ids[] = {
 MODULE_DEVICE_TABLE(acpi, ov13b10_acpi_ids);
 #endif
 
+#ifdef CONFIG_OF
+static const struct of_device_id ov13b10_of_match[] = {
+	{ .compatible  = "ovti,ov13b10" },
+	{ /* sentinel */}
+};
+MODULE_DEVICE_TABLE(of, ov13b10_of_match);
+#endif
+
 static struct i2c_driver ov13b10_i2c_driver = {
 	.driver = {
 		.name = "ov13b10",
 		.pm = pm_ptr(&ov13b10_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov13b10_acpi_ids),
+		.of_match_table = of_match_ptr(ov13b10_of_match),
 	},
 	.probe = ov13b10_probe,
 	.remove = ov13b10_remove,
-- 
2.98.0

