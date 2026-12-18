Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588675;
	b=DLklxfDptSAvsSWL6uQA2enyUyt7/KrnutgxZeRb0bBtOy+/LVzl+GWiCoxd2pNv9NaA
	 NigHu1QQCjXDhqZBcRFnJqe4BUspjcLdN87VsB2kXEUz0690jME3uC55XTICOcd0J0hKy
	 gt0F0pqOzfT4unJuzvSRqvD98DEZ40BTxrvdE7nK4EAVLwDSmNr4C+rk4m+0HxiiEXECc
	 P3qC1tr/Ko1RzlZGnfB3wjzZFc4UDjlgUIQyhtgIC6Eg7qvS1lrASIuEgKe7EC8fTTCKm
	 rMIvOsAz0omQH/u6hvEmtiCaRKEWca0VWOPNwbV8CFqdKUeofJxogj54yhKXScinjYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yrd5amX0Yeh3qTx8J/j+e2GMnuBEiyEyJOwFcHmxmpg=;
	b=sqZ3zmB/4KM2XUQLHekz/sh0ILfuu/AKvgkasMyoS5bqiQd270kR+q6IuKwP5ZA0DYpa
	 jGM0MIIBPXkzcsVJOBmU6TTxE4lwU15bSKkF9xL9Lh4JZNRR7ennjeDc3CzYDjeom1pQl
	 g6BCm34W6ktlbJWjthO2t+a5Psy9I9NIy+64gYOc3NT3Iwl6XcM5prGZTqZcwjH+Fe45b
	 zRI5Q5QtMKrjxzB58B87LNznw23ulTxJcsDpBV7We7u2U9EF4TaSCpHYZ4DdYrFHC98eg
	 FHY3XdNOTaGQZBSOxqXniFAl6c4/Alzq7mPgJWnenb+gOKw+JKc3fAgCH4Ag2Lt3fdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxtrRpik;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120CF606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxtrRpik
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797588674;
	b=Fnhcp21Xu5pO48vNLVcSeUvjQ+0ALmMqBDbHpkSRMYsPPpTzcvsaUcTYS4PEJovNUc5F
	 PPbvxsFZRj2nYhellKmLAYjLYII95KPPWl6afMxrM8/fbOuGjiW2Xw85Uc7xGKefGlK3s
	 l4k3Diw1Kh6fvIu2Ck/rR3hds/YKO66I7LDdl3mV5vGM9ylSmCX0Xm9JbcqkSSXBKDJxr
	 jC1FdBaADhus01ZUK04/QQfFdEf8zQqbIwZyQken+UY309ZmQ/edhNrlW6LqI6x+/e40M
	 e9RfKxbLiODY3UOogFER2THqJawnZab1vX+e02OCqv2fQ0DXwsQLkLPGgfvREnYKL0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797588674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yrd5amX0Yeh3qTx8J/j+e2GMnuBEiyEyJOwFcHmxmpg=;
	b=n6aTID3fnM735Okuft0ntOSYcWOALKwAfOIQHKI4GKZuwNHWu7ij7VVC1FXFiQqItYz/
	 nzWfFME/ycPlKlY5/s3Q7BOTMviM+B3QkHSXjPijOfkie6WpKotfvEqcvWkJx3iALKONC
	 9DS5Zc57FY8OVVHPpyNarbzHyOKWm/mJonKCiA72JC3zb/T2mJ4gFTnzAhcUZf3t0TYTI
	 i2sZgUkbMky/6jtY99E/cK15gHzzeW6U9j7TjsvhAn2stbe4HxptPj1kKFUsXvap0TsWG
	 ChSZkyr02y5COcxgo/DmajERBZCskL7I/0iB+W0Am2TPoCZj/HOOkCcRlNRpmx8WXvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B9E41F00AF1;
	Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588674;
	bh=Yrd5amX0Yeh3qTx8J/j+e2GMnuBEiyEyJOwFcHmxmpg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QxtrRpiklXc343GsLUGbFDpu//ZSBz4A78gRpCUfEMT7fkDwDUUTpE4VRbuvhm2Wd
	 P/f78G91xBGqNIqvCgeIuPgXoMZR1HGYlMVCz9KlvvkBDjEiMglRIR+404OYYZd1nq
	 g21uzSQQUYrYlZUqLqEAAcX7Gxp2ik9GUXDpsXrbGNFGJxavO3foCtXJSYQr7nHRdX
	 kkhZdBWNlUEdW0A5v8wluLxKqitq0WMo317xJT6dz/Wuu+p+Lm5/dB/Th2RX0P3u/C
	 VAaHIVkSfIMF/JPC8P6YF+mtORJ3+4c8JFPb6+HTbfZR7GvyLvusYZmKT8dq8j8Yi9
	 WmdJbf1K2CWjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0550551FC;
	Fri, 18 Dec 2026 10:11:11 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 18:10:25 +0800
