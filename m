Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691149;
	b=ziQtxUCc1ZLAk2QchlY2LNrE0rKKPQ/OhbFSbyoQUcQ4eOLA4ghE3VIlW3f9cXkVglUU
	 9yRORE0VbsdDNHEurAzhEBIh2joOaVeVow5nAmxTiAMrzpU7SegW5Q6nBxGjIBH+KxAD8
	 MAHRLhdVssl4d+yjYja8UcZmjbOW2Yfryd3VQ2u3I45Bz7tUHuQlDLCcSfDOliQw2gbr3
	 Yj6e0p+b8H+MlWNQ6mjmsMCWKxnfplonc9kPJhYmy2dlflwep/nmN1V1J2BaI1wpCchC+
	 ckeJqP+RRYK3MAV0Xoq/TqkfvIii5u1FTM017MprlEkaMsDLwVb+s3DkWTW8Ia3vzoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hFvOSZ5o7QMhrcrw63dLxB41VDtbon90yZ6b6Gg4nRg=;
	b=mupO45l8ETQLFP5xXc1qQh0ZzsxAa5F5LAwhgevFcw8ZmyBWRBvACW2E5nRU4xQ9O5wV
	 1McdSIxwJ13wAMK1Clm1/78IymdWl37dU8gffNuCdRDdJLl1tIFbIiVVF5Q8lbvQhT9W6
	 ar39w+QCR5aC9ql/neaLRwOJbaC8MqGGZC2E5POcr+x6Yh3FD5e9gowGxEQBRDqzg2wSo
	 Pz0ZJkUMx0BJBbJwZBWa4dhZGORV96YNg4OGuK3ibhKcEvi5mNbFEdPd2CYu0JI6HKbH0
	 +KmgS2r+n5lcaR8hO/Qi5nDNf6JF/Sdv6wtxkQ6Yp/AK/9seaaamwmGoocwdDY1bcUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGy+LWaT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BAD606A6AC;
	Sat, 19 Dec 2026 14:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGy+LWaT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691149;
	b=S9PEy7UVN2z46aZCas/LEnyVKoxd2V5Lzp9ndN5CZyI33p7B5ZSV/ctmXOioLAIk2VTP
	 55P08JCBI5Q6RO4NYss1K9/CYbjZwlgaezhJN3vW/umtVoZvCX4Lrr5L6dh6lJrwA1rD3
	 axNr6FN3W9XS9g+R5vq2Hj7PPk2tEopCXYzw2pfU7TXa7Yn8AzfI02PGEiH/JsEPY53yf
	 ce94m7oTbnTayU+CDBf5dIdf2VuhlTcrpczrQD1WIiWMxyaOOHCYUY5UDflW5We0G2WVV
	 DnPU1N7GoxLpn4Zs95x4iNf+ghAln8Ep0jAKTwq9b+kRwmpfp2+8+cu3kZsHeb1YGhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hFvOSZ5o7QMhrcrw63dLxB41VDtbon90yZ6b6Gg4nRg=;
	b=qLleB+67qdrqlJ8wfxiWPTq1UEy3dV81S8e4+LN3tg66wCJu3nJXnFT+ZGusic8LzNlr
	 cu0/ddqAG/QNo+pMmQ1Ei94Qn/bUzeoH7tLPjLhtwqWv0XwZBS2VMQZxVUwfHX3AlEDNz
	 jb/jCwmLIt7jka3BZpnqJJ6jzn4e5ZCQB5eVwYnsHJ2DCKvMhnbsEmDOulahDwsw1e5QD
	 GrreuaPMIzDFM9yO3aBgogOZTPi/Un4IOgzPspwlsQbCMYSsQtAm9tUoypbvnQA3iY9f0
	 224o8TN5I+u7Zz0QsH5RhouWf/nopR/BLidZ3hsXWAP96EUI5NOzTErjvW6FQPztqmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E82931F008B4;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691148;
	bh=hFvOSZ5o7QMhrcrw63dLxB41VDtbon90yZ6b6Gg4nRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SGy+LWaTjRkki9wluQ01x5vYCIKk2JHyu3Tq4ao2gvCnodt/3C+eB5vo8TCdmtmMi
	 TOwUZSC6LT2Cf6QBggLb7+A1Q/l/xHzl5GaRMuAAf2r2vehOk/UrNAoh7/uT7r9S1H
	 YQM2PrcZ9xW89lNyy+RGVUlhNPnZZLRkBmzquw6ZxS0i1NyJeaY9LITAB/+cv5BWmJ
	 /dikBPsTBErKJNmsr8mGzq1QhcdlPmYwP9UzGpyqx2/r6J0I/2iqugPck8ZPYPpvPo
	 DmfS0Z3fH2MMenc+RSNU5BSeASvmhW2RdcaaJwEbMg3L5JeNtrhfSn0jxlczsHkHKh
	 U/N5DXnypVhhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C90D558F6;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:10 +0300
Subject: [PATCH v16 7/7] MAINTAINERS: Add Cortina CS7542 NAND controller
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
Message-Id: <20261219-b4-cs7542-nand-v16-7-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
In-Reply-To: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=858;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=G9C2WC1nf1BzVs2MjI9vJ6xNZyHFLIdG/WqeFUMWKWk=;
 b=foclhlTrQbvijvqua2YVayH8tL0ocAvTIOc+n3j5GNyE6MB8WtOYRMKP821ThaWCh6HdYZ6va
 HzqgKnfZJaRAhRrV3fRY09YArIBkIu+iaBQzc4mifR4i4cO8wvZBX9F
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
index 222b7fc2c3aab..958439d08be29 100644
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


