Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460170;
	b=NByJfW5JDvV+VTKQYBlPa2noY0FcHC8VOj6+Mi3DpBAAR5M21G+Ciq80rG95633XyIYU
	 QzlUmYtZFHJo92Rq9UBhJzJWOiOSLD8MBlnkvwk1YPuBChtly34wUXBQPEgkQzQKWiO4F
	 kSuMbNZYTD3/QMYtsvqilaCUTFl09kNCrHnoO3Ln1ap6GHH2ifXY/bJY47Wpzm98TPXUn
	 /e9GA4aaRkQu55nmgwTiiWUjj43y/6NIhhhpy2pPmy3AmByNYrtq6cD6a+tqNZxpoflFk
	 gVeTtHn4ecoZsfh5Rfn/VKljIQftJG7Np3O6l3NPaLgcGzB1d4GvqzvKLuyOV7xAmyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
	b=e+wZAUEpumCYCII/F9paxSO0FCUrTNcOyqyIesY3IWfpDtna3LUWOVsl65w6QCafh1vp
	 3K5qMQLAThqwByA7QwpskU/8asqlKbqQpaMofM185lqL8OW45YAiLTifUhvivlk0F787t
	 h1gkRxzr/IPTn1gXx3Ic+5Zx53s9i8ReThXX0EvMgp/y/9F5krd18Ou/7v8W0DFD25vCu
	 IJXW8hyp9P9sfUVH9r/o9MeP12KFs4WFqLVeuctv+Gt8kLJW9uE/thkJbC1BncHmbiehm
	 yccKuoF1SZpvCHzHavFetfDRZi/IDSbfOXbKhUUyyUIHQzcuLK+MQLQDrtgCvpbdJOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3EHrUHt;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932AC606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3EHrUHt
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso904684a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460170; x=1797064970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
        b=G3EHrUHtDtVzuZJsW+W2FHsAkN1YPuMbABKoalt064xdRU6tf7UM4qsAAuJmyoTHgl
         sRefiudkPwmWq+KqStm5/S2UNxNpmVKj8c3tyEDmWgp3Y1/4MEfu5KmY0PR1VoTl8uPg
         VHBUULNuKDWzuCxNVA4NLcFdVGNRkBat7ykEz2xkgJ51phr3HZiMQk4wUoBEX4rbMzTC
         ndsSBYsnYbyScRGluRGrlx9RjUARd2HFsM1nLAzwxUhNxY1IBct75AxK7qB/y3/mm1W8
         /7AyzN2YKBD5V4s94DimyUeCzwsDDAtq+bS79rvKExjtZfCND00FUf3DN8Fq6u+9i1Gl
         XT6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460170; x=1797064970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
        b=BC/QZRubSJoRDBtgnwKLS7aWIYcQBOF1sCulImwEXGnz5qapkWLBWfrVXvYsPFEXDh
         lFh9TVQFeeV37KvIH3uOsNzkuEXQjdnCTa3Duqef/q0ms2nq3T5yHP/iZtw69PLycBq+
         IimXq5MXM3R/P8kwlt4SbGCKeNuLVyBMFYnXl0bfybmdkZgwgGpjO2VnSON93KezB65p
         vzRtPR1Ll2Zs7YfHkP7UZvl2TM6tKL/W716fX27fFZYjPC+AoUm0QRZXDAnHgLnlkEwC
         s0QIN3TEBi5kIJEL9Tde+qaK/KWppBof3uOKiV+8teZjsLNCGpQSAAvpAwDqDd+8e7Pu
         LM5A==
X-Forwarded-Encrypted: i=1; AL+hErH8dPrpr4kCKiwveCTJh/HtOutKct3IFHkgVO8euTZs/a7zR2LrpRu02sBwVd9kI2Cy/2MsJXZNVlgZS+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc/x2HyUfyVVfIKBXKzqFMg919ZvIw2EyN3ntAjpsRUyaUqGh7
	NrRI0t0VMV3iK9TaacXr+BDBO+szQmpaLs+ySxWazA8bxlkzpmUkS1GY
X-Gm-Gg: AZFdTZfYnJ7EaThX0vSka0p6hwbCpOp+Sw2TyeDdNS91D8QozH6wlF4Gn2lVnZZZr+o
	xXwZxWTYUbBfY9sXTJbRXeh6Ufg0xuxfTp82OXq+aoJuMOtIUoWy5nq8YaB29VChc+wrZ/o41+8
	7VcLQr6ijp9MpWdgLx+22Et74g/J7AgJEdehawBNJxhiNhtFYIAncF+iui8eK5MCR8IUCXPdaND
	IBud5Z1t/sIU1By/IR7f0rFlzepB7WoxWSk1iybefRvgP1iYgGUrEXENma9pMnpMPR5r7URPVSL
	JtqckyqV1k759IkqyWD1bKyaTe7zIiQwrO0dlNYgvJPn0xAEKgJm87tDPz1cdXVvFLtl24sOXtb
	DeirW147fMYEWIzgBBDBtgJpg5hOfdukwF50JEd97FUBAVKCq4VNzbrXM7pMOkz4fNeS7pGNaSC
	U3Q75WFlUcpV+6PLPLaZv2UZc6+jme23RblXO0rRbHw96l53njeFvT28LkpQX9gYo29gH23BEBz
	78lSzlqAp05ZFfzhbCaTnLd2M54ZJAgPaTwqSGHULvik0caV34PADHR7B+scaWsFdUivjZK/+9e
	N+/j4ZBuuJbl7bq3ol8LNRDDS3oMrhpYmk0VWC9s2IzinJAVgVJBSxhC23UBQdPqujQhXoUhuZr
	my38zri/10HTzQH3CziNcOCiJZBUfbjPIaRB8uKQ/4CE=
X-Received: by 2002:a17:90b:524a:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b5e06481cbmr4232405a91.37.1796460169964;
        Sat, 05 Dec 2026 00:42:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:49 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 3/5] ARM: dts: bcm47622: Add I2C bus block
Date: Sat,  5 Dec 2026 16:42:19 +0800
Message-ID: <20261205084221.1564842-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 has a Broadcom peripheral BSC I2C master controller
matching the brcm,brcmper-i2c compatible.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index f0359f7ae8..d4da9de269 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -199,6 +199,15 @@ nandcs: nand@0 {
 			};
 		};
 
+		i2c0: i2c@2100 {
+			compatible = "brcm,brcmper-i2c";
+			reg = <0x2100 0x60>;
+			interrupts = <GIC_SPI 77 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
-- 
2.53.0