Subject: [PATCH v3 1/2] mtd: spi-nor: sfdp: keep the multi-chip dice when
 the SCCR map comes later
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
Message-Id: <20261218-b4-spinor-dice-v3-v3-1-4d2893a62235@gmail.com>
References: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
In-Reply-To: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
To: pratyush@kernel.org, mwalle@kernel.org
Cc: richard@nod.at, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, miquel.raynal@bootlin.com, vigneshr@ti.com, 
 tudor.ambarus@linaro.org, Takahiro.Kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797588639; l=2004;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=GNJkNwOX0KREpfIXcnooZspKhXH5k61YGGCktOt6r4w=;
 b=VM5ZkiS0pJ+wQNlSmKEhB12Embv/DPcSpalDpdhsVW9N54X5dVKFZsaKEXUxH0+Ytwnn0sz1W
 tnYYDisI5fHD+VVtHpsmvSpSlizy/H0T1QjMqECLZyKKdV7SmqnvD3d
X-Developer-Key: i=ericyunlinchiang@gmail.com; a=ed25519;
 pk=SLmxL70hUNjRfGszN4A3xVdFdXkbmwKTu3X58JWsH2I=
X-Endpoint-Received: by B4 Relay for ericyunlinchiang@gmail.com/buildserver
 with auth_id=1832
X-Original-From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Reply-To: ericyunlinchiang@gmail.com
Content-Transfer-Encoding: 7bit

From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

spi_nor_parse_sccr_mc() resizes params->vreg_offset to one entry per die
and fills entries 1 to n_dice - 1. Entry 0, the die 0 offset, comes from
spi_nor_parse_sccr(). The parameter headers can come in any order. When
the multi-chip map is listed before the SCCR map, spi_nor_parse_sccr()
later resets n_dice to 1 and the offsets of the other dice are lost.

Set n_dice to 1 in spi_nor_parse_sccr() only when it allocates
vreg_offset, so the dice of a multi-chip map parsed earlier are kept.

A multi-chip map without a usable SCCR map is left as is: Takahiro noted
that the Spansion parts that rely on vreg_offset have a usable SCCR map.

Found and tested with an AI coding assistant (Claude); the fix
(setting n_dice only when vreg_offset is allocated) was suggested by
Takahiro Kuwano. Reviewed and submitted by the author.

Fixes: 7ab8b810757a ("mtd: spi-nor: sfdp: Add support for SCCR map for multi-chip device")
Suggested-by: Takahiro Kuwano <Takahiro.Kuwano@infineon.com>
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v2 -> v3:
- Subject was "parse the SCCR multi-chip map after the SCCR map". The
  multi-chip map is parsed in table order again; the order case is
  fixed by setting n_dice only when the SCCR map allocates vreg_offset
  (Takahiro's suggestion). The v2 -EINVAL for a multi-chip map without
  an SCCR map is dropped (not needed, per Takahiro).
---
 drivers/mtd/spi-nor/sfdp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 39b0c530a..b1ebfc836 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1398,9 +1398,9 @@ static int spi_nor_parse_sccr(struct spi_nor *nor,
 			ret = -ENOMEM;
 			goto out;
 		}
+		params->n_dice = 1;
 	}
 	params->vreg_offset[0] = dwords[SFDP_DWORD(1)];
-	params->n_dice = 1;
 
 	if (FIELD_GET(SCCR_DWORD22_OCTAL_DTR_EN_VOLATILE,
 		      dwords[SFDP_DWORD(22)]))

-- 
2.53.0


