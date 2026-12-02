Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195773;
	b=4oJBjWQs8EUhBnJjbo+BOQDoTRRvPWft9SjysBJy8X96qUddiLTq6hOxTxHfgUR9unms
	 1rNxDmlVvj3otJ3iCOdZSLcxWtLkCftn2ePWGCzZmZweu9DP+2Aj8e5xQy0uZXrRd6BTX
	 y/eVsQf8pbJqd9wMvxLzhGgmFImDbtXlkeKXRBpsIdZ3GomgyZniedy26UHbmBjB+H+N6
	 OWqbamCuk4BxyptX4/M1Y8H1/enR0Q/tYkBR76KK+gQeW4T+WcruV7BG9EFlb+wyJbm4e
	 gjRLnBCrbg/1A6BkV51FAbubGxyEhYzsN0FXV49Guu/UzQDLmdPDFcQkP2eYrKZGiIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195773;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=8sZGfj9I5aqvJS3kTw0DpEJgJnd4C3JjdvUIvgyECks=;
	b=TjAu+Aqk+myoshWQZtpBToPF+I5RouiMF2xGAr9ohjDl3YVn51DRFFMoFFOeDlAW9ApP
	 zo4Uq+JaM21/14f1KdhbtiLuJO2gWmp8n24hbzMFj/iKW1VFP9MtGXEskoIm0urP+UZyB
	 YTvavWldhY+g4SCmEOP70u7q5Mavv4729NYS+vCEgz9tGznH9gebpDX3ZwgxcEtp30OXg
	 DpcrBNEtUnYObt7hiV61qAT4m4AJcY68bZBIFxsgfb6fnMOGY/MPKu5EFCDVPrDLAGG0B
	 1bUxqSznj8TIdcsYjlUGrzFoJakwLR9pKSAgWrNhpsIUi0jfThhU/H4zceKrPi39BLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="d/hN4j+r";
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310C0606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310C0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=d/hN4j+r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195773; x=1827731773;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=MGA8xw3P25D+NUPaOENk2nUoUoJFKmCvIKY3nZdB8Ds=;
  b=d/hN4j+rjM9TDogC5vmF+/Gsnk+XoeqUMQa+rF6AlohhRALlwtIVKdtN
   CqUKuTQEqKMEIjLVXqT7zzzcpnmTU30EgyHl4WPeuHjJUmPEwJFD1OUmL
   8damKXRu3aQJrDgbnBRjE15NMeID6Q+6+9dGsLAtflRPAXqwZNAqo9z8P
   QNBB5vSW0apQ+HGFx3l5fp5iXgFvKKSKufhog55wkvl4hkb8XamzUQ4MC
   Ws3hm73gEObaM6DNVKjuCvsGPrDL9C8E0ye9iTEk3moSZ8xd1cSyUvCfO
   2TsJijhkTLozb97IUfbFP1e5ZExTBYxi2FhmNreeeWqKJ7TLrdl/s0u4f
   g==;
X-CSE-ConnectionGUID: WN/I4DC6QauTqZnDx04Yog==
X-CSE-MsgGUID: JwxVnDKcQUmQaV4GVmacEw==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="298747261"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:16:13 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:16:11 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Wed, 2 Dec 2026 00:16:10 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Date: Wed, 2 Dec 2026 12:46:07 +0530
Subject: [PATCH 01/15] dt-bindings: media: microchip,xisc: add SAM9X7
 compatible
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
Message-ID: <20261202-isc-series-v1-v1-1-4e2f17c0271c@microchip.com>
References: <20261202-isc-series-v1-v1-0-4e2f17c0271c@microchip.com>
In-Reply-To: <20261202-isc-series-v1-v1-0-4e2f17c0271c@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-kernel@vger.kernel.org>, Balakrishnan Sambath
	<balakrishnan.s@microchip.com>
X-Mailer: b4 0.14.3

The SAM9X7 XISC is the same block as the SAMA7G5 one with a smaller
maximum frame size, 2560x1920 (DS60001813C, section 50.2). Add
microchip,sam9x7-isc and keep microchip,sama7g5-isc as the fallback, so
existing SAMA7G5 device trees and drivers keep binding.

Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 Documentation/devicetree/bindings/media/microchip,xisc.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/microchip,xisc.yaml b/Documentation/devicetree/bindings/media/microchip,xisc.yaml
index 6a9e56c486c2..d68aaf121bf8 100644
--- a/Documentation/devicetree/bindings/media/microchip,xisc.yaml
+++ b/Documentation/devicetree/bindings/media/microchip,xisc.yaml
@@ -22,7 +22,11 @@ description: |
 
 properties:
   compatible:
-    const: microchip,sama7g5-isc
+    oneOf:
+      - const: microchip,sama7g5-isc
+      - items:
+          - const: microchip,sam9x7-isc
+          - const: microchip,sama7g5-isc
 
   reg:
     maxItems: 1

-- 
2.34.1

