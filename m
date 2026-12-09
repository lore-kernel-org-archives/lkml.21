Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851013;
	b=j7x2+a5gbe2RDIGvNfboy22KIQ0RehuVu8W1qSHP5cGZooLFKTNhHW6LnoDMHg58tEgZ
	 XXg0Jcx+RGxgf/Q8XT87QD9sJIEMAT2trs1posapFCrzR92e1KlgmzOdjwd6YXYzSPDUA
	 MeOyhe3yJyse2sngDNmTX7COSm30esx113sNUpgylKtShQkUkwPCUFDfGM1U4lOZWVT50
	 HG2f3W93d/jN1VbQjITBTVudSn7y6HbEgfIThgEX3jCa15fsCjo/nSvJHvKqL3nB4a8oH
	 dmb6KhAekOVdPJpmV7Teu61z795Jw8d0pZAPXLAjsQc5X4Sg3X9HfkcWcbcEAYxGkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
	b=BRisUOzAI1EjNrw6K2ld1Ldy/OsL7/1D8Yhp4FA+J9rAvQlsrv9dUByceDrdSuacPAlW
	 wRE8bq60paYs9mx28N/caxz0BrMoLTAbJAEoVy6Lqsibf87BzYzc10iqI1DeQ5mFiU9ea
	 lbKH1vtBLdq8bMsWhyRNhOVzDXIa+qpRDhGFffUwHyWjaJ907TIOFyLtgpgRfnFa7SJpn
	 35JsHSouT28JCZYmMkzXC8xCImZoDyk8nPucq+xaO3uK+/RZbhq6qo26WBtMaTCAvu0aF
	 Mn1zpDiOOMaHDYl83cGw8NCpELmHuQwsQHjGaLPyoTKac3mjHjU5p+cpzu8dLHzswbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/72nO4j";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBF2606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBF2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/72nO4j
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3861d608cdcso228917eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851012; x=1797455812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=J/72nO4ju7ER2urrudS9HsMgrXglu9n+4UZ5CQzbq1W3efghkzN1xk3x0IvmONtEHN
         66pLN9Off/Pe5An/xt/CZctb6ofAaL7Wmjun8WVRvfKawRcNspm+fH+ulqko3tj/R401
         ximW87g8WSd8ZZzIVQcpkzceRqAFlvf9PjHCgXFtB38NkOCaeUZ0T2xs7k17Y1Fj2Ndg
         M7Dz5bLDRv+p+0GlJEAgWkj4YdK0BSjVGzMA0tlbpwAODAkw1cK+tGFkH43vR0FuRXlS
         TKkMXA/JSqhxr6vb0YI8c3yMQE9ROzxBZDl/f/zie2cGLSusK0C6yUFk6HGY7GIP4bVX
         pnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851012; x=1797455812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=VzfHBUQkXm91to2YBtdfc6vaDhr0fUglVnZHCVj5NxS4FMQJ+/3r2QJ3R9QntsMZbh
         pKorRpK3XKLgzqpAIOziRa0qV/UCnQI+NBHopWQh8eqNs4xL/v/tM7Ve/IdlPxLcEPsA
         hhSLyU+8gzkWLXFjYZaf8g3dbpIl1zceFpsFB+QaGOa923/+JxlbJZ9pKB5y4dGFg4kh
         PE+0EvonWZg+Wakcvcs5ODUOoMH3BL9Ru4MzaA5wt6ewkD0s5afIBgXvheTZhmhhIHrJ
         2rb/OSgBpkD/8rMDqnWVEKfKjjNywuuK0As2m+MRTKZn/YdNIOSrrDS+p4UoISSKPt7+
         cTyw==
X-Forwarded-Encrypted: i=1; AL+hErGz4Yr8/5l88fgVQIXmqeTWjZiqKmyMWJlCuzzKMx4sLSXo1sn2A+nbytFCNTQdC1o1dFwD5CVUEmNzZAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRy9qB+GIVUO7lxcz8oVrvPWRASLUpnhKYPSUgY7zhTm/mCWdh
	bMZf/sq2HGahZKGjlsDT3aGC13iRuvqKdnljTg6GL6gLCAoPDhbaQr9z
X-Gm-Gg: AZFdTZd6XnEUldi4h7gIxbVtBrjNIjYQvRfrpk3RRMPIqNGVjpU10YK49H6F1W12v1h
	z2exZIk2BFuagJ6aaOFdQvQF94jK1RJZmgy8hYmliRn+auBNZg+Yc/vGY4tjRiDvQrpdb/pwIlS
	/sFpXs+DWrRp2WsP1ed5gKN7armZSulx8UoSRAeScYaoku2N0aePCoNpMCtc/HTiWyrkYK5eaPF
	RCgHaoPNNbR1kA3wO3zCQGMYPWDen/io8obOUHkzi0ED+gwHdLSDARsh6kFYQBEUderyNHfnZvF
	88XBQFnqJwHulPyIcXpQG57sCcuhiQ5pTRuXHDo38kZWBQxOeCFimbs5qcETPz4fyUHt0IsmibW
	DRNneedOIFhuWJZwYeFFGKZuoMopD8F5y5YyipQb54A98zHoUZj18W22S4Z7MrZMRMpfz9n60/2
	ePI7NOcPLh4R5F+PXh/kXPhSZg4oZ9b5jT+p6/M5J/NCOso7Wq6q04SE0vHc9cKcgasru7tZ+TS
	oh+sCsvhF2lAMi9Qp6xsrKn9X+lkz8ZzCWT/A8V7friXDTDAKPuHvGWZuajkRlKHC8uMeewT3IE
	PCT3oAq11UjP62KskumzFEP9Kja79d/hpH4YWeLfvA==
X-Received: by 2002:a05:693c:20c1:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389c3bd3cdemr3595807eec.2.1796851011605;
        Wed, 09 Dec 2026 13:16:51 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:51 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:11 +0530
Subject: [PATCH v2 4/8] dt-bindings: arm: omap: document BeagleBone family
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
Message-Id: <20261210-ti-omap-dts-fix-v2-4-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2084;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=yDy3qwhUbHNxqRrpYj3KgENvcONodi9TK8Q19eeqH4E=;
 b=iZehHa1UMktk14/MaNcDSLbhgqNc08KYFqDyoYXRpBAaIub3j/V2x+UByXK77k9mjR4gqmJ3/
 k2eTjBQVoI1APFwYMNM6dz5ej+AttIDlBuL9u0mLeBKH1jGcGlH0N14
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

