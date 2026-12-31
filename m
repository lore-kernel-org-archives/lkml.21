Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726504;
	b=Qy2zpNheFn13absS74oSfMiBhYjLMHxuPOOQsuZ0gd8FQFzmyhh1z+JmgMarmz2S1AN7
	 s0RD03PMPqAYGC3S1Ht1NCr7J1AU/oka9ruVhfSAR4zQX6CL35NHEC9x3Cqq00zbOJAlS
	 1bsjUiCJLrnPSjEv7U9z9Sr/VOu3/Tdn2AxxdQlmF1NzC4riu8W6WMrtwFaEIXJBfuvSD
	 IjqJHokMEuJaamNknerwqSHmoxLsYSI7KZuOKxIChpMyaLH/+bO2YUZbZex9Hn1bTq31G
	 UNbnrzJlp0rl2nZSjipNnwxVd0+sykqOhvij0MWuxVMYQvwHFedc88NtDAQ/V0kvJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
	b=barw3r3h4GiLAs65o/ZKGxxguuyIxsqOs6e69jGhu0OtOtLjztvawe4FPwuiu/YwnFLx
	 poHI7QaWbziKkKFgEYID9vFwzgGQZXmA7x3wSuG6acgN64S6yV6w3Wwg/w/1ey4EhLMOg
	 vxJAFVVMYDhoDzBr4jdQNWzStcR6zdYgajKiaUz0+WHnQYu5RKJ3/c57F7moZ5D/zGD5T
	 i0D4DBJpNbORy9f8Q5wYfcnJMjnxqyIoD4WuTpXEuiEtMkw4KnE0LgcSDNZKDUz945AjC
	 GUrf4Jd+mVXn7R/gQdqYINeYPfVeB+GwY3sqRuZfzS8pHLUAcPYt+j5UgIfxVca+dMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXJwS3SM;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD9606A686
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CD9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXJwS3SM
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso5202622a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726503; x=1799331303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=bXJwS3SM80ukAoUI9W+7fcypP9kz8VLj3VgdLrEK+n+H9JWop8pqB1bum5H8niqJ8T
         IZVbw4V4FHbY5WSsgvtx88dAlG5xFvdfTE4PVKR2ES2wmF02PAFfgb94scyGZqwVv8tX
         rc+4eA11E6fb8MJ2Y4YL16BcZXnyt12jGGidI+NU1uAauSDoDxvF3T+gtGjGNDE83lqQ
         Np8xt/xZMjXl51CfrHpSI+VDIf8kcxoVDcAHCWk75Kesfn+SF/JGLUEo3z/TRaWTtRoR
         FgRBVdJ77iXdBCq4ykXEUNgRuaPELZBoiFG/TV7UYo3IRPD0+qWEfGLOQAma1pwzTnDp
         Fo1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726503; x=1799331303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=OqlS8phU4ORIqy3ESSA37FFx6KMlzVNMX0z/EuRO9UhoBYHdl3iQkNSdSwtznQTwI7
         SA1wR/0AlkVP8UMjQMhQCV7q2dTHEpXBKRv4W4hEI0m+PEGFZQP1PpanjTp1XPAoo7RV
         NLlY7Cu1oLLlOqFmKwa0c/eW9mT8Ekrxr148IJTloJoCO5xktE0DA8INfvXlhnXRyZpt
         oDWvgFi0uxb/qHOoZQE5V3HuebGyA7G94QHHkA+uhX7aFE5uVWoGiPJBNmbDv62Zh/vn
         rtIIBxQB3CqzYfnm+x+KfvUI/XhUPwDpAwdQV2pTZIYKZHsDTuLRYxipsfzQ1r6k+MrT
         Y8gw==
X-Forwarded-Encrypted: i=1; AL+hErGSHDbV4xREwneEJJz54tUl8MlgJnoVALcySrDd4F3eL4OVhv7PKXzFgonMlf8fZ0WMBZiuGl9vTfkytYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEErgjVWNXSCHcuT68cTDS7dzjYmSPewG5QAZmvazagIZa9w7O1
	H2Z6wQmffVYDbLhnJ7ZSH+XHeNDbUyPfVpB1C6PLUGolJ/Q70/1Hj8i4
X-Gm-Gg: AZFdTZd1PWf3wkoZDR3wvSUmPIeC92KvjRhkkQ5pyDqSHG45JW804BIdoza0r0l3GiT
	6R4tTjMFaQJwWxLhFSV5CzwhiOg3bdNlDrtmZvjMI+NHMMpM2lwUlBKztJXIGiepOeQDLiWRMxC
	5hksUH76uicz70wsOz1Rgdz3rtLvaMwY4RVPcZAdbVncZxkdGBrPNpmqfbHt5AMv6DsPAIl7Enm
	6iz3AtuTJI1HUaMZj0kSDIzIqBGxB9hEg0FZ55ozdLbpa8fmJWulgR0/Dzj9Jdov7xXoTNogNNN
	7+Zc4CTV7aExEJ2H9uGSdCb/e3ZkYqnDRQ5hng24ML/edOPUt9pORVYSRFde2g/AvdMsSifW1er
	WuuuqZd4zLlo1Byrhgi97WYVK3UVidTS/mRPMPHaQLPv7dEz5IhVa5tGdV14ZTc1jI/uGB3wWDC
	0cOU48+5mZ+N+RsV5cuPySJcd0UKSvP/l7NNhActuv24BjrQZhqldNf08q3TXMO47wclbx6xCjN
	EyE+e1Y1M0syq/v599ae60x1jYY9EaTBWdbBOwNRSRCAiCPdUf5jfGqPDatDy1hpodNv0o98JGE
	DwZFnYaTis4uzh0b4P7lXl66F8vw555RHmZFpiTe2RiqyfkslI05RpT0arwjfKW4XgsLm+8nk6z
	8yaGQtcgfSZxbrSFiLrx2854bLPiF/agXkkyrcQ4RGuCyfg==
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr23801211a91.36.1798726503548;
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:53 +0800
Message-ID: <20261231141254.3381544-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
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

Add compatible string for Facebook Baliisland BMC based on AST2600.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index 0c53ed2bf420..2522bdc0dc4b 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -86,6 +86,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0

