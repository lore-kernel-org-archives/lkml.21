Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907030;
	b=jKiv+aA6dMatIDntJtnoI6HjPruYVfC4vv0B5CIya4t4IaU3BchfktSFAPJ/aztPCyat
	 sTyiJr6+mH+GXgVUiDX7v1rUKFlr48RNwn3WmKuZUqHgZOeh80g44425/meJUZSngOD4w
	 w4mBDJCZtARbGZMhELoq74SarC6RfbJZcZCnaqqGrEb8OWUy6DGwAodai7Q/ZYS1GKn5V
	 3Y+9n6ryfivfN2AXeIzhQduYxm0P+A/f8+Gyg55qcjL8ln0HKk4aD22FvGN+pJ04M2g3A
	 6+XwcM3UgcrjqVkZ/D69RB3rgC/c/HB/zcgkFeQePOCj9MyaR8j4xi+Sv/98Cw0CNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907030;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=;
	b=MJxn7qcP6kXs87VsY9bpf5BOaaeSaP7ZTqOnRg76ltllmM2x/nrYd6yH5rOkm/700weZ
	 5YQq1WuU9/iR8yom3LrF+iBz7D0zjnL1hZ3A1zbD7u7vh1M+QUmXzvHq2bocf/rXnATSw
	 65m6KVB898QVlY+rOpx4KWCOwEwT7qMP+OQRyMZHf+L663bLrnGDkbmkAKgL12Mhge8F0
	 y6UaeyjikOIn5tAHk0QJvvc87/WKg5OZjXQNQITVUo7iwVp56HFC0o8gKr8mRg5PjKF4t
	 JLysygP+nPylJH9UmGQOWXyEwBdi5D+0YSjbc3HJIqYzlP2JFmqJozgHk38UdkrUI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=qEkkfz7+;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CB4606A32F;
	Thu, 10 Dec 2026 12:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=qEkkfz7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=; b=qEkkfz7+RWSDXGGq+J8yTWs+4Q
	5nJjkDGl4xI1s45OT541oR9cDI6CXPAogyCv8aE/xYkenq9upi/h5tssTgaY9K60h9L4hlZ7yH4u7
	cdyI0KcgdkMNqQJg5Qzlg5XyUYDoEWYbsZ3CFWiVPbGKCbmEb5bNYpClrYVXXml5XvnwvSTGi7Y/p
	BSHGwoKR4elFR/3BsUxnxGnYFy36BLmAB3sgDrdKbiKXjmIzdS3E1FQg++SIda3Efd4eaPP9u54V4
	cBF0Z1fBWgFTuEddWwsbRg/ZKLRXi6jOni2UDa2D7zMi4Ne9mXvsNtBnZhBkGa6cWVG29YPK9vGnZ
	VIakwOug==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdbN-000Xcv-1z;
	Thu, 10 Dec 2026 12:50:26 +0000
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
Subject: [PATCH 2/4] dt-bindings: arm: mstar: add the M7642 and the FFALCON
Date: Thu, 10 Dec 2026 20:49:58 +0800
Message-ID: <20261210125000.7-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210125000.7-1-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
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
