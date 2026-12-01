Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111597;
	b=0hYzg7IvNd5dtj6g71UaJd+i3gvgReHAJRJAzBCRN23dcAzVmkbSbJ5yxWs0ioU7tyDb
	 5WmKAtNFV4yButqsEHxh1r+9aTuMmxrvYcDtXNuSQXfuxDkKj2BuXDiCNvLvkQpaqxFIs
	 yS/xcdGUxwRTXiCVCwaxZPBj4rk+Zs5gTFHY/F2a4cRVYsIfpAosOm9RjJbJf5WBBxwdM
	 ZiI8tE7FCtojCohIGryUbgeLxU+yxnfj717e0W8dQuAcRADjfvqxVuL4xgL3O9+WuDW2B
	 Y/0MNUpsDW7n916DBHEFQDbW1Z8rSuP0u0IesdG0tBYiDs0HlNZZQ0mtJZxqW8Gj8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111597;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mRi0+7SWnLBDNSUWyXrf/Kx0g/IYyBzkLPFV+PL/vXM=;
	b=iTBK51kbffRxUWOVu7wnUSu29ATqBMgAYqhuA8M9/7xZPPLntqg76qICael1uutowUpN
	 cnD+hdWVe6x15Btswg8j1s1+QiM/Rxsdxd7SdEhOOvQkxQwzzonShn6kWtt/3o8fyAwRT
	 6Nfj9cL80MRSzn865Dz28HlEfmLNOymB60DljpqVcggf5K7mlYRrH4514ExH8zqkSUXEI
	 lRPkMbBtTJ61yNWE6GonO2R4DIg7PxPLLzFvFxDZi0rBXTMN1Y19ejLyDMzx72XhrAFKd
	 bkR0dimDlvOqlkScmeHOr/t8Orr56UaQ7FOx+xd0b7+VVoHGFKigjvSYNulVm0pVdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=X4qT0JxM;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91E5606A320;
	Tue,  1 Dec 2026 07:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=X4qT0JxM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796111595;
	bh=iYvsnSz6mm0BjHCY2H7Minradpeb54X02jxYlY4Co5s=;
	h=From:Date:Subject:To:Cc:From;
	b=X4qT0JxMEkUu/GJ3mO54oBlDr8rG8SvTPqznjBSaDvKUk5/u9Sl4KBQVaXNjxqDrZ
	 PTqo8tpg46JaQYJ68lC+DKiaMr3MHWSg+yYkF3ypl8NYSEfcrP95KQEL0kKqlXELTz
	 JUIE5e1LphJSCzssIufbzc8SGiCSX3qTdhMgxqFxgDHh6GFwR+YnVxZoxFiuaMf74k
	 DDrpSGJQj/SBh0w4bcVdajB511Cs4gpH70txSTnAZvX3VI035gv9hqK6zox9QMt0yE
	 BhWlXTn7KFKj5th9PLd1qy7pcwwP8ArfYdxCjg0T51Zm88F28tVI9BfD7p6vzilmE0
	 ROAETlF5BpAPw==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FDED17E0390;
	Tue, 01 Dec 2026 08:53:14 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Tue, 01 Dec 2026 08:53:01 +0100
Subject: [PATCH] dt-bindings: phy: mediatek,xsphy: Add support for MT8189
 SoC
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
Message-Id: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWNQQ6DIBBFr0Jm3UkA09Z6lcaFwKizAC1gQ2O8e
 0lNl+8n/70dEkWmBJ3YIdKbEy+hgroIsPMQJkJ2lUFLfVOqkehzq9oHuoyGg+MwJSxpnT/oDI1
 WXaXT9wbqfY00cvmpn/3JkV5bLeRzBDMkQrt4z7kTgUrGfwX64/gC0PYifpsAAAA=
X-Change-ID: 20261130-mt8189-dt-bindings-xsphy-dbefc150d273
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: kernel@collabora.com, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796111594; l=950;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=iYvsnSz6mm0BjHCY2H7Minradpeb54X02jxYlY4Co5s=;
 b=r4HhEzRGa2YAJQuKytD8jfcbY5E8TxLxUq7nVgbi/91xYRPg1nekM0wRVV7q3vCf8A7Y6L8Bg
 0zgphScrnYkBk/RJSrtJctnJiXPtwM4GQzhv3w3223vKxeaRrPtoBkw
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

Add compatible for XS-PHY IP found on MT8189 SoC

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
index c00115edf7ab..e779e21a725b 100644
--- a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
+++ b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
@@ -50,6 +50,7 @@ properties:
           - mediatek,mt3611-xsphy
           - mediatek,mt3612-xsphy
           - mediatek,mt7988-xsphy
+          - mediatek,mt8189-xsphy
       - const: mediatek,xsphy
 
   reg:

---
base-commit: c38c0dcbcf0d701aa9775b6cdfeb219050efde8c
change-id: 20261130-mt8189-dt-bindings-xsphy-dbefc150d273

Best regards,
-- 
Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

