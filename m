Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206166;
	b=I1x97tlSjjBY6h+SffLJCIb7lDO5Yg6I5JA2Efj9+7iPGHJlVNve0bEh7uwlidLc8VRr
	 Aobbu8HOzQzYoupjOIQohyuiJ+iORyB9LTfJOF0vqt7YhhEzmaeB9oSf9ltgyl0lcalPy
	 fCPQOPMmVrg13rlees+IRhKSjqGqcxFmhseJfPKd1UfJyK95Ph6IK6bC/OxdeaGyDaIJf
	 PGf6pQJRtjCnOBIX1yEvL44uyoKd58IMhSuNt/f9ly5Z42ph9wj0WNJ6sWfLrXysEA0tS
	 6BsovZjMwdFgDSusXmn8umDxlVDh9a0dBIGCs0gNO7Vw9v2lEg7KGfeK8L90X5NLcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iZOwwMj86VpS8N/Qwq08PlBIcB2Qoyq2wz7u+yfKCoE=;
	b=ZRN5FoAPCxkxdML24bAMrTBO61oLIHYy0R1KKdsxikYpS6gYdWV+302AnNNUaYjVN6v5
	 Alueu5zUqHSqCq8QfF1s3WNYEHw6kH4A/N8+Av8d+SRhSOff1P3taT/Kp4IbqyZ9BIwzw
	 N6HVZ2KpRRtZBnc9B0eE5IDorzdK2EXcEgrmJ5LBve2JJNFpNB55x3E2LqGUc3Dk6Z9Z3
	 TZYkfcL9f2NeRJ1tRc3Z8VYLsDwyibMilaAcAphKsyi5cDfTO9BDA1MJkG2rN6z9UH7qE
	 XyZ5HEKkB7dShEWTnm2LUaNaK4rYvDqZQGuS1nrN+CRpP8/llG0rgL+KiYWJZtcXEDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SprGQykH;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF9D606A6B3
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF9D606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SprGQykH
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso13391142eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206166; x=1796810966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZOwwMj86VpS8N/Qwq08PlBIcB2Qoyq2wz7u+yfKCoE=;
        b=SprGQykHEV+QWSty3goFpUaGK77p1sTy6MtuwOBPA9xk8Tx8dFemn87RbaX511urD1
         iLwPZV98yXsoiEXrD11FHBN2W7ansSHU9BqkF+wCi4QqRiwhMITynQCIj0n/lhCm57la
         IZsKymsqeNeOt24jNSbQ9IbI8TyNuzJZg2DlVw4dxp1lXqUrEnQwZbldBX8zRIcuVzKg
         N9fk4ABVqJdpFXGeU4bTwRcpIlENHFEbMO4ar85SYnKRKuXh6/gv0DiGEZL0GbOzo/Rc
         e/QMNKtzEJ4Hq7whG6tgejpDGQNCK5SYMYS4GIgJ3Tk2ZqHxLMACSwbBZakBdVWhDz8s
         aq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206166; x=1796810966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZOwwMj86VpS8N/Qwq08PlBIcB2Qoyq2wz7u+yfKCoE=;
        b=T35JiTIEjcvXlXpws7W8g16xq89NkGqROqAxSWhJyUfQ4UT1cNIVLnq+sGfg1f7A7T
         CX+LFWsHRcys2O1VtZj5M2J0tOH5TX3bJwfDDfzpuUACeCKgEigXlHgXFLIBweXw+gKG
         4OUFiuEhbsb6fOXVSGAnfR1EEamPF10bscgRGfPtUclA9xz/cYqFX0XVSE9WjUH2jI8a
         P1FrJtpXj15C74Fui3DdxJyNY6EMMIKGEO9+jzDOUsnMHBmMqvd5PENuRrwAL24N7DGy
         m3M6GtW6BALSWr4w4OwXynKtrB0gnuUHNqfQoqzfftnQYmMPmQ/u5g9o0wPLElNjnKxb
         wMHQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Dxv5Ig4iB/0Q+mA+BZyWFyKcPkhgqA+NJgxgGYNfthMc8eu8hpUORRkDAGi9B9SBKtuFvllC6aUditc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Daum8b2R6xqWm+o9TYsQ7cQ2hvlLskm0nRdXwG01JNqiIeC9C
	JLY/tJ537lT683KXMKtXmkL/OIiq1Y4vc05tU6Fh4fKYI1SmA5xBdq4=
