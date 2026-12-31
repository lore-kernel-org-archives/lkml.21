Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761362;
	b=gIOf/sBRcf/jZEyl9EYkgq+A2CC9AdegWQxeA7MVRUy7x10drQIPF9oyfdO/JRjyhO0e
	 y2DFuLqtEzK/llF6+bNpDnFfznYOA0PuwDRmCMdkFFJkfDNPyTu+rgT/FayZNo42IJYkU
	 ezk0js4wUvkOjcWmps+U0x+R3aCfttWNhQcEMmvPGnVBzwDpLyRYTsuMRzQ4nc+M2uLLX
	 ieQ2DCO8skwE/HZfzSXP/wJNiLVdAmSObvIIHbUmb9zsoHD4EHTkf18Hvovil0XIJK+vq
	 FGWhLbaJLBZtFfYGox/1w0sJJ3wMh8g60NPnrXpu1L75kd57Chy3MPwjLXVpwd6qLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761362;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DdDiZauIY19ZsPIpD7IUtn3k9i8dFU0ZjvtaIjZ4+JI=;
	b=lqPN8JDr2yNdq9nAgbcOzVP8TMzEGDEydPmVO+p5PTapYLCebgjRHUg+fgevh4XEr/ik
	 9j686VKFwiRYVJXgu562Q4zM3dI/y0wHVR3F7Z+Rm1gmtfOJAq9VQAXEEochtCr1jc2bY
	 AIsHwp3ZdbNMmhmYhGXfBgKSk1gCHoA0p2wqc39skzOgru8tCBqSqS19f4H80rrf7PrQx
	 u47oEiugWCA1TrgzlurPelMYe6kPOmosFzl4ldBtoTvWmFGBITUwEghWnZkh30V2wpExi
	 Wo2tfVV5f69IQDclklr6or+U1/3wrouEM+dBTQ1chG+H6oOaXdPiuEMfAtqGVUL/0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B034F60A2604;
	Thu, 31 Dec 2026 23:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B034F60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id D1C5C2022B;
	Thu, 31 Dec 2026 23:55:57 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/6] dt-bindings: arm: mediatek: Add Volla Phone Plinius
Date: Fri,  1 Jan 2027 01:55:44 +0200
Message-ID: <20261231-mt6878-initial-v1-1-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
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

The Volla Phone Plinius and the Gigaset GS6 share the same ODM design.
List both models before the MT6878 SoC compatible.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..0c9735b092b7 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - const: volla,ansuz
+          - const: gigaset,gs6
+          - const: mediatek,mt6878
       - items:
           - enum:
               - bananapi,bpi-r64
