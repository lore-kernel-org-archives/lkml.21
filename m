Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761199;
	b=3mjiMhXYY5vZNI5fJ4lTCtFm0ER6DHlVRcmhNWrzl11D+n7aL+oFUEaCwZzzVCYWcZR4
	 WKYmEPMFavL7DNFkbwWRoIdKb4WFo7oQOgQ9vzHphIxgO0k+oJ9QpsEfeTFSdjNIsf148
	 i8efwCVaDIrFWUrxBKXz20CenJlnuB/eDgriHp8oiXgC9TRob0s6LaHJLgT46WH4ENsu7
	 X8DMMNIlZNlicGqYUzYKhi79TlA/uF8wwaGNhEWkxp9a0Y+seOswFDDXXaAXHPr1KaNKj
	 HgmJz6f61eP+8C0pkNcJFwj2o1XmJU2OB9kvfK7td8dImVTjNPDJr4gIS2DsiETzW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761199;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Jr94VcpxGmn7+7HPv5Q0si/gjKGWp+L0OdBT/7C4qZw=;
	b=4Ux2i73zwqoUSr8h95DY14gL1CVIq3qJm539ezmF/353IfbqAngV+B7GVDyJV7tQrMon
	 6pYpU4tzqzGKSbk5rRW6r8TIgT7f4hGQD0A3uBCETdUPd0/RynE2CqcM6u942GJpaUIZG
	 Jmi2W2Mq7VNkjTQDS9xacs1RAC6GbpyPn/ihyxBrNAIKTOFzbzpGiPSDckRbxwYfKRx56
	 w6eJHYsT9WzDdHaRoIox9w1ZL+47vqFJe1+U8uzF+IrsrGI0iMnKpjjtiWLErpfUTGVJp
	 x9+Qcrc5AXcx7nlNjwPczHib0Fk8IWYrvlrFCD6mo9wrWLhXcHGafXaUniZyBNRNS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9114606A698;
	Thu, 31 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9114606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 1F95020225;
	Thu, 31 Dec 2026 23:53:17 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Arseniy Velikanov <me@adomerle.pw>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/8] dt-bindings: arm: mediatek: Add Volla Phone X23 and Tablet
Date: Fri,  1 Jan 2027 01:53:01 +0200
Message-ID: <20261231-mt6789-initial-v1-1-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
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

The Volla Phone X23 and the Gigaset GX4 Pro share the same ODM design.
List both models before the MT6789 SoC compatible.

The Volla Tablet uses the MT8781 variant of the MT6789. List MT8781
first and retain MT6789 as the fallback.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..b3d170a78430 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -62,6 +62,14 @@ properties:
           - enum:
               - mediatek,mt6779-evb
           - const: mediatek,mt6779
+      - items:
+          - const: volla,mimir
+          - const: mediatek,mt8781
+          - const: mediatek,mt6789
+      - items:
+          - const: volla,vidofnir
+          - const: gigaset,gx4-pro
+          - const: mediatek,mt6789
       - items:
           - enum:
               - mediatek,mt6795-evb
