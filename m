Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969097;
	b=QfeLF9grC1i+SlfCPjVOWH+PWsoL0JAPdSIlBUmTlzRzVTSpMg9b6myieqwJU8FAT4K6
	 J633EfDpX54wzyudoXc+oe6rDkgq6SkWYlavLstN8VI77ZZ1CEVlQ3BJaO4orW3laZiSJ
	 W+ghxmGrJG7Mp80rqx1u3YvW4KYKOSPBk582LmA111WVh55wau8o/PPb0Co7SI7wclvuE
	 0+Rbl/FSeqBwvC5cOw3UUUVV4O4c+msTGYFvPCk9FtqQvyOoj9KItOyECZoPZLSaf741A
	 BTk4N4pH4TfZJRtC/s4xQKxcZmJe/px9Me3BoHwWVpCMP30YWRVDQiyOoxNftmArLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969097;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HRYOEHOaYizGMfSvCu3P679WefoiPIA1MdL7d0o6LuQ=;
	b=k3X/8cb40IgblY6TAdgEjW5N/GEUvGLARMmP6DRYgJ6Uk4IYZzISQEykaFvoaYXALySe
	 q5iyOAoIKOkdMd/JLAdexKuZYS3+VmSNcUCTauHcEvyQlRqDdzeVdr8/bTEyKSUYyV1AL
	 TsOpIcOfeHFzSeEegWSONyMctraVcu67cuad87ept9NYOzZ+JDTDsOokC7Kz9M5LeSCkM
	 WjYt4jOCD3B2A3oSZWx0Hcq1Uaqjn4RvKDplkXP/G7y++x2M1O9oEKG18s/KrKcZg3E7h
	 +B2ctbl+lb62TSN3ax+sJlOE6zhGvU/pR+U7bZEdjan1PJymtwM9QwMFo+QkxCM2Oug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=SVsnfyEd;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559EC606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559EC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=SVsnfyEd
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lNWyqc/obH2+LKKBF877ZlsV0bIl1NnhpZQdKSaFoiE=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969094; v=1; x=1798573894;
 b=SVsnfyEdmWGnvjvo9RMmIVXaXORX+ewYr0i1Oy9QikvUF4ysuq/sQB203TV5LnMETya4z6pN
 BVZx6PFzR9NewLOZJxUZhm4yGkGn/IAh7SuNLrTvgeoHBZF+8eIkEydhjWjG2s411his1dx62Kf
 JGI2uxys93XbX+c48whTrZ6Tjn9+rLTGRTcsGn4Ff2Vs96JpXmoORUfMGCf+bCAISjkBot/f2tD
 TvoQ6sCbK9iFN88K5wGLn6qdzIJ1wLNVFgbJ/tBV5xxXTS0BuxG/lJWPkhQgu7wsrRwIbVeltGd
 Rb0QfgwJVpuEISBr0Gkxm0wueW5FQUsQDCgys7nRvZ1jA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 07687ac3ef4bdd47;
	Tue, 22 Dec 2026 19:51:34 +0000
X-Mizu-Trace-ID: 07687ac3ef4bdd47
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	Conor Dooley <conor.dooley@microchip.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 1/2] dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
Date: Tue, 22 Dec 2026 21:50:56 +0200
Message-ID: <20261222195107.440675-2-david@daika.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222195107.440675-1-david@daika.dev>
References: <20261222195107.440675-1-david@daika.dev>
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

Add compatible string for the Xiaomi TV Stick 4K (codename soul, model
MDZ-27-AA), based on the Amlogic Meson S4 S905Y4 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: David Lishchyshen <david@daika.dev>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa13..3a7c488e38441 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -260,6 +260,7 @@ properties:
         items:
           - enum:
               - khadas,vim1s
+              - xiaomi,soul
           - const: amlogic,s905y4
           - const: amlogic,s4
 
-- 
2.98.0

