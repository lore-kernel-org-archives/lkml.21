Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885840;
	b=Jc3HN9PugzCfHWlBndVOMHz4ZMfDoaRs6mN3fqBlgqnU2Whg5dRzcG9kRlhwKvpwJJRK
	 3uOQKV+9iwE5NhIIEoh5WAaFZOKoLI/1uwWrJVj9sAXkK2OzGpjhpn2XaWg2ckuLchcVm
	 YrhrmHJ6xsM5ayF165ECzXCTagz4g996mSO9GkX3OZPDrIq9wyE8bQxw1JMpMrOEUS45g
	 DqOKu2vps57t1I9RG82ifHV4g5j6sJGxkbltHXwt9MWMSvnclEMUg1Kg23kWUuyPwY4iQ
	 LzN+tFsT6kjsLfciA4k1HSn/csQ+HWIDeZhHS6cqixwXkxMn7BbiK62TJ40huhDKsaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
	b=5GVqowJOAFbqGLFWnoSxBAaTHDZJezI0OnC3WCQdT/ndoKqIg8xLmiaW1CfjtVCdm7kr
	 8PZkJgoMJ/lcUzBzVdyXpDMVWtDI9dgEXnv8CvJJoIF/EXn6FlNDQr61vVJlQkTT/MBlY
	 uu0XBwrEjwAiRb7DKhA2yBHTc1635/1sJoRfopLU4n3rrS4cNMDToFAd/xe4H7ApIkbVP
	 y52kICgTzvykcZKGaI8682qKNPFJH0RwQ9RjST3TCBsXErY2aKZMG59k5dJ/LVKYurnWj
	 AVPTFSNCKUvzc1sS5f2u2O0/ZbGjPfdhNjpgtEsEm/RYy5vTPgKt9Z+sNK101TgG4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhywl1Ww;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4E0606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D4E0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhywl1Ww
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1897021easo79797a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885839; x=1797490639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
        b=qhywl1WwUu0Ep2Gy9lbcvyndFme8c+0gdtQz89jSkDr6s0RgWlRSkHUTicM08acBnP
         ZF/oW58aQIqHCC5zbR6OppbPOQS/j5EcBCaYvtTdjpQgYPg+6+mNhER7SIQeRZwotx8H
         /bGHzdGoa/Al/HVyHHOQE/bi+4iiK4NHw2DfxygpOEyPGNQjGnx1xzlyDSRHaXD6VAef
         oD3vp+RozAZnVDAFHvogIkUj3WaGvTpFbMlLxSgCvo9wDIXdEySiqblmuYhDl3GwVP5+
         IuqvDVuEf6qrLh6hLrHfO2XIfyFwDBp8joxtAg3aHluJopxwF2Kw8aaMBvxrxqdRKyUd
         QOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885839; x=1797490639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
        b=b1QL4D/ISdKUHJjauDm0eqlycDM8vo2jWsMzMXCXn7i565SE3ZLqJRCkUMJUGem6dn
         DMJG5LyW0zs5qWFkwrQ68H5EvK826hnlR1Dk4iHE4qyZQE6nccZPXZ5kAfyjb2OJfGOp
         ztwC3nAiEBgLN18/m7oh/Xuo1tgHON+yk+mXDkmVm1X7ZDye356SL5KY1HxKJWoZ0cLv
         z/8Dsik0mjSdufgXlCegPldz1j8Cr/UKKBvud28EU2339xKNbyl4tDk4m8iaitjBdo7D
         UcgqCz9naYRZVYODWy6wALzPcf0lHYNCXLly0ooq03lmn35B6qtDkacHQax3wN/8xNyv
         b2SQ==
X-Forwarded-Encrypted: i=1; AL+hErFvzcUsHubEXj8LI/FgTDWDdXK3bh8ccjvfrGLHTHdrGKXjGgVAZMJC87C4/dOaAIl35GYC6MCZd5Rpv7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVSRve3cyCYBOBhjOUnaMkKgS7GSE2LYUfPzpW0baG3Fw+rJAO
	pr1CroMrRRlPUD9Cu0LULmuV7hPONnysNxDWZ/655BP0m70fgdju2Mt6
X-Gm-Gg: AZFdTZed2HTInInVEW2og3tqOK+/Mjft9BWQClPCMSIPXfztBqhN9kBcYMWUryvPLdz
	UOkbcF4H7sp4pkK79os9VWhuBL63e//Q9p+RAliwAE2iJKPls8VW3dIxyof3kenvq5AG7UYXuTS
	zHv0RInquV3XEFWrC/YRigTCA0Bfk60muqdY5Enim2es8pJMD5Q66J/PRrsflschvnLzgj+Zuqp
	rS6R779nNHBg6YnCLkqbzOhc5d3k82xdFST2XImQ95kxhGT+UuEWN95XbadHIpVe5VvijsDMMzz
	9cSpUBaAtznVZToRsEdfTx+pAcWgwGMwRLp8BCXelsWIE31q90xoEB+ttF16G8jIW5IuCpUt/Cb
	PSs1urrREXNTiZ0CpQE/gjuolt5B+4cNZS9zXNc//jhyB4VlfDnVzB+Xi/HW30WT7mqhxovMFuG
	zDxtic1XtTJUwGDarsdo8gRIh+99J09xHjDhpfCySqIzZlUrLG/NB7qa3LqEFDca/VfsOPZubQz
	eciA/pczt+u3YoS3owvQY7CmAVyEnuomvPFMf6qzavyRhkBSshLL6SLZBDNM16O1mOZlUzokq9M
	/qrOADTGFR04n4hOgq9Tyh5CiU8vl3pz/JwKYN6hsS9mZcaFiVjPCXlIxbE=
X-Received: by 2002:a17:90b:4c87:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b86f4e69d0mr5292841a91.52.1796885839353;
        Wed, 09 Dec 2026 22:57:19 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:57:18 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v4 1/2] dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-dma-2.03a
Date: Thu, 10 Dec 2026 14:55:12 +0800
Message-Id: <20261210065513.429109-2-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065513.429109-1-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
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

Add the snps,axi-dma-2.03a compatible for the 2.03a IP, which carries
the CHx_CFG SRC/DST_OSR_LMT fields absent from the 1.01a register map.

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
index bfd6d67a98e6..c9af4d3e00c4 100644
--- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
+++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
@@ -41,6 +41,7 @@ properties:
     oneOf:
       - enum:
           - snps,axi-dma-1.01a
+          - snps,axi-dma-2.03a
           - intel,kmb-axi-dma
           - starfive,jh7110-axi-dma
           - starfive,jh8100-axi-dma
-- 
2.34.1

