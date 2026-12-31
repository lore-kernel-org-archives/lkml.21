Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730551;
	b=K1NpsDFa3bfGU+wDeGyluj+Yp/+7Mx0OHrtnDMgHQpfzJCqT+bzYcelJ65B+Om4kxarW
	 mLsybCJnGQrdzew7b+LSRovDMHQbRKUAO/ELaJnG+jVCxI6WhC/Lt1xTm/1pDx6M21Nex
	 /z86LG9gTX3tGj2UMNd9j3z1WoSlLAZiVu0T2xKf3kzWy3oRdCO1d5bA88omImZ5aSQi+
	 yYJXgvTBsselT5bxeeiideE3GuU8w3ryTdyYTfj5VD9xtSLnxOHbrWAetqhh66duB3Icc
	 o0BDGV8Yueze80yco+iin+5//KxJtioYxR2aH4+x4fXr9WE4rGmzSM9mpMISGjW/Ncg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730551;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NCADLervjm1kartlO32hqaPFAALIduY+dCiz/C+0oI8=;
	b=dYlxS9CfOsLJoQnWq2qIJgKeDAlEnm3lgsFXX349X3LcA0QUdsFywYUx5Rihh5ICw7iu
	 16KaAkRUepJrIp1VMQgDGMECWpw6s+TN58wKdpH1y+1aKaRnhpByUvXC3maQRFh4E96C1
	 OjURYBat6MSyN/sJ62VC/8CbrOaHLdfivsocbsH1uZ7PgdnOUITQJlQAxHpbFBiF/Wzlt
	 xnMJr/02Hdgxdk62sXH/lhVjf0p9Gj87BOfbSHWLNDSrWtDwhqP6ltewRqaSz2UJajo/S
	 wE1bSiNOFXpsJbUMm17RaVQmcwrpf9x7rHvMUsx+WsZFs5TwWpBBJMQbRhvPyxtMQIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLAYkYw4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8032606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLAYkYw4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798730551;
	b=Ipno3tCjzm3BzXwNkaAaWDWPS1cX2hd1m/gbqASqi8oSpXGof5n37vHAoCAqUkCDQ57G
	 zM/Xs95QXFp3nOQ4pG5UEG+h0QbR3l8zDS+xwYR6dP11Pd0U9oP618MnGnL0aobpyveR0
	 zQHnTMhxjBxM8GLpjO1cF+W7eNs/4L0q5637L9HKyyTnoKKrAMKCigiW/767ZchPdZStY
	 z7vExf1BoAEZQgZsoSAakTZNUlo+HAc51SRGSz8pAXIkuZTv6/2N5gM2C6PsfWfWATC9L
	 hQx82QBzi/KOsAOx3ydNdneyh48+ZfITnZjSIr0WkdrjHUiEng3VqtSytNNO31VO6uA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730551;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NCADLervjm1kartlO32hqaPFAALIduY+dCiz/C+0oI8=;
	b=ULKDV1AFGqdZugTSVUGAJH6cWFpk11GMveOxv+C1nP8bYxTa14Vgy060wjfWSUkOn4wh
	 bNcnjw3kVM2HEteRCqidiJsjZeKw6v5N3q6r/Uk1qKXwH6sxwTa7gdPaov9EYcO1hY02L
	 +S4C4jmN7btAxgx3wG7EiGxLJL0Kc+Vucmqvmdd6HYKdBARm5gQwIpXiUoX+cV/B5Jvrm
	 hckb40YFx/8aBWYn76tXPKtLOP0tNLIDWKe++Qg1AJBcSOpcH9fGP7T7+01PwLSqCDrVM
	 FMF/VFoNJjsHQvOyz8lHyTHhwWmEmLkZxj+TeuHk3lJV5OQUkyntFJ+aBVMCuXpzM6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D61171F000C4;
	Thu, 31 Dec 2026 15:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730551;
	bh=NCADLervjm1kartlO32hqaPFAALIduY+dCiz/C+0oI8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nLAYkYw4UXJSEtz/LjubqPrVBHoBBhQrvWXVH7tG5WxyBMboq7WBZwJTTXuqm2hJ3
	 pM2lZcqolW9kdY+NWaOJr/ou+NzfewUC2eur7+J+g/Z4cIrhU4mhz2sph0WUbPa0CO
	 aN9pVldCbITZYCPGXzmy44rAQYqIVfiZ9TVv5C7fxazhSg7XGw5ETM7L1azRsmzjmz
	 vrrJG9FSSTudOj0aSsK/LjP2pJdcEcQWW9UJn3lP7CraEXbUPOktdyqaTC+yIbawv1
	 he2yCd93DKqPLDllViKHvDm1J16iwz/oJDskN48VN9hZcY7iNET8SZOw1r9npSE+AU
	 ZVG+4qKKaLTWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 620CE58F0A;
	Thu, 31 Dec 2026 15:22:30 +0000 (UTC)
