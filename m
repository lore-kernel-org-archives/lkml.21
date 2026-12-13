Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189427;
	b=sleDPHZExIQIO/wbNtL6h/SPc4kgumBh+sTKWgM+jbhndRKwm/d61+U5r1oS444ZEWb8
	 dyfouVtqgFiKq9SJp4sNVyGLzDzwNS/8DQxZZfWrjdcJWSgiGkNOo6ZqL3nz2jAO2k2iE
	 ypUEKFc/T8J7XcmdlIVRPxV7TfXdw4lnTtRhXepOGLZb/tKSlvZ7Vd1eryfmJHm3jgNZf
	 lzd+GlqvVEOlrIn4XEQ+VypN998lO7q/5kQi00bR0BQEc7YLDghnE4+YtbRKhSP9e+wdZ
	 kk2yyvmTxsJT1Hd749p2TNlzMnezNQzY5TUwwgakIrkhJ4g9Yk3xWHezo9YRn6CBgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
	b=3DqKEqynqPCJvxD6HpESla70+tJDudNAIzDrvw1fBsiNjm1eTPJERCGXx7fDXgZ0/8oj
	 PGLGx2SZSEbg96bwwBfxQKZiR8o77SHbKlcuURyJk5oe7WIgl5YUAMZ5k8XmtQzZKjbCF
	 jlTMa05c9I/r0twvDF3l78mWNTkLo6A5/Zg+nGYerwLdj3TaJuDKbU6FcXl9m27Uxg7JQ
	 YqE6e0ytG7QRVRhjO+E8Xolvmn1RifE2E7/JY53j/kzcKfCsxZzxw67CpfRwPHXVqjCes
	 XAk5o+ZSuUHMCGNldt6SO4fB2ELauTgvCTJPn2FcntNbpsNuwZhqxHpfeqXrhpGMNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMRZvGq;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63455606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63455606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMRZvGq
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3873d290514so192962eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189426; x=1797794226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
        b=lTMRZvGqe/pEBlZPaKPTmhRbWbwZSv1gI2eTfGC4h93D0Zf/ZO3OGMOkQcnnyzuXxL
         ruBiVr0bwFn4SUIbLb9G7Z+EdVWg0/syYQiIrEIkQ4yDqV2iCNPqJzohyiOi/eof7iSm
         139rPNfgO40WcENnVQs8zBZPXBIfDQrqYFdKBFelbjUkV2XH1Z5PjkQz/h2thcmP0xfO
         4OGPIZtt1ezE/GoDQDNvYaTnBsBmwNfeakSEvmPgvsJAn5T12/dDnNDfH0uzlE5HIY2Y
         WygHoRXkWUP3qYRHXn/FAOslYiPObvwTFqOtIs65KQRI+VJoqGSBBhieUrW9w6LhUEbr
         pj8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189426; x=1797794226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
        b=imn/nsHWkNM+AzBCu1aMuGl0kTGUAxZtArZ8KR9YSgLtmqSsYLK4AeNFfFC+5g5ugu
         8oW4khsfQH084F2/+mTzUZGBh9yOm17N7aLfCmcAzl/PuZFS/owKF1t9muGWvggMlNeg
         rVAmxrSa+PxCYr3yAb4y1Wi7OYrw6O9GE7tNCXqglXb+uuER/NJO9RmfES7qn+/7CPrG
         dti1MoOSg9B3PntK1KcM/LcptGfwDHCTuBjb7JFOwrTw9Sy0c/4+h95P04AjFpmDHCLV
         62Q4Hc25kV2VN4H4KR5w29PoN8IgkDnNQBnQGyPRzk27eQKZnsUkacXduhZ9SRMsF/uQ
         vUHg==
X-Forwarded-Encrypted: i=1; AL+hErGV3RH8V4hpHXfQFPP8uuw41McHP/G18ng2Tm3pEqO/aYbKvgQfT+zoC3ld/8MTYbHXvJslaSRk+xUbEvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPt4WN/guGa3Pg/lFOqtI2H0Bri+QUBiVwi1Jew2u+awQ0W5u6
	HX+WLCovechjgUQBKJMT/s6jPNP39UQ1s7g2CFHJ9nfU2N7g5wMaIiv7
