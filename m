Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711103;
	b=tAdnPgQSROKXOZnSpb2lTJke4jhykVH3F3B/4asJ6PPBd3yR9YFL3v2o7InbPRXsNea8
	 Lwc3EKXPMVHRiXglHxVoch37spADgtJlFvdkTEHe17OGjtGWLIgG8Gq1b15xBADHE2Wwx
	 kPPK7MYW37DqKf5fBHXh2BqkoZmW6pbaU4HbsVDh6Ati76P7DiN6uFIlj7UR8tPIYlvXc
	 ZD6o2kFDaT3S9VrTSDFhOp5+7TKHVCn3zwRQFUqvvE3wTQjT7imDIGyYzqzGshwSMmnRz
	 eGnEAsxH89HgRswv+zXfnV04V7qoHBE1gp1d1mpi0sYXk1Q7eHL0U8wZxjD8sqdWnNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=rD/EHXm4v7IZXxjM6SRt/aGa2jLz6fNy+jWkQd65nsZnFeg2yNwX0yeDJqnpbgHUzdW8
	 zWC6DrO1TkAQrfaD0vEOnWAjZHNZMx35ssOLMcbciTa+VCL8geiiff1D/0WERyxs3Fqri
	 W/uO6HRYZigpt+uGASJu/f4NGA/RDmdi78xAIuLy5428iqVZeGcubDqju9V7+HELwmCti
	 wxBNq0jlFuhYVeY7FAZ8YU1FbgN8+tJYsx0WYSrRA1eL/JFSygGMz5UDK7LPt6fOKvXBA
	 lGHJ8tkkcDaWkLX+zUetjurMyF6k8k7FQQ7c4EMMITbjpPsLwmLOXGVPWXKKQpdkk3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI4tECxt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A3E606A333;
	Tue,  8 Dec 2026 06:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI4tECxt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796711102;
	b=ET6pxJI2hrjtJiPf8KdSFbrCcT0/pxD6iisJLCdyRByV4trsXS6jK1kg3MFYJZX/Bqkc
	 xIDy7VixRDmegpRXAHMSZ0az8vkwDEOh1eHbp/96hqXT5V4g/s0Ok5UOo/6Iq9fvJWxuH
	 TOCeNwFb4Uv7g/mHUxNi/pNrSrcjaFWayerxHNuuN3Jx/IeDPo6MxeiLXrjC6B1gsrrX0
	 5d4bY1ElcSj5DbHXm/X5GBz8n/zwCgyNECKTycGQChQxcHBgbgIxn/+tRPTUDRs4hQAds
	 oQqcnd0pSal9NRa1Ha8Jmne82SIm48nNBdyHfEWydIvb3oOg2S0+LziLJZR3MKH+o6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=FL/CLQlKdJSAr7v2SjBExM/WQoUUJ3cVDBLlB6OiDME9mxWJ/SBE9ceWAw1qyEqyHPPL
	 7HdiZEVu70j3XOWtzQAux4k+wGQlMOjmSj/319MWjMMtU9wItSnw9Ibei3HoS7hH0BN0+
	 gManh6t7EhM8SlkWyXK3HDc1cbt7rCkXX+xIQPTb4LH8/QeJL7qblFu8bg1VkuN5RKpL3
	 fO5WpJdT4bfxdiC8U7kQw5xJueq7oQOvOKRRq4UJDvQWhKsH5hPA3PQ7+WdT/eVcybjpw
	 4DVB/+mJDpjLbOIIHNWOPGhjqMvhSXfKUMhDbeyVg8AOZ3thRPC+zn8Uwk/A44XhE9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4861C1F00A07;
	Tue,  8 Dec 2026 06:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711102;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UI4tECxtUUA0tBM/DVZXb/qvRdLni4cpwJEsAt/V9q/tiT66fDcAjom9Md2uYM2HD
	 WglaBMSLnK31I04b5b+yyPyJLkAesuLsT3t0YSNmyuv6k3CZPjF1REPFTHOCr8fms4
	 j1o4Uny37N3HjTWeJojMffDkg/aDIhsRbXmMbkr53G8SnI+KAPGo4w5fJeg8bxvLvv
	 i83nwt65zyJhsSPu0iIY6xSRv7Geaay7un8C7t0ZGnyX23nmToz2xmHs/mvgLz8UE5
	 f4xnVNC9TKojCqEMEgsejEfR7qy+2pPnJ5U+vFvoPREu+7K/z8z3IKEC5174Tev/0S
	 WKAR1E+PXzaNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4D815119D;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 09:25:03 +0300
Subject: [PATCH v12 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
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
Message-Id: <20261208-b4-cs7542-nand-v12-4-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796711099; l=850;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EyojFntfnoxwVR5BME5tIS8SPb72GlyivxOBp0XHe0E=;
 b=upV3HXk7aYV8ux3PVsTrHM1V2TIBjIfJRwcnKUCmTkW29H1uge5Ljsz8G1HerxcmfrKSj72yg
 nqS3y/FkyuJCsATL2L2Fw2u3JQbTZrm/Po5AyXVH2wi9JtUcxW0eoHY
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
index 44540a1eb..ae3e2137e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
+F:	drivers/mtd/nand/raw/cs752x_nand.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


