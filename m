Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265967;
	b=j3q3RjS26bRhMuxajy8c83rCToZYiuni+nGLglNieX8Gyc3FRcSg3EGiYE4rZVWWO3av
	 ENFq0PuTUfGbKcAZ97B4ppoA8qXL4qMjKQBOiPHv6ueIchKbTj+34XwGMvmrqjXoTMwZs
	 HSWTfSWiovYKHscH90QLEWkG/CkHhdQnbtZqt48n2svH3EKVMbMnqWp9x20RIt9avKXDA
	 2sGnWZzVY2JuvvCU8O6gwuuwegMTrxZenUoUINvXW8Mx/t2dEWwW2qBfDBWuDGNI0u8DV
	 9uFBIqZgP7fhD4vlh4HSmz6ADAfJ5BhbQGSqa8+XOP7LR5hQFX26DiUqq/JxeFfmPTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
	b=n4REqyRjERpfe7KlA3X5V/tRhujGJqAxIn/mV5lH63cSDIt9lGI6+nEAV6atuFQ2GxP2
	 LbQLLD0TmKu0ogW3zgFGWOMTdckHfZEC1PflbA+WjhoykJ4ekDaZJB/uDla/+zVL8BpNc
	 rZ8LOWdUCGOrVYSGXITI7qDKci8Oft7ID5pKlKKUWTmPOTYVHCcQBj9Nhf8P6cFzQJFJC
	 f3Kih4NpAIxhJ4Jz1ykkTu9O0/Nc/j42XcSYyQjED8AM+L/RfIkkFbCRHZzUI6jsuL4j2
	 MCftzw/+CaaUxQqKim/kPVxtRN1UhKgj0I0TZkEn3L9MWU9tuk3w2Ggf4nRn+PqN9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rE2yGvhf;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA3E606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA3E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rE2yGvhf
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so3773595eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265965; x=1796870765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=rE2yGvhfzsjpVcqs8tQdR7Sxnbt0g201SA86iDDLvdm4Uq+15+dDXQ5CAO0R+GfwNN
         rFID8Xls1pHJ/iqLJHU8BqS3RTAoZMXRA+no/DlKluMkStnYgz/FfV3nkBOqsRRcAegB
         IMP9Vwi+TTxXW3D/e4HP3D2z5s/bBYGmA8TNhCuKfrvwXU/QlaVp4YAJpGGlr8Mcfd0t
         /ZJOMmTtzyieSlTeXcBHThrwVs0zhNSwsyYb9dhx939VkjUmU5bp0T16qAU4Rghpht1Q
         jqWUSbKaS6J/X83ipby+dHN/kpW7IC2sfFomArGi43/7BFnishp5qI9HTOtE5RdG4eBy
         cWvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265965; x=1796870765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=sYRx/w/FLSvc03mWXiEjnnXWlRntuy+1Mv9of6zfLmEkZdZe+wouxErs5pDVS7kLNB
         WgLH2xHpLYT8KffFVyVKEO24C5J1jv+c+R8q/cDgUorYa6gKZz+F7mo/uGExvkC3kI9i
         QuPXE0RHw/0sfNau690roB6mn/jlTh7VAHXRj9skbYKqRMhem20oPhmewfcjuTor5yo3
         UPbdWBlVRElGmQU6Rr2cihLL7k912+OPj5NBSPl2e5C+PTsOMLKs5+kDkiXJmu071jFY
         7Fh8yLDdW7KbKettZWuLrhKHoeSuY2yUQUy4IuDqdqWnlXhF5MgayIXIZIQRMgruVfT1
         tlhg==
X-Forwarded-Encrypted: i=1; AL+hErFhgSz8eBm5A9sivYRM1HxjCPEQemr9KJ32gbVuQbdnGDFEG/fF5wEcugxKPRpT0t3QdY85A4gzLvBY3iY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B5jwT9f65kurmfwkBn6flPrSRV6BdaHHpOas9N2RNXOzZYccj
	y+0z6yAGjrz8gSnagDiEjQUi5kPHAEMXS3Z4gnhuXhKeh50fidb36Yu7
X-Gm-Gg: AZFdTZfJC7UVAGIjjRfygsxM37xXrCX2s73+pr8IBevdkA/rdOnmv4FP9Ms3I83PgNm
	95lEAfdWP+7Z5ZHvhOr6ErN+zABLc4cfIGb6L9ODNy4laFwgcMncfdCfTJfFlwK1rexstv1xg3x
	KiiTQ78MirLx+uriOuqcPLvRSWSsR5Ep588oqOHSFQR6A5L4axL3syRUI32cmWrck8vuhSUIHwX
	Bhs3haI/vs87UyytdqBayO0cFmkQKRCAQflY2uqhwebh5ETNYLKVae4dcUwUvfYd4mbn86gWbEl
	twGUbxAP3YVqL1oEL0yKnh07MwGe4M0FDCF4jKKxPhKNdEBNLqGWktlO/gcAJXs6lNLdhX1n+Fi
	x9rTIdZ/9fBUgH++ZNCzZC4IyP0rLY4XYn2NMMdOB2EKuRqnapaQm0FRzYyrr8/Z3xOc9Z5WLRb
	D390weLMIfW15S85KzRDMoLCZdFpRxupyq+Ht63mlqxeHQGH+tP/hAlsbtkgXtu87vlhWVweMpc
	uG5GJbVmx0+RacjtAyZ82YD0ZDcZ/PIYDdBD4mEd7rp0GLF+lEV0M/MzJmAu/cnrPtgQyMIOfm2
	UyikTmWj/Ymotj6AF5Hh5cToRoQL2tJWF7XfiqrnVLroAJkGNd4fQ1Y=
X-Received: by 2002:a05:693c:80c2:b0:35d:4185:5395 with SMTP id 5a478bee46e88-3856eb492ccmr44750353eec.16.1796265965309;
        Wed, 02 Dec 2026 18:46:05 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:04 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu,  3 Dec 2026 02:43:36 +0000
Message-ID: <20261203024338.13729-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index d7d0ba32ced4..c04b04acf6e4 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -36,7 +36,7 @@ properties:
 
   interrupts:
     minItems: 2
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -63,7 +63,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 2
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -133,8 +133,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
 
   - if:
       properties:
-- 
2.52.1

