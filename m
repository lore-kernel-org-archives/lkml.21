Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761104;
	b=n82VZrT4BVm7AjPx3E93Dx1HaeWxFmBUofdkDqw2L5HxusrEz1a4A6XYZ1F2IEJbIvBz
	 RVDVXyhnJFN4kBh3mIlBmxAl7c5wryWIo/LfwOPHiR5HhQq4qGIlcZC7zQEb4UKk4+voH
	 QrqTJm1qY2lH5Vur5KbySPl/NyhS9MpXW+9CYhA642v7ZOpVcJOI2yEcCelShyIwtDrid
	 Y4p0rmBiimZFUvGARaNPkXntpSnYBHlXT7/ggHNsSeYmQ+SREjFXxRZ6n5zTV8SB9gB/x
	 R1OrPD51CYxt8pB2Z+C2I48bmVHxyFQQl04kfqInmkMmhTeftAAbMZxC5a55f0MjsXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761104;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4cwhubMiwmp/AUny5ureD4PePUdRdoROCuOYE0XgL8o=;
	b=McwitYATGZl7LDc+u20CICH/tQg1sbN9e1EOSQABvXzIlg3eHbJWz9ZJrTHEYm3LCWf3
	 NVKrJjA9bI9UWik8wMuInZMKi4AVZBXmgIgVIiBLR6d52+goVvARFfbDOnI0owaMMS4X5
	 TnPlzU+tefobPI/zqS+sNoVcvqcfMypTmYvsUf+revo1P6vVYPkiVQ+wrvrekU9DxB3v9
	 IivGsuAs0YukiL4PV+Ez6w8k8LdUZh/OhMZEnUijGyfjwXMIqIt4o/12cf3OfVPr2hNRY
	 LuUfauZqLXDrBhfCUHqpAGHi8eOm/AIBqgyC+kv+OGJLTlXltiarg14+y2lNlz68N4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD42606A699;
	Thu, 31 Dec 2026 23:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD42606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 94F2A200C6;
	Thu, 31 Dec 2026 23:51:40 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Roman Vivchar <rva333@protonmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: arm: mediatek: Add Volla Phone 22
Date: Fri,  1 Jan 2027 01:51:27 +0200
Message-ID: <20261231-mt6768-initial-v1-1-fa7d7b7e6a12@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
References: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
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

The Volla Phone 22 and the Gigaset GS5 share the same ODM design. List
both models before the SoC compatibles.

Use the MT6769 compatible for the MT6769Z and retain MT6768 as the
common platform fallback.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 37189fb177c7..c1560eb0685a 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -58,6 +58,11 @@ properties:
           - enum:
               - mediatek,mt6765-evb
           - const: mediatek,mt6765
+      - items:
+          - const: volla,mimameid
+          - const: gigaset,gs5
+          - const: mediatek,mt6769
+          - const: mediatek,mt6768
       - items:
           - enum:
               - xiaomi,merlin
