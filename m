Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876059;
	b=XBU0flWOWuZtuGg+ILU9K9yn8/b+e7QfbaM2mpJRSpooKNP+gJ5U7LpvugwTmDf6JRHb
	 gEr1Yu5JPA9LooPTDQ4eoP8H38Qal9Hm331g7nPYWc6INoOeBUIK4JHjLTBUaKABGqALU
	 Jb6671laIbqPFwBDSECt9AjnvAN2I9g80lXHf4oYRDl6G7hzoHkKj+LZ7DM30TQrJQ7eq
	 gvb/MJmL+MJCPDsqfZp0TmUkpv+Ed2n+Uvzqszcae/XWnWR7YpgY7GLbUTQqeQ2pD8snK
	 QrDcVKvokYIsY3BoDPHcj2wKosYKGuG1X/YAYvRBq99GdUEAmOGx0H4qdrR8BaDNDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876059;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=;
	b=vcler1dzfZHkP525kt+c5A8TBds++AVEI3QJDJtXMcxzou28w1Jcrz37/KbzNdkc/8At
	 l7HhnOrFe3zDUsQza3Ws302jNGuY0h3FRWeWXDHk5y8a/EypTI/8JKq0olMBcZ2XeyoYO
	 cTpUcMGru2OBccGJhGteLYfaz1iQm+ytCV3x2QMaKLvqixN02kV1Ie1rAVAQdTka/CaZN
	 oK6a4v+uTkb4uSoRWELbQj7uqVrDz5ReDZCE81Vk9h6AGcrKzWkx7lEKqJo0rxwGEndL4
	 QARfPVrvvXc5cGt3z6efDdEXFagiaARfBQdnU/RTQSHcef4eF3ahLKqkXEqkxx6g1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ov+JVros;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7134606DA59;
	Mon, 21 Dec 2026 18:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7134606DA59
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ov+JVros
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=; b=ov+JVroseNx/UDgnMPst2eMeZa
	8MIYfR8lhI1fxd1gLjXXbAWLtsUvx+NHTrcZ+6/zIedyQeQZVt2xv9s+CTzCMnmQCkVxGXbkIbNjd
	KK3By0WrgBNL1kq/fY/DFRfQZWp/YExwD8Vp9tJtomCtq95gyL+OIWLCTAkxISy0sdLNqoMbiT234
	kjVUMt7gh9Az/Cqh7EbogE2N9P+6z3Q483ZxDxmvtl4QbnHumuW2zZfI6pcPNgw92PpOLNffMseDc
	W6hfiF49xjPGa3kJ9/onbvOnVgbJs9nVYUBh2gzeEEAZxEYMUmQciBjPGprIKsv9c1IlfDVFW6Zbf
	hoSU3C4A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfhgr-000uWU-1x;
	Mon, 21 Dec 2026 18:00:54 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 2/4] dt-bindings: arm: mstar: add the M7642 and the FFALCON
Date: Tue, 22 Dec 2026 01:59:40 +0800
Message-ID: <20261221175942.4-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221175942.4-1-emfox@debian.org>
References: <20261221175942.4-1-emfox@debian.org>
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
X-Debian-User: emfox

The m7642 is a TV SoC that MediaTek markets as the MT9652. The 65S535D
Pro is a 65 inch 4K television from FFALCON, the TCL FFALCON brand.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/arm/mstar/mstar.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
index 937059fcc7b3..d9ec936ec66b 100644
--- a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
+++ b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
@@ -37,6 +37,12 @@ properties:
               - thingyjp,breadbee # thingy.jp BreadBee
           - const: mstar,infinity3
 
+      - description: m7642 boards (MediaTek MT9652)
+        items:
+          - enum:
+              - ffalcon,65s535d-pro # FFALCON 65S535D Pro
+          - const: mstar,m7642
+
       - description: mercury5 boards
         items:
           - enum:
