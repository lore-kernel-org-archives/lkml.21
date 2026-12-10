Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861807;
	b=kyon6WkgFpBR6ew2GPeGeGOtIAOHhz7r/VMVm42xQriLoD6fcbpqYvE9UriAoKZtqQ/9
	 H6wnovzMBdEmfb6QP0eM6zGbYdw2JEsuitRSCtrzMCELiYpYgF22EBAaM4hWTA1rAiNRJ
	 vrXdxcoid0Bvk3o+kYls2TN/NXghCZntjuSN4Ch9jPIZRqQvjrM/Lh21pra7E+2zpU3YD
	 G/PFPNvFqrKZ7SDi897CgNe/i+9mzxMB1FVYsIalWvQNwnjgWklHDhbg3BT4uJMJ7nMrA
	 o07h4wetzCJtNYGF5xtiDLGN8tmAsGsfqBke7LNkzz6doYoJ9o8T5Nlnldi6oezsJNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
	b=5DF4qAd1i71pWQvcS+ZciJVFT5H99ihIV3oom0S2pLeWKQiuxJlbDYd23bV1h6WFcDLx
	 ROLrmkikd6beXwlNlu2Twq315bAAEJ03cHkMaqCWnr+zZswDNmzDYqgdBxWWWuS3oY4tc
	 jDjnVxiWGYMCZT9FaERPHwtKF3xzBDs/KVSbhZtd0eaprMmQ5D3D46/YpMuTX+RWzgxbk
	 39uwzKfLxeNYYzusrPTkyOUX92mk90p/SzXqkhm/qpXDgc9bEwlUoMr7jGHX3appqvbn2
	 tNLx7OBsdOz2G5P3LvFAqpEB2zf0DJ9BlGI425rpEd/ENlIgszR0egGQgkZaNlZurDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSTgeBT0;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7149F606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7149F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSTgeBT0
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386d1859e1cso355056eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861807; x=1797466607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=CSTgeBT0TNYRipC8G+3GgzNjKtiqdUsXv73+DhzvyJYIK1GJAxJxs9shs0bqWspAMU
         WDrrzjJ1pstOeyogoQcqEPohLh0uqiwtVXQtUu+K4rutCGlDPduh/ECuwUx7SWZwjfcs
         /BwUW1x2xJUDlujCm7AJC2bbvMsIq5oYUCJ8hPgHebWpasbpPAIUB0J6HbLAXWMR3PAP
         Ybdnsbpi+GqxWMDQF7eIbGHjQ5excLIKpmpQPxSjcuMM3DNVOUsdvOY2K7juNOx5xuoI
         Pe0elbsGFQ0oPWYqIqkg8WNBDVmplPjVJifAjbdA2aWDwWVqgCwJS9pdsm/MX9tSatY6
         bayg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861807; x=1797466607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=wIvK5SRkP/xegbtcvLFDvE7+25R+FjDL53H3MAZIyN3eugkhq2p9nxLYUJgKLeY6HM
         muOYbA54ka2g/7vbzeGFOZonJA22sNPex8nB2Ls2k36T8CLAGvXsdqb/E1DtMe5XWd7F
         xoxVBMwIWRihp2JBFtEC30HUx1lu5z2y0o/ODttOIyL9djx/ZfFi8mM5eEYjWDx68oye
         mXHNOA6bOWYytExkGZrlaTR78DoXHUuIBBT/k/7go9dcpAKq8S7hUrV/1nxQ6OHGsIaj
         RPdJcgCn3FJmTF7d+GWlbUOEqbVtu4Mdcc5jnhi89r5abUSyTZGuv/zhrf81/GjNphxa
         kDUQ==
X-Forwarded-Encrypted: i=1; AL+hErFV0nGAU3YniI7BKUHJHXUc7uMorqxmQDgxojA+ZDR4UfhZxWSP0+XyhrvIpC9b6Ph4K2cc+OgaL/VFRVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkzZFeDw31PSapUcnhz/PR8fYfMfGCHRp2Ff9FoaOJvWq0ZfGi
	Ud+NdLHIxHOn6KB85/9QRaXWrO2QcO2USwdyWxlH258xH9czHOwIje2c
X-Gm-Gg: AZFdTZepjsl/GmEMTqIGLwlzU85cA1AcvT++5kwVtuHN3Bb2NEmq22d+S5z13ob0tby
	HrajcO61BA1G6HmFlFDWz8DF7HymOsSCa3cjM5UZ1HQYaAUFZo88UiXCAtDmn2K5nnBAMIPfSnI
	hwM4C8q5+cfCRqVf2XDbp/tvydNR/NJmyKw3E2ixd2hhm6fL3p1nUzm+ykMD1Ayl6Wn3i1LkesD
	OPHRN09ZjnajrdSZ6D8hUpvsNyJZwAXmUi+nqOjWmTnJX9DyTLUaj1UYUlbtn3Lr/bxec7GYtzY
	Ba5mP/q9rwHEq3Y96fLrf335CNDUIsR3drkcN1NheOWEJlAhTLRz6AlG0hWSRmUGDvoIlvropKf
	a7dtnSZv+wyqg8BgTiz+fpFwzXzY0EaOR+zBH83d+CKJb5KGm5l7fYaOw97r+aiphNfBmU8hWOS
	IwTMsNcO0wzAH+1+PJN67SworQopuBecmVANyMomHCisB6gXu2jULDgGCX3qGUhmJ1xixaLIWnL
	OeqCMWerfgWJSwVowl1dQoHG5lYOXhTJ9uyNYG+6r1u2SAINOPl+kE2aQ4X0CaQUh6p3NyWozkS
	MNCCNnPTChYu1BIZsb2E3JWCNLD9TI+8GrDSet1C5nZ9R8taZeVJPuLvkic4/rbSt4qjJmJyOHV
	mKeqmACIyVoTPyrQL/+I1nAqXND/bLMIP9MYtRrkYkQNasBR2vVNVNZwnfek58Ut+MRqcQ1nDhq
	czmv4vdbReDWzYmItCl/MTMdw=
X-Received: by 2002:a05:7300:1899:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389ccaf2674mr1499722eec.7.1796861806509;
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 5/9] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Wed,  9 Dec 2026 16:16:15 -0800
Message-ID: <20261210001619.110708-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mt76_txq_schedule_list() takes a txq from ieee80211_next_txq() before it
checks whether the phy is off-channel or in reset, and skips it if so.
ieee80211_next_txq() has already taken the txq off mac80211's schedule
list at that point, and only ieee80211_return_txq() or a new frame for
the txq puts it back. The txq is never returned, so the frames it holds
stay queued after the phy is back on its channel, until another frame
is queued to the same txq.

On an MT7612U station, any frame queued during the off-channel part of a
software scan was stuck like this. With a single ping running, that took
the link down for 4 to 27 seconds after every off-channel scan: one
frame sat in the TID 0 txq for the whole stall (mac80211 debugfs aqm
backlog 1), no data frame left the radio (air capture), and ping's
sendto() failed with EAGAIN because the stuck frame held its small send
buffer. mac80211's QoS Null probes, which don't go through the txq, kept
going out meanwhile.

Return the txq when skipping it. ieee80211_next_txq() doesn't hand out
the same txq twice in one scheduling round, so this can't loop, and the
tx worker that __mt76_set_channel() schedules after the channel switch
finds it again.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to 0.88 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..306b00d596b9 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -592,8 +592,15 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule:
+			 * put it back, or the frames it holds wait for the
+			 * next frame queued to it once the phy is back on its
+			 * channel.
+			 */
+			ieee80211_return_txq(phy->hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
-- 
2.56.1

