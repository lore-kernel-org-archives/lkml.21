Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881738;
	b=r/814CM3riq29fudlqWPgOWqwGRlacp5VegF36Jkzkxkr74ttqo8BKXLl/CZbK01Owd9
	 nu3RjZaznmpoDSIPPus6sWStFRPo42VQHwQPtgmorI4pBPgwYakSjlK/9vPDDhvZWVjn6
	 uDNAggIu+fRTZHE8ppMIn38CvmxBL8RMG0ja3ZloWuPVindbyEVPPlqG1hx+wSz/ReIDi
	 Qg0/djsFWER4X+FQkxEUuoFaATKT4BUO7zmFP5DtqIgWMGE27W88RRrERFAiZ+AqNkKNZ
	 hfF11q3QL1yB8A6zHOhZpm5mPiNCC1nZR8u6ddGzcVfovy99spw0WkIHqY3BXcWEl2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
	b=FZyyyrw/vMO4hlCn81fIjFeLF5I+xmY/o8UaFLpl5AAbS7pea4BrN9q0Ar5wmeXYFRjD
	 bQ9NH6TCg1jb8dyrfyNX1syPxmJ717xZuZorD+Q4JPlNu7Aw6GaFoRiftC+QQ0amhmy9e
	 ha3g7NmYidgHYJyWO8rfJwl0CqIJRzWRHbw4xpH5FaFmu9DJCvLg5VI5k5qoDgBkJXpny
	 GviAIL8B5nTeGFQ6NkVjBt5SLA3GMZ04WswGdJBAvVlVSDkcXAxyjC3ytM9vXxDbJClRm
	 rFS39t5T8oggw0dOOqT9QibEfzALuExbbF+kTjAWbx+4JdT5lfGv66UfM81fU9wA0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MF1D60RF;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1753B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1753B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yidilin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MF1D60RF
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-851f720d7afso1107142a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796881737; x=1797486537; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
        b=MF1D60RFrn1C8I/j+t1hNYC6R+/9CgVA3pHuV4f5ZFyINJd1Fll6N9EHk46IltMnB5
         cqnZnc73fuunxbs+63BSAfK9a+yhPZgPb5h+tmGQ4hmpATOdggFceh+NZ7lnIXPMY575
         Oi316lRDcEET7KJ3Nv0DMVL9Lj6ru8F7Ipo5+HhiF+J3FYQTNaDwzoaZKfZtK38KOrCT
         RVzBiT5asLZy3by2MHi6hyFiK5tnImYCJMqc1ntfdteZgwJG+etQQA5s1BiVHEno1mtG
         Ul3nyJGPYsADZlnXmRVjzl3NFPbOLhHiV84GtRCzmil7PdFXBXNr4uCHpdCwgyYMlZyg
         gG0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881737; x=1797486537;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
        b=bnKDF68QBuV5jFXfI1Aubn/YGTQCnKtwt8zknQ6cMWpUMNfBziCind3EEnj2VQRuya
         5KBIbun3FD4ChHIN8e7qhmhUeg9PUFWibXSVX+CL1j43aszgeG9xVEjkkl03lnG07syu
         XtYTNEos+lEOXTyeMD5OLxWHqQC+017GlbkFYHFoPrSdcXbVT/8xvvCagFzkgsiKhsNj
         y0P0LgxOq690Zy395Jg1muGUx7ku6c4Agv33UGMlTa1RZgZ+YgO0MmuPyAl9enJpL7P1
         M382AVLHl/0n/xvoNRrUxuG2cI7hek7cutJ4+9Sf9XTSpIUvK61MomY0nPcLN1DA1Ts0
         DRDg==
X-Forwarded-Encrypted: i=1; AL+hErHoWGMlpgurBYg/11055cM/k060eM8qJRFmxlD5QjnhbDxP/X0gCt9GVdJbdBemEXnc+TmzfSrM5DS6k5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QDBkUq9FsFVwg/5XVAfYQVHDWiKNz0upbBla7Lt41pp34M/SO
	3yLFqY9nHntwHubk5Dbkt49Sz7BGSYwyOlqBP3ZMP2iNd5kpAqYCBHY6WVdlL/wkltSPYWPEoOJ
	fu2vUnpkUhQ==
X-Received: from oiya19-n1.prod.google.com ([2002:a05:6809:2013:10b0:56d:b7b4:fabf])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c3ea:b0:4cb:ae51:5971
 with SMTP id 5614622812f47-57f93edf345mr4734357b6e.32.1796881736786; Wed, 09
 Dec 2026 21:48:56 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:44 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-2-yidilin@google.com>
Subject: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Fei Shao <fshao@chromium.org>, 
	dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Yidi Lin <yidilin@google.com>
Content-Type: text/plain; charset="UTF-8"

mtk_dp_aux_wait_for_completion() only takes AUX_RX_AUX_RECV_COMPLETE as
the sign that the reply has been received. For an I2C-over-AUX reply
with I2C_NACK, the controller raises AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE, and the 400 us timeout status is not raised
either. The driver then waits until its retry loop runs out and returns
-ETIMEDOUT, so the NACK is reported as a timeout several milliseconds
later, e.g. when an I2C address without a device behind the sink is
accessed through the DP AUX DDC adapter. I2C_DEFER replies raise the
same status as I2C_NACK.

Which receive-complete status is raised depends on the reply code.
AUX_NACK and AUX_DEFER replies only raise AUX_RX_AUX_RECV_COMPLETE.
I2C_NACK and I2C_DEFER replies raise AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE. ACK replies raise both, and also
AUX_RX_MCCS_RECV_COMPLETE. Accept any of the three. In our tests the
MCCS status was always raised together with the EDID one, including for
transactions to the MCCS I2C address, but it is accepted as well in case
a reply only raises it.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Yidi Lin <yidilin@google.com>
---
New in v2.

 drivers/gpu/drm/mediatek/mtk_dp.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index f656b85b84212..bb1c323a6ad3c 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -46,6 +46,9 @@
 #define MTK_DP_HDE 2
 #define MTK_DP_PIX_PER_ADDR 2
 #define MTK_DP_AUX_WAIT_REPLY_COUNT 20
+#define MTK_DP_AUX_RECV_DONE (AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_EDID_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_MCCS_RECV_COMPLETE_IRQ_AUX_TX_P0)
 #define MTK_DP_TBC_BUF_READ_START_ADDR 0x8
 #define MTK_DP_TRAIN_VOLTAGE_LEVEL_RETRY 5
 #define MTK_DP_TRAIN_DOWNSCALE_RETRY 10
@@ -882,7 +885,13 @@ static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp, bool is_read)
 		}
 
 		aux_irq_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
-		if (aux_irq_status & AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0)
+		/*
+		 * Which receive-complete status is raised depends on the reply code:
+		 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
+		 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
+		 * Accept any of them.
+		 */
+		if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
 			return 0;
 
 		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)
-- 
2.56.1.987.g2ec0ab4260-goog

