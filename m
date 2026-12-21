Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889941;
	b=XiFca0hBBaPFYL2ImLumQom6pwIcbV9OtjPkgz+8fb78ot6t47KP1pQttVnpWpeuHYlU
	 /IuFGTgj3kvXEOkY2z3JXJUlE8pDMyl2pd5BWmZuotg/TiG5vJp9nhcqTxdJlUocfLq6L
	 ZHGBWvxiXWhf+Jm3Hy/Nw2j2UslEXTsCv94SPfL68zeJ8kahL9wvyMO9wDCxBR5x3FLia
	 DslbbQY/M227VLTGDJ/v0zYUROAx/gNwGaGAfNUoBxPgWRUsP6mOq03BMNrmvyshyiB7q
	 Mq2sKFTtVZN0CEVtqTYT7YLqsaqonp9wVM075CQTYFTOAUpCKvjOgBQZbtAXvqd/U9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
	b=R0IB43vc+ARwTbEFigtpY3UtY8tXI0CRO4SOeXt9+IsQW8a/GAH6p9ekQAeJehndhB5c
	 +m9mZha5RM3yqvOcPJ+LdC4u0pIdwzc82ZTwuEdy5ze6RzQJ821cyHIoGPPEReAnZ9lck
	 nOiyyHr7jfEEB4Lku+IvKzKVQHH/Atgtg19YtX66PnN54VprUqGTr/iKfaNLyaKCGLPzK
	 OUbZsCwW/hPNAsD2lZ4JoYi7Ok9+4AFKIbTDg74v+19/amE7xRyqKbR6/X3dSJ6Y/j6QT
	 sn5njfLDyCe81uiMoqpjvWkZkqIjsivd9N7MFfVZVtTT3zK+CTdqhyfjcd7b8EGZ0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXQTSgg;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A777606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A777606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXQTSgg
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so221597c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889940; x=1798494740; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=RsXQTSgg1S2r3nUoPUV5oR2HEy0qfEaqBNdm3eCyJ9J5gGpJDFMAM2UfZvuK22TIHf
         3d4kapn2lG71JNdulLY6dw3Ch9sDvU2hFRNXkygNhYXTwoBnr2c+NfAh2jzG0YQypmeu
         vCPZN2aAhzVlLL41L5jvkEkrW9AGox8fXzgFHpOGhGzjcyX/+LalYjul1f2Hyy6GD16S
         zmZjftS6dHDp08thLanMGumqqRKrFHK5biIvoFeLiBIuG8d4CdRdy8P5gE1W2qJR3gcy
         bpa4+yNY02+zfqQW5m9t/xFhDDriu0XaVC3r9Mjxe1H4NpJEzeCenw0xz8eP0WHA60HB
         7ncw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889940; x=1798494740;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=p8lbTVW+Vz/jljsU7djFxD0NVnVjfYI9AzcFhBEZ09cDpB7ukKjW6GHxrZJMn3WNid
         AaJXHfupG71QUqLgbATQswxANGmDl4d3WpDbcmJVzF4aZASeczwc5j1Ch8e7ZOk5FXJy
         uTg/Q90gxK2fr/iVxlw2hGQofF9PgqIhLnNs9q+elxupY7VYLnSrxUIAdFzWcnUiIq1v
         wjV2BqHin6RTFTQX0lE92HS6+ZeWcvVuZdE3yiXj8Enn2gzIglpba0v9l9A/PCxRfPnh
         TuSMucPe5hzFce4/PIEzaodTi9vB0Q4wBeuCnVYmbDiMbcDOegQR6UuqBDPGodUT+xCn
         w2DA==
X-Forwarded-Encrypted: i=1; AL+hErHRHqxvLCR+CccaanoHJknJPxxTaT4y5+FfK7YaF9cn6B2WR6/iWtJZH3n6mde5gqET33utTHGx0QoMQv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBaNJ5cwBrNgJG/yt+PYKJuqxNVaJ2epnSYJRJVv5uYQadJk+4
	5o0KjHKt1qWAKkeK4P720XWeqcAs4GHyXckc0fzO7f3L8TwIRAq4mogv
