Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883623;
	b=LyNib6eV5TsHX0Bbo7+Z4usy/JdqOqfOCLwki506NQOSu+qAKZ40SZDwkC4ZYlLpdmZc
	 bPlScFa7dOS03rYXJhqDaVyrFcX2yR/PqLdtpanNOtnqFe+BsmOMq5rc5PhjLI4tiMbUl
	 5n9DLd5y+Zi7V6IjqJWGeLhO3y9nXFw/+Fjaht2flA0RryM8w9mHOm6DPWcdH2z/pD6EP
	 3TdaeMdPKFwEr9M9v8/x6eYjFSNzffA8O9OoX1T7G5Au4xndqv2qysU4aaqCj4NF40QG5
	 cBX67fDFrQRSNy/p4sZkLjg5alZA9tb/aSDWwjpmQdyk87c7SlSnsizeyld4Yh3J/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
	b=EqBW83AMOsN3tuNpZEAKv0+TKPE5Iw+us87OARLAR3GeQXaZTxb2D9drGF6DFYeLfRxm
	 wyx/dyzijGrwVLT91bOWDb2Latx2JZ44H8KPyMfk1L/Xv/BS2a7v/Eju3a8PRDIWiWQhS
	 T+2iDyf1h+WVgulEAflIEncXrM3A4UfTrEXNCGRYgnS2CveZiIbwMgi91L9gb0SNhsTig
	 NNdiZnIHnI7s1F/QgHLust+bXsxyuVJtEQcJY4LEgnfb1WDjPD+U9evwQrCjIh3Y7dSTU
	 yjfx+XzCAdPcyZOGEsveGYirPCEtFHWmCFXovfWH5YdwEuwv5BX+be2j1nJTttw/fjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ev/tt7+B";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DFA606A686
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DFA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ev/tt7+B
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f151f8c807so5888484f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883621; x=1799488421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=Ev/tt7+B8ikHMbZHcJoRo0EfnNyHdK26gEodOsxWNrNPSiJbgY84cDB6DIm0Eaaxlz
         ttwNToqlHT8BU5mKmrTbO3FSetQ/u20nOt3dNiAFaQmkaS37Tqm97nBnDOicCt+uRIbq
         kkYNNByGDdLyGEAnY1/7LR+e1Lr2xug39OBleHxRC2uXtGdcy27/mwTCMIQuCJ1GkF5j
         XILshpr3h5TrqwP2mMp8DZXcNq43ajH1mkmeXMekxHeOZJXGFPAvl5w5sqTYvCpg6IpR
         ozdsvs0FCQAs2J6WyT9sdksKYi3Lk+9FrHX3DTSHwyXvCOKywsRw9WNBGhBRj/h7bcF2
         pL9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883621; x=1799488421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=svphuOt8z8sUr5vflOBivgX6mjaKKtpyCrt1bramPKlZx9k9SMtydfF/rfB2fD8DjT
         cxICzdmodM+RxrFzPrSBBHUFwnFnwfm7bSME7Yp6DylsrMyeRTSNj6KnB7f/upCmMR6g
         Wz2AkKO3x1EbpJyZTFjpN9GdbQoZd6iqKGGvuC9Ko4oVTQdq03NYwyNrXy8qX9rj+EgL
         Q3zPWL1fl1m8JKtKTNKChS+i/K/JjFXEjOy3Zc1Ym2CMSjGsWX6jgDWVsI+LPIri+jgt
         d5nISu9a4KMJpfbFDBOHMMLFNhamOsf4WRyYNF5R72djqClMnVVyD2QXoy6LUbglZ2iK
         drrg==
X-Forwarded-Encrypted: i=1; AL+hErGMh49lVu7vQhZ8DFoyIoN2ITv+h0l0M/giDVE+ULDTmUaAoDeX13WCh5ksmAkC7bQavlTpoz4dX+se9xg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1r1nt3flpKlwBvZ/bz8s+QIs//hI1IczUA/8DpRBobA8ycvGz
	cikwEGw03j2uvghLE+lGJg3UztHlf8MDDnenNmH+yH+cbQOyU824Qx4E
X-Gm-Gg: AZFdTZc37lIfC/HvIWvU2qUqGb+E8cSXfCHWcFoQMm1Gx33Zy9QeJQ3EZM4b2DPUceA
	3QOzaPkITA9Ceez7e4KEdDaydr4troEepbykEYAdnVzuhQyGv4gC7irF1rnOQziLP6xyKSvivMs
	gMMLESbdj+Wlokts14lS4x8Xt7T1CMRcf2EsLOA5pkrFtUUe0toq1CBjcaP7K55+u6duYT0foO+
	rRrr/7jlgprJQTNlcA7RGOeDk3zLRWxy2f0WreE6q9apBnXg+OX6iryu6UwRLvN9Ebsh4xIkPhi
	MhI8W1P6TdLPfun4HUr6sqzxLCGn5NLBJF8wYXNIVx8bQAS/D9bE/tVqIRXDQSf0dNWDbeF1QXD
	b4FdgVBTK1sjM0++o2yh9TdEOVY6+hko5jICbdnWBgw45XYwgU7Hm4GJNqh7RsptMhhQoyWCzGb
	/gr2CgHXQu7CrjRBMCaz9tlCQp9qkvyGkXzX0qYCzlc/+pLmxerAg43WciXQlbQ5I9nergBFjV8
	OqJBG8PPzKKE9nxSnprrpdsPVg2rYdYCNsIz5TN+mv1PAxT8SyYnec9uU2u7sltud4ZsqV+ikO5
	h0sKbTCb7YIYRvf2XbMZ937NpRmk3l+qPCKc9wTNpWUwrINZxZEZLb0kc/yf
