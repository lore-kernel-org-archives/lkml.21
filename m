Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398756;
	b=L7+iMlcOhgIaAGsF3tIs3+HljPmrkHMJmQXFrbKuW3ml3GheeVg1CuM6fomGr8lnomyP
	 p2wmdLXD42aWMHXrzVy65fK58Gn9a7bvF1VzjBChAIQ4cIWgxWCO94D9BDAe5Auwlty6H
	 SdsrE3DnHeAmbMf2krFJH6CblKO1WkCRzwW/T7mV2zXbNDk3BpvGFOldb3A+kC5zEB3Rh
	 WXJK0yr8VMHTToYhqzPT8mrEAAiXbhWla/VCMfKKw8M7TWJU6FmdsWfsHGXBuXLCKc1Bw
	 TA1JU5zGJGCC1iXrnxeW+rRG1QUE0jOOvCAkQWtziW8l23SLYZzgmhXJ0x1zevLgcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5wwQgPh9TLnR6bCcvOdIBLWok5o/mYl8UkAtXAyZJck=;
	b=cezn3A1eNbBI++2RRv0BvmKf5WiLfoUpY7f4sCoY0PEVikSpxUtyF8UBaYVPlyPHwTsO
	 f5qdEuN/Kmh6FO1GyfKthRpX0l0239/lo4PPapsCCfG9YIlhQPCG/+Hv96A/dkiyw8GXG
	 orY3sTXFjKhmAvjqrLpdwOtKwj4AjMTodSlwWOjNgMU8IE6OEhLJSA9GN/zKWao5znrIE
	 lOvZUS2gaPaZJznYAhUcoXQ5+iQ+2j8uZRSAnpuZt053CGGFpcANza+0f4hYb50GtfWf6
	 oCIvEi8dawhAUKuP4YrUHs7Q+Rxev8R+ZAk1wQPObRLMPiog8bboZv2rB7w7/UPKthw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahtkGPwh;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7EF606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahtkGPwh
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-864b9327831so873342a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398755; x=1798003555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5wwQgPh9TLnR6bCcvOdIBLWok5o/mYl8UkAtXAyZJck=;
        b=ahtkGPwhk8wUao3c+SdF7bk1305dt2jlllrCUdFyNUTYiWO5Es8Sq7/WYja054fUTX
         R9foxntByTpHp54kqKcHDuKIkGz10UWAVZS2AwYzjPBpb3kjJZCzDE8ZQ5CIyeBQlgyQ
         0LStGj4LRTHMs2AdVOgQ451AQO+P6FVDOUjHhHZWjAqmhfhqwdPIC74Fph37m1/6ilT4
         zlxvuYSO1pyo7DDVrjWAjp+hHOanLnobCdgG/p3tgJwGw9G6teB9xyiKTpUhBTRjLsSL
         kyAuB2J1trRhlqQ/ILkcvGr3NNN/YZvsJn2mlGcyYE7zrOrPCeQpLGgC3Lt5Q5n9C6ZY
         n/KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398755; x=1798003555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wwQgPh9TLnR6bCcvOdIBLWok5o/mYl8UkAtXAyZJck=;
        b=ZNZVcfqysInK37sUReHW7ZAQHeL+crIfZ10zMzh0D6HMwlT0HGYVdRkJmoKchGi90a
         WTKKEVMpWqHwsyY6uq5tcWn/T2r7bPBnlmL0YwRHzbE+dy7ITwO16uEBBtPvxA6dR26D
         F7f1Cl1FX+xaxtXJMRE9+guGhm/Dquvnc/l6gjHjinR70WiE1RB28bzPgpf1XkmfBl68
         RXeBlWu73wGGeUlKQgl9h2n8ebCvaCDybfG3pUTZClpI3giO4reNSzHJaFVTNYAxJi9K
         sn1VoRMnGdarmYeMbkroVNvDdiTffrLTF8EFinR6hBy5Qp/zcp8jKr/LWgKpp5uTeyN/
         FEcg==
X-Forwarded-Encrypted: i=1; AL+hErFQEqNJBKPGboazhQAgs7BqBN9cv0triEHUSW7MnUJ7m6L1MUNmFrpGgetotlqcyLordslGfqVfnXTozHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH02D1233idpa6lUUM1HSrrluON0ha5Uf3Gzs0idN3oW0Q0q36+
	jh7BuBtmtuAXqZ2xk2unfpEvozZcT4apVMk1xm30ycBtqy6awyk9MKul
