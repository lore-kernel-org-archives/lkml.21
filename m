Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697304;
	b=4vWiHgAWd1/2ASEOi49yeJ1rPdt3AQ+KrjCwOHTo1meOQDQxdghgCMAZ1BglYBX+wEBN
	 LViuv41IXGj4uYohdELPbybHTGXFU/8TUvb5xjumSKEVoZIuML2DJqG//F6dY+5BoXcuE
	 EQGhFkvN1jV+C0IJ5RrAfUmgwFRiRr1ymXp1XVCMMlI5q1pgc8z2CL3SO1lyMADpH3BCi
	 roVYjq2l1dcUaTcjr6vHxO0c18Q+QfIZYlwQT7Lnpycv+02zsTxAG0dIjuE/Y+UwaX2dT
	 XO57BH6wKnRjwX3lyDHS4UVrA7AoQMleUCQdo8GYFJ23PuRp/MUl3xBHF6mO6MclxzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
	b=nBT0i0lwpsD6cMiEtkshsNVSiHUdz0DCsZaMK8z9aYLjKi+yzeHAijdi9uz4sksk+uTl
	 uTTb9AWQUNoVM2VSw78/fcbJnBJrV5JJGk9eriQyu2DkjcbH2rM9YleY4y8Twe9/soL7U
	 n8zC20yxoW55GZYJN6uMZe/oF7IPMSdMfP9yOm8Bi/LtCKg1yayiRedWZF8LhNjgZKPU3
	 RD6VLPDr0d3rkVFhnUHxyvz7cvjt1EgqBAvHLubUD25YSSGAJ10kBa/jRd7UBV6WU3F7O
	 rb3pKdtVbGv1J/7hzzU8tnV5wJIir4GVu2BG6wPUCoaoFOsh0CWYzolxRxEbYvhNCww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A85606A68A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A85606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95284f2cf2aso24977385a.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697303; x=1798302103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=J4YhzvfMuFgrjjRlP1KsNHb+fyF98BVef2gh8vJob71Rxg9N0b4GNVP8rPpZr9eqiv
         n7MictlTZdhGjCaY8+NbqT9GTx5TQN/IZf67iMwAMNQXliybO3MFzN90MjS1Vlx1MeK2
         Kq/fgyCItlOFXWl0/nffBuTyuiv0LL0CG1INM9WS/WfMibhWZIkby9ZAESXZtGKOlWEH
         IPjIaITonQy9ZmkZLfpjqi19pjIQDW43iYHEdLZCD9EXb/03Y/HfK1jcEm4YHOeO23v1
         r+GnbaBIOrXCub74Xtd65b/9iqjwcOTXQfy84pSagy/PWr6Zz59cnpDUXu5dUzhREkpJ
         qhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697303; x=1798302103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=S2sRFoaVRMhgysn/CH0CYNaZsARfZd1a+HRKqqkpEwUucSNKIwZSY4LVYU3LUlDM7P
         aKa3VsiLIBRUSv/zgvcdDbdXBK2vTWzob8T6rJBJUIo0p6RjyPfrYYYP/hZmLZ2RKNhR
         9sTC6Z67KL8Hwd2VZkWD8rUuSc9wNjQIkdbMBG0was5GRxd+kZU+RmuC/K4An2kIWugk
         y+9XC/plcNRpfL+8Tm86rEGfvmNHABInN1YWqdnfbkBMKXQHF9LSoLwI7JD8qWvndy8o
         3fh69VKH1Oysgiwi/c+OiTCQFihveQCR1eyUKtFHKKicFFVEyAwIPnEIwSSpqSGW841Q
         5cVA==
X-Forwarded-Encrypted: i=1; AL+hErHM/yE1xNAeKQqSWNmgo9GlzSyuRDwR+UsQms7QIQbI8iaw/eqNs2LfkrWTq6lO+PRPsIkbX/iY74wjtBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsMCyLlw2wTfMN863py0p5cw/OBMj67ozAek6LwY7I+9FrIZrR
	VkbHSVqkiYZXczfv+ghZZ1EkMrnKeWVWidGxinZxyuIvzeW+tuhLfJD7
X-Gm-Gg: AZFdTZf7dTw2gGjbgaCGDRFSRSiNZDMh6xHNmHnLvVe19ObDpis/I1Qzoem3EXmgAqq
	xDOoOdASaZDpv+il0IyGXun4g1Gt1xN/73vdBoWhwXOlN5HuZcS5fLIpL3QrYjALIf8iwSpT6az
	uVu7/mEPvRQjpJxBYBBinstJVNgjOYeHR8r2c/iS2Yd6EyWNT06ZmahmVLhJDTIA3tqlTlmXBZt
	kUlN8zCqbmBGYZ6zF/3p1CAlhgh/Gz5GCJ0tny1UsAs8gVCosTeasIrRWVlBdqbzFxfZ64VeiCB
	hiKD2et9iqdHBSXNT4FuSA/9r76u16sBP/D4vOmSYNMoenvig4XPEBa2W0xJydp/LzzmDP4EeVn
	4VAwMID9o9iMIJv/0qvlTsU4UYWjZPXndRAfC/XPyXzmuu+1o8vlixnf9cYNr+NWvVHYfH/rasi
	TNZiIcmEVl/dBDdj4z9O1ENBoEQc5r2vyDV7Djfhc8iSn/wcCO7UznIIVVebxZanrpdf/GXlvye
	i16jdNE4GoYbFS8t1UDr2VF/nY0vRf3yeqLnsxYH1nmu82OFMAZu8lK6jCqE8vRjvvPbSI71qAn
	EA+5YH8RuG8MEEQlYvnMhmxkkLhqXERmDiT70M+V1tPdYTrNL9iQyhB0Y5aal394qd0tIrrifYI
	8
X-Received: by 2002:a05:620a:2309:10b0:93f:6c76:215 with SMTP id af79cd13be357-951de3721e4mr260774585a.50.1797697302618;
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: regulator: move silergy,sy7636a from mfd
Date: Sat, 19 Dec 2026 16:21:00 +0000
Message-ID: <20261219162102.25791-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A is bound by its regulator driver now, like the TPS65185 and
FP9931, whose bindings are under regulator.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree.

 .../devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (96%)

diff --git a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
similarity index 96%
rename from Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
rename to Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 4f829fe75d41..06164d6191cd 100644
--- a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/mfd/silergy,sy7636a.yaml#
+$id: http://devicetree.org/schemas/regulator/silergy,sy7636a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: silergy sy7636a PMIC
-- 
2.53.1