X-Gm-Gg: AZFdTZcItDcBIpq1I39GJzcghmYXfivJA9sZOIm+qh3r/FpoDgm20xHqqz9LIG7FVWS
	8UAX7W6nTH8Z8DQ+6s6cR/+gocKIPyILUwa3RukSIUjSsWHexZbe//ULKSWoaWqAWbC09LaCGgw
	Dc33U/2WULHvw4W39zMuGbINRbENYuSIFRAjpFKrBrpBJ2d/Lxu3zxuel6SdlpmWjGj9g3u9nI+
	DUVMwnxEK/P3pLIFN3+GxMfugXQfJ68HbYz/nz8O0jO4zBxXhC9peMZBUoalHdUxTYyVq7FV/8o
	QtDRDlWTS6IIDACZ+AyVFJFTuAiFss0xDQU6uIDaeo9mr8LJMiGyU3ZgwSRl+O+zZVPNCLMEPc9
	zUxiC2IpAaES2gjfE2CPhRwzLuZ32qQiTcq7+dwr/ntKkXi7WOOU/iYDWuQhvSfM8Z6GdJ0I1Ff
	VF6cqpOuq4FX/OR4jrmAsiNSBV5Tj6yM+w72Ok6+Kz9Tog+QSlOT46N8q7h1Qmf4HAonW61IewJ
	1EyhaUAJcsthH6LX9pz5w2T1+s+WyqvkYjrTKK6Jib5OjEhVu/mI4QwCuDo419t20Ek1Gyvpd01
	A+nWmLNXy6Wws4gee1T5iy/LzjzitOx5kVSDb3Pzvw9kvlCY15zsXViQHlpdrM8rKq8z
X-Received: by 2002:a05:7300:c00c:10b0:387:2fe5:907b with SMTP id 5a478bee46e88-3872fe590bcmr2581586eec.21.1796206165597;
        Wed, 02 Dec 2026 02:09:25 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:25 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] coresight: tpdm: Fix fwnode reference leak on probe failure
Date: Wed,  2 Dec 2026 18:09:18 +0800
Message-ID: <20261202-coresight-fwnode-v3-1-0a96d911fa55@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
References: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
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

coresight_get_platform_data() takes a reference to the destination
firmware node of each output connection. The core drops those references
on registration failure or when the device is unregistered. Device
resource cleanup alone does not release them.

tpdm_probe() can return before registration if driver data allocation,
MMIO mapping, dataset setup or device name allocation fails. Move the
platform data lookup after these steps so every successful lookup
reaches coresight_register().

Static analysis flagged the TPDM error paths.

Fixes: b3c71626a933 ("Coresight: Add coresight TPDM source driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/hwtracing/coresight/coresight-tpdm.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tpdm.c b/drivers/hwtracing/coresight/coresight-tpdm.c
index 8464edbba2d45efa5ba041dae70149a946c20465..f4b879bfca1a153f50012757e1b078605fa87944 100644
--- a/drivers/hwtracing/coresight/coresight-tpdm.c
+++ b/drivers/hwtracing/coresight/coresight-tpdm.c
@@ -1408,11 +1408,6 @@ static int tpdm_probe(struct device *dev, struct resource *res)
 	struct coresight_desc desc = { 0 };
 	int ret;
 
-	pdata = coresight_get_platform_data(dev);
-	if (IS_ERR(pdata))
-		return PTR_ERR(pdata);
-	dev->platform_data = pdata;
-
 	/* driver data*/
 	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
 	if (!drvdata)
@@ -1448,6 +1443,12 @@ static int tpdm_probe(struct device *dev, struct resource *res)
 	desc.name = coresight_alloc_device_name("tpdm", dev);
 	if (!desc.name)
 		return -ENOMEM;
+
+	pdata = coresight_get_platform_data(dev);
+	if (IS_ERR(pdata))
+		return PTR_ERR(pdata);
+	dev->platform_data = pdata;
+
 	desc.type = CORESIGHT_DEV_TYPE_SOURCE;
 	desc.subtype.source_subtype = CORESIGHT_DEV_SUBTYPE_SOURCE_TPDM;
 	desc.ops = &tpdm_cs_ops;

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8
