Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916470;
	b=Icg5A2WZxOmi7G06baoEGGvmOr955Ubb26TvWRiKaGFdzKIdNuFBGL0pyi/MnKXEnEwS
	 13xNLucIT7djXSFeSZl2m+ffndz2cglRKcCNr6M7625Ff5Ra1T8Zg+197Mu0z3TMylkcK
	 UhQyLSNqd+aYGEDAMC80JYBj9tLW/EnCZM3aMOF+S7jMg4X5EGJuQg9PUM97dgVVRmGqr
	 ikUBV4EDbcK8EtfwxiJGV35EKVb8O96UUAr7h7mltdkasULOgcxo34DUbyqtmGetdx9et
	 XLSRCzdynC1VXTyepYUrk8xTlUgR/ivhdT7eU3MmDryJPDGRplkr+E+jO3I/ZIvZQ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
	b=STNJ6FlEmnfKMREUMG0aL564aN5OOYXYaLSUPaABL2zAcKT3Da9U+8LYMQwIdbOSlZTj
	 sZIrWETyyLQEz2/KGZaI3eCTcmi4oZUneoNjnAvKoPe127NFtDSDPgI1JKUfKBlrD+Lh5
	 e+IxpIskfYSUXx/0cjVwFizkMTEN39VENb9pr8JnUSvbTeqmNhI1DEy5nPFkZ+zvJpHZF
	 srOrvOaYdZaJqZQhi+6qTKohuL7KEV6MTgR/LeQv69tDEQxN/RXZP1Zxx34Zkph+PdDm0
	 cHUgFknUFLCDEQOVw/MbMiAdmb9atFU5Hgw6LbZVHIRy+sJX1zt8oSO++jfDRDkO0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8C3uXS;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D457D606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D457D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8C3uXS
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04ad2c46dso15518935ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916469; x=1797521269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=PG8C3uXSdSxQXbLd8rDzY9Ju+d5I4aoxiBuOoxBDhOwTHuUSub7ktmnWPH9MzncpRL
         RaQ1iTG1/SUy+XS9lhaPORF1GqPKISWZW1SfsCkVbbWbRAP1s3t+8h795U7ZDDKCfSNj
         7UbLKwocETOWMATLvy8dzKKSfZ6c820dk+YeKejjX2Iz23tII8jP/qXl46ragtXEb59f
         eKHEKCOOJcsenv176sI43QIdhbGOkhRXIzSfDy1jy9vpvtg6Iky7PTFeTq8Ib/9mxgKN
         pI2OvdsOlkctA6spLt+kOwRRnyKVdFYqMlsH5MhIvUw7L2ewMN4FEp6e5+4rCIihQ7h6
         uqpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916469; x=1797521269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=UzNRVFYE6AonyJkj9g927yd/wyRdjwhkDdXQPRJxqwfN/QIueyR1AYxszxbNHXhnrh
         CrmNxBx+5GKtiKgL/Cprz6xIYXPgm/Pa3Xe1598wM1b0aBTFdkECZkA04pjuY175mAwy
         oGTZ89Yqj1bWkDyhSxaB/FdPRPxLv5ojh2OxcFVc86CWdxVrb8yf3Nxg5duA6eaIF+/N
         ZXcf4KXNWt8mLOj9XEK4YNyimpzMRzSpo+v+aSYbwfJGltI6iungN7pUZjQhyOFvq3kS
         faIYrsffNUzRdGktqVCwq3m7mhf5a484qJnmAftgAdh/Wtq0F74gB5N/ekuENmFeEqVy
         KmwQ==
X-Forwarded-Encrypted: i=1; AL+hErEUZZe0g5Z9KPBnsupBkrVZ9HWj6NLKOj5MUN+41lRHdiUDL6V6LY1aPksYu7IFtBq5nULnqcciX7mkRdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcGWhVc2xJk5iZYVlrJJ2QACtwrrd/PWsFQZgkH/mPVTXnoDK0
	ScG3P3XtMYz5WFleWIjqwwzY7Htx8q9O318L2lhYk8ouH5LSprVU93cC
X-Gm-Gg: AZFdTZcHfYSG2neTXaCLdi6kZIm/uDtP1JcATrSD//zcCLUD4y/pO38Bh7bhqG3UK71
	TFtLeAwhnnjhZ8GR2s+7f7Dwk83lm23n+iDfTjOxTfrrgaEQ9rAPqnmcOQgGjMZ4yoFaEQLG3hw
	qnqqHXWHIirnal94gPUkdj0OIIpn9BNRF3jVcPlhMxdY351TN6/0vl2YDWw3WFgjdDz/sB+SDye
	9oPkPawqZuChUJgr8ACOEr7TJsKqLWcCeso/34IOk1UKzDvX3DRYBUfa11RTt3j6i4rgAHzJMdP
	EF66m0etDgMnnOJJzNZobPOKJNLZYau676QFDV53un31xAnUZWBTKJfGRuE29FVTqE7iwBZMtRp
	1s9eTFOKpikI3ibUAMH9KH4+XOl07YxhPav1yjmwK2l1uyXheJ9REQSDEaajMOkP5Nso/5pj4CT
	4mqCR+W2xbPAOsOpzYsBsb1H0InHjc/sEJlAzxZj7clwjvNz6ueeSvLMsVPQxc7roIXGtjzVSci
	/0N1bTiwfw5vBiFVqbMEjHbKr6bSx7vtF5zMx51IrDYVS8TkDg7DkSfIj6eRFT+fNQzGs8qu1vD
	N/fmpOUjwucWIQrrDaN7NpE=
X-Received: by 2002:a17:902:c403:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f42c421e79mr72409245ad.12.1796916469066;
        Thu, 10 Dec 2026 07:27:49 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:48 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Thu, 10 Dec 2026 23:27:23 +0800
Message-ID: <20261210152731.95070-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..374568acb2c74 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.47.3

