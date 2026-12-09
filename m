Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826030;
	b=gJ7dKFenboasJR0wyF2GoaOPzCq4DhrgpJrU4kG8y1jMJq1+4J2DKFQ76zdixc9dwgHo
	 P7wyk0qzbajsAHtSe9zX1oLs7iB0Po9/7ySoIyIak38iZS+dwG5QsBtdUpa6v1J48DsK4
	 qxePxfXFpuoVMdvJGd0HEYV5ME3Bhn76EMM6ovLP2oT1w0B+xjit/bT7S6mBF2TWav+km
	 rulcP8a5D63pBYtBPK7ubVlTts+V3SKv4qw4/l0HhWg1QnwRyVoMs/Q7Gbq/pMgLzbR+5
	 ChOG/U+11h5hjHND7rwx/jD3zNRcageESb0fLp6zybToyJ4tltgfIXNYq/isfP03OtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
	b=xo5oPHaU/Y68QeRGDM96JrphqeK99j35+uB+dqTdaWEFJP/y4XwBkLkwjfhWr71fk4/A
	 mSMcfIn3SIcXShE6k2gcnFDKaPaRNW9XB/l6du35LCHyHPyliokwczwVEMs8S8wWlksJM
	 IvX6KZnG+nB+H6kihKEv4x2mTu/qdeK7doeNLP8GEyWfawLIf0FPQuOeIsmn4ZZ7SHxww
	 FnLdXfzYYvUAM5N4GTTO6N5eC1jaYXyB8iN6LBvvSn3fkfwqKBgysErhMDgmbLxvY89Ar
	 Ct8ELoMAn34uoJqd+5n5J/YofSZdxV5ljzZX4CbDiux/infhjz19REwPXE5gYCKWpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+DpH5Nd;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE41606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE41606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+DpH5Nd
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1218163a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826029; x=1797430829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=H+DpH5NdAPkqPIcS390NDwT1GO7oOjv+CcvNF96XkkEqCngEHPZ0yXlI9TecEv2Cym
         96kpfDEVgCxu9PPmVvwNLOBrL09by6l8DGZHpmOCWb6o81rwMqGqBjxGLLorDA2p7Pmq
         unGttGBitlj3JFaPkBGew6voiNDwGgCPAjh3RVKevCwEOLfvnf7X+9WkMn2B0KjQ/sQf
         S6I2I4E7TKhZTS3DKj6V2r7FIPNQ9pQ7wXCfJ+RJAApTaoPmwgbf8b51XPaRtZvbo/fJ
         zK5QzvN+slZA1Zq4AW/9JU5XdjkWj+vh7QJmvQGsP4zTBUY/3qvO4zetky0W6a6Doeqt
         cycg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826029; x=1797430829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=CEZL+/MtY4AwiZH7U2dkdxEJRhoO6fStbqsTs7En9ZqHeeiYgVVpMyMRugbmBv0WYU
         Oa4SUFIHQ6NU2rzo5JP15e+ywjGPC9ZMcmp3IGESlQe/B5+GFeSgz6s29pPPDsG4ERnI
         1wykyus6BT50vz0deh+mIvSAHed5rSDj/1j+CZs18nSad+dFhNMd50sdPOkJRhI4vIzJ
         blw7S8lRvGKEE/XWF9INAubdlEPBF39FnzkYCAHbzWRqgbXfga4KAHWjzqu+IfoQe+Do
         s3AMHAEli/WdN/03QMw+IxwNBkGeBVCjuL1JQlxo/G+S1U/YllGuy1agJUVLXXDACGmR
         5+PA==
X-Forwarded-Encrypted: i=1; AL+hErExkCwfcRU4FxNrpPQRv9YiT+neFUTcuvzPumRGfhmDDV3EI8/cPA4IAz7BGSJs+2SMkwXpDrr/7w1Pr84=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk+YCw9AOKgvCfhoS1nOFvKiJts5PfD0UOUdNo5hP4ZhCkA99V
	fkzSVeRX6HNa7ysoeWsaOSw+GEAnwQOX4Q89l6cKy791e7kAWyDinfBV
X-Gm-Gg: AZFdTZfam7bHSog/NGPAAVLbP7PxB23Zo98H0A2wF6+Mv1juU/MyF3Cjl2yjPXAu1Jp
	DBUgrKwmk3o9Mh1drXHNgU8onZ6MEtKeKa6pvLoxUda5kWtm1P3xQ6tnS/Li+XM5M1E3DIBJQ4X
	bSPPt2MdCbQH+4GmdviLYzfgSd2Vqgv2MBuhVHQh95RRuFyWR1OZw6XQd+an2a3p9REwKlkYRMn
	EnaOz8Fb/52OlCqIU6NO5QJw3ZtVMhhMAm6CaB93A2npnjAa8kZApGs9bDSlrAQezC8JjN+lwrV
	EmIqGTfDJoPgSMHIRHVkpTfXHXR7ktAUlkP19Y5LwA8/Qzvijxpf4DNwzor8uAtv6+O2RfwrGrV
	rCFgjctZY3L7yEDxR5HYI4geTl8WrPBA+XWL5ar8htveFwg4aeviQW4U3Xcq28iZvnGAHxfqrqs
	DDxMu1837ofLYuHy7XbuDxurLmAFRdV4rRcvHlXt+dlmprgf+lEMpOuYkkIc9AqP7CeLTr4Dx4m
	h8gXhyJx17y/qWfMKGldKGsy3sA/JGgHoOR7ZW/YHbVJKRX/PIwJdG/+TSnpXrxGZzHAzJ0A8ZI
	R/m7JdsmmUy3PtcPJBSfWVDtc2FPSM440FjW92sErLfPj1i5z8xtsG7FuBo03bnjpFqtsNVI3F0
	=
X-Received: by 2002:a17:90b:3848:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b86f3494cbmr2231475a91.24.1796826027959;
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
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
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Wed,  9 Dec 2026 22:20:13 +0800
Message-ID: <20261209142015.722249-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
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
