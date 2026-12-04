Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397062;
	b=rZVpsK0U2kdspc3zDHQufXGnTv8Z+NPE/L1Y0wY5wOinziu/nSjkom/NiDBDTlg5uuDe
	 A/TxDrYHIdygKqqliaH9sEvuF7ghqSKHfq/f2auPOwf1h0ku7P+6JsUWk0+9TzUsnGfKZ
	 fzikcaP7dYWW/7gnBedwObVOChIcgkx3qEgeFJteWI8asMhUU5+v3/A5qw3clu+tg9o0D
	 6tfuHYKpN7QIfe6IYht4PmBT5TkyMJ/bdbGiT2Hu6TIKlKhtYuWt/4/3LAmV5jNuR/t5D
	 1OKKjD3Vw2uyEd+8V5Wh2XS9O8cUwkqVQcmkQ9PjJZCQOLAv278GSrgcjxGH72qfnow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
	b=SIE3JHy8kX+24/n2AiWxOzbkDHO143fNnTiuhn6gRu7KYZcl8LadmaF9CGQkRoyEZUXx
	 DXqJ5jraJxukTNeYckt3q4nyRPvuEdjb10iGbO8HFyjZThHlEFgPeen7gbK4u4eP0uxLC
	 Pq7luAKdy7u9K657J0vqyDvWE91LPSc0q1emv0f6BmuFI3DhvlUXRR4mU92NAyWn3rnw/
	 xEcfVgYuVhnNSuh87r4NnM+GHj1M4yE7b51rxefbxVRccJiXcY8wvq3ZWAV6iZcGEX1D6
	 Cfbe+8+kWwxAW+s1yRQru7nTcibSRTKsyObXCkbt2rxNqG6DD8oxIqSdydlWTU4bdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s8/bhoGc";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F62606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F62606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8/bhoGc
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c525912ac21so190674566b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397060; x=1797001860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=s8/bhoGcGB+6ys8aRbETYRXNijO35dCVN8S0g7d1FUzSoOMpyETw14QzS57cIPz7ws
         WfR5kxvO6P9LSf6Yav5JEPwjo4gE+dLLiwk/cMRxNHnAtcBoeFnfLf/BJFQs/g/MbzFO
         xWgGXQCup/VTNyXBrWmwqCnI2hZ+0O92qAMpXgQl/B4LoGAcuys0zYBAVlMf3xzadU6y
         ZdY9UhsMxfqRruecFNZ6U1o9rysHvTkDHZ5BM1XcgDe6fuFvfR+bUIXIbM462tfKtoJI
         TpVivKoeIgUlYA8NtRxNijojxOflc+yGijtyPK4TPqq9zJWrVHMcCuyPk/+YI70Ou8a1
         LViA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397060; x=1797001860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=1uqFkbZsAcEUdNh1tni/K+8JFnU6PnwqfOhwDnTAckcbX37tmv+Sm2qW11MhjtgC2Q
         FbAOj0CA1z786Xs0bSRcdtveIosSsfRRRr2xkC7Y4qvQL+BMnqzXcA46BujwwPZgjklk
         shQa7XD/DnqwpSubA7v+WVp8LKpw9KDEv9xliLs/a1FeNL+gU8BTEa5FBX+E7CdUJ866
         ryryzG28wqFNMNcCQcRD5jeiK+0pvtaXNlMLv/HT15ikU46YCwGT+F7lPU73sPEmkeTV
         jSChO/hJIwWe0we/2znLfRkCAhSjl2iIwyn3QPAxo3CFAROhNTAD+GlMj4iPxLkMpdFl
         rqzA==
X-Forwarded-Encrypted: i=1; AL+hErEvcLrFfFxj5fgzsog6ItzNOk4ovGHQgRnMQ8WJKQfP7mhicXwPVHN3u0+8KkHSNxRI5TZPa0+w5IRUWAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aOEsOy2DaGjtWq0Wm6SzPsZTgj3MCqoJnqNOFuh7GdnkYPjBO
	ypHaMFIkxe2ykxgm62gttsP4+ZToEmPMFd85AqkpPdbtBZz3bBGRP6s3
X-Gm-Gg: AZFdTZeH5GpvvM73UrRaqOIsvcsJvDCEKR3GHZ27/d2fwob2j4dfLc+duQnJUmNZrWM
	tHddz0oiwT0V1XgR8zQVneLeGNzDTwDurdqn4eo/+KePFTIkgKb9dsbOcs6+KZSqtYOZU3WKIv2
	wKsnwEWaElIQub4iYiZoRNkUUllLgH+VjPGkU8IqAgw1fEAiqb+bBDBx62r8eEDJgJXcsKC5gIu
	5alNKVh4RU6GTxVSvGImUapz+GtTy5vljY1A+Go8L47ysjX+hiD0i+mhTyfMe6JPpFTj5C/v6Bc
	6tdhvL6fVwDQwf2ylwVIJ4Utc/UnkZJLTxuKRrmAdg5LWKcoxLdNkHC1K/eiGdcpZdQCyFT/faK
	WYfxpjuJpoYLephXlrsLWG9eP1l7U4OJHQXK6aom09gU0A/7MUck+CVmjFJHQ4Kz2NEN8cxozL+
	h1l62gn4/wyTtpLFAwKBz3cqbxmf1FL9XAcdMJMfaRrJVd9sCuq+9fujIM1NPOI8mgqWT7J6cmQ
	wNWCHsl0jZ7c+M04ff28nIzwSrOh0S3UbAywtMyeJdR6tYTmS+M+Bd3Fyr5LGotCY90XeiK61lX
	S8niQHdf+KbDrP0trwDhd3oW8TdNn6X3fNMNTaCrd29QH54i
X-Received: by 2002:a17:906:ba97:b0:c24:4128:c19f with SMTP id a640c23a62f3a-c5262489860mr172850066b.11.1796397060030;
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b438430sm128254266b.70.2026.12.04.07.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:59 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 1/6] dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
Date: Fri,  4 Dec 2026 16:10:47 +0100
Message-ID: <20261204151052.393800-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

CFE on BCMBCA Cortex-A7 SoCs (e.g. BCM47622) has no PSCI. Add the
enable-method used by the Broadcom device trees for these SoCs.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70d..53cea935e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -263,6 +263,7 @@ properties:
           - amlogic,meson8b-smp
           - arm,realview-smp
           - aspeed,ast2600-smp
+          - brcm,bca-smp
           - brcm,bcm11351-cpu-method
           - brcm,bcm23550
           - brcm,bcm2836-smp
-- 
2.56.1

