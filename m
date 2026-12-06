Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796567252;
	b=a7xVejhLSx+R5YlN1BSTCWc2qBeK+Pl2m3QtDFTjE9tsQLtRl/hvAwpAdniDb74JwbMn
	 5ZMyv+Aw6GBqInCqPOgaDkyfGLIMcdJFTONH3mowRsjD9UlNviK31Cr5mjOXVTiHFXQ72
	 nM50FoGmSzRLY+di7E89JXPuaZhp+gymxoO+y8V3UTmWjgrzpQl5P2koLNcH9855XJugQ
	 naNAdJy1zZLi9cTRxarvYGOa0A7eU68S6oUH+3W4BRbqmJprXC45lL0Cafy5CHjzqqXc1
	 ElRTC3LG9Z0uDZ3CJh04+3EyCs8jVVCTYkFA0Q+78sciV+drkKdIFcT43RHxTrqTe6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567252;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=q+eMqN73QizCfBzkywOXqM9PXynCyfCWZWjndho+iOF/s/pfzxXXt9Gy7Dp4yUL4IG5n
	 r5VdMuq2gBGmjAt08ub1v9kcbxQAp44rKMn6O4rYbH2i5mK9x/C8zDbk61eVWgUDLrfIV
	 DVZzx54IutLJuUiyTabTHoq42ctHd6PDC2aPZjVDNIN+FA6whVapVKmWdtIWhdZ36tpY+
	 7yCesbFBGJ7ehTtyzGwmsNvdDKzQAybzbQ0JeFyR/AOZB32oSHw2W36oZZ4UXUoLY4wwE
	 JAccPgsd9PY6Xy1Aw9aSl5fC8ASHvFTa0LHSW69SpZrG6QLf9q4Mxw2OzQ1cc0R11aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsZc3pwY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B89A606A33B;
	Sun,  6 Dec 2026 14:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsZc3pwY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796567252;
	b=L4ROTIHikOEAeN/eVXZt0ESGbD93t9NhgP+5JYoF834tSI1Efl2X3e2zPqcVyyKS4Ff2
	 wTqfisG3fUZ4ra/jHQ7BP8Ltw5+nmZboBFFzKZ3SXlWcxkiVvrsm/yLcqlWSE4XqDSW9R
	 y8KE4fI6bGrWKPnI9+G+krXDEYnePIEhFfzwymzkzV78xcqXXl0wCsrpB1LsEJzE59NG5
	 cdvzN2/x4POyNZ/0ieZQ+fCGnXFsrZ6frOuCd5bJgQEvNOKzi5Tqe8/WDElonj1c+C2z6
	 9LZFhjZqjm1jzmZNqfV0BF/ZxYFOZ/JWWru9GCxinVH2ID4hFNSoZY2lmfTzU7a2NFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796567252;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=aNSAl/xpOB7DU0WyCUazGJjAnDw+8M9saf+4ax2H8xtcRdUInqZczSrHSyuRwTZYK/0h
	 0K/e/m3m9HLXbFfZFCTEqkjOTAjYYEW6qFYCuMFwoqxU2rsW0tuHSYgeCcMsK8UNd+hww
	 UJIdFgdr1iD3IsWnlFvgB9yDw77tbhhZ9gW1SLiWinb+C/gNSue8wFHePvU/IGJ3C7DVc
	 /akXZ73vbZPlAmizobN/im5//1h9xX/QDETLD/YdEypRt3RUUXal2AeaLE/N5dmVS6Jpg
	 ZA0F37C44GE16LWb/zgxXkbnzfnb5jdTGY+GO+Mm5Q0VgwlipAsEvtf3O0c/Tz88NjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 630031F00A12;
	Sun,  6 Dec 2026 14:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567252;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HsZc3pwY64DQi7D8d78bv/MWPMPKZMTuUN4LTuK93KNg3ZYcLXMh/IIbhof/2mjy8
	 4ZRumW8XBKlnBxvQV8agKmtGTOcZmNwdrw3afgjawtrnunBR53nUn3C5cPzutTL7Hz
	 cQ/lmoEIiGwNpzKBfHwkK1VR4bFZ8pmtq7C3dEji3tsAqiFdC4g5S6QZlrIdbcUUs3
	 RuYBbNBCZBRyHt1jYZ6/ps4E9Jp1J9hKe3fixg7VJWm1I1Hl9RKt6TPH5dtHflsYPP
	 p4OYmnr9E6mIiYr2g6pfwK33rek3spchgCXSmb8oNacocOYwuUERn2NynvJ7xZLtMD
	 N9dfn8AFJtz+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7432507B1;
	Sun,  6 Dec 2026 14:27:30 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:27:24 +0300
Subject: [PATCH v9 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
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
Message-Id: <20261206-b4-cs7542-nand-v9-4-b79bd1478bec@gmail.com>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
In-Reply-To: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796567247; l=849;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=k0G1zLfM4Qxwcp8LEzFwCNkEfCjNW435EmJBWtSiLT8=;
 b=iDSxihR3XSwzqQGXQElBZn0+dhbTCTMmSbldfaheK92m/tabCwlL+XDLWMYuq54z/qSfGFjA4
 bQZ6E3zP7pBA+6Fn+O0hoXIdQe7aKZco8YnuDf31/HUuOXCT6zj66jj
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


