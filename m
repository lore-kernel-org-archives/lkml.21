Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393046;
	b=bRsq3desW8KmvsFcwZEZFIcxqev7LyQHHJtEaxq5OrI5+bKAu7mj3KP49rB6zWkfWgI8
	 2BzQl31M8aY8XNNkEm85F9Suvpg/r/LqJQKYU3U08T6wkHqzFm7uSl2Mc8bfrZgcHzEc0
	 +4ez1sjFFDfcjzD0DzmnFj1SA4zKjSgRIDtkj56fEhcL7kkGa+isBoE67kbws1ZIXnMBx
	 lW8X1/5OMs7Y85hALZSTEQwLEOLhJW5heUtAbLV4E/KzxGnmiASW+3eE3H3SenfTPsYGM
	 btFXNwRFoIqfI0z4FxObUkRsbvVZOmFdFohmGdeQUWBox0gbzRh7F0JEqzYTIBh7F1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393046;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=2MPi5yCguho+h+XqlhqrRxcYfaSDaaEBHyVAlJ+q1G3JAiQGdnM0naNh6u8MGds+NqrO
	 Xu+18jygtglDB93+cwQMOYx+OVB0wNtuW71fjZLgWNqbgEp6bA9cxjnHbv2mPyUlLnjuC
	 7EKdpJ0S6x/Diuw3Hvur9A7HqPtNcwqbVNuP+YOkqzGAUvawWJFM5kSYnzvKY2LsfNr9Z
	 zHrw14bNq+3X1vaoL7SqiAWbf6OErmFuNMgQRGj3H5Vkk8yocnCLFnhAh1ki+NjkisPVt
	 kLT5/zbUhZvQ+PFig6xmBkSB20652Zy8XAKd3H0V/ZknZQM1cQm7ry0Ju8HSuhToXuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEBY5AsZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B941606A322;
	Fri,  4 Dec 2026 14:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEBY5AsZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393045;
	b=nGgapnZDiiRpdKrO+nEefBCQuAFbrUp/9B1HgKKiu+L3mNY9EIpwZMwzmnCunWdNOIbR
	 TZmztF0tyfOFJeUn14HJJKJb3Rs0xzzgytNqiCu7TkuXw3E4YaGtE4TfYQe2RCdV6vk+Y
	 wHxWz5l/sOANuo7Lq0XQ/p/cpaaZlN4hqQUZ24FsyGwr7F8h6ihkrF8g6WMC8Gpu8ACqW
	 uzXWUB06xoFpyo75zQj2GUcNjFbBCF+YG9ZisE39fbPFmG/JBaQughbq6mmR7GsMapCK4
	 icRXuL0sYVKjMZJ+gyXVqBLG8LtXy6Z6ebv0JRTrK9gm+VUMRpG+ddo7sqtJGH3qRQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393045;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=2wHplg47ErTuGUUP61u7+rdyw7lBTyD2UvQJyxKAmx7u7YMW4sAS5kpWZ0dgGFr26C3v
	 EuDnJuHUbrM9W/Pfeffz6R47FACFN3KW0Mn90VFUYY8prj2WMBRoa3l3E+N1lpfYPKB1L
	 4yf2cOZDp0VqasFEcAUJFWqS/tKWij934POO33ZfG3aRgKhershlwLoKni8Rns+urogQ2
	 8YOjV9Tles77nTpz94nMvUx/6Z0rlT1trPHUHiKeB/RvrzOjbKothO3NiKApYze/Sv+Ec
	 ICKsX/84J2JrEv5YyKXtZVRAENHnY6m6Ax/+702VO04qhRtT2usAJKuGt8ph4Rj2Ljg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D492C1F00939;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393045;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nEBY5AsZw62lwy0n0yAElvd+/Zq0JV5uZLOi1eNe+68e56fKloOXDPFkVoyTZ2wNh
	 gIcAg+5+pVYiLj+UWKO9uecptBRiuhYd2YRWh0Zid5Qlkrf9qC3LDkI5kWIyn51Cq9
	 KXloD2xnispEte3K3KFSWkRfr1DLBlGoFIL4jYzocTEU+rZ1on+5U+1ZaMC3lysEzf
	 7opF1p1q8JfbqIP6K/gMR1LicirCL1iqN/y/sYNZW19oJir6gxHSgeegn+vrmQM6Pp
	 bDBixv221gAxAY7Pxu8DRoDqbv9uDoFJPqZrLwQg8fPH1oFB0JM0yHX9oePm4Nv5oH
	 Fu9axcuCcyCPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 640014DB30;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:56 +0300
Subject: [PATCH v8 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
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
Message-Id: <20261204-b4-cs7542-nand-v8-4-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
In-Reply-To: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393032; l=849;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=k0G1zLfM4Qxwcp8LEzFwCNkEfCjNW435EmJBWtSiLT8=;
 b=K2mhHMgSOLH7nrJbpWKpeUx+Fzo/h5ZQR8/4PVZvIZQh81Jwkr8qRYHHZUqFwU9+QgHfEJjef
 Ut6iCQHGE6vAk5Tr5lMng6wShzwTvNXPh8RtOCRWhbvWrZ/Xkb0FeCI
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