X-Gm-Gg: AZFdTZe/9K+D1jq8M15mb7DItvOqSfJ3c9ios3Q1wEr1XocWhBP1uNZcTCmyKr16C0W
	6jUPZXIwAfIjRaB06EftYfnRnIsWol6cgMQ0vRJyLX6wM+I0nQ9YwqkmbSJlnXI17/Trr7ihgUF
	2Mc94XJdOBpSeU41+gZetVFe4GP63+f7QFqJ/qWh0diDrUVr96zWwibHZ3CWmX2UDGdwP4rKWkH
	lWG7EJI/67BzDKhha4QWg5Sr1I9XgDCy2etP0BnayUKvPhzGPivkMHZ0+bCaSvC0YN6qDoXDhDN
	WUzymj5AyV9DDaOgrRUAw+7snm60OUzJ74rETTVgTIOhKC8bPMP+if6Rl7ASHbQOWNQ36ntfvog
	1PqSpKIc5o9Fbs6s6igIG3bDz6I/DGZKiSn6lhBxDJwIeawngPfQU/+orClC6JdY3iVa+yejoCV
	wDLP7oz+p0q67TJg+pXfCGYdtBAmErjGxxa+EWReYKrwhro3sfEJMbwB3cTbP3OuKSlmpBYREdH
	1uU0/SueqnfSbpVb6ZgBTBocxmVaG8BnfFiVMU2FjMYzbzje6NFwAdwmyQN+NSKVto1g9wG62ka
	Du/rhIBso1VgtQrUVt7Zq4Pzc5oejayAJLat5F+qC2CBlopGjlrQXaTrYlwD/6tMabSo3LfWmKV
	ZIh+XgBWEFrf4b+YXHe+yg4oh5r2tEwy20TdgZekxDQgyrbqCLTnY60/f0UAGtfMl12kHbwK1gZ
	Gh0Jor7kCMrrfDamZUEwNlmZZ88hhfPCHhVnmxQfQpsG9BDaxptsTl6jvs+FhsmhvDfyYlgfHdJ
	Kxa
X-Received: by 2002:a05:6830:44a2:b0:865:b0ad:48e2 with SMTP id 46e09a7af769-8661cc1bda9mr1026764a34.8.1797398755340;
        Tue, 15 Dec 2026 21:25:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:53 -0700
Subject: [PATCH v10 1/9] dmaengine: dw-axi-dmac: keep cyclic mode in the
 descriptor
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-1-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

dw_axi_dma_chan_prep_cyclic() sets chan->cyclic before allocating all the
hardware descriptors and leaves it set when preparation fails. The flag
also survives cyclic transfer errors and channel resource release. A
subsequent noncyclic transfer then takes the cyclic completion path,
leaving its cookie incomplete and its descriptor on the issued list.
Its zero period_len can also cause a division by zero.

Resetting the flag on failure or channel allocation is not sufficient:
preparing cyclic work while an ordinary transfer is active changes how
that transfer's completion interrupt is handled.

Store the mode in each descriptor and use the completed descriptor's
mode in the interrupt handler. Cyclic preparation sets only its own
descriptor's flag, while the zero-initialized noncyclic descriptors keep
it clear. Error recovery and channel reuse then use the next descriptor's
mode without relying on channel-wide cleanup.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Closes: https://lore.kernel.org/r/sashiko-outbox-208213@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 35 ++++++++++++--------------
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  2 +-
 2 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..ccb3c96c935d 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -801,7 +801,7 @@ dw_axi_dma_chan_prep_cyclic(struct dma_chan *dchan, dma_addr_t dma_addr,
 
 	chan->direction = direction;
 	desc->chan = chan;
-	chan->cyclic = true;
+	desc->cyclic = true;
 	desc->length = 0;
 	desc->period_len = period_len;
 
@@ -1117,25 +1117,23 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 		goto out;
 	}
 
-	if (chan->cyclic) {
-		desc = vd_to_axi_desc(vd);
-		if (desc) {
-			llp = lo_hi_readq(chan->chan_regs + CH_LLP);
-			for (i = 0; i < count; i++) {
-				hw_desc = &desc->hw_desc[i];
-				if (hw_desc->llp == llp) {
-					axi_chan_irq_clear(chan, hw_desc->lli->status_lo);
-					hw_desc->lli->ctl_hi |= cpu_to_le32(CH_CTL_H_LLI_VALID);
-					desc->completed_blocks = i;
-
-					if (((hw_desc->len * (i + 1)) % desc->period_len) == 0)
-						vchan_cyclic_callback(vd);
-					break;
-				}
+	desc = vd_to_axi_desc(vd);
+	if (desc->cyclic) {
+		llp = lo_hi_readq(chan->chan_regs + CH_LLP);
+		for (i = 0; i < count; i++) {
+			hw_desc = &desc->hw_desc[i];
+			if (hw_desc->llp == llp) {
+				axi_chan_irq_clear(chan, hw_desc->lli->status_lo);
+				hw_desc->lli->ctl_hi |= cpu_to_le32(CH_CTL_H_LLI_VALID);
+				desc->completed_blocks = i;
+
+				if (((hw_desc->len * (i + 1)) % desc->period_len) == 0)
+					vchan_cyclic_callback(vd);
+				break;
 			}
-
-			axi_chan_enable(chan);
 		}
+
+		axi_chan_enable(chan);
 	} else {
 		/* Remove the completed descriptor from issued list before completing */
 		list_del(&vd->node);
@@ -1204,7 +1202,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 
 	vchan_get_all_descriptors(&chan->vc, &head);
 
-	chan->cyclic = false;
 	spin_unlock_irqrestore(&chan->vc.lock, flags);
 
 	vchan_dma_desc_free_list(&chan->vc, &head);
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..3c86e5d468ea 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -50,7 +50,6 @@ struct axi_dma_chan {
 	struct axi_dma_desc		*desc;
 	struct dma_slave_config		config;
 	enum dma_transfer_direction	direction;
-	bool				cyclic;
 	/* these other elements are all protected by vc.lock */
 	bool				is_paused;
 };
@@ -105,6 +104,7 @@ struct axi_dma_desc {
 	u32				length;
 	u32				period_len;
 	u32				nr_hw_descs;
+	bool				cyclic;
 };
 
 struct axi_dma_chan_config {

-- 
2.53.0

