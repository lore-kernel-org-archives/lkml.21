Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419800;
	b=jYGZLbU61vq12STyrzMac1tJbbBqKoKUNi4ZG5lptW0HNG/Ljgrff/idDwhOXqs5Fs6/
	 CPfaDgQh1WB7bqafD8AXWezaCV6k/rwt/2CQUQvmI8pql4Es3c+rFWf9nj2E1jDzhstY/
	 avmFJ723PT4ckKd4XKlOAgyDHEdvHv5AKrWM+IXU1Mj8KF0loVTjJ12/FmeRMMBWBGhgn
	 ylu7BzdBolsp9DfmfNVQUAppFPQ9vxPx/NwBAdsMO7r2p54sjNNfKJf4okAtWjIHdPeis
	 km6MX7CXqrVOal3hyBZ5n94/3alfY60KZglKjTjGspSvoTYN+dNWz21NfTgrM8ZIImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
	b=m12kKE/ix356p3v8/M6XvXHkYGIwCjAc4tUgp4RI3Q+0RyFmFlxYCB7lAVlPaEBMDY5k
	 oYX1kYrgFxbr6KUhwE+GumiGcBhpVZUvCIyXCrAEQAeE3Rm/iJQFuFsXVLKjbTMVhMNJ5
	 xyJCgU06R9sAP1gWg7Us8P1T+39SVcdiMDMHtkFFmm2yLmml5OlVZWOZc3W7CZhkMfk3f
	 KN6Y6vXbCtb7f0AgK6r5P1uDyyN3i7ftXucgVloHvy5sX9rie8wyD5UTYXGYQoCaV3QSO
	 cOnW3oFysunqCPEt0sBogx3Xus2Xe5k6NnhmyXJ5PJ7tR47cGLEbS6RwtKsbMmzzFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gnUk4nkD;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274D260A2607
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274D260A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gnUk4nkD
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so1209912f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419798; x=1798024598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=gnUk4nkDQC63oxETuqsvRaPFlt/DszDx3DC+2Y1hVnl4AmeIIDZqB2sFqi1XGCbTmG
         g6JJEQWhzKonH1/ok5M0ikNveGwcNXhfpku3BRYJWZNt0XoEify7RUhtm6iDZ+UQkYt4
         JwAZMEU6uULdnZSZCWsRpqDqEQ3ypGaUA6F7IJXmBZbZZPLXsZ2aUl3mUYzsmI59s0LL
         HfMxTo1UyaopVWZb5j6MduQwFz4uRRY10GV3ovAxjekkG3K/b/K8BPHiBS48zjQ1uYET
         j3qLnPOrMDRodaAKbiByU48vSh9zaV3u39fbAjB6fHeAXwerNXNxTxO1xRqAB8jGsvWD
         SkWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419798; x=1798024598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=FQak/w6y4TJNZzCEPsI9AO041uzYULPXSWXidtoJ8mUMZ80WH8UjMQxhfgz5naeF0s
         UvoCvKf9Z14HnGMvAofEzmIoqba9LsxujZE06BouSzXtLrhc6Im9xlHEhv7Pt3JIM+fL
         kwHCLncO9B5L3G79eQpbdT7M2KdvfEbOGoBVmHWiDY282eAHYb8bfRzrdGbQzwakImDQ
         WubNsDBDKeaW6LOi1MU7Rxo9HDa7yNHxlvzp/tGEfuwhdxi8KMVoXPHQmfcsLaBGv5p+
         Qe22HnbJPPudURG6F2WpKd0P6R267h4GOIorfskauqDAMkOcCm2Qt4j0Vn4ApZHYdx43
         94jA==
X-Forwarded-Encrypted: i=1; AL+hErF4ZS2GQZlS4mnsI5Zdsfz7I3FAhdO78P3gyYeyftVkrnZzMFEZOWi6weDy8fWQAhaJFpKaJ/z+7SS7w7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhNJsobrEkHaANFYkYAkCfroQx6U71642w4FoHV9jkJIjTuv4V
	jjTRdgXy9zaX7PmSCchvXYAhc6YvTmyzE8YtZMavYrCDJSY/Bd+7TNBK5R3SDtjGimQ=
