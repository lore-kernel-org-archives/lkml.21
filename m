Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666014;
	b=qZ3qaMuGfHYJyKgfX2TmdMZAmyBiD6iWXud/CTEI+u3l4L4OI5p8AfUUh8FH0b7P34S5
	 xzIRLxo7kF7VwVWcgNrksUtotPROljKe/TLl9lUIDcTQAqsEcJs3k0jglzG7RCigqVYDC
	 kYY0BD+DBidlHjOxihw+Wg2CjCI6mFOEXnYNxg8q6/nCTyUT1obpGpmrYQkXs0cSzHHl9
	 5/7lSHCn6PGoTpAc8Qvj+piLXGgPPtXCFlAfP4Y73I/E0DfEgQnbkNGE72cCWNPpgbzXY
	 inqn465UMWRTrLYO/B+cT4+tpfnAVdquN9lVYmZSINQ0xCYe2LSNYmWeOUbEjFOLvTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666014;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=2qKp0pw9B9o+iporrV91Z5XJu9JFS2Mjs1GgRxQwQ10=;
	b=Q4Iec4oULQBooLOYhP2ZqOVEbjkJ2WL4aIQSl10M/s8PLz9RekGPoHimUnS0dPvlSJ3q
	 gUtqu9aAjyaiAJHh81Ua4VEAQGMOk9ryzTFyMlMhyCKhKYxPF3heLTA/hUEy28fT48fnz
	 WdkGqgk+iuMal2z668exXSp4x5Om9O1oT8xKkP73lR40sYJLlJmKAwRFyS1j1D7371T1l
	 js/4/4xxbJe/rBp5dFMV3UqYucMe15VQJijWo6dBt9SUeLGWuW679qsRq7D9Pn5qcqNgd
	 uUxWMlXlAkkzIZPsYl2ZIVvonoakN/X5shaD1envdOTgE+YvpkGwIAOhhYrH4hxvnIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTtZqmwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD0B606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTtZqmwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFC31F000DB;
	Wed, 30 Dec 2026 21:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666014;
	bh=2qKp0pw9B9o+iporrV91Z5XJu9JFS2Mjs1GgRxQwQ10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YTtZqmwd4N4Sp8CUYH3Bj2BsYcIZQneIlD2GdStKyN7w704AI/CEgPRn15COv8SLN
	 8dJ/M0Dc6EV4I0gzVH+nI2biqn0eksSuL/EguMjuyFUG9BZCukJUVdrRS6NctIeX8r
	 HorYOSCwpfuW4u3SKc8xGpVP85UHY6Y7wmHydQIGtJlGCyG5uUysPuQcU7uImXF6i+
	 P1gD99ltxSk8Y9hrDcmSlVfOqcM0YC/9ie+qyGLZhY+al0odU2z6y8uX5LP/cE4j1X
	 KugY18eOqGFfrh0ij3JNEmljV0n6/nw8hHhSv8jDvLChN0TCOeuGbl9NcX89Ssc3R9
	 cthhgJBWQruHw==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:16 -0600
Subject: [PATCH v6 05/20] accel: ethosu: Fix NHCWB16 bounds calculation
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
Message-Id: <20261230-ethosu-fixes-v6-5-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.17-dev

The Ethos-U NPU inherently processes NHCWB16 data in 16-channel bricks.
The NHCWB16 address calculation uses the final channel of the last
accessed brick. If the channel depth modulo 16 is less than 15, the
hardware will still read or write the full 16-element brick.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/all/20260905010523.866411F00A3D@smtp.kernel.org/
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v3:
 - new patch
---
 drivers/accel/ethosu/ethosu_gem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index cea79ca50383..9fd19138b3a6 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -414,9 +414,10 @@ static u64 feat_matrix_length(struct ethosu_device *edev,
 	case 1: //nhcwb16:
 		element_size = BIT((fm->precision >> (ofm ? 1 : 2)) & 0x3);
 
+		/* NHCWB16 accesses the complete final channel brick. */
 		if (check_mul_overflow(c / 16, (u64)fm->stride_c, &offset) ||
 		    check_add_overflow(addr, offset, &addr) ||
-		    check_mul_overflow(16 * x + (c & 0xf), element_size, &offset) ||
+		    check_mul_overflow(16 * x + 15, element_size, &offset) ||
 		    check_add_overflow(addr, offset, &addr))
 			return U64_MAX;
 		break;

-- 
2.53.0

