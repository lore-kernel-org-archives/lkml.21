Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397065;
	b=wu6x/4FtDU5CHjwvslqcst1k+2hQcc5krDuA6NsGN8lbVX2+06VSTz73FufiUNKeEewL
	 Ky08wU0VfEgBuJ3LavUBDpsk/gvEMlydmKIvm3jGxcjhBN8TaeUeByIVwwTAfnQhSUZfQ
	 gYp1qHJEV4RbP5pG+1ogKWjPOd6PBtnzPnTXoEcB6ctkuqEnHa0D5W9N4YaNdl8luNy1L
	 oUWTOeSQViSbpSqGW89zTzMGF0PBd+I36WlW9+QOtqGIHEV/9mwQwFanJm82CnYY6+MwU
	 YKkYz++dy1KuFvDBnPYht+FM4HRGM86uj5DcmlmJLidz4PBgLIgjjFPKIqnLRBg6WcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
	b=4SxrLi3swTIeQC/SQBk/owxURC9WWvqqU9CKFGdirearO/wf1OGcApSE15SZFY0RhDY8
	 0zUj66OPsEtju9F5FkeHDM4EUBPceriQ2KeEtII6JgIeDx8DWziei1pd0Icw5sTwhxrGo
	 8ME8WUXmBx3vZMPhRDkm0V38npejcVTlUDJdd40R18vxd6/+UcOvnFXMY+3Noy5a34fBW
	 EPS+QZJEki49/vjjB0qWGnPmEc9wGghj420pqssSq5Z294h7Q76YIwZJ2HV6yl8klAqJ+
	 ZNJhzIobrdbWhLE1KorlHq4bckJtayBCrrgb47qilsThaXmEf1NA2CRE2ORi1OPDDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Saf6ZGrg;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34058606A6A1
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34058606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Saf6ZGrg
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5272b99fabso48897566b.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397064; x=1797001864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=Saf6ZGrgd+DZT1O2JHjq2bZW026yMpiDBxEnVH6AsfDsUowBM1nvkz1Q4fhzmThJm0
         mdeSsg8WT4IGNV7PQhAUuxWi9qgCNoIXyBKtT5OEzGfFIieqCv9df3nYARopj1aL4oWR
         H/DlR1bZN4/Q4QUi62CsD1pUCV+UsnoyEDg8qcDJh9HK3x4CF8EGR7UiGfAfBje/+IxE
         BKdAPuaWJn9Rudw5Lhm07B4yM42gg4F13guBm0S+yMuAVeqXThB8EwnUPXH8NpFrWio8
         rfLQwNbUN74cHCUZoZIdvWt9xvKUyXG5ajdfGm5iWZwBcfcGnaLnXXckvvKroEMAuYRT
         nTbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397064; x=1797001864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=bnF2OOA7IVRjtUptDPR5SxjxuzpPYMfKPPqkHyx+seaTVgjgVl8yLGjcoXEkilt/rG
         AsDK2Zqsjr99tt5byHd4bJ57FzT+8tj0J49IobD260K5c5PJb6JxX+4k1R4A0FCySdh3
         4z0PeQNxRRlqnvRk/xmcvJC4Aj7USXCZQoyNjsV1CJMSv8f8DR9LUxISdjsJnDHa4rme
         3EzR1jnJBOqLXms6TgQd610Ul2Iy72usrTpuXI3mE3VKdxqc3lqvtKTTcORX/xfWmaoZ
         4WLF0+YFw5TVIZdT3tZeu9XBOgPhsPOyeWYZUtJ9GqbciHMfLl8pGfk32R1KTtr8f5n+
         14XA==
X-Forwarded-Encrypted: i=1; AL+hErFJjA5ZJLGgnY0nCWJF3UF7eB+3hA3x0xwynWlslqI8TQ7UNUOs1mHjo9CcOvruGInKbNEPGbbpGvmsy88=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M8x01CK9EZQarDRvbmzFBuJ+RT9KyoAOBj6dan4gk3ehTVn3U
	vp91xNXzFgbGP599zKmhaAkC4YgczD0CYdvAJ61uFhp+QSWz4ZRnF635
X-Gm-Gg: AZFdTZf1OkZMdxwUeEB0NxUHqTSXTtLKcXdk1ep/Udl8AL2jfp49hfBvJZ8FcvHqiAU
	VIRswJ6UJEfiB+UhNMf5/dxoEsne8pv3VJ0f5T3lHBvdN+qjAN9zQPd7AcvvAoR0H13YleLU22w
	MQZxg1gSH6uUU5sqWNlve3aK3cnBwkHJjE5knEcaFoh55Rbps746GCG83+w7XG1CkuVF8vwDdKP
	woweRMCbcovm2x/dp9nWAdZP6Mp6jjRJK1XLGtGZ+ATL7AoigCFAViy/tv6eqPiWqJ02zjfJfDf
	ICZNyoRwdYXCooSd8ZT9W3ZNtL25e/bB6Lj4euhYBalIRi8Ay4Xipgl8b8HwY5H+/JSokpyG+yc
	In3xaYFqxh1B0IRS8bvrQSBiu9E+G3wX7UBO+0927bPS9Zv1rzLjv9clUHXR27G9D3qEJCwhvNb
	pf8zN64oLiod9Vdf4yZ1Y+u8RQskz66loj0YhlGB5mHpFSKsx/Vrgl0phFx+zoZ5XUuWi11lsy6
	CiOXwwIGRqYBYx3XPwqj2AwDx7P1qopfhzyXczWZB23tknxB82jPpcOPiOozWdDr5BD8sOlJTMY
	5SSMkQJnQ/pKk1Ga23EeM6qF925C
X-Received: by 2002:a17:906:4789:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c5261b3b04bmr159667366b.2.1796397063599;
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527089f2e6sm55002666b.87.2026.12.04.07.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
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
Subject: [RFC PATCH 5/6] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:51 +0100
Message-ID: <20261204151052.393800-6-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420..3d957de74 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,6 +25,7 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
           - const: brcm,bcm47622
           - const: brcm,bcmbca
-- 
2.56.1