X-Received: by 2002:a05:6000:2502:b0:4ef:debc:4051 with SMTP id ffacd0b85a97d-4f00dbfcfe1mr55369862f8f.25.1798883621226;
        Sat, 02 Jan 2027 01:53:41 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:39 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:31 +0300
Subject: [PATCH v3 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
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
Message-Id: <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3053;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=LK6lQreQEUcrJfKobXWcTnDq4XEKDQ9mVp/i/hW5zBY=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1X2iT8Cfk5lkN8h2FMmyxQjg4KSzvvbZqK
 jUp9uVkMfiJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiILqg//QXV+zeOwd4mchF8l7p0kzP8SlXV+wKc
 MdbGoxhwKWfkvetfcV8nJ0/non2HpqPIcaRitJzWSNJgpgZgEeGuTbIvOzSvHgIpuEtma4YI+gy
 YcC1xClQsGJnAetgZH4LhySzfZdr9YpcCNoggott9P2BS84stiYkSNgJosfME7Md8W4Ty6e/RvK
 5cNNo5C1rP0BX4w8WKpMmEVxdr/QUAfRSroHZ5akYyNq9k0hcEod3D0R5Qm4vPJyvFC6Yp65S89
 8U8cwPLsuFtgJlqj1DrgTEkWg5c0H+KHqoM+tFNSrjauGnKT8pmD4TrhlsdK5LvgSd85kpyvp1c
 isgIsJjd7H1c9XTd+o3Kdmo/4yaHYZ+mlDtrea20GHCQ5XWsIbn3p3PEuLAPLQ2ssMjqEtw+67x
 980PgnagtUa99Mi20230DiLuBals0cS8tFWU7tioZpkryguJSfBgbx8f6t8jDaqnTtcIqm/mxO0
 /QYbzP1uiHBktyIDBltLPGTUPhz0+LwqXGwfZnBeNd7Lk71pQ9bSfqCBhebGCb+i/K25PQksAP1
 xoJz2pGkTymvuhCwl9THmPFyU6v4xuZ43iSaqI3ARgGqHQqhCeKPp4gyhR1LysOM9XROGKC+IxT
 4UuiFnsfmeqjY3TLZvK9KoanGJPg78c+AK3fMWUlUzbbeoP3PrVo=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This adds the socsys syscon that provides the power control for the
controller and the dwc2 controller itself.

On all boards I have seen so far the USB connector can only operate in
peripheral mode - including one device that actually has a USB A
connector. DWC2 and the PHY can be programmed into host mode, but there
is no VBUS power supply.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v3 (All Sashiko):

* Add a zte,zx297520v3-usb .compatible for possible future quirks in
line with the writing bindings guidelines. Since no quirks are known at
this time no driver changes are needed, the fallback .compatible will
match and work properly.

* Enable USB per board. This is on the account of better understanding
of HSIC's role (see next patch). I haven't seen it in actual hardware,
but it is possible that there are versions of this board that are
attached to a larger board and use HSIC instead of normal USB2.
---
 arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts |  4 ++++
 arch/arm/boot/dts/zte/zx297520v3.dtsi              | 25 ++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
index 1700f46aba86..5e9516ad3d0b 100644
--- a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
+++ b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
@@ -20,3 +20,7 @@ memory@20000000 {
 &uart1 {
 	status = "okay";
 };
+
+&usb {
+	status = "okay";
+};
diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index ebac3cd137df..16c6e0dfb062 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -5,6 +5,8 @@
 
 #include <dt-bindings/clock/zte,zx297520v3-clk.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <dt-bindings/power/zte,zx297520v3-socsys.h>
 #include <dt-bindings/reset/zte,zx297520v3-reset.h>
 
 / {
@@ -111,6 +113,13 @@ reboot {
 			};
 		};
 
+		socsys: syscon@140000 {
+			compatible = "zte,zx297520v3-socsys", "syscon";
+			reg = <0x00140000 0x400>;
+			#power-domain-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		matrixcrm: clock-controller@1306000 {
 			compatible = "zte,zx297520v3-matrixcrm";
 			reg = <0x01306000 0x400>;
@@ -176,5 +185,21 @@ uart2: serial@140d000 {
 
 			status = "disabled";
 		};
+
+		usb: usb@1500000 {
+			compatible = "zte,zx297520v3-usb", "snps,dwc2";
+			reg = <0x01500000 0x40000>;
+			interrupts = <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "peripheral";
+			resets = <&topcrm ZX297520V3_USB_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_USB_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

