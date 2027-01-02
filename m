Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883628;
	b=SDLMn6rDlQbGmubMjwUU+Nuq6+SDEWvpgI4o1mvhFd5agtsHWaxpwicCUpLeG9hgNJJz
	 lfz1v1NifM0Eyye55ti7Nbyjcvt0+U4Ck7yvMf8c7RAp6IxjWJ6VYs35GrcZ3UeFgRKvH
	 ptyXNeN5L8hxQmN/UNB53dJ2vYFrzBCwMlpW03sbvB9nlK3yoE2ldW6YMxnQiU9Fl7+sU
	 aKEhDSyAx+k9lGoczL4b3TX54NsNeKBDLEA87bMv6e5od6kelddhhF+aVeUKmaQ1+lzPI
	 S5cgNQin4hf5u0Y153b9GtTmTm5mR3Q00hq05kWVvEfUZX/49BpXlVIJ2oQsgufFhEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
	b=tCd6I0H3uIIqalLS5Ob9VA3lPaBtOG5oWGtDQJOtu8XQQuAjpNGyc34DEWQioayL+kmx
	 RzV0zxZfQi+0wwIzapze+W0FFRg/P2vJomexvoKDxh8QoFcMJOPEHvo4gC0ct64Zxi24c
	 aNR8wwvHGmfkPNm4WMaSDG5tSPdR6Pg1CCmA0VwOpVQqOWlgAEVuhzMqWXFo2RsdJSxe9
	 0KCEavs89S8hYB21zL8xNSWb4iLRc7Hxrr25s91V+QnCxvsb5mWYCcFGSFsxX34LyJ/MJ
	 ckanshMAPJdFheSR84StKsYgUe1R9TS2Jc7Fio4K+1KV1IQjTSci7ZhgSIHYasGrbkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXnuia7t;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E064606A686
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E064606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXnuia7t
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so6518055f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883626; x=1799488426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=jXnuia7tz+WEtREMIIunDe6ihebEijueMl2IiOEXcitnJo6Bqxd3GrjoU9F5966W0R
         usGGfjGrC65jXl/cGVEcMxTtL6Lf48ZI4kpYqYsrgIICV6jAVfwNrSPgtX7zGJW+oPWJ
         CfWs9C6KxmL7B44CC7DTa9WnSdxp2TiPfN/hhKCSJySNSZfifGFXRBsLP+0BY4Dn0npl
         axcEQqWkV97xU9XJOq3n6SjUdrEhFjq6V7VL+C3mTYkb3va2BDuahJ7Ov3OKZm7MuyS5
         pCj3CV1jA9/Xg2Yi67A0OZwRqSHKAtrVfECLjafnyfxk6Zt1cNPHPyOPX/2Kw9MmOgiv
         OdZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883626; x=1799488426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=aPzMJWreBqTWEQZq0o1CBgRRhTnffGDJqH/FsAusSdioLOVQ1JYWD77W2D6yhFu5Gt
         pJMDCJXsZOTom7o+0PvB/tA16PByug8GiPs/BUBasThXiw6Pk5lVsp//jSQcaBMfpKk8
         WRmywPx0VSYB+v5+ewlvNf2uIPBL5sLsAbr50tPfnEGqPf5ks3N+/OiDXlX9QtQVN4mC
         N9M8Ax1srxVgiFQLJuswENqxBii6ajgm9K0b/7gh3irYIAHxk3ixIPQtM4/5XXpGK52i
         93i0oUVmGf63AEwCGsERGnZ6fnhNR4D459oX2FNoenpJhZ919odJX1RwKOPV3epK/I6t
         7LRQ==
X-Forwarded-Encrypted: i=1; AL+hErE+2vRAvsM9w04fcFmVFiHAevtosFz9oHnQjO8OnMFcdHgqn1XKMN3Et7uyWVCouP3XWQCiNvoXHh1eYHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOKmFsBJMmpTMtyTJ219k+YQgr5pvn9akud0lCnSK5r4paVshw
	sgvwbMZdXifYDp0fpjl8sGHTjO6BAGPD6/sr9EvYnr7qC/HbCvvV8w0U
