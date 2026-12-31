Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761199;
	b=0iNfaPr7QrbNfBzAVXiauVsLza+hiJBaImI4r3JIdStkhmLVQyAhsufmvJWrWNWGZ5u/
	 ioYxzK6YVfwTAJIjdBP4I20+5jR8PFGDKjq1xUMZpy1FN/5ltC/5QykI/niv9WaqMvnjD
	 UFEC/YLtjS+Y0p3tZRXXW2EJKTyoXBjaDB0PnCjrVBqIMjoELWat4QvTfBDg/Cfk0pwY4
	 7kUvmKJLX7A1ecByqvvEOkOjLPTNJYx5NBc+/M+I6wejgnikEDVn6C4gYlV/1UE/eG+Ix
	 MWiS8rYRIRf2Piys7TrqUEvi+a1P379bGA/+cufI4PnZ1/Au3fsqDcXJn5YiZVC7qgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761199;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U4tj0cuiJSRKAXp1nwrqXYvCA3UQE3obMwaQxML91fQ=;
	b=ZXf6JqNJJs7ONfpaoIs5IoE7LSf3Hc3AmUh/ExQwjDjk0wQStngyjdz2ef6T6x8aJexq
	 1rtz111EXw26q7wnckKZM9qBKgZ+OmYx5RIsbanRLD//kazeFAI5dZldSXGbss8wYbldm
	 SGtuujZHnq5fslj6BugJjl5nBYcdoQ6ICztD0mYuPmLdMjNGUBHAn9u249EwltIZk8Qmx
	 ByycDuhOCqPgE/7PAnR4y79w6jBeoA60Vd8yy+imVaYs774caoMskadjC/u4bcbnFrWNa
	 s+xGSJx6gxbb5KksH17cbXidSHYN7qdYaHMs5UHpNC4KteMzrp3l16IrhwIIimANeVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC97E606A69A;
	Thu, 31 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC97E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 6EA502022A;
	Thu, 31 Dec 2026 23:53:17 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 3/8] dt-bindings: timer: mediatek: Add MT6789 system timer
Date: Fri,  1 Jan 2027 01:53:03 +0200
Message-ID: <20261231-mt6789-initial-v1-3-285a59087049@erikinkinen.fi>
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

The 13 MHz system timer on MT6789 uses the same register layout as
MT6765. Document the SoC-specific compatible with the MT6765 fallback.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..bfe93e00b4d5 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6789-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer
