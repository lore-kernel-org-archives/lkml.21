Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556759;
	b=RLLNol/MTp9FIIXYMz/jKQDLcMvSxzDlbF9sDTRjrbdFjquzDCmtYbk4/hVP1o0lPIHS
	 kWpmJjpAttoL5HW3TCIIr8J+HNvSgmOeidBkbBnpUk2JQEFLYaTqI74fYO2gNzOg2iya0
	 223MHW2FYAe0P0wc7/I33aWtJfQMvt/zpQRgtODNH7g1D7GlolFRbvifasgQ7tIziI06d
	 FZwZicK6f/QayuVSjd4NduRF4fsIncWLVbnJR/tJiehudlldhS0KTgeOeCvUbYc9SCUEq
	 W5OgzAPSt/MGiGLUlFeZlpalI8aG3/AoqzY5/ihLleLAymX/YExT4BISyzWO0suZM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qBjFtoFvo7NMnmXMjCdK8j0Bn1EMfoqIj9CDMz7q5l8=;
	b=Gcusm3DiacHcDoUj5orWe2AYIXhLo8GEapPM42YZgpsnZHbXNfwriWPgA165oYmj82+y
	 tY5Xrf2K1CIthHk+UwEXls2gDzvkT487w651sI84aFBwM7ccP1JQ+BObbD0SbQzA/WDrg
	 EmomzW7S3RAvpJ2rTIOFo5ulGxCakBssfYldNytt2DJXq7+DvgTjf/kS4bhMlwoEckhhR
	 wusDn7f/+J/9XxwQHOe1xc22ac03GcR2e4hYy+gJULC9EPkRqRcK7QKrOzSSd798hS/1O
	 2p2h2bq8frJuCwGVJxMJX4oYXbiT2HAeykgAgPLB+J0T1sGafD8prQ1S+cmMsExRnzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPV3e80C;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B7A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPV3e80C
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3502896a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556758; x=1799161558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBjFtoFvo7NMnmXMjCdK8j0Bn1EMfoqIj9CDMz7q5l8=;
        b=GPV3e80CyCqjzKRTe0y6VP0yWLi4bXy4SM7XpLWyY11mJog76oVcGZG0is/EXEdyTz
         XnqZkZqtNcSPEX5e30rkQkfK5IG8wCMiKhfLJTfNA6pqdhIRDagxhFo9KKPkv6S/mBL7
         OmODmt9FjxR3ax8sczZ+m4yx9cN8w6YRJpZxtyKlXdZWbBT+wHGIipFT37/n5+vNdVLZ
         5I1EToNu357+fZqR2wM+yYtnTACNXUi2IwCGuTdPiToF8Bph6fxKVQzZhT/wYsaEBxmx
         vY8sPCLL0n3RWhN7bX1AKnYDs+IHWLOQ2n+JV1hr00WJfQr2d1fKVwMaP83Z5Ct2M5F2
         Vgxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556758; x=1799161558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qBjFtoFvo7NMnmXMjCdK8j0Bn1EMfoqIj9CDMz7q5l8=;
        b=kvgmaAhF+MPKhjHQ9j0fP9OGmgjKeqcrLHVtfD1M8zrB09jiudtl0QCoGdRowuunD0
         HADXygDqi/Hf5oyUXD3YTIxlmxGHm2g7tfxBp9S3eI0r9u+dYFwu2s6jtjGFv8slau0j
         GfqDrFeuGvaPy0mMGUV+TaCPbWQ5lpjZREkUnu9RvGyNL7prQ0yvmHgyBZz+IIhV4+Hy
         pDa8qoDdrYa5F0Gaa2khYjCm6Q7rq/lizde8owjD4w5X1+b0yvV0XgjekiLXjL7jnB4W
         aOJ7+B68GUorzGgfEyWVP06bwcBSqL86wU7Q4eXlvk777DJN8NJnyPwE8Up7V4U+iw9K
         73Ig==
X-Forwarded-Encrypted: i=1; AL+hErEapHIyMEbPgqzNis2irUQM3le12402Nhbg7wsBFd0NgDNL2S5mUmhl4YJB7pcMtdYNBMM3dAb0A7NwEaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk3vkwRRkA4cPM+1s5lGZCIdTXGvz/GGMIxzkbVSyiG8LemouF
	560E1ZIrGfoi9m1rchpT0eC5Pum/j1JgG/Z1RNIK7Gth13f/RyJIk9gA
X-Gm-Gg: AZFdTZeZM2cIjhEd0RY15+HG6h2KcUuA/q2c5XmApt8Qy0Eua/S51VfPas7nGX+C11e
	R9REJ8A0vdUymT/6XFmagHqXTsHCuUUbMjyOEUeeaXGhgILioFl9SsPsQ3Jl6URu3nm6Y+71DpS
	w4N4E9wahehp6OqPaMmbvdDkDgKtaIU3KaCb1p9n3dD+xSEhLv7MZWVIUTECiqSbHuLsjP1Jp19
	+Pmp67VyDneIAgdy4646dIlEGt3aU43tenQPT8loWjfOAbehcpphbinB6khWlDXM0XeLY2GSVJ1
	E/1uTkMsPyoVYbP8SeM0fbRDnGTA0tI1srv5xTUM659MV2adBcx9RDv4JGI1PstwDuiv4ka2IVA
	fI8UYOers0VJ2CB7XG+Yr+RxNE1ZwYvMVkp2bzvh8xAkFZgovRmg4xqfurtwBTDHVklJ3A56VQl
	wlw6Qs843LIfUt9wdd9kOgfxqA6At1fB8dZaA4/3nuth+54vIYHfrZSEzpokKSvfzyG2c1KTDkR
	DKHztayJg3mV0ziUQqAq5U9op5ugrn70vMDj/vGSUh5SrIRaThWYbRV0VmcehdMNm78SlExo/wR
	96IatcrGOTfj2q9znQl1oPTxxyoD90GO/vcLAjeinEU+cTXC0pePagv6Uu/0QINzZaTrls9Ysw=
	=
