Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715138;
	b=JWOj8ohavTKxYbp5NXlMFYcKTgA3Jzsv2NMPNX4KtojGmMx6rIOqgjcHsWa0jqg8gbUs
	 eQF3q19p6lBSncJvFPANaNdsfMV2VI3HHNnN96MwgjX1v3cGR5aw/Wim4EaWt4zlmw3WA
	 UdcgTThX3FvMaUP9OzXXK2zJKfMq34cKkVGF6ronU/ig6YehADFocatHnRwCXdvAlMNT8
	 zf9/ohVJTLalouDKdRZxIbZ3g4hWNNq2VpV2K+wanb8pF+D1uHk5027C3IlTlJowaVFDB
	 bCWD3qOZ5GugF8j4w1TvlDyiXNwOvhy96UllfPffmtMr7EU1UjF/iURArkmRxoEBOIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715138;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=Xb0hrLdRhVbWF9yiA7OkL46T7s0YERMWoTCzPesIhGY=;
	b=sUl8/vCuG73iXPJ5BsNVB2ho4PiIsaNM9m85fQeHON/flHCNiscCp3Vzzqx2G1+WUegF
	 IjhUkLYWL919qk81j1SHBKmWg8WD5G/0aPeRkbGWTxksd78BFvfDI4fC7U56+pTqu9xsn
	 +cVvBm4w/A5qvjyE/fz3y2eExz4k6fK1bcQfD6TK4paMqAP4ixjoLnWi77p7LmObdrTaT
	 QNOUYtRVmKCjxR/Uw9slprIJANnSVDSdLDaV3vB8otvi39gLJFppatI5wbIqADgu2QFwm
	 q/wr2Zdkd5ne/MMcCl/MWRkGRJ307Do33LzMRfAMcsZr+kHyl7wd+F+DGdeWyF44c3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=gsMGnfyT;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02522606A31D;
	Tue,  8 Dec 2026 07:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02522606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=gsMGnfyT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Xb0hrLdRhVbWF9yiA7OkL46T7s0YERMWoTCzPesIhGY=; b=gsMGnfyT/IDXMhs756cF8z585M
	YW5kfJLKfX259bSxsdRC2JRLT06/6G4MBm1l2Hp/KtcodFCCnBZ01mNcAhdL4GXbsqBA6Bq/L/EKi
	JNxKFWxQfpXO+OrGBbznWcVrH6d2P3IWVLPYv0coQt9JBDqzPxaYrIJBtihU4CGYA2bAo7QRFl4+A
	upuxocsgWdJjiBaXYU0sHMcisHgGqPBdQtcBoZtrcLNCYY7OObT9b7LNCWO1l4mv21OlL6/8Tw44c
	FTGj0UzB35k7qcJdEsrnkUBQoYCL5GjQ4daIvRI4Kfa9SFBAlBxkY3wdxEXMQw20LhhOWWEHzsP+I
	aUepDOwQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapgN-0061sB-2O;
	Tue, 08 Dec 2026 07:32:16 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 2/4] dt-bindings: arm: mstar: add the M7642 and the FFALCON 65S535D Pro
Date: Tue,  8 Dec 2026 15:31:42 +0800
Message-ID: <20261208073144.2257688-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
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
X-Debian-User: emfox

The m7642 is a TV SoC that MediaTek markets as the MT9652. The 65S535D
Pro is a 65 inch 4K television from FFALCON, the TCL FFALCON brand.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/arm/mstar/mstar.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
index 937059fcc..d9ec936ec 100644
--- a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
+++ b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
@@ -37,6 +37,12 @@ properties:
               - thingyjp,breadbee # thingy.jp BreadBee
           - const: mstar,infinity3
 
+      - description: m7642 boards (MediaTek MT9652)
+        items:
+          - enum:
+              - ffalcon,65s535d-pro # FFALCON 65S535D Pro
+          - const: mstar,m7642
+
       - description: mercury5 boards
         items:
           - enum:
