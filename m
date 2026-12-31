Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761281;
	b=yIMkNXcCPvYnXMKuu1vAwzjMgjvtySgUMAvfVyiPs7yvmizIdF9leJz/OV5GnhGObtqF
	 8NGQLi07d9J3GEmi2GKYFoLOp0EScjzJnYovDa43c5XgQUFcewGRlrsNiGXolA/28vXcl
	 jVDhQN8xPHVhoq2NaQqQjCFfFqkNdafj17cQdubh/AzFkfn+4uYM5V395kyVRaSpfJ5Tp
	 N4hvhCZGRBay1mdu/nHqlx6ijOMbeYf4VReciaAJGT1zbh0OL+BmvcmcvM7CRdzBJEV7y
	 LmsdUGUcm7AQHt2SeDnjaRO9qbVFs128dUrKH5Qo4vZ0fWYHTD4XTKvft/pZLAoJ9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761281;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4mWMr5tTIMkJr9htdSXTYXDbdMgncWX1aIo0SB+tVms=;
	b=elGTNZN5klVsvAIhbhS8wrCPnIo8bPn0fjRt3QkdGpKWzs2yJwzoykjyd1cDiaC7TbU3
	 KLfi6SDVrs6Tp3iwl9IZt3Q/cVNHg4//9XUy+9LlRrarHAiRODV5dLsX/UygSHJaQLmSe
	 +rAegq9IvknFyk/ii/UBFZEf4jGNJB4UFqyPAE/I9TLZKQG/8TA8GtJNfEVF+pujU9uY5
	 07RCgj4YYI/C5E03oQWqtlc3kmEfdX+2wnx3SE4DOXP04nPCWEgzI6f4p12f8khhnS4sP
	 T7Ss9WmdokziQcKgJ/jk3kVPy4xj8szF0ZSyzARvAkZz4gDe0V/B4Z9PjbTr2G3TeWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D065606A6BB;
	Thu, 31 Dec 2026 23:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D065606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id B880720227;
	Thu, 31 Dec 2026 23:54:33 +0000 (UTC)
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
Subject: [PATCH 2/7] dt-bindings: arm: mediatek: Add Volla Phone Quintus
Date: Fri,  1 Jan 2027 01:54:20 +0200
Message-ID: <20261231-mt6877-initial-v1-2-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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

The Volla Phone Quintus and the DARIA bond share the same ODM design.
List both models before the MT6877 SoC compatible.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..30a5f5820a1b 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - const: volla,algiz
+          - const: daria,zahedan
+          - const: mediatek,mt6877
       - items:
           - enum:
               - bananapi,bpi-r64