X-Gm-Gg: AZFdTZcfYZUdNYCWCN+t4yw1P37ppYQYZG34wId15LihHtTKOteN3vzbUxCTCAFsXKJ
	jLB9twgw5Kx3Y9nMU4JiMOx6lMHd98d4RZR8xWp0vt3uDHm0rbRScYxAdVVrzPghkGOXecI/jbh
	WGkBYA2ygzlCC0lqBQRYrWRXxzrzqpcFMMe0KAAhwxKTlCtogP5Hj1tmzU3osvpInU3bUut23ax
	QOcT6SzZf4y3VIBbLCFBjge6H3OAqXpmpHncMitzo4L0xMgt4mJDdxsRDIZ6YtnmrZivBqwrghp
	A3oEpqWiBkHXFMeXJMEDLtKAqDgA8Nrp7wlmIq/HZ49ZO9f5gQ6kopizgeFlnchB3G24XWGMQ27
	2lckMzfpvwZVQx9/5gyxoCM8ozW61Z/sxIelZN2Z9JYc/6M71Al7zvFjaESA/Lx5goj5tvV3IwP
	CwHvwvm4bRn8WYVHv0wx5qhiGZlOs4xU0e2/EK0n5uHqIA846C2gbZZ8JnbWGIHYK5Qp4EHpt+o
	OKI0qoVrVVEXVwp0OAdtdRrWdOGhgiFFCBT9zpfT2YG33UhUVfRBIb5tNBHQJly65ZcZo2bmCGK
	IIYcbb9kpQeSqp9LVW2DtUn/trP/9ntHFnYW5dkJTZyyyAKG
X-Received: by 2002:a5d:64c4:0:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4ea7a791e04mr3275780f8f.6.1797419798538;
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:25 +0100
Subject: [PATCH v6 7/7] arm64: dts: amlogic: gx: add AUDIN node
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-7-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3120; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=X7Zh74NXo3niJ8L4QUD72uqNubbsMRjqTfQmienAoyY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTw7qt+cEIxyNV1pF2B2eu3bDXtFZth/Oy9mGVqve
 Xr3gxjbjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEyES4Hhf+idK/Jfc3lmvj+l
 ZlbDIZWXX2j2eFb5BY2zIoISXV5KBowM21x5Fjy9ustKJnVRotkapVTlc0YtoXw90z2v77VwcbF
 hAgA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

AUDIN provides audio input support to Amlogic GXBB/GXL SoCs.

What's missing after this to get capture support working is to connect a
capture capable codec to the SoC. For example to test these changes an
NXP SGTL5000 chip has been connected to an OdroidC2 (GXBB) board using a
custom hat board.

The following additions/overlay are required on top of
'amlogic/meson-gxbb-odroidc2.dts' to make that hat board to work:

    #include <dt-bindings/sound/meson-audin.h>

    &sound {
            audio-routing = "AUDIN I2S Formatter", "AIU I2S Encoder Capture";

            dai-link-1 {
                    codec-1 {
                            sound-dai = <&sgtl5000>;
                    };
            };

            dai-link-3 {
                    sound-dai = <&audin AUDIN_FIFO_0>;
            };
    };

    &audin {
            status = "okay";
    };

Then, from userspace:

    $ amixer sset 'AUDIN FIFO0 SRC SEL' 'I2S'
    $ arecord -l  # find the "FIFO Capture" device
    $ arecord -D hw:0,<N> -f S16_LE -r 48000 -c 2 /tmp/in.wav

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi   | 9 +++++++++
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 5 +++++
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi  | 6 ++++++
 3 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb..76ce1a561ab8 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -436,6 +436,15 @@ watchdog@98d0 {
 				reg = <0x0 0x098d0 0x0 0x10>;
 				clocks = <&xtal>;
 			};
+
+			audin: audio-controller@a000 {
+				compatible = "amlogic,gxbb-audin";
+				reg = <0x0 0xa000 0x0 0x400>;
+				interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+				sound-name-prefix = "AUDIN";
+				#sound-dai-cells = <1>;
+				status = "disabled";
+			};
 		};
 
 		gic: interrupt-controller@c4301000 {
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..4dee8ac71dae 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -84,6 +84,11 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &aobus {
 	pinctrl_aobus: pinctrl@14 {
 		compatible = "amlogic,meson-gxbb-aobus-pinctrl";
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5b7c1addd30e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -100,6 +100,12 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	compatible = "amlogic,gxl-audin", "amlogic,gxbb-audin";
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &apb {
 	usb2_phy0: phy@78000 {
 		compatible = "amlogic,meson-gxl-usb2-phy";

-- 
2.47.3

