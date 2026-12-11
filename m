Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986108;
	b=jtXwPvsd/g4t1TocTp9uHgoxH5i4ISjPFxx3xTksJwvP6WrUf98C4FW5zii8hDo98FSF
	 msBoBbUQ7V88Uvto0GfIIVfAZ7eo9lk6P+sc64C0udd2Y9vu4fLwH+d2c1tb7MGi7wpUh
	 b4/+xy+CTO/1g390ovtOMO+41Kz1O53cCv5QBHj9R19Q+jX0UZHQu+XF6aADSioBo3HBr
	 EszmVNEpS+BYZztB6f2aZnTb2fG+FzYTdrhL0Vr6re2qkmJTDL2qbsLVKzAsM+r+DzhVn
	 H4xpP3cOXCDL4ISX/CFXCp7Fbm7rqSr8v9mn55+MZRE1sgl/rKHJxLLl6CL3E1ROFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986108;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z0j1hM/WlLO1PfRJRAr5bmpyEVVUF72X1UUeec/ykWQ=;
	b=biJxf8tfUWG+2ydfkDQxIH+SHsWZkDLJdT4mcaigOOJw73zhD9Zvb+Uocc677YXRUrnX
	 5mb+78jBpxFvMdbdqOFncS6vUjsKzViJff6ZdNWuFd/OiftWjdXgEQdjbvmMnGVIDLKE7
	 b/5jaESqNF6MHS5oZtwVIm288dYDlEzGbA1BIiIbxh4IBU/P1EDwSCv0Z6MQG0pxLEN2Y
	 +nrwMPD/T1g7deivODvJCAhYhwVsh3ZRhshTZukMlD1A3SU+hApfiPIGEtuXGV9/H6EVV
	 5O1wgyVQA81tACQdS+1JCJ7IEP7cBHTj71X1bBmMevQ5JYIUgr+0tpYCNigUlL408JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QqDwSEkD;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67198606A325;
	Fri, 11 Dec 2026 10:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67198606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QqDwSEkD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796986106;
	bh=hAXzeGf8/uTrX9X16yUcJDeHWjPsBeOAlZFlgd8JscM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QqDwSEkDbLG1cfTDSXS2rYqsEZiaxgu6yMapvEMY+gQkH794BMqjwW8YbYPYSqbFu
	 2WZCGSepJ00OgiPgeXOS+kVlzriMld5y2eFA6+QCvAHV1IDXgoOjV7EVQKxBDN3tfi
	 RRsCFywSW976EMjhVkuWUn7aTq/bAYQbQkuVqX2GLMWdWTM12wQPmn6MsuvHBOA8cT
	 2XOZtHhYkwyxrp+5Kown0DuK6fvfTlszreYUb+LDAyIU8+LhHgULXx2dWAxhB3QZwq
	 pdn5iyU3bH3zOWM42GPyU0hQlu0r19eL/+UbCjn1TdEwNOqT+HvbyRTv4mKHZKNQ8a
	 DE2u01CI2o+Fg==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4E54217E0B2D;
	Fri, 11 Dec 2026 11:48:26 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Fri, 11 Dec 2026 11:48:10 +0100
Subject: [PATCH v4 1/3] dt-bindings: arm: mediatek: add Mediatek Genio
 520/720-EVK boards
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
Message-Id: <20261211-add-mediatek-genio-520-720-evk-v4-1-4f5a980f5f61@collabora.com>
References: <20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com>
In-Reply-To: <20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>
Cc: kernel@collabora.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986105; l=1623;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=hAXzeGf8/uTrX9X16yUcJDeHWjPsBeOAlZFlgd8JscM=;
 b=MonbUuHZjJRWNeqlkuk5XmRfRq0PjbFn5czfFwHG3xU2dTImjFYSOCXsGR2I1OSfmJAaS+OXQ
 RxLE7PSZ+JZAN40olutDsWIQcCFggLiOc8S23ZOywSCvBQoaqu+eWfQ
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

Add compatible strings for the Mediatek Genio 520-EVK (based on
MT8371 SoC) and Mediatek Genio 720-EVK (based on MT8391 SoC) boards.
MT8391 and MT8371 SoC are less powerful variants of MT8189 SoC,
with identical hardware register maps.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..c9390d2a8fc2 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -445,6 +445,11 @@ properties:
               - mediatek,mt8370-evk
           - const: mediatek,mt8370
           - const: mediatek,mt8188
+      - items:
+          - enum:
+              - mediatek,mt8371-evk
+          - const: mediatek,mt8371
+          - const: mediatek,mt8189
       - items:
           - enum:
               - ezurio,mt8390-tungsten-smarc
@@ -452,6 +457,11 @@ properties:
               - mediatek,mt8390-evk
           - const: mediatek,mt8390
           - const: mediatek,mt8188
+      - items:
+          - enum:
+              - mediatek,mt8391-evk
+          - const: mediatek,mt8391
+          - const: mediatek,mt8189
       - items:
           - enum:
               - kontron,3-5-sbc-i1200

-- 
2.56.1

