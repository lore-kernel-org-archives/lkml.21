Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189439;
	b=ydq+2D5NdAi+xPPjHO4eAUy6Qsg04SV/RIulXnMskL6Fl24kiuhiHq5TcMCLsyRSAL6D
	 eDZYfDP8VcfFUoEUXisikXf59xUdEswvgZB/EiPV2A1JbQ+P75AXux3CUx6/PsOwefe1T
	 wD0fQOlkjLzNskNL1KkT/NS2qsmDzLRZNswqd0PUHjCdcFuxEspdDG9fD+VQ6AjCr5ETz
	 jNP7yW7nK+wdkLRn4PhO9s/xKna72AUTkNMAZNGbcAeNIFEJ35VrHRajPAE3OZ91TEjfh
	 Ic75X2ZGF4JAafEj0R4RhntU7Xr/9/DFV2NeixIOHPEZ7yLrljue1yvP2jqyhsjlAhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
	b=gwH9f5s28R3sPTyKIA/Yfbxw0xZ2BVFocoElX/c9UJG/WSd5UfNJ5lhpCwVD2H8EzyOd
	 xLk64romdTmSTDmI4nrQyPD30EKkf5X6FeqVez94cz11unEUOIFYqU4SiCAwEkxOPRP6z
	 dKwN/mLUdq9YZloMzUTyNrmWNYY51GOd8rrV3ZK1OSLh5iAKQOBb4QlGkV3IwKVlXtipl
	 xHbhTBAIr9ZDrF56CWz+D7w6/sYfxR1tdlk7d6sLxCLqYUZ3+5Dr5y8IYmwXOpNxMfCZ8
	 3pLgdpygq7xQBQgmjondm4+HlsrLPKuRkbnQqehnkbgV3PR+HP4dTKqmodS8pSc/cnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKEG8yuG;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB28B606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB28B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKEG8yuG
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38751528506so348478eec.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189438; x=1797794238; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=hKEG8yuGEXesYIz/6WvfsLx0cbFxcjwIT67yLALiXXN0loNH14P1NzpxQkM4p//ANX
         HPRZeb1F07Zc2j8rUtWFhfdZOshdrq/zX6wT6jkyV4MdNpYTZDBZlLreoq+4VY/pfsJw
         Mqpr0hbnbtKc7VwlAkFTyG2zxC+7a6AsRRSuMKu6Nxvub+OtmhHQ1iMTM9uGSNWLVP0z
         UeQJWC6zzGP+i79C5AcZb5P/Etem3TVBYfa8P+BCNoo/Cy1Xq16RPK5NE293/V3zupd/
         0Kw/pNXht1HBNf4akGNzYa1n3/CL7nRLEBPWF+8Y9HzbYRibz78X8eKq7NvSrKoJyA6+
         olgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189438; x=1797794238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=SVtGCAE8Wi1s6LtsoZjmvtStPBy8DrHCuOGYDIUOkhOgAHnE0Aa+PdvTlYxVNjgmox
         HaROZO4m+b4KstBg0RIbhhYZh5Dx1+J+GVI2ymj6oEv0mtC/s+VDqZuZXOAl7Pusp5oj
         vTSh1JEdB69VuRLrZ/vDE6X0+OSAFiFjs7MEKl/RSevXrfQQbkiD2eiUWc5rX+IF2M/G
         X7JKh7hY2Gucwy/45NEX8IJN+UOqz6GwAM92cz8bO2dPQ1iunkWDnDO3rwW4gudOgaY3
         X6yxY1JkfhbIs+8JFmkRli2/mLwvsUKgogLQ5K10ZH2+wMbYGgoiNx7uwrd3qfCDNWI+
         vDYg==
X-Forwarded-Encrypted: i=1; AL+hErGSMmOI6QK1WAV4Z2CsHu1oiktULo26Bt407C2c6qhCNqoeQm1+HqmbM15ER68aO2tpCIXb8g5Ftkiy/Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzZVCA8P4ppOyjDUN8IB0QXBgbFtu3NVPcH/Z2Y36Mr0slwwy7
	Wny+T0N5LPwGwCqCAxC7d1Kt1Pv4JpZ1gwwWIGiGFRBtZu81BOYZvI/m