X-Received: by 2002:a17:90b:3d8f:b0:3bb:8f26:8890 with SMTP id 98e67ed59e1d1-3bbbaeb488dmr14976214a91.4.1798556757934;
        Tue, 29 Dec 2026 07:05:57 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:57 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 13/29] dmaengine: mv_xor: convert irq tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:45 -0800
Message-ID: <5416a996286fe56b2237c2edea9143b604f1c946.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/mv_xor.c | 14 +++++++-------
 drivers/dma/mv_xor.h |  2 --
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/mv_xor.c b/drivers/dma/mv_xor.c
index dec01b6264d7a..d50dc65248aba 100644
--- a/drivers/dma/mv_xor.c
+++ b/drivers/dma/mv_xor.c
@@ -327,7 +327,7 @@ static void mv_chan_slot_cleanup(struct mv_xor_chan *mv_chan)
 				 * some descriptors are still waiting
 				 * to be cleaned
 				 */
-				tasklet_schedule(&mv_chan->irq_tasklet);
+				dmaengine_schedule_bh(&mv_chan->dmachan);
 			}
 		}
 	}
@@ -336,9 +336,9 @@ static void mv_chan_slot_cleanup(struct mv_xor_chan *mv_chan)
 		mv_chan->dmachan.completed_cookie = cookie;
 }
 
-static void mv_xor_tasklet(struct tasklet_struct *t)
+static void mv_xor_tasklet(struct dma_chan *c)
 {
-	struct mv_xor_chan *chan = from_tasklet(chan, t, irq_tasklet);
+	struct mv_xor_chan *chan = to_mv_xor_chan(c);
 
 	spin_lock(&chan->lock);
 	mv_chan_slot_cleanup(chan);
@@ -372,7 +372,7 @@ mv_chan_alloc_slot(struct mv_xor_chan *mv_chan)
 	spin_unlock_bh(&mv_chan->lock);
 
 	/* try to free some slots if the allocation fails */
-	tasklet_schedule(&mv_chan->irq_tasklet);
+	dmaengine_schedule_bh(&mv_chan->dmachan);
 
 	return NULL;
 }
@@ -742,7 +742,7 @@ static irqreturn_t mv_xor_interrupt_handler(int irq, void *data)
 	if (intr_cause & XOR_INTR_ERRORS)
 		mv_chan_err_interrupt_handler(chan, intr_cause);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->dmachan);
 
 	mv_chan_clear_eoc_cause(chan);
 
@@ -1112,7 +1112,7 @@ mv_xor_channel_add(struct mv_xor_device *xordev,
 
 	mv_chan->mmr_base = xordev->xor_base;
 	mv_chan->mmr_high_base = xordev->xor_high_base;
-	tasklet_setup(&mv_chan->irq_tasklet, mv_xor_tasklet);
+	dmaengine_init_bh(&mv_chan->dmachan, mv_xor_tasklet);
 
 	/* clear errors before enabling interrupts */
 	mv_chan_clear_err_status(mv_chan);
@@ -1167,7 +1167,7 @@ mv_xor_channel_add(struct mv_xor_device *xordev,
 
 err_free_irq:
 	free_irq(mv_chan->irq, mv_chan);
-	tasklet_kill(&mv_chan->irq_tasklet);
+	dmaengine_kill_bh(&mv_chan->dmachan);
 err_free_dma:
 	dma_free_wc(&pdev->dev, MV_XOR_POOL_SIZE,
 			  mv_chan->dma_desc_pool_virt, mv_chan->dma_desc_pool);
diff --git a/drivers/dma/mv_xor.h b/drivers/dma/mv_xor.h
index c87cefd38a07a..27774abe34a67 100644
--- a/drivers/dma/mv_xor.h
+++ b/drivers/dma/mv_xor.h
@@ -98,7 +98,6 @@ struct mv_xor_device {
  * @device: parent device
  * @common: common dmaengine channel object members
  * @slots_allocated: records the actual size of the descriptor slot pool
- * @irq_tasklet: bottom half where mv_xor_slot_cleanup runs
  * @op_in_desc: new mode of driver, each op is written to descriptor.
  */
 struct mv_xor_chan {
@@ -118,7 +117,6 @@ struct mv_xor_chan {
 	struct dma_device	dmadev;
 	struct dma_chan		dmachan;
 	int			slots_allocated;
-	struct tasklet_struct	irq_tasklet;
 	int                     op_in_desc;
 	char			dummy_src[MV_XOR_MIN_BYTE_COUNT];
 	char			dummy_dst[MV_XOR_MIN_BYTE_COUNT];
-- 
2.43.0

