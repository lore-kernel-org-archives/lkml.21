Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722597;
	b=MUgM54OfxFpLwHAPUoPzc2Z845KQokM/CEP2Ie1JPQK0Y+YMWfV1OsJxPC8GzQ3YTUaS
	 dx+k9JpShEteCnQCJvQuzH/AUqH1Kjh8EE5WsdSbh4OxIZpUUoLnaUcMVseZX7ZA03JGJ
	 HsdprR3DZ7TnvdwKSI4hOuYZHau+j9Yi41ALXGwvHOl+6lIohvSuj1e59Ce6bUImwCYnT
	 XtfkMcRC5FJ9m3lcTlNd+fTCpOo4lwNnCYb9MMkDPi/+CxjJs7F8XbJY01+QcnZLqC6dX
	 hr3trUxhTKEQge8qRlq25UTxeLxSOZUBWWxBastPgVHiNQd+eitxfYUJNBs3KCQhwpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722597;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q+w0WAyDeMskZb081pBzFOhZ4B2pVNyvJOH9AdvSjzI=;
	b=CGfuCdf5R4PFg5K8yIqCIuKrC0BFGfcHQsQCxADXiqfjohkGvKHBUaoEQVY2mHq4nAqD
	 0yeuyIaiSIPrTulQPiuES18ZmJCyj9ksxGyqeIokWLFXS86tH6zQbh6cgqGNDxhHXGeTu
	 79VGBfHh0Q5rxOJz0CV/Y03FWXQrNXLyg2afhpE7MGhJUjsyw4xkOXGU6xl3fx/oQoTza
	 Ad+QXAVOlsMl/efwKbW/AJKXLyYcQF3+f76G+4HLoh/loXJfX+75hr3fsabf57sZOJMc7
	 3awHg6ntY35xZDUMQ13fzCAD3/1mxZGyZH/WoPGtUX4siyMy0KEm0J+XEd1HregAdkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtDbQwIP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107B4606A338;
	Tue,  8 Dec 2026 09:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtDbQwIP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796722596;
	b=majnH4WzZJQZG5JqHV/+v1WVJpdUp2lF2awiw/W3O31/C0cydXtaLRc65/Pe9ey6l+EF
	 5ALTmnF6SWUwgUgEnkllxvKTLBuc1034E+2o4nSK8kUGK7CqS4YX1Iw2+0HLWs4TxQX05
	 FpPeoV3xNolxmpOtsGP54GHGOQcrTdVVypDw7V4c+Az0bV33L6M6g0N7UHr2FSXunUWBo
	 lzswQJF7/OdZkyIOeWCQWapvArF5YFgQrsbOWHxnLpMQZ8DSF4nR4sOOaZ4HN5ecVdQ45
	 d/mm8rvjzKl0Ah29wjU9jK0htL1sw31uVUUxFAUlPUvVECS+qDwSLfMdJZPRmFjEsuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722596;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q+w0WAyDeMskZb081pBzFOhZ4B2pVNyvJOH9AdvSjzI=;
	b=vibU/3HpIvrDj5NsCIV3BN4cI0+62Lbwhroo6i1Bya7KzAFBxmTf1VwvMzpqEcURZmfx
	 Je9QHUbsLJ1W6iFvoCD732b63FIAR+AIyLjl77E0n2G+PDH7T/M6Krb1huf7dySFKEymS
	 US7TH9+EVfLUcH2/MDIW1SRcnoGkGryMhylO13bD3hlqBW1Md77XUgwzAHX85eOhlOey2
	 Mp5+mF9TXtBByDKk9BNckMy+yDByp32PmPKi56T7RL1kTerR85X7xj8VxTjx4NijqUjOq
	 oBe130eogRfgYUksBTNfxeLFFyffV/5ZGq4bhO/RrqJbC7FjP2k9kHrUq3cJKcSWZcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 094DB1F00A06;
	Tue,  8 Dec 2026 09:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722596;
	bh=Q+w0WAyDeMskZb081pBzFOhZ4B2pVNyvJOH9AdvSjzI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OtDbQwIPagaVZLUvY3/mNnlt7D7mAw0GKe6bg0Ktw9ngx1PSHBIfj9ZJFi98DBxr/
	 LeiS8s0GoRHAU2ncF++RqxV14x6ivcJO0ckiXILoa4qkjWLXoK4NZzvs9J/PX8Ib+8
	 ZqfHumPp5RcmJr06ocXtXzAblfCosV7RTKFcaDJyx1+7eJv0yzfZRRpcIFhCzpu79x
	 LRftcqLUxne3dSowy0dVurTsXf76HPXFkUy8bV0QTWGOXcusRyyDqXxsnQQ4VrEaqh
	 HN6ijZQMg05q3HG+xK9W980nK+ZPsE8MYESpM0VyrkJHFuAkXB4DAgpIMaMz4BDmFU
	 8q9pGol6n5lOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8935251255;
	Tue,  8 Dec 2026 09:36:35 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 17:36:31 +0800
Subject: [PATCH wireless-next 1/2] wifi: mt7601u: write MT_BEACON_TIME_CFG
 on TSF enable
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
Message-Id: <20261208-mt7601u-ap-mode-v1-1-75b40b6d04c3@proton.me>
References: <20261208-mt7601u-ap-mode-v1-0-75b40b6d04c3@proton.me>
In-Reply-To: <20261208-mt7601u-ap-mode-v1-0-75b40b6d04c3@proton.me>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796722594; l=1287;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=adZkflqv4urMCg2gGHJf7rbjgsSNQLOtU0UCEfkEod0=;
 b=VMBoP/emq6USID0GAYbEAPWkaMmXp05LBzCfvfJXO/Hsc+G8Wm6WEXWwBVLKoGbWuKvTluS07
 AJTjoTHs3bpAbGDLpqn3p9q84+5MJKvIRIwYdHLKWwY1OA92OFTfPoc
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
Reply-To: veltoscore@proton.me
Content-Transfer-Encoding: 7bit

From: Veltos-Core <veltoscore@proton.me>

When enabling the TSF timer in mt7601u_mac_config_tsf(), the updated
MT_BEACON_TIME_CFG value is computed in a local variable and never
written back to hardware.

Write the configured value to MT_BEACON_TIME_CFG and select STA
infrastructure sync mode (SYNC_MODE = 1) rather than free-running
AP mode (SYNC_MODE = 3) for the existing STA path.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
 drivers/net/wireless/mediatek/mt7601u/mac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/mac.c b/drivers/net/wireless/mediatek/mt7601u/mac.c
index ca9cf628e..e88980024 100644
--- a/drivers/net/wireless/mediatek/mt7601u/mac.c
+++ b/drivers/net/wireless/mediatek/mt7601u/mac.c
@@ -280,8 +280,10 @@ void mt7601u_mac_config_tsf(struct mt7601u_dev *dev, bool enable, int interval)
 	val &= ~MT_BEACON_TIME_CFG_INTVAL;
 	val |= FIELD_PREP(MT_BEACON_TIME_CFG_INTVAL, interval << 4) |
 		MT_BEACON_TIME_CFG_TIMER_EN |
-		MT_BEACON_TIME_CFG_SYNC_MODE |
+		FIELD_PREP(MT_BEACON_TIME_CFG_SYNC_MODE, 1) |
 		MT_BEACON_TIME_CFG_TBTT_EN;
+
+	mt7601u_wr(dev, MT_BEACON_TIME_CFG, val);
 }
 
 static void mt7601u_check_mac_err(struct mt7601u_dev *dev)

-- 
2.56.0


