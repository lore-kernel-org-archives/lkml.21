Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760775;
	b=EB22DddG3RCrB2a4OBQlC8127ZDbppC8mVVHEQaOIyDV27vFmmYhoD4mXxawAliyfRl1
	 DJNeT0iXgZFqdoWqlod4X2jkXS09u+/VpgusKpXS7j02+AR7UGPk7gxPNK7nyNSRLDtpI
	 G5oSObeLnucwZwylWrKDpj1y2yISdbOr+ZsyzhEvAdINkMwbVQhau4ZVF9SolztWZOtHx
	 kq0zH1zIpTBw04VNRtuVEo8yKd1s4+uCYNIWmzC1nBwKj1JRaCyBEX20YFjUA5yfc8vGo
	 AIbCgvT2df24y/Jka5ZcW4lq/DNb4z8oAzJ4ofxlJw313i/1lBO/twF0CUH2DPr/0+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760775;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ra0nC4pW1hSt78aSqFVbwQdQbX+hR/RhBnTqs2n1r8A=;
	b=CR0FA8AYKFPZDm/dMsX4lzK2ozcj6zLkxMvnAGHk6Y3mWbVCp3zeW9CHsi82Wj4PIFZw
	 mx1xn9U+aD8nnquWxNk4HRNcOxKDazZf6pTKaRG+KIsVduKVpvjhKwjTdPp4dBJ/NvEgk
	 xf9WUHPhIpclFQxOOJxWCgEBPSWT+eiJ5DDZRLgmXOcmXuUQxo21NDPRFa/o71fU3Z14n
	 k8RgOshEA9+p9dpnezEKnP8F2Pb4Ll1sJPR+SfzfVSQLyUNy5zDA/pqn6l3pqQ913G8Tk
	 J73PntrN0xPUG8aVErdZT5cqSbwexu9PUy19fs/41TpUylGJbU/J4iltCysB4LJLgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F186A606A684;
	Thu, 31 Dec 2026 23:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F186A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 2EF6720222;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 03/10] dt-bindings: arm: mediatek: Add Volla Phone and Phone X
Date: Fri,  1 Jan 2027 01:45:55 +0200
Message-ID: <20261231-mt6763-initial-v1-3-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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

The Volla Phone and the Gigaset GS290 share one ODM design. The Volla
Phone X and the Gigaset GX290 share another.

List each Volla model first, followed by its Gigaset counterpart. Use
the MT6763 compatible for the MT6763V on both boards.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..b838e0f57e33 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -54,6 +54,14 @@ properties:
           - enum:
               - mediatek,mt6755-evb
           - const: mediatek,mt6755
+      - items:
+          - const: volla,yggdrasil
+          - const: gigaset,gs290
+          - const: mediatek,mt6763
+      - items:
+          - const: volla,yggdrasilx
+          - const: gigaset,gx290
+          - const: mediatek,mt6763
       - items:
           - enum:
               - mediatek,mt6765-evb
