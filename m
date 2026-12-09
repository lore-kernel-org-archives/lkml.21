Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843935;
	b=akrYpMpwjAbYB87XxcRN12snww+0xD34D4kxE73hP6ggWY9Id2ipc7GfyJlfhvRWfi/X
	 IStTsFEznz7VIT5pnrDKBaEhRtBhRXKNf8iWoQu3N/yTn2fkC5pQUDL8h0cGsr/mSX0+f
	 /MZ/ptBLO6aUm57fpyYkUoB/Dsr2qhFl19Ru7B2LlmtCw+seAetSWeIsu4AZC5i0hJ9wX
	 GbvMdZWtofFHEFg/Tiv727TsbadaSVmzb6TyJXfW/V1kWfhueAF68jUdfDo+LomJbTHLV
	 w4GOiW3ZyEsGKxlIfr9Maw9VeD91xYwPtEczGA+vVrUDikmoAdlabozjKgBG49R6x/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
	b=pFLosMKhC/+TzUYB08zZjWVUwvgB7D1qgAq6mOb6Ec1t/8JvAzIHN230X/8EBq7UsX1u
	 LqnGTJ29ItWK/HiqFaI9Fq6CNobBhg+Yqc3XDOB9VVFKjwKgPH4pT2yblaHjPLZntF0IX
	 xuXpKISTghjjl9gItd6AfMtJPrNDyv47XPqtMlG+6WPcqMJTjKk0kYnZ1KxRsBRNwb/vu
	 JtoWnBeGkxzylTS+dLZJW+gU8YvrO/TUNn+6Lr0Myqdf9BjCOgFlroCSdDYLH3Bv2onsj
	 kS/euaZd0HqKPh4XxZS3CPNB45MwyHH456zlDXUsOjb/EUvD/WjXMAL5+SgHOuVCYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO1Vd80Z;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104D4606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104D4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO1Vd80Z
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff917a861so11436911fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843933; x=1797448733; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=aO1Vd80Zxb04/HSafBHXExZ/sOrIChaJNOI4x1AZrTPIeQ0BMaxCrwxsevA8u3CkNX
         HRFgvTyxTNaHWReJyphsGwrjtbTbvpGU6n7do3Yk5dr2eG2dJDbwq32bKv4gSQMO78Rk
         81bMWwHl71hcmpvQzeEwHMj505Xb+DLZOnkpRRqCmEwGFJetOpaAwZBwMeONVgC/tXDI
         QQTtQ8luBGD9+Ah7GDD4LGqSGzLkU4e4EM8hBOeTWf3McOURST7KKM7mWi6xKx8yZd0Z
         VtNhsaSn8F1cXNAdvRE1N0OqUKFHZTFYEQn3ni4m3oKNanB69uVLXfo/FB2UC0P5e3mK
         AX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843933; x=1797448733;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=CVqZs+f1Gd02WP+eb+elEv2SVPmgaZqxUbRL43UapMsivbmzWw1boExfIMOxNl7zlX
         o2hgc8bNH/zPvpgbVGJba4Ya67BlFSfFYPDuu9Gvva0QA1+LeSSYAL7hXFzf8V76MkmK
         Ps9yY536ZJw+Jdgsa+K2K/VrCfFwzxGiqMBsCNKZk+jr9iVEHZ8OQ2MN/FXRFCGPMpR1
         tW/41qLRTU3rCCBibxCxD8lTSJaPAr0sc4Va/bn042XBQkIz6H6OCO/eWl2sMx3OSehl
         qkB9ph4lRMeQyjoNpjaXjTaTz7W/qSuGSkh84AHvRfJ4DDXbfeacEYjTrirZGLpo2b4X
         hQFw==
X-Forwarded-Encrypted: i=1; AL+hErEBk10OTmnR7rhNu4GXaKt6yO2EB49r/pWIg7E0Pywe6kDqt+o74s958R/divQ0QKf6fimqP1A77H58G00=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKeG7UD+WMqzvqyaontxq9tQh8WOjZh1rA+chrJu1npJwz2A/8
	Hjacuqtmn8F/I1rcKgEnAhHyywa6o0RWJ235weoPDidjL8NIwbbml7G7FEyJMgeBU3+uNA==
X-Gm-Gg: AZFdTZekTusPLVwPhJJl0r8aAMhWKDQ6hI74OrdF2xmljwVNez/x/RSePMlv0BVxRfn
	HueVgevSK6zr5bQXIr/hstwuuxaMOv0HVtD+/Hbvg7lOc6OpqPlQyZl4z8iardPPZqlhLrRKqOR
	AzPdnKL12JURC8oZqio6pvONQC+bRdbq15WG2yCG0xANrH7lGpBv0/OJOo/113/rXGs2eDESnqP
	ATGGX8N+cZcW3KwZWVn4523s6GuQqZPUXy4ZMBFkJg1SW+mpJ1gxgHTPT31QkvF51Jepw2F3BvK
	b1zI/kffXfS9pYQBGavZ/RkRE/7ps5r/wVgMuhuiddIkMFO7wk7xJCIbZb1sQaBcrOeiEsW3rVu
	gvP1c623cB3usUGhxA95yOAYFFB3HRPfImfKNIZH0gfD/CVJDZMbUibWJNlJB3T7C0pE1ui0QWl
	YruF1DGh6YysI3kUZQQlbGhTrGjU4k++6BT4NzSmQl/E1E8QLNHGWRNIXlNo9ygZNUeGJnObLbc
	02jpdM1ZCbBrCFMdrP/AEchcAXENFC0ZU6lN0Y5TwRVhqkNiWFNv9tpph/7xgWPG9r5aL4QTG9U
	p7z9aOrcy0HWjpl1SDnTO9aAZuO1FIbeRclsC/YND/AOk3axpGlzKgD6ow6QGJl/sm8JL53pAmr
	O
X-Received: by 2002:a05:651c:41d7:b0:3b0:2bbb:e7ee with SMTP id 38308e7fff4ca-3b0447bcdcemr8680151fa.6.1796843933224;
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a08bsm5666281fa.7.2026.12.09.11.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 09/10] ARM: multi_v7_defconfig: Enable Cortina Systems
 CS75xx support
Message-ID: <20261209-cs75xx-platform-v10-9-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Enable the Cortina Systems CS75xx platform and its UART driver with
console support, as used on the Securifi Almond+ router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01c..23f14435998c 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -45,6 +45,7 @@ CONFIG_MACH_BERLIN_BG2CD=y
 CONFIG_MACH_BERLIN_BG2Q=y
 CONFIG_ARCH_DIGICOLOR=y
 CONFIG_ARCH_EXYNOS=y
+CONFIG_ARCH_CORTINA_ACCESS=y
 CONFIG_ARCH_HIGHBANK=y
 CONFIG_ARCH_HISI=y
 CONFIG_ARCH_HI3xxx=y
@@ -396,6 +397,8 @@ CONFIG_SERIAL_FSL_LPUART=y
 CONFIG_SERIAL_FSL_LPUART_CONSOLE=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR_CONSOLE=y
+CONFIG_SERIAL_CORTINA=y
+CONFIG_SERIAL_CORTINA_CONSOLE=y
 CONFIG_SERIAL_ST_ASC=y
 CONFIG_SERIAL_ST_ASC_CONSOLE=y
 CONFIG_SERIAL_STM32=y
