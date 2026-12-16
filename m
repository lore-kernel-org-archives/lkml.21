Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398762;
	b=MvXpNIu88jab6AvGOmfhcsYMqoEanr1yXSA6wb0E5dTJThPYoEa5zzfdD4AwSNjJHfRZ
	 MKTnqYp/hs0S/FnIF+ilI4ARtRmsuIL3E1xF0Wz8VGOaRs48CW2jQ3E8Fx5v/IIEv685X
	 eYEe6aDMgE2XtcTRoDzMGEnu7KtMemq+x8flJ0KUmlJe3BK193m+NNbnnT/JcFU3Ayscv
	 i/X2voHS1L34LJKDhkZj/BTl4gnMZPV5JtEhDHg1j6LupxKZaTzyHkR8IY5fPZJGipOqt
	 kUm1Vtlt45prVDvKsAQqVRSZgP1hrV0kECBop2dPcv/T13jpS3CPKTCxHnkfh6t1bfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
	b=fWQCPligIEmce1FSyIkimQXAwsf/8h8x2NVrrBaYnwsAI6cMwNgDRlYImEmmvqQ75T8a
	 c5ZsJtzArD2jWWrWE1Xb7/mrY2BpdZ7jv4yNUA9PgB9NVTZK3EDOD39B43FHXSzpqfKpV
	 bNfCpHwvJizT+IaQlo6HcYT8MmKWykWJTQ5QXUmUC+CUnnaOgGX2sTdxBbEoxpI8oDAcB
	 AzQkwezga6hUA0FwRn7Idh6BpHzpGTywDZewTVlhsq8KZobOvp8EljXHKSxn3hRAmPPwT
	 QiXc0fGbTmO/rRxYs4nExyjLq0TyzMyG90UXeJ1mAANSTEfMeKfrPxndb0ssEgm7yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEJ5T8Vc;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DE560A260D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DE560A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEJ5T8Vc
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8654b652538so992339a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398761; x=1798003561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
        b=hEJ5T8VctyJxB2r2zCqwWyw+FLqkhJxicGtZItprvrY1DS3btNbvPN96E4TsoxVXhy
         T8Fxl5kTeyZIHBPYkA7YlNNwG3bcHXnoH6ebRHPzVOnshnuypw3WrRHDfAq/adH7VTlT
         hzhfx7Aeew4B6kvttzmZ2cyCoudMOFmo8IDa/pdejKbh6sKXMlkbccoBhns5K7QmEHvZ
         TkfTdru/MMvNZTbjgneU4yTlTp+kgoU5eWO7H+acHZhTYDX6mwSY60dVd6XadY2VKaFo
         bv4r16yVVyyO3JfwtQVVuRlSdUGbqF4IcS/uEmo2DSQtp6zWdKINF6VM+BQmPqMvx1uz
         Tb8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398761; x=1798003561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
        b=dEzUsBq2+l7FtZMOBqixNAJLPhTIbyrMCNl8NsUKdhpti2OWIerI0SCCTwv4578iMk
         PKkKs+GqsWlC9s6jn0dTFKr5nJ9agCnS//RHlvae44nd+NDGKElenb2fK99D3t5HAt3u
         mXfrFYAJeSIHqWGzyF7ALAbbyzMV1XgvvRSX1kCtY0cdnbmAo0ee19zH0nkBdrhd4jJ5
         SneGCXx2q8KaETyXeWGtrZSSDU90Mw8XYwm5fbjw7p8n0aXN6f+WqRPnSs3faAuPp30+
         hoPfXHCWtRX/waUR140ggoxEdnxqIP4YwfbsU5MbHQIC3ltsR9RGIMVQi1uKvEv3Hrz4
         kaxQ==
X-Forwarded-Encrypted: i=1; AL+hErGS2B5zNW5kpmgi5UUuvS8/aSj9ZSiprTttl8ITf5OzP4wQwZPw7bpGB9cmoxw7HgDddm1O0hpmxfo5z6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDjK9PBNC9osTU1zOA+CNEsDRQFOYNDX/idW7EM6gKI93Yync5
	ToLR16Eb3W4aylLW5pzIYy0fmckmEr4X1QoPELbsoWkj8rkbQWMNqapR
