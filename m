Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581463;
	b=R9rVIysO/Ldbl3wKUzwytjAiI/IOOs+R/n3uQ4p/y23F2Bq65WqytBlhG7t3EnXUUsE3
	 SN1/bfghMqmqOYShHUQE+uJbjC7Mm7cybnAPKMVVvTwiL+gAxA/xrn2Jw00ekJRIQ120j
	 GLcUyPCXv2u7hwf2UPiuJnH8sHYQgfsXrqKbFi8k0V21+DV0BiZrxYPd4BxSMoGDziA/n
	 EegJiYhWm3rebHnU2G2ZN2RFeVuNgHvWvD1v6z6peEpgvdrqiYRY+vkqvQqwUJtUra203
	 7ORXNd8/6Z3heX5mjoPISNvmkzQ9LU0/4gpX7AM5Kj3J2C3aPCTFH/L2+Fn4HL/tajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
	b=40+RXdh+F/7JA08NEGE6NL3aolDjgHE3DGhdhh5vmJm+9oHpGH0JmfaV2Ih18kvSgQIR
	 07lNbsxB1UIFb5fTxh8iNcRBo3T6OCJA320yfrDjYcuQBdPGmEZ/n1cWmjFDJ42MpwElW
	 SgKc+GTJXFsUrPAyLbiJUaXRWUfaMf7o1lge8ue/e+vRx+IjT87rZlvY66kf6boJmwV9I
	 +4lhMGWO/TUXZNLGYU3+1bH0Erk9xkYcKlKsVioAzNgBWjM5buzwpkNFhzluty/jq7gK/
	 5t/WwhgW0aklGtF04q8LbcYOhMKNfi0Rpag8VJqvuHWKi9NOum81jvNIKcBNRxl4gzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE49606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so3905401eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581461; x=1797186261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=zB2Q+XmEKe0VPECOND4Z8qdd/hgVZtiqG9iqOgMAp93m1qq2JbpOLWsyYQ56e7WKNq
         3F5ZDwmDTkb3uBwuR9QVJ6Tx6mNEbunziV4sEUZUpnJ8loVnpwKg7p/gFY8XwG52BPlJ
         EWHXSipAgesFnicTleLI2YxI51ujRNwVzVMxKTG6eEcIIgr/bbd1x9uRZLI7m7ggRKGv
         Wr8Du7HsZfqBKdNu3pxEI1xHWl9VgJjULRlJdAhc0nzFDxFGPo18dsJQWwvu7Lhon7Yf
         a72JqrR5X6Id6lFQP4Ew+e1jhMiBgdJAo5MFgM4mK5Ebzqn8lA91llQEDx4IM1yigNCf
         eoiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581461; x=1797186261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=KExqYwPWvYvHH4fkDz7ioRmOKt+a2f3n4LWPH0PbNp9qNHtrj2m6ijAZFXilDpS5sJ
         +jHijOrGRz4xoVKhDjmBjet2H7gRRi+xQ+VnSFsIXmOBYEwa/wdVw26rclq755pPfQQa
         MQXP7mWpIWxRTcaFh39JfAEmf84NBA68A4sVjR33gli3YvjUEBnkwr7W36i3N+01MFE7
         pJVDGaYNaVZG08xPWLmQTUi6/2zxC2PkQlaGw/YSO3G3hh2v8lJL7e7tp7faX7qvLbmr
         8+2iorbHsYrpc08950tRPTQL+6zc8xeWsE1Yx0LrXfTpsoFh8sIy6a7e2jfP2ZQ6bPi9
         ZDtw==
X-Forwarded-Encrypted: i=1; AL+hErEZFbIjWO8MBRY+59c/N1+D27C2TbtsLi3eO0vC3kEyCkQ3079C5W0DeTcso2agM3zEU7hb+tdiPEvMJhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKJuk08SbXrgOly4T5PjDscTm3DwcnxQHk2W3B4rCHT9el50dP
	LCl0Y5ssikiRN+PO48kCQYmrdFxTXbT446O2doiWxdplOixJ+Z7vugLN
X-Gm-Gg: AZFdTZcsFFTPDLT4Q3BT34sZl/00GNwjmlSZ+zvL9dECsooGSFVktDXHMAKQOndXZNd
	rOlgW5VKmS0hZdIWC05LCSFuLzAN3GlfbWq0ykeCw1O5t1xesAZGyMGhbI3lTSvxuNU9+BOHl1K
	BKlZ1X9XndYX0/3LRgikOqeRkx8V0V1aVSm5gIWQZT1UJTHiYQgDoKQ0GvYJT5LRThK7XDO+xRW
	jIKxnYW3qrdwgvV8Stx4A7EbdRvXloy/j7FTYqhiXvKtd+9SpenZgjPQZS8exawayk2c4zXTpxx
	Nk95DtokLeR2O9bexF6u3+DoVO9EV/HQ8q8PtLRJrwev59V+6rnBj0hvsB4TroROlkxIuJIhLNH
	NDEQQGQ2OeROmn0hb8IGVS2mpjarq6qFm4WU5zDuzLXOk3XvT299OuD4vqLhABRGQSND80xjfik
	YEs70qzSIlr9xikX6R2ZZDAStFGWHeczUFRZ2Kq0ZutfOCdp7vJ5H61zb2NI2EudOWPikKk6SMX
	o9fZhj2et6pbwJxi60N1Rv8OMHLF59HiuGIAF1ArDkCqsNn3ECLA78MndG6Y5wNWMHnasOeciOs
	8+jGRBP/gVvsDXlKdQmfd+h5FOpMNrHNlDZJyzMiKBrqcRM=
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr8857530eec.23.1796581461450;
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 1/6] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun,  6 Dec 2026 23:52:59 +0530
Message-ID: <20261206182304.105150-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..ab46a828f9af 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3

