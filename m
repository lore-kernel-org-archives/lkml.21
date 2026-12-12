Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797052953;
	b=eNQSHGg8H2GwkdYfY2gW+Ie4p7Nyxw/LVHrONcDWoWW3uBhJh0KCEo95YKY6gVOKoA7N
	 U0+Esr6K+j98CmVVu1/uNQMBatjbSPCFBbvrYVTpRCqnd9FjhSkPybC5tLq8EeAwi499J
	 IreVKVy2Svp6yVrFX2JCm/DBAtSO6kH0z9u/FhB1RwWkjmRuAlzI9wjr82Uaq1fksNj7w
	 OHB49CYCS6eDWS4ryf9TW+CySV5+bHUyR874vjzFp3X/COEhreRTzUNW/weRaefdiYeBb
	 Yxz429xqkyNyaNsKpj9J2TdWS2CWPEEh7fgJwZ8uiMbwf/bFprZzmLg1764sEviSMNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052953;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h//AwTecSFaOWq1mxqwNqtzjbCleiAXR/kJkzf1uCyY=;
	b=HWmbZ/mLe2OudXDqJyM3cHZdStDtU2sgtCswDlSRczjJPJdbqM+IZt8Txi8P1maH9qyt
	 KgIUdQFRhSF4bPuIv3ryJVaE34HA6CJwUZvnWxeqokQERf4/Rq3Qd4VuoXtbHauFcXPfm
	 XO1KIUMFGt1Or1AEji0UmOU5zfeAQau5RBsBVBwkGtdCH0fZGay3p8hj2UG3WwBD204BF
	 mKHKo3FqT/tg1jYKFUSPZ+Olundm/6dKu0mTuex4C7A8IfXEhBzGFvHahUQYpwPNPsUnF
	 XXsdAGEh9dnhfx7x/qcWmfeDRv/Fw9Zsrft1Utz9LIbJg4WrGjByp/+OdPqKwrfc83Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nzrv5SJL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1752C606A331;
	Sat, 12 Dec 2026 05:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nzrv5SJL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797052952;
	b=DL89vTLyFOK32nx+OoyvtI0kjVa3aJXW9j35sk5BMFbmWiACjl9Ibv+RL2EZwqJkuNN/
	 MzKbVNlCtlPgyACmjJTrzaU6hvnV5gu9Y3hV7MOV4f4KLQPNttIIB2u4aPVAwwKZgWJ+J
	 vgq8mhdM3iBjI1XDshs8j8HYxOYGBKa2/CO7wk9msZ68xBOlLW5wBRO2/O4TlocEG4m4r
	 3saiGi/grjzLGB4BD+dJORYvnrACNLypLy/cfpZJYySMkUDIqpYcrNH9yJ3sTAvraRr7M
	 eOxW0mIwvCPnAh4emsIYA8agdUbcT/qf0TPS2qrCw/2tonyMszo0BcRs7nlMEvEKDhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797052952;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h//AwTecSFaOWq1mxqwNqtzjbCleiAXR/kJkzf1uCyY=;
	b=eDMylIo/mBnF6Kk1Z0N9ocfksplNZJs2TzXgMgHO8mysbCD8lVEfFXm1L1sRXjdKX5Yg
	 4aAcKZ86z5B5697D/5PlP6EQ+sb6XCipsZ1JyhrdoWMsQ5e+N+uBB27Ew8vew4Ca2lQty
	 ZU5CxtShfboExQAw/2EmigApwQt66l7yrDrqzw54a6EbEGefTGjURe0Yc4Nzsg60BCP+j
	 epdwKG46yh25+VEq2UlXPu04iquMfIp8QAP3glDvSepn/J08yhL+xhosdp4EWefPxHOWG
	 93MbPEGnMhgdcCfcK+TojVxh29mqa22g2yzmwcwgjov9ptSJdYrhZqg8RDDymdMWPwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 184821F01562;
	Sat, 12 Dec 2026 05:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052952;
	bh=h//AwTecSFaOWq1mxqwNqtzjbCleiAXR/kJkzf1uCyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nzrv5SJL7dGfQAZbzm8tIRroW3jzsRPY4HsINla5+357qGDggv1Oc2gp+ttitYTR6
	 dXt6D/E1K+wSaB5fLxeCwNp0Q13fNgvNG6f/gYxuCafpn9v9+TYS7xnBF7hpEtkhx7
	 YHXr6Iapm59I8zbzlyBCGjjGi/pNUmJmF8IhbXuHzHnyr9Hd+wqtxyIdI/t/4MFrkl
	 LIhSd/iam5EXn9BZ704TUUrU/3nSsyR8luvhv1bIvlEtoa4/2CZnLHosy9quaKAeVY
	 laahFB3d98n/QK/Kb8nwElNiw35A5irL8rnhj38PNkYxeRjMgfOmoS6uEwRuBsFTyU
	 2TOu6RlRKxsvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 93CB252C70;
	Sat, 12 Dec 2026 05:22:31 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 13:22:28 +0800
Subject: [PATCH wireless-next v2 1/2] wifi: mt7601u: write
 MT_BEACON_TIME_CFG on TSF enable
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
Message-Id: <20261212-mt7601u-ap-mode-v2-1-32e4d22f832b@proton.me>
References: <20261212-mt7601u-ap-mode-v2-0-32e4d22f832b@proton.me>
In-Reply-To: <20261212-mt7601u-ap-mode-v2-0-32e4d22f832b@proton.me>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, 
 Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797052949; l=1287;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=bg02VXDFABtu3VrlCqOSLTqYRBHXExiM+L5EkCn8/m0=;
 b=Np1876hAhjDLJqG7vGyLzRr/rPt1CbmYfpOeAA0tHxQsp98h6ZCA9z4dgPQUESEvF0NLtEo03
 ij+3bux1ej+B3FTIZrYcYWXOuS/q+BAu6waSBtyOqhcyAQNwsDylaa0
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
2.56.1


