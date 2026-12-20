Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742586;
	b=Sp2qTFpJBbrtpvn0CASKSGfnMc0IrqPm5p7DmwzFQS59l5ycDxP0g+NK+/L87fntUg33
	 KVMI2S+Z4G6OLTwpcHk5ZG8z8QBRhm6nzY+Zgx8BsUbdW+X6R50JRCJbT7QNs9d/Gl/UF
	 hTlj9bCdpV3gHg0vkv9OoFuTpO+Bo0+fCNWjG6IvYHP1w+21L8AiBW+iayUmiL4qtZZiy
	 uGSarsiwouRkcqvlZuA0brhP5Iw1MKBTKJmOUk8RcePKvHqYmchOSycQADsK5pYTzNAJj
	 0DiEo+9cJt4WBEC7B5dT2Dd0zHXhfqECNKvkbdlIlimkBHK833bXZRz7Ert8zI+20rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
	b=nOZhw93+MjiBEH2wrCi0ssuJSXrgvvLBxf9a7O2Alm9uBp0ftMGE15OVkkGBLV9bK7tw
	 iE13gxXJSD7kr9lTbdroSUXQOgQeqqEkjaYGcQzstwbx68BA4ooR3u5D4TYSfE6fYvPDy
	 77a/LO+7Gbv85RAKOT2T4aVqjwZf8Cnei/B37cDEWmhOGKf3vu9Rj/ZZtdJaqKEMFVa06
	 wE0tXvb4hL/OAFwUo12CJK25Pl02rY4Dx00j9EgUmJ6BE4t6TnJE5jnEEVeOIlh+dYO1e
	 kbcui9bLjXmzQtp3MfZKVPbpO0zha/YwD2oTDEAcO0P+jfynFPiDC5ixPQXgU4eDBhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnjvTZg+;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F9C606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnjvTZg+
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1332158a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742585; x=1798347385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
        b=UnjvTZg+aPl2dUnrneRfUVowrM2q0Ub6zphwF6ARE0VvOHX2QJYIBPB1pXECA7tjP1
         /MiSPwWQwmlHZPfgF874g6O4oFbkwCDzSCMNJV+7hN1nh6tCVFm52tij+LRtlFK50AD8
         LeU1ewZYTjtiN51yGTPgoc/ODrruOAOF6ee9z+ZHxng9mYE8+a7+D9WKHTXD3GqPfR43
         FkeGmg8BKY53DkGypDG1rwzpGXSrS9Y2JRhbCJFuT3FeVkloK5fWIcgUGj5aTs5pVeXt
         sY5cSsA58GT5dOqzBLqwX8yaDswYGn8ciRrAYM4GYNIOH/Pj5lQA31kBKaPEW3e5EJtM
         kA7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742585; x=1798347385;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
        b=xDKyV41wo32YKceZy0dD7m02Gw2hkAlUYGpPjDItLfDO96sPxxOAMy9xpDVy1No0LT
         LdsIrOpqMSruazpDEBCVvopnmiUTpZQTOSe1Dm92RW3IIulwKGfeibF1YbQNNerSy03L
         wLnFOQ0v2UDihsHxpKqpiaFDTBcCAPeCD0Hhw6XjwFZPARa9Jcdax0i9t8g/70UPhdzW
         JY6FqZu12oNCVj8NFKkaxzmQkkhZVDIBUvsS+nVukwSJeCGam82xMdFz3l71C+nNp8rv
         oKF120zJ6zkcFdweEWmPb7smZE/+GCj5sXubW1pA3J0UE0/Frm2Ze9jHaXHb9wyypXNE
         DNVw==
X-Forwarded-Encrypted: i=1; AL+hErH9mRyLZ8U+dPbYY/lCuJu2RM0yCUzbKr62DwtMysaWg+ejA3MmnMx7iNAi8mBUMTLTFZnhgA/fgNS2otM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGyH5mZt7KGkxccZyNlMoRKhER5E+QRq3Gn3LZuvO6gW7ZUPMx
	LKcpwJJRhzFiLntrkr2vBJc8MS99/Ar5EsTNQUhFoW+28TX9aIMtORQB