From: Chanwoo Park via B4 Relay <devnull+pcw1658.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 00:22:30 +0900
Subject: [PATCH] mei: me: skip mei_csc_pg_blocked() on non-GSCFI and D0i3
 devices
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
Message-Id: <20270101-mei-csc-pg-blocked-v1-1-4d5ee6102d65@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CQAxG4VchXdtkigGjr2JcDOUH6gXIVI0J4
 d0dZfktzlnIkQxOp2KhhLe5TWOG7ArSIY492NpsKkN5CBKEHzBWV557bu6T3tByXYlUMSLiuKc
 czgmdff7T82Wzv5or9Pk70bp+AYCsBWV2AAAA
X-Change-ID: 20270101-mei-csc-pg-blocked-65115aaeae93
To: Alexander Usyskin <alexander.usyskin@intel.com>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, Chanwoo Park <pcw1658@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798730549; l=1350;
 i=pcw1658@gmail.com; s=20261231; h=from:subject:message-id;
 bh=eQv9//Fl4gEntZnnsnWX+1ygUFeiSmnmJORD2Xj0488=;
 b=u/fEhHKS3ZWIMyz72Ik4X1UkWsdnxDK+VRwUhb+zqKSa9zFFqpp6mhgt9toOlJWFH639yeiWI
 T6z4/XVi1mrBQSXI251U8TpcqSoQQ02YhxEMSJFHztNwCyQpA12cw44
X-Developer-Key: i=pcw1658@gmail.com; a=ed25519;
 pk=nhPk1g8Olo1Anc9sKGQp99ThZKX06Z4+sUzzZslmvmU=
X-Endpoint-Received: by B4 Relay for pcw1658@gmail.com/20261231 with
 auth_id=2066
X-Original-From: Chanwoo Park <pcw1658@gmail.com>
Reply-To: pcw1658@gmail.com
Content-Transfer-Encoding: 7bit

From: Chanwoo Park <pcw1658@gmail.com>

While mei_me_hw_start() already avoids calling mei_csc_pg_blocked() when
hw->d0i3_supported is set, mei_me_irq_thread_handler() calls it
unconditionally on every interrupt.

PCI_CFG_HFS_2_D3_BLOCK is specific to discrete-GPU CSC/GSCFI firmware; on
integrated PCH CSME devices (which are not GSCFI and use D0i3), reading
PCI_CFG_HFS_2 on every IRQ is an unnecessary PCI config-space read and
could misinterpret unrelated HFS_2 bits.

Guard mei_csc_pg_blocked() so it returns false when !kind_is_gscfi(dev) or
hw->d0i3_supported is true.

Signed-off-by: Chanwoo Park <pcw1658@gmail.com>
---
 drivers/misc/mei/hw-me.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/misc/mei/hw-me.c b/drivers/misc/mei/hw-me.c
index 8ecd99e63..940a8fb01 100644
--- a/drivers/misc/mei/hw-me.c
+++ b/drivers/misc/mei/hw-me.c
@@ -230,6 +230,9 @@ static bool mei_csc_pg_blocked(struct mei_device *dev)
 	struct mei_me_hw *hw = to_me_hw(dev);
 	u32 reg = 0;
 
+	if (!kind_is_gscfi(dev) || hw->d0i3_supported)
+		return false;
+
 	hw->read_fws(dev, PCI_CFG_HFS_2, "PCI_CFG_HFS_2", &reg);
 	return (reg & PCI_CFG_HFS_2_D3_BLOCK) == PCI_CFG_HFS_2_D3_BLOCK;
 }

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-mei-csc-pg-blocked-65115aaeae93

Best regards,
--  
Chanwoo Park <pcw1658@gmail.com>