X-Gm-Gg: AZFdTZeBFEX2zuYOvnDHAu3kOn8oWkRHVmdOGqo3H32cq5Dn1SgCuHZhsc5JzcPxxXw
	g6DnwB39PqrIH2K5LglMmQ45XzUvl7Y6QfqjoFrd1iQhyqfa7luEWomOfqNNhz4U6gVAa20TRDC
	b2Vm7q2MjZpnHPLXmqhCvEcUhlQhF65Z9ZWfFEf2GYwImbC4sfKpAKiIxMMMMKdayDRuLHxw/wy
	TqMh5GB9APRmnslDrklvHISs4DbR5AZ6oXjN+2PBGJcdDbBmtsOzf9it7UqyOUhHSTjvOSqlBWH
	mik6Nd0yBK0XnowVQUvfgq67RvFFCy/S6XO/XTQtVRj+ItLB38WKgBT4E9FMc7OvZQS/zIo/OnS
	dHpuYEtL0WddPM2ESu660GJDM2Fe5u58q+1duciuui1sKRDFfgcDGib0Gh16F4Iw9HwJ/r4ViaO
	0BTQQ2OjWctOotqs37R/6we5jeyZap9pHG2oh1kSPPp501NRaeYkNq5GCviE/e9S7LV/4VCgejP
	iPIjGm9qaIhvGLlcMp+3dphPt9R8ARzwwaU4sONgEBIxNkVzhdCR0wsMLUnFYQAexdOq02K9fBs
	X+dheKqs0UviC8gCBo7S4lzKY/V53riK5lYw/FAUQyyyZU4CBUdbrpF71bJTHWjf6NL2SA3iDPp
	SdlO70Po1dE513lqzrowK2Prt5+xaMWvROM462S5PbTV8gS8ATBzagEhXo/+671YkxMuVhc5swJ
	S73qVVS9k0lsHqiWsj0qrH6WvazxTDenGOY0Hax2aKudwpxrxoyE+bywqKFmgK7Oclhp1QUPlmC
	j+iAAsdcX3eKBNboQxXW3DT4Q==
X-Received: by 2002:a05:6830:3916:b0:864:4c58:7c97 with SMTP id 46e09a7af769-8661c7f34e2mr955947a34.0.1797398761335;
        Tue, 15 Dec 2026 21:26:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:58 -0700
Subject: [PATCH v10 6/9] dmaengine: dw-axi-dmac: retain descriptors until
 callbacks drain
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-6-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 Wang YuWei <1973615295@qq.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Termination frees every descriptor while a pending period callback can
still refer to one through vc->cyclic. An executing callback has already
cleared that pointer, but still receives a pointer to the descriptor's
tx_result and can use it after termination frees the descriptor.

An error interrupt can also move the cyclic descriptor to desc_completed
before termination. Looking only at the head of desc_issued therefore
does not cover every pending cyclic callback.

After stopping the channel, use the virt-dma helper to cancel the
pending cyclic callback and collect all engine-owned descriptors
directly on desc_terminated. No single active descriptor identifies
all possible callback references. The existing synchronize callback
drains the tasklet before reclaiming that list. Descriptors already
detached onto the tasklet's private completed list remain owned by
the tasklet. Repeated termination preserves the retired list, including
when called from a completion callback.

Descriptors that a client has prepared but not submitted remain available
for submission. Channel resource release still reclaims any left unused.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Reported-by: Wang YuWei <1973615295@qq.com>
Link: https://lore.kernel.org/r/tencent_C00D995A9F70206DFD1330DCB1222EEBCB07@qq.com/
Reported-by: Mitch Barnett <mitch@accuratesound.ca>
Link: https://lore.kernel.org/r/YT6PR01MB63707769A78186335441B06879D87F2@YT6PR01MB637077.CANPRD01.PROD.OUTLOOK.COM/
Cc: Wang YuWei <1973615295@qq.com>
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 05db8b191bd7..3ea291e8a553 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1202,7 +1202,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	int ret;
-	LIST_HEAD(head);
 
 	scoped_guard(spinlock_irqsave, &chan->vc.lock) {
 		bool enabled;
@@ -1219,7 +1218,13 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 		if (chan->direction == DMA_MEM_TO_DEV)
 			dw_axi_dma_set_byte_halfword(chan, false);
 
-		vchan_get_all_descriptors(&chan->vc, &head);
+		/*
+		 * A running cyclic callback can still reference a descriptor
+		 * moved to desc_completed on error. Defer freeing the whole
+		 * list until vchan_synchronize() drains callbacks.
+		 */
+		vchan_terminate_engine_owned_descriptors(&chan->vc, NULL,
+							&chan->vc.desc_terminated);
 
 		axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
 		chan->desc = NULL;
@@ -1234,8 +1239,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 		return ret;
 	}
 
-	vchan_dma_desc_free_list(&chan->vc, &head);
-
 	dev_vdbg(dmaengine_chan_dev(dchan), "terminated: %s\n", axi_chan_name(chan));
 
 	return 0;

-- 
2.53.0