X-Gm-Gg: AZFdTZcoMIoPFwYIG/6d3BT5J4z84QuFt1TkvvtlU+v0iAz3vG6yj5S3OL4hErXyTQM
	L4e+PUmjDllpcfBoxJIjzPzh80kb+hvmuhXi5jq02CTBy0HCRaJ9eRulau35rsRafs1VD6ByOJL
	lPDwbexMoUIrJtmnZPtUm0JPGQiOgu3oxyv57XS7FKrCfgNwL0o4DdBnnt6kQCXoGMuBa/RsPjS
	nMcPnvbXdmEFDKCEq1M9ZKD6exV1sp5gQiVu9gbnUu7sJYoYJSgAp3LJ8jJbVQAH2UtExfFQ8vz
	HZolz+t68DFODM9WVh7dX9xBTKe+mH+tZn5A+bTKO/MsEl9TmBp9WVOsZk6BDkRdrvcTs1qH4PR
	TgqbQn4tqjk/6ZXX4uTA1aaM0eZKFm3NBZSuClRS81cita1N2o6MKcO0HAojfE+XrnYTnJ4Hhjy
	V5wlnHy/u5YffLUfStR7alzrt5tqD/RLH/vlnCIH/nTZy0+nQ/Vjw08+oVdqLMBeUBkQToOuSti
	PaIlF+ZT7PNqSsIz1CJHqKzGs/La12+PddYB0rfVqR5jetqa/GdeE69FCuTHp4P6J93hPIPXZ89
	AzWaX8NAGy0TFz7LZnKsQBBefjEaM1L91HS0yizhkNxdi5+ftmmQKsFnRNBO9DwB
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr7530568eec.2.1797189437971;
        Sun, 13 Dec 2026 11:17:17 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:17 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:45 +0530
Subject: [PATCH v3 4/9] dt-bindings: arm: omap: document BeagleBone family
 board compatibles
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
Message-Id: <20261214-ti-omap-dts-fix-v3-4-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=2084;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=yDy3qwhUbHNxqRrpYj3KgENvcONodi9TK8Q19eeqH4E=;
 b=J+tssGAwhRIZXq0Vc/zVTVrl3LyCcynb10jx7z9OpvHT482GrEVEyIgd9+/Vozwf/H6V+D9d9
 dDb8lmeF/z2AfxwN96+DF2qRf6uDZDAsZnIf9zb3Zgv4ea3vA7fXMq9
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM335x boards derive from the original BeagleBone or BeagleBone
Black and chain multiple board compatibles before "ti,am33xx", causing
dtbs_check warnings against omap.yaml.

Document BeagleBone family boards (BeagleBone Black, PocketBeagle, Bosch
SHC), BeagleBone Black variants (OSD3358-SM-RED, SanCloud BeagleBone
Enhanced, BeagleBone Black Wireless, BeagleBone Green), and BeagleBone
Green Wireless.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index c97eb4953ed25..e0af554388669 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -159,6 +159,34 @@ properties:
           - const: grinn,am335x-chilisom
           - const: ti,am33xx
 
+      - description: BeagleBone family boards
+        items:
+          - enum:
+              - ti,am335x-bone-black
+              - ti,am335x-pocketbeagle
+              - ti,am335x-shc
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
+      - description: BeagleBone Black based boards
+        items:
+          - enum:
+              - oct,osd3358-sm-refdesign
+              - sancloud,am335x-boneenhanced
+              - ti,am335x-bone-black-wireless
+              - ti,am335x-bone-green
+          - const: ti,am335x-bone-black
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
+      - description: BeagleBone Green Wireless
+        items:
+          - const: ti,am335x-bone-green-wireless
+          - const: ti,am335x-bone-green
+          - const: ti,am335x-bone-black
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
       - description: TI OMAP4430 SoC based platforms
         items:
           - enum:

-- 
2.56.1

