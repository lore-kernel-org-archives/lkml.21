Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016613;
	b=VohoCNqkYTtIoi5t/pmrZQvnlw7pRBZkydeE8SrMyaDHAucFBAx/alPcCJsijBajKoho
	 oL6azTBnoGdq6Oj2x5gf6Ln+dAzOeWd+Waqh0ImViYc0U/8jX0ejYAuKgagIeR+fxvoh5
	 IA24zMlbLwfHrk3K+ep2yfvoZS4RPRs/4kEMq23BGWRrvfru0gvEDFi5lwbKqwsEa/4Lk
	 I6ZXO8neTQKetAM+sMu8Tmb6fDcixIQeCeeG3J+efOg6nCI7neOUG91F3PsRU/pvYZtlq
	 mdG53+zn3lQzr1jYhB+J7B/wUn+/WSdFi78pMSFn0flsBhXOkg1S3HRRVroTUxh8NGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016613;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncDzTHpCPV4lwKcdX/E+CqJ1ByUzIH55tg22LmuRbMI=;
	b=Xen6UVAGYnmCPEux3FtJA6AuhgFOdMUD3yVfxQH8M2HX57Ek9MImo2HW95VUaCQ7g+7p
	 pYxTam7dWKWs3OkVIYdBQxYR1v33406vlhdmcK7VAnmAoQxqNQCI4S9DN+nOy9D8m4RNJ
	 O1PvsqmWEXDxRXvKXz8AeIVPRSpMOTcEPTOWC/ymX5A9vKphOZaf2bcc6E7g0lmGSwCkC
	 ruCLMNHmVL8KrK1Y9FShy4M6J8bOhlGo/l6RBQPK+oB9SnEv5ml0jhkWkud48MJjTWsct
	 adQquoqtVDOEaWnzORs2IlvcwipI+LuIEuEwu1MlVitnXqcPgmR1+nGVx5pjHk+yMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1Xwwvy7f;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE32606A32C;
	Mon, 30 Nov 2026 05:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE32606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1Xwwvy7f
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 37E0745857;
	Mon, 30 Nov 2026 16:30:05 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ncDzTHpCPV4lwKcdX/E+CqJ1ByUzIH55tg22LmuRbMI=;
	b=1Xwwvy7fRKyKDQKccZ6qfNVp+tfR/oWdmay5H31oT4ZEqW0B3jZOQ3ESBGFj68dxDEnMF6
	9brYvszum9QVUfEi3lzi04cfHMBm2Hp3bvbLDhFe0/YPwTun6bI9to6eIeiAXW260YW1Eg
	S1SUvy+x84zg15QMvRltUOADb+36Rn8mjQIKzOJWCHxtsj2T9WdIS6e0L1OyueDnOjdkVm
	jGDdgmph+xBrVOUL2UEhLLwEMrj3atuwJwYhMSAcDy/XZmvOL7XVtfGTmEtxIuWXtkXk9P
	NEmELrXGG08WV8+7GPcLpSraCAjuvRsBUnvsYyClRd6F+jjnQqoyKYq1ubN04Q==
X-GPT-Reason: legitimate_personal; the content is a technical Linux
	kernel patch submission (dt-bindings) which aligns perfectly with
	the personal mailbox (alastair@d-silva.org); the sender domain
	(d-silva.org) matches the recipient mailbox, indicating a
	personal/professional correspondence; the message contains no marketing,
	urgency, or phishing indicators, and the "Signed-off-by" field is
	standard for software development workflows.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add Xunlong OrangePi 4 Pro
Date: Mon, 30 Nov 2026 16:29:55 +1100
Message-ID: <20261130052956.216825-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052956.216825-1-alastair@d-silva.org>
References: <20261130052956.216825-1-alastair@d-silva.org>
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

Document the Xunlong OrangePi 4 Pro board compatible.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7a7f96f21f57..2fdf614e639a 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -1043,6 +1043,11 @@ properties:
           - const: xunlong,orangepi-4a
           - const: allwinner,sun55i-t527
 
+      - description: Xunlong OrangePi 4 Pro
+        items:
+          - const: xunlong,orangepi-4-pro
+          - const: allwinner,sun60i-a733
+
       - description: Xunlong OrangePi Lite
         items:
           - const: xunlong,orangepi-lite
-- 
2.53.0

