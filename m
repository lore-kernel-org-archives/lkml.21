Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987325;
	b=ExwGFeZZRIv+Eesw5AvSmQ2A//RSvz4HGwDCAF19y26iF5ihd0Xx30rbtr0PzQXXU7j1
	 NViFjOB30rCZT73I+hE4DXjX0cKacP4EJxTAleRVdKAvYzgoUECanj1TiTD0tDgslw0d3
	 wuEDm+pXtmgi8R5oui0HTL8H26k1VTvX2C+eUvYzHlzeH3VltO9naOfk6jBeT663aBWmQ
	 RvB4ofXnPi1BS9B3p02pSKjRv980krCUa4PVWdtii+JR0SmmAUPdmIbOwskHCUxixls1J
	 GlEEqwjh3nf8Q9b3iC84PSG3tJQ0znS/Gabi7kYd2xb+lENc/bzyHM4ObJ6oRsQO7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	b=OEu3ANg/tg+HlevCU0+RfvntCc3Xkzupfv6Rw2gGGjtoRlrciui8NOttAUx390jwM2LG
	 SWc7nfqTxrYlwvOWhBKHPCuLzpDZ1OLoRdjeoTYy8N8jD/Mo5uNWB9G8AQAPxp1vvFg3u
	 cT4YNtZ3onv+MjC/f8u1c5o351al/SM25rUMQ6Jtk8ZPSyix586rFk+XM0Oq1bafy/1E1
	 kdzD4S4cssmItzUVG35hyeZDwQ0UyfsoUOgGWFDpS5oetxQ+snN+tZ5blqwboi0GHNbiL
	 gEvpSfAcfjF3Gt7nGZ/vBjD3l6P4sctEwP4HBmcJyFS2lOfrTyVlTtcjCJ5jlAHDF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GslizhP;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFFA606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFFA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GslizhP
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so100252535e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987323; x=1796592123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=0GslizhPBWrqxjK4YtSIlZPsiBsxrwQXnJlyzIHcJZo+xBfrojUBC9uRtiolXi0Eml
         p+LkZM2FiHxhWtQRpSjvoLijwPplEMLJSHWJ0OQFP6uCO8UaKtbzvBZFnw1A9A21KVhT
         bLtFl6SzI11G4g8bu3fzTv7Lcie8sdUaIjo+gcUIjLU0q0dnSdEglOlGBRhbfeIWvEDh
         HzXGxODElTc5yrRHFAawZ91CrdRIlcdCTbCd/9R3qwouWAUZtbjZjhlYkJneaafDjmQe
         JXJhg0UXD3h8qU+kvQmu2RGuHVh50yLLhjUR9P4MSUxTfv+cfEs9ha8a7sgaxNxJuxeK
         kOYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987323; x=1796592123;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=BFPuVr1msYvgHtht0PkZWiw5jQrawX/51jDAszWYX4BuoVj/Dho7CP0sP+mUGgjYQp
         eEv5H0qW0vqELjvA8UQGIF0cNx338hapKmTLdC8fwO7nfGqyOWWM4j34YxwkmoZmDl1Y
         SZ29fWaAYt8mzVhGDpweuTHtgSACP0fD7YqrYNPgSa3PPgoUi/glC475SkblAS+m5mje
         Rmi9IZzw9zreHQ2S78eK/vpy7trYAU8vJ7ggaYfafV+NBESaRPmGFW1jbuMoAXYbEGYq
         GWPkMnhPLopUbu+tjpV2CDGhM+1rl7nC+U2P2gxvjsvtsG4InQYON8l6O4NnrasmpVIx
         O78w==
X-Forwarded-Encrypted: i=1; AL+hErErJ2rtMXgwgNcR8itJ50CBaO82YmfBzNtzbJZ+T4UwAzGvOBIgMSx0exkVcegyL7siiAgp5w13gRHZeM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qtc57FcGpa+gCK9SYr/BZ8WXXdwxN6OQK7g57Va5h1Scbtaay
	6nvnK0PxSzND7E7zcoLgsIwB6Lydgw+d3RJWpen9PqJn6I/gaLaxmWmx
X-Gm-Gg: AZFdTZd3Hx/hgkP2+ylaRvamUnTLLiu4WEc1UV3aAlQQzH8pUfEcyQMPavc0pJoPkcv
	tAJ7h/J1ql5LhZqjQ1fHeahT6uzxhu2oo8RlC4ga1cn4gdlKSy377xl4WlBjkV4MkkUdMC3xTM+
	8F4kxAmsbReVJ+wiCUG8EKCbejigLRxKzOUSE80D/25NLDx0l6IoNUP9hBiwaNibtgy1iiKudzl
	q9+cTxFiaeF9umZl1IE1ZRFFdq6flW/vvIPJGtBlLGMY82/EZK4undojeOdX4sVx8dKVr9B+q1B
	XfVEGXoS6ZcC467ArLDUFxi6lnHKyX9jcCENmUG6uKBKGBgaA6Jj4g2f18Q69hVzYVyHxQFGgyV
	DNaf59fQ/cjq+lYNdx4VCWjU3puuntdX74mms2b5mVLnmMtX5YowWorAHIWd+Z3qARgJUbCWbZ4
	YBDt8vr0FQhV9Ce9URav7C8CCBTEkwGfqC6NxZVgZ4M9TYvMD0fspqecDJFU0LM1yXXpeJzACAq
	3cFIIjUFWfwqU/rB8kimI8dgrXf1lKgAX4+eUFmWMP5KrRjLNGPfnIRE/FL9HqIJi4ySHILndNT
	RwBV9Sva8/u4Lg4xSx+KUje+q6nwcmqOCr6JSels7faA8iDh0QnpCCrnG7K9B69+oXfHddfioP/
	zAarQU0yaoFyHIpOeoVzbxIJrhg205OjDWB3S14eTdWOBKOCvQXUqB2uggVC4ptm5G86s0KZafH
	Pi//sc
X-Received: by 2002:a05:600c:8210:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bb887865b5mr625677655e9.0.1795987322924;
        Sun, 29 Nov 2026 13:22:02 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm580735205e9.2.2026.11.29.13.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:22:02 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk@kernel.org,
	conor+dt@kernel.org,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	maddy@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Sun, 29 Nov 2026 16:21:47 -0500
Message-ID: <20261129212153.2663628-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the vendor prefix for WatchGuard Technologies, Inc.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..898bb9396454 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1891,6 +1891,8 @@ patternProperties:
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
     description: Wandbord (Technexion)
+  "^watchguard,.*":
+    description: WatchGuard Technologies, Inc.
   "^waveshare,.*":
     description: Waveshare Electronics
   "^wd,.*":
-- 
2.53.0