X-Gm-Gg: AZFdTZd1DFs8R6VPZ9ZSIrBF9Y8DChYwNy1ygIaVRJhHZXWnGynnDNnP/KX6VvZTSHX
	cMMURvLNq5fQLt5q693O+DJyyKn45BP2WU+bVWHZmO6wKYpTsbDY8/KwDO0jHB2iY2tZ/ygg7G/
	jC7WSzt1NmYBp9a37EX0yJHd4e2QY0Ge9vPzpedoXg3kqdTGR48XmQT3xZaWMKRqgqK7AkdPnqZ
	WEbWJdqlY/YTAAZDqjnWpktrX9euVOL5QBBhsW7wCTFHRivFsA2Fz+bHs+crJY34el/iIkOjFOt
	Ip4hjYL+yGhD0vtXk8vo1/xWH6kZWLrThKfngTaZTeKEuWYIgUX0gzmFLBM+ilqd+qGyxpceZFQ
	KL8bXCQ2bhuOGTaMKrIeXB1K9G2lIw9nSBllLGdqceaRLdEmLjmDhNPxvT9kDuhHG6xAqKVG19L
	pSOzJZz9qvrHAv9Wo84EFmvEzEzKHI4YZFb6UU9u2HG8n8PTz/kcVfHVJY00JokRYBrAreafk3s
	dcyhZFg89BVhPW2QtZZQaHWBX0hVKBUPzJP2GesU5cIJLR3xhP3tgoWZiNZVPoriZLllYXer19D
	UHkfUKO4zKL2D0uqZlxUBNoChEr3jmvmSjRelgrsbNhigGKME3ruWHWz0TWC
X-Received: by 2002:a5d:64c3:0:b0:4ed:8e9c:3788 with SMTP id ffacd0b85a97d-4f00def1e9dmr49530177f8f.53.1798883626520;
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:32 +0300
Subject: [PATCH v3 6/6] ARM: dts: zte: Declare the HSIC controller node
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
Message-Id: <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2009;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=0u6DquQPYygrHCGzLJmEk0w/rf3s+ri4YoKfy8dAcP0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1sflDYJOHPyjifnlH2iAUALLJDZeMTIRVh
 jaM7GA9mSmJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiL4fg//fRRkd7sjInSoc1jLgCj6oEiKLqVzRUW
 i9p78t8ds7v/E0OdiaOWMRNHLgOhGM6/KBjxrSPtKSJca0iG8BNKQlEMeM6Lo1mXMZBpH9Ul3++
 EsI6hXMO/s2iWrItDCEVtgNLIVUzETOuXETysIH2jAcqYCHVcer2Wxvc9E0D+CSRjp0gHQh4h9o
 P3WGIgrEpycZlaoatAZ+qH8tFo+1Fy57QmvwG8lZLp0HHIIjOqHaQcjlUNU49qjwcfm1FVsN3hj
 LyR/UEsqfQAUuEgjDwFyCoZxp+lbs2Y9M/+IyHhmWAnRbXo5CbNBRiAF0UKL7sdolthJozM9nAg
 zoC1QEirOlALZNFLZO4BJkBZj4egdoSB1zdOIqs16JSV3IGjkwdK6Lo8uuDheKURgIEU5NBLQ7+
 9Fz0O6kIp2dFTEaOlhWmNQErgDPIW0ud7E++VpSjs+jtL8KVgcMbI7Zvbo6Zdq+vsSqccQHiY1q
 8c2wmgSvhVGXxqBbDx0ew/oumc+Oa4++d7sJ7IqDN9UgUElcGkRo0LBp4LbxLG7S632y4zthpvI
 cAl21pc++BIMLFr/MlJZlmqXpjEvLecSNm4Jmkh1TUUIxFEjpPt+ZoNYSnVbHGB/ucWw9piaIBp
 9/2OrJdKRcN7EFk4uotBSZMuHv2594CPfCwnjOFdhaUrSuAasYuk=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This is for documentation purposes. I have not seen any board yet that
actually connects anything to it. On newer boards it seems to be removed
entirely.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Version 3:
* Add a zte,zx297520v3-usb .compatible. I could make different
compatibles for USB and HSIC, but I have no reason to believe that the
controllers are any different.

* Update the comment explaining the possible role of HSIC based on
findings in ZTE's U-Boot dump. In U-Boot, the code is commented out, but
it roughly matches binary code in the Boot ROM.
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 16c6e0dfb062..b7a3f978cee3 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -201,5 +201,28 @@ usb: usb@1500000 {
 
 			status = "disabled";
 		};
+
+		/* The HSIC controller exists primarily on older hardware. I haven't seen actual use
+		 * of it on any board. Commented out code in ZTE's U-Boot dump suggests that it is
+		 * used in peripheral mode like the regular USB controller. I.e. the zx297520v3
+		 * board is a daughter board of a larger device.
+		 *
+		 * Boards might also use this in host mode to talk to a peripheral connected to it.
+		 * So dr_mode isn't set here on purpose.
+		 */
+		hsic: usb@1600000 {
+			compatible = "zte,zx297520v3-usb", "snps,dwc2";
+			reg = <0x01600000 0x40000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_PCLK>;
+			clock-names = "otg", "utmi";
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

