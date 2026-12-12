Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080001;
	b=AqdrBNcpB/4BGY+TSyc89Ra0eJmNYeTLWh8acgW/FHzqMFWUH1MWPlrCp0TFvmJW5B5l
	 LOXF8rSBwQ+oNdwfEdJKzdDmnCL4BtGnefVRuELCd7nq9Ql7dh4lZvonCVYxdKGnrtIji
	 cCV5vVarLmz/htx3N8g0Ck848HC9IZkWG/7W0vsYMvW1XC5IrBraO7dHMRDuJbPkfzmxB
	 9XnLhMdENnLznZwAK7nRJI5RsFYiIqkF8I4tqkeQDT9wZ3b2v8bUpmSqYMSTIUWhRufPg
	 B8zI3BT/EkOZAGULB1uhTgrC9/7/iaWrySCzR1ZGx3mUgdcnYJ5MbpMb7oBwJ2mJsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
	b=XmG9bHgg0XSakI6eTRAoPmhm4E1yUNkB9VlXakkU2b5PSIRgjwbnkPXE/R72SZzn9hIZ
	 siIxR4RJL95EUeedKOB+McdhYhsfojpdeyzrYvDsiyoRTsFjGaiEsqV41tkytcaRdT3WY
	 4kP5z50xU2VtgbR5GR+8QpPLUZ7zm6IZB7Mb65sxURtbrkKM+dUtHbNu+jxFuT5f2yHG5
	 R2go5bzeSybBMTveiaoAzKvtum0SZaMsBzUp9YD//MO8cKZfJS/HNf2HgnbtGB6QvlzE+
	 TWDBlU6hTyqpcmMviplfAQGvtLGo98oRatxq4mvEdftZIkua/ZgOw4/8jVh2rw4xcQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdfeSmed;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489CF606A68C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489CF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdfeSmed
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ceef2408so272596666b.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080000; x=1797684800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=jdfeSmediBp5WgwQ+ZtRjTSh7HtlXmfphotF9MKiZktAVeiK604fdJDpt9xzmvL36W
         JGyBDF0Fe+iP6HE3+hQxX59j6bdGCZ22CdwIufFNu3BDiUKSWQimbbDAycTnXv9pXs9S
         vOFHs3A7goFJ305W+AA2H7oLSvDj3jiElIQte3E56l73NY/3H1oH/hKwtbkS849wdf+F
         VLDDGO8HaMntlQv76SkNEu5StxxPzqohh9oO+R3Mc3KxyJ+vHhvGIQWUhk5WVT8X4nGY
         ACbM7ibncplt2nIwes926ze6PkDn3o/7vpAoKvHrh3Qcf1t4oryhqMa/gdi9gUsWsUu+
         2ISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080000; x=1797684800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=Lnk/QlASsSFm5tWnxQ3BxExRIEGu8crIATGeLZRFc74glHQ7EMekY6yH18EwIw652D
         WI8zEz0jrsmphanTgVguWiCGyhidBFWuiiQ2YtciBzwOXd+kxoJTV6tNCYmYdat+a0Xj
         sC00X/nsJT86mRgtZZyFATFrwQmYtDHlj5RxpR43dM33eSb80XjVvpQa/qXY/GVUXlKV
         xq0R5YZmTBJKThRGicik0Aog7VsHRUpL+O/2FBBjf/aewGBjY2gWXqXxr3Loodco+QPd
         blUjUPRVRYB/4epmwBwetViSfv6xSuBbkHEEdWcvg6I6EvQKVIk7VIjLN/Y7aKpnuC8a
         SMVA==
X-Forwarded-Encrypted: i=1; AL+hErFr10ZSKBPfAuy4AVSXQULi8JlMwZTkBBvHTTMzRbZV2q7sIwjjDj6/SMHOixn4uJwgINiThc5Socfc+ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTKkma75k01cBqRf5FIEAE2IdtKG0gUR/SsYoMrRbeuPKcBqjQ
	IlmobKu35Ckueh9NwVF9dQPynYPWJEIf9wyRNR3ovl9bWRtjDIQgvyPF
X-Gm-Gg: AZFdTZcPDCm0W7HZy6oAkTmTpoyq8U38uAaClKmzNC+w2W+b9Zbgbn4IrEgNY9N7fHx
	Al7iDx/INgn1gvR482ef8cyIIldCO7unlfY7xxlITTclsVYJrNpxv5NN7aIpSNjxrlR1ngvSyfv
	cgmLff7C3jtPeziXE0lxBFfGepcJc0WpFeNkSn3c3sf4jxri2OCp5cMTAinzLuVntE/ahCACBT2
	YnJZ1KCSErB/2SvYPjzPgmFZxiDaes7nbrkr4fc2IeEugkMDfKtG2PGOa6VrOOAVnp1hQagZm5p
	jIE6cdBYW9abpb4ibTHFyKRy4dTFYYimOEOKbflTT0FPziqSAdQWXhbshCLFdF3x5G0T9BggPne
	hd367hS5yswXG1g/s06PhlxcK2OIMipGZDy6o12M/pNqafNzQN5CX9DryCA2QUdROqnNgDzGtM9
	YjtCjjzdwmyipMGp/Uo+rwxSJDpVxbZZpVyb98EZ5pJq3jhhITiOP+kUParY6T03J+bByr3JAeE
	mEfvWF2lJHHH550f2Le5PcpUUGF27vDrzOSsAPWiqwN5iWLadyrBJ52vW9OLd0YU7NAm28eecWI
	x3SrRG3i6wzvw4EpgXpQv9dI1A==
X-Received: by 2002:a17:906:dc8f:b0:c50:5cd7:2901 with SMTP id a640c23a62f3a-c55f3af5c7bmr51051466b.23.1797079999605;
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm190234966b.48.2026.12.12.04.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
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
Subject: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Sat, 12 Dec 2026 13:53:10 +0100
Message-ID: <20261212125311.1494299-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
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

Add the watchdog and the MDIO controller. The watchdog is a separate
block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..acaa19bc858d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,11 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		watchdog@480 {
+			compatible = "brcm,bcm6345-wdt";
+			reg = <0x480 0x10>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