X-Gm-Gg: AZFdTZemHX7UuQ4qE1HuF5JKQpnpWfPKoaUPilQ6f+uvEoKpGBRZIZoukG3JTG2Ocye
	Iz1+0vh4Gj1IuM1Exjo1StktaI18+abXmyy+n9p8qzWOAkJY97IOcJ+FTZoOU/SajFLKtD8d9v0
	Do2c6WZOPCzxbkp6YAjejwurt4q7vxrPOVBW2+Lo6r+WH2RpYv6GhFOOM4Pc17GhU/PXuX+b/y1
	M2193O7tnNTKsa/uChruSJyVRcAVy0M7cLOFG76Jtk+N+7UeqZxTsNuZx/sMETepxjvAJrVYChv
	eMV2xTh+/VHN8wkHVHQZqCvdc3g4V6lfGBCH9H9PPVf2GptwhFWUaBxVjsNjxhcVYQdz1XD+I9h
	ArBRWRjfpKybkHTngY5PCkD2DyVn/nSiC8sSWGOsjayfWgcG9b49MHLhQruEG/1B23hQ8z89Rss
	wPBKmpTLMQR+98ECpATjwnlotxDAX6BaD1b7Cc4fS7fcboVHyp6Pw9cdBa8cUDJKEuyrSTL3aHM
	TODK8iqx80AA6mOBLHHTdhswF8rFGC5EPIWfGO0FDTRI/FpDDuKF0MiSBZm2zbnx3dRIFJ8q8lO
	ZF6kpHtTOxbJA3uDKXh5svJKoC9DaRQap48agWk5dQ==
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7649307eec.0.1797189426348;
        Sun, 13 Dec 2026 11:17:06 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:05 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:44 +0530
Subject: [PATCH v3 3/9] dt-bindings: arm: omap: document missing AM33xx
 boards and SoMs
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
Message-Id: <20261214-ti-omap-dts-fix-v3-3-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=2268;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=gVmeb+HkgAakCJCksaynQNPhFlJbb9BuA5pJMNXn8Dg=;
 b=rEcNDGROStE7lI830p0stcIT+G72yT6oz118jHTHyzlRGjS45Hz+p24VZ1KiBvEjtWg5y07US
 it/IhEANsIbCtDZ+9j+9CweiTdA4ljIaQuG6irlY7GqvTvBFGeUDOjl
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM33xx devicetrees trigger dtbs_check warnings because their
compatibles are missing from omap.yaml.

Document the missing AM33xx compatibles (Bosch Guardian, Gumstix Pepper,
Moxa UC-2101, TCL SL50, BeagleBone Blue, AM335x EVM-SK, and VScom
OnRISC), and for boards based on the MYiR MYC-AM335X and Grinn ChiliSOM
modules.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index 80fb9c3a95df5..c97eb4953ed25 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -104,15 +104,22 @@ properties:
       - description: TI AM33 based platform
         items:
           - enum:
+              - bosch,am335x-guardian
               - compulab,cm-t335
               - eets,pdu001
+              - gumstix,am335x-pepper
+              - moxa,uc-2101
               - moxa,uc-8100-me-t
               - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
+              - tcl,am335x-sl50
               - ti,am335x-bone
+              - ti,am335x-bone-blue
               - ti,am335x-evm
+              - ti,am335x-evmsk
               - ti,am3359-icev2
+              - vscom,onrisc
           - const: ti,am33xx
 
       - description: Compulab board variants based on TI AM33
@@ -138,6 +145,20 @@ properties:
           - const: tq,tqma3359
           - const: ti,am33xx
 
+      - description: MYiR MYC-AM335X SoM based boards
+        items:
+          - enum:
+              - myir,myd-am335x
+          - const: myir,myc-am335x
+          - const: ti,am33xx
+
+      - description: Grinn ChiliSOM based boards
+        items:
+          - enum:
+              - grinn,am335x-chiliboard
+          - const: grinn,am335x-chilisom
+          - const: ti,am33xx
+
       - description: TI OMAP4430 SoC based platforms
         items:
           - enum:

-- 
2.56.1