X-Gm-Gg: AZFdTZdrOG0nFuum2DW02kUuqOGGZHgglj+4dJ0ypCWXUsS3IHrQVLijwfmeMJbeHH9
	es/nqJs50IDknCdrTo+Hf6wsR0Kn0l8mUbU/XEOGZek4oGvMJ6VHB7a3rEsPpfQ/CmF5cIOoAZv
	ca8eYBHEZaOmCevAR8wzNkJ735QnxsQQRAGJg5ZHXnk8li/NqyDeHbKdItNXmigSroUdZMKT54/
	jJsLbJQe2JqZrwJjfsb38KjEW+6Eqp4Gm33elhKIanxnlSSZYQfKBE0+ttoFo1JCxIAC2JKoJbJ
	TANarTZanS4DNIT9kQAsU0WVhVGe1pc9/SxPfRk3aJROhbYqrsq5Yr7pKoZWn6OVfQnou/UxLcT
	EwvWqEmxA+sJSIVY2kCMFTtot9Us+vcCfj7FJd6c/Mm7xSlybQ4aSCwTIkIKoxsS4Gw0GJ7Uvkc
	itzsIre8Y3vK8SmRFm/FNjYO8RqTTWYjVlJRWb9lQWpWWxWVrjYYvTNWCyI+U04B+ei8QcrOQXP
	i/oX8nIvkScBUKiHe2b2cpchMvbXtDbjSjQebPE3fvpTAy7dQJky2bxM6jywepAY5gA0RU0PGpz
	bU5T4djpZfpYa3fEcvaAqBkmwJfGNax8b2AZK3E4yWWrE6eutACki78gnLI=
X-Received: by 2002:a05:7022:b158:20b0:1b5:e38d:302b with SMTP id a92af1059eb24-1c150c80830mr7630777c88.27.1797889940172;
        Mon, 21 Dec 2026 13:52:20 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:19 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:06 +0300
Subject: [PATCH v2 6/6] ARM: dts: zte: Declare the HSIC controller node
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-6-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1349;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ShJdMtJccnJuS9VlQL1+Bdgxlkv6uh6Giop1oqviKs0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8d09fezunJkCY0MCvfB81HgXp1iNB6stqGJ
 e82vcGKjEKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLxYw//fAiZzWBRQvT9MbGMBmNsbPBr4WnbdOQ
 iLtn8wO/Yog1tKfMri0K1oDSyFc4PJj/lIGzf3A5bG2gIzqt3Zp+WAQqQ7DUErM7PZuYfPZnPIT
 KINoc1U0gSm8unHVEWekAsfTYYvdDO/RdJ2ISdjuRGVXvxpotN4DNJYuC3uD7uIFChW5NcoDJCX
 XIY7cEQAG6/qIriJnb/bVY1jHiI4/4bYesA+AQXLiPzLDS/1+qfIUTgcyjkOokIOYBfiJYyAtpT
 Erl3/goJOy3+Y7DKSCq3U4Ol/4SojKqZWFI2iq9Hf6XlEte/GmqCWPUurOkyU5xxDii2Vk3iIly
 UENxnP+t/kJR+7an1bNJs036zMxwbVX9jSYiLd8M8haxaXaRKiq5DfKxgSeh/L6wvOKe7f5fXwF
 kpSU7q9DWeEDgq4yeAa0QMmdjCok503bMiZ+zmhoPuw9Af37UqmmoQ1EALDPvdbFEGCi1AI2DeV
 hBgr3YOhK8MDQDGdnc+edFrAteH4lD3TWpe/IKpaJoWYwDlAeNm+PYK9oEI/efOPLc7nTNXgv6N
 jDOfKQzSbjR4O5N7yGE30MXKCXnVQoT7iRMnKti3NGRJGiHYm4mysCaQ05vvLAEjw3kSHcGPxSQ
 grBqa1iXLnNiEoF8R3bVP0ooa/d9cBk5FNsGxfyyHpDBPj3RA60s=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This is for documentation purposes. I have not seen any board yet that
actually connects anything to it. On newer boards it seems to be removed
entirely.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 2fc888b10006..56d6b46a8ed1 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -199,5 +199,24 @@ usb@1500000 {
 			phys = <&topcrm ZX297520V3_USB_PHY>;
 			phy-names = "usb2-phy";
 		};
+
+		/* The HSIC controller exists primarily on older hardware, but I haven't seen any
+		 * device that is actually connected to it on any board.
+		 */
+		usb@1600000 {
+			compatible = "snps,dwc2";
+			reg = <0x01600000 0x40000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "host";
+			resets = <&topcrm ZX297520V3_HSIC_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_HSIC_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

