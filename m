Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760775;
	b=tDICwUc0o0JM6ykmhTuQomHLc7jgcbg0P+8wJYBSo1I/tiYZynQ5soY6qcpqE7fJjfnh
	 /0CPnG4fa0tkI+0MX3PN2ZhEKL2v5wRxGUZphmlwtXvu1DqjeHGVOliV4BUJtbAQ3Ge9m
	 sf1Tg+9L6ghzjdRLEvP24BW3zMofyisHvLVa1jMPJdYC7O6ijL9Ukt/XFbj7iGp55oDcJ
	 0RZ+MCXyw8ZtHH2FWdTZW27Mo/0SfY+5tKgWUj7BlsCiZOz7qLMY/pRN969HmI+1ByScT
	 /1iKhwtzirxkS7fg7VO0iizyz7vMDaKopTKyTCe6I3YxEPZTDbXMth2kvnS1/4zvDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760775;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dOsdXVQlla9qEX9d2QVM1Bogqgl9UrFWcy6ee2n76eI=;
	b=wd6B2ORJccx5RLtFc5s1dbPv9LYqCK9bcRSKqYVFqyBlE4zDnD4TPL+f4yu+LBAjchDe
	 p8j0oeWEybrT+bDjDZE3lWHHi2G14J4lt0wnarlPZdE+ujEWtGB4fAooNRjGgHKgagwkP
	 SUIHpSoePFskMcE2yNh+MURJDzsCax79gwNhP+pPct91kdke216708f05HmEfZDChlccW
	 UJnJQsYBhzTelmtjXwR2XY7g70VJs67lpqHcg8YV+XqxkmlUWThrOZNAU33+L0GdzhdvY
	 O2BTr+XFTUL1sNCliYfjrggjxyrQq7MBbgZML2MVh4xmMYxsGHNyTrIgFz2uanhKOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F184F606A683;
	Thu, 31 Dec 2026 23:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F184F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 4DC1D20223;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Thomas Gleixner <tglx@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 04/10] dt-bindings: interrupt-controller: mediatek: Add MT6763 SYSIRQ
Date: Fri,  1 Jan 2027 01:45:56 +0200
Message-ID: <20261231-mt6763-initial-v1-4-5511d03af302@erikinkinen.fi>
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

MT6763 splits its interrupt polarity controls across two register banks.
Require both ranges, as on MT6797, and use the MT6577 fallback for the
common SYSIRQ interface.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 .../interrupt-controller/mediatek,mt6577-sysirq.yaml         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml
index b94fc3cec175..15ac72556db6 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml
@@ -27,6 +27,7 @@ properties:
               - mediatek,mt6589-sysirq
               - mediatek,mt6592-sysirq
               - mediatek,mt6755-sysirq
+              - mediatek,mt6763-sysirq
               - mediatek,mt6765-sysirq
               - mediatek,mt6779-sysirq
               - mediatek,mt6795-sysirq
@@ -63,7 +64,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: mediatek,mt6797-sysirq
+            enum:
+              - mediatek,mt6763-sysirq
+              - mediatek,mt6797-sysirq
     then:
       properties:
         reg:
