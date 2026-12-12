Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064002;
	b=GJhgdUqgcJYDCc6Z1gmAi211qZZai0OEPxTwBvYSoXz1wg9JjeoaK+Pds3z05jkzV0JX
	 nJaPcdvierkmztH8hpbhBFaFmVXeMS5XbAJm2mOjClaFL61wBdoRBxpMOhV1h7X5h4zJF
	 6LGrSPMly+ma0bWxE7kUAEfuhbo0ThIcdrUcbWmwc400OZqb/xEsroTsPJepXKzAS6zSq
	 MmE0ehaX112wTvybwOj0HHh1vNRDeU5M5J+XRAjRN0s2kJ4nopfi8Vmu0M+C/AbKdZcfH
	 b0np8ySZMb/yg0VjQl4hxDQombfniuAP1DXuqT7CvoZxrhv9KNsiceqdMc+f1pZIUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
	b=DIi5Mo7pJwC+VFYsI8SnlzbRSRfEiTn38ikRZ7apXwbFWn9joDbmLKSkQpgHwtxY2bI4
	 BDTXu91dZjgUwOWYEHvY0Qj5dVYGY10HBX07RV25SXkRAhB+2DglmYcgZMLeaWZxcXByP
	 1SbTyKSWtfv+qLBwKSNSYufzi715b652/Au3+VTVCVZzoaHM3fr6PCS1q97O90k16FsxZ
	 qOoQdE7U+uDqGk49exTHXlAAvAdBzWMXKOS+S+G/TM6SYPsGjE3vC5ssD7+It0h+ZF4nZ
	 uiX2rOdAqtMPKIpGEBSBIWG9T/LNah5s4LLWBa2QTdY0coX2NQu1iefBsjieF/Grb2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH0Pqmn6;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD49606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH0Pqmn6
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1133780b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064001; x=1797668801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=FH0Pqmn6/mAn39VFN+8y7CWEqJaLCy4vdUFweNWwhPcWHWr9fQT29Tjvog6IlxymaJ
         GhlY8EHffppGQ2LQFcXu2rPnK1407jvUsyrzYjK2duQ3dgKh79rQMEYEOoosQlAdOOm3
         eJcDzWfPD2MANUcKmogPpmBP4T5xsR49frkleLiEPf8pifub3Xi4XTA6OaCdbwjIhWRg
         QkC4Tn1ACZ2YvFHQn3IH7X6zCaohBEyYFnim4Q7GEl3+rfWUlACwy2seqTuJN18Odyew
         ephaJEBNT0aktgtLl7eS/OvpbjU8q1++5KGe6Mjpzcs5H6XMP7UHikwsgcbgoeWP6s6T
         NGew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064001; x=1797668801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=KD4xwoqwaJz77beCyLdnd5cdWkIxZ0Lk9MchWkSrrppDYmjKfvfK3RKwEb7yZlLSDI
         nXl8b9ER+APOtI6AiZWisu/ayLOkulKOKAJcWUXYWM1K/YMBwoemfSu6eqAIIvsSB+by
         UaBOe586+bpcIa0E2l+f5VDPYDUbzQcNTNDdmoOzcJAoF450J3EuD+bV7rn+eGwtGVDm
         zAA5nlHN869DkE74Aw0ODUceAO6anNcKph6INLubrg/eRU7Dt2gBa3f+OW9SHLGTFkCo
         sa6SjF4CO2xkWa73hcWBFI+RuBn8iepgJl5XOEPMalApDT/JBR1DnD1jl6ZULEO72wsy
         Jnkw==
X-Forwarded-Encrypted: i=1; AL+hErEKuMdc67xI4gsPyGM7YsxgnzMm68sf/tvvHVrNC7MxDnhaViJhkRtBUyV8uexQ6J10YuHgMUOTiZDN/sY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6n2d+ERfDBSnizoHiVnASQRT3W5xW9PilNGrObMrC51rwC6mX
	xm2X0QTIJTQjcOJDuDW7MWzLKJLUatnBrq1HaD4FTKOVXj/Akpg3nCrc
X-Gm-Gg: AZFdTZdiydimKXsSihAfY+riHNDVXvWIFLqkmvurrMlki3SjYg6UTfNDp8fWGRlWjoh
	z9L5hmjJs5goJIZYNc3LHnIceJqKt14E5qAj3KIQLSGPEl+HPnvyopGt4fuU/QS6Lv4xu7IDZEK
	JVUv031p4C8RQiXV12Mejd/GMQuv7IIUgT/Zi5tK8nK9muiEKlyeVcH2kUVM8ylSE9Kl+VCPg3E
	fLQabq7ZKQTDlxwBukDFdQV/vBGqsp8OEgZOcDwyMngO4ZLZsW9m/u4I8/+2U2HU6waDZiFIZ8u
	K4b2gJd2Td614xuPqsQz5qx9YC/qI0mc0YxwPSbcZKD5vd0/CFBI2HazZpBuXiEHM/olP4cGs3N
	CSoWmZ30nbAtWjoB73EuObbwFqAd16gpVhgqaWrwUizuLuTL+qvVpeubvlRz9nnxfLVfXRumlj9
	8siYqP2egcQ7F0eekiiwWcIy6ww9DvZ9sq9U5VMovoYKPueuGh6KifcWlw4nKizQ/oFiMMCTt0/
	0Ys4BQwznB6dnluq32lB+VTBZMIFQ2YhsJ6jthDYaP/NLzOlRu8IkcPn6hZLdngQRdM6QcLLO9r
	zyZrSuzp9tU67SoVM+uw4vchJQRwkJgQ1xUCw27MU1AIOPH6ih12FaeemcAdewMMJvwT6Venmoq
	hcuJt31c0KIgDo39007knB+8EIrQaDHQ41nmcWCrE
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr189344a91.37.1797064001084;
        Sat, 12 Dec 2026 00:26:41 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat, 12 Dec 2026 16:26:27 +0800
Message-ID: <20261212082629.81478-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