X-Gm-Gg: AZFdTZf/Q9NRIucDpYulDSpp64kEwzZZHDDcbwTtDOUodNo++qzg5LkA6oXuRKpBUUX
	AMIAUBh/eOMbR3/F/vnm2fqY8bXvBpQglmhhy4iKbAqozo+JryATMtQ8SYIyQ9dhNExglighwlK
	CzjY/LOiAFIQEKJEsB2hxDLS8q2eHLpuScmfp0g6S2ZHRCRfhNE/iuoOsY7P4pmgTPn34FLPIDt
	Gq2jhVe8mK+AK3RauaFOgn/lv+S99pT11i27ruAU+teoF7ZVe/QA9vtKjrTrZn7WDJRVMl36QNR
	f00CHlr9OEJ6NVS5LKtULqEy9G1aNkIsYD+yfz6ScgAGKri10SKmuRGLuzVJANGC3ZCkTu7SE2P
	gLq34FAORbxMXDRNUkb1f1w347TDqMBJEjil7ViajATNUfx9jxN+vmRGj7MfzEWlIUk1quI7nnN
	jR6RxIC8TmgLdsKbDqjIpaqM2wgjPW9Y8cL1vaKm6TY9iuo4p/Uecs+ZZzXnkSWNOqq1MhBfaSn
	MI8zSD+2wPl8hcpin59SM/UAbZElxXQPmNwftcmHLNw2TJYHAtoEmJyKGnydlt6TEBQbFQR8PkX
	6gSNzdUwX3Tst65KSezk6eSjm4bziYpCpU1g69bcevEqeP0c2b8Z6f9lRRCjHNWHs5BlIUvRpUy
	Mj26i+LfLCqkMD7+3YVZZBTI7w4d9XQVlXOSLuNPgkyHC/I/eUwIHcnZJiT040QjN6ruCCIMzXf
	2vAldlXSYEy7sr1fgAyziO6/9FapE2e7DYYU5NQMrCD+7fn591Pjkb6rgy1SpiqiUTGMUUozPWh
	cx3XuSmvWnMr515y1wl785l8++2hFVd7P9TiJU=
X-Received: by 2002:a05:6a20:4311:b0:425:6231:4bab with SMTP id adf61e73a8af0-42cb3a97688mr3619485637.7.1797742585169;
        Sat, 19 Dec 2026 20:56:25 -0800 (PST)
Received: from localhost.localdomain ([101.251.7.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm2679803a12.9.2026.12.19.20.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:56:24 -0800 (PST)
From: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
To: kees@kernel.org
Cc: tony.luck@intel.com,
	gpiccoli@igalia.com,
	rafael@kernel.org,
	bp@alien8.de,
	guohanjun@huawei.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] ACPI: APEI: Skip ERST records that exceed the reader buffer
Date: Sun, 20 Dec 2026 10:40:58 +0545
Message-ID: <20261220045600.71331-1-acharyalaxman8848@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <1797489674.0b8c060af88ab8d0@kernel.org>
References: <1797489674.0b8c060af88ab8d0@kernel.org>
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

erst_read() returns the record length without copying the record when
the destination is too small. Checking the creator ID in that case
would inspect stale data.

Return -ENOENT before inspecting the destination and keep the record
ID cached. This lets apei_read_mce() continue past a larger pstore
record while leaving that record available to its reader.

Fixes: f6f828513290 ("pstore: pass allocated memory region back to caller")
Cc: stable@vger.kernel.org
Signed-off-by: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
---
Changes in v2 following Kees Cook’s review:
- Return -ENOENT without evicting the ID when the buffer is too small.

OpenAI Codex helped revise the code and commit message based on the
review. No kernel build or hardware test was performed.

 drivers/acpi/apei/erst.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/acpi/apei/erst.c b/drivers/acpi/apei/erst.c
index b186f9de75c6..5624ea31ada5 100644
--- a/drivers/acpi/apei/erst.c
+++ b/drivers/acpi/apei/erst.c
@@ -942,6 +942,10 @@ ssize_t erst_read_record(u64 record_id, struct cper_record_header *record,
 	if (len < 0)
 		goto out;
 
+	/* A larger record was not copied and may belong to another reader. */
+	if (len > buflen)
+		return -ENOENT;
+
 	/*
 	 * if erst_read return value is less than record head length,
 	 * consider it as -EIO, and clear the record_id cache.
-- 
2.51.2

