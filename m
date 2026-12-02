Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796194227;
	b=u9TL/uyy9j5F+z664ybQwxSay2uwZxNJ0HaddocUUdKQJzIWRBX59ZU4mMDFvSteaWo/
	 zxuULtUplOuGEa8BIE/Pyb4YeOa3dAcJOSrx2WdJty455HdHlUHEcrvTI5pbljUldvvTX
	 7mNvE5mRypLAA8Ttlhodbuc4tYxCcFO4vLhPxpt5tcJ5RvBo1LLOiXS2D4Qaw+X6Kf6Iv
	 ptVTi47lvN4xC0X3Kld9i4DCvoEoa0dYbIbQC7d/KKbpKlyAEGJ2J7z7ynQUiu7gD3kM9
	 /aUCgqH2ha1ylGk7oxqDQsZDAqom+qifv/7Gt+4o2gWN2fW3KRPUNrscHEO874Yi96g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=RSv1DXMIMy5udKkbgewuTLwazWoWhBTcTLJVl53OHFJVfgzOJj7PhGlLPCpSdspHusAe
	 O4E8N5kY2Bw8Q8OGsfOU0jyTwHMzvaof88AUd531GrFfN7y1PZliQC3ysojrZXzPE+bhD
	 mk7qjgBx0iIgJqvGXt/TSnJlIh70Tp7qbNtmZlDx1cspUJlrzeU8w5C/50m+mzjYtdo3X
	 CCWZvTe1D2yUv8Nv2BQj0HSo8Fs2cw+yj1ctrFGNth4M3BibJ5H1FYc7FnnRaZpv7UWIc
	 zn9qPE1jabOfPQ0nEhfwKN8btw1JtC2gB9hptZBfCinUz+vd363ajlm5lLi4fXAdpAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZieVnhC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB46606A339;
	Wed,  2 Dec 2026 06:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZieVnhC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796194227;
	b=pqCfEqjKGHE54YQLNFnTxZQCvp7D4VeF43Sxvd58I5SZ4RF1EoIICvp+k0vq1LgrTIa5
	 eOsaR+COqHstU/TjLNBSp3epE96vcRzfHDxLYVybT2jyQWkobMbvat34FB5lzfR6PzuI5
	 aUlspe/Ci2LHfSb5bJby1GExuFCpQ8w3UM/ofv/OFnADEPsSsNVAPmWlVOaJ3XxB3vn0t
	 4K9wpyDC2kOHu7TQ6AcBRdZN8ZQahFjdPZW2TSY+8jM39DKt997XEseuJP3I9Kc2FmFpJ
	 //vVNN1j1aNuhPNst5+mPTO9TvoVZN52ieplLC70/RdGShiwFCsVym9Rsok8c8jPsiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796194227;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=bvWFiFSAhW/rbZpEj2jOLz67X+TF5sciSklQgKWUW4XrF3kMGvQUBVaKnuN722ib6JOC
	 irg1PsD9hXCwwj00lDLn+3cp7mrxr6ITB0AaIduhhC5q2zhHW3ffFfO+iVB2gqxEjitOP
	 BsTT64B/25GwvdApGdEXflvhZQBR2UOSbi9crr9Wc+ScjLZlJzU+LP7HqfR6FE+BF/8A0
	 viLa95W14r9pk5zpVoPDXz5OrNDq0XcAdIsMC/zwx24dHwNcx5WqC/rnRjYr0SYau6hm2
	 qx8bw4lMibhfyXZmOOf9K2b0n1qNIizonTXx8ouSsyuP2E4J7kYofYvF2HLE2LOaPNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D571D1F0089C;
	Wed,  2 Dec 2026 06:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796194227;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RZieVnhCvO3Za1fto0A2fJm0//Oz5MzLiP1lpHnNNM1TDtaHLdYbcjuF+sAhQRCfc
	 WsMUb436Nu/1uar80JKXKrCFT2svbLLyCo/VJa/STu7dp1uSQC3DR9M45bgFDHyk5w
	 YA1hamUqXhgcz4gOrw5x+Z6TFhalIXcIaUYASZyaYi7jgbUuk1+yirUXrsjdDmXaN5
	 1fxRDVTgdWnSOeCpT+89Hewb/gVvrZoSx9dD/2GgT3xs/2J9pwOEeei8EQWF+y88Hz
	 qPBuV5aQVxlcg4zkQgfjW8ZbNC0KDDs1gvsXw+Nf+M+wdMHKKCJFN3IBS91vpThqE0
	 qLaVcrzIW7PMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 639794F2B7;
	Wed,  2 Dec 2026 06:50:16 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 09:50:04 +0300
Subject: [PATCH v7 3/3] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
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
Message-Id: <20261202-b4-cs7542-nand-v7-3-81d3ed341c77@gmail.com>
References: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
In-Reply-To: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796194214; l=849;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=k0G1zLfM4Qxwcp8LEzFwCNkEfCjNW435EmJBWtSiLT8=;
 b=pGJLqfxORrs/8jzf3cXTI36Oib4he0RJC46c/sIEVtDjVNEteMXeMEIGPPvvmkG+e2MB+PZdE
 EmytFt4uhnyA2wG+T4C0yMFrrE6E/OpPLIRKdfGGhbrLhJ+ch7URPUY
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

List the binding and driver under the author maintaining the Almond+
platform support, together with the appropriate subsystem mailing list.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb..2524c5d59 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
+F:	drivers/mtd/nand/raw/cs752x_nand.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


