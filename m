Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743344;
	b=PAtnlHsWK/Et26yZb0bHOCuVlL17GJia44XkmIjhwZqennBbgFjJiWF/DZjAwhhUSsr/
	 DjWcOMC43Ye8uKKKoOfG9tb3C8PpSx85l3EpyW3VaEGH5K+uwlIHXaXRfvYRUnuaQbTiw
	 /ZIoqyRguHzm/9d7VcN7v7xnsic6jR1j4OzGy9Y1PhGcNrIWcb+lOgUxD40bdRDgYLcN0
	 naAQ/K24R/mhsj2Sg4dwzswT9dqu8dwSd761go1TuYjo4nSqmdukpgkMdJL84BRk2O7Ms
	 mEgp616Qnuw/BNlvtfQooVDXpsYlh2O9pKH2/OwCQ7hsqO64HkbzUIKCxCVOY1heSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
	b=wVCbKCKvuXdlRhccTGqce5bIasNqScrWihVYmqIiZ8R8uFRmsu1MJiPIbrWhfPxEsX54
	 NvFj6e3uC+dzGixS4RNLKPElwAUDihr/R/PJiooTlAQxkfYSXl9dByhdZ393ahjhNGGo9
	 6KYhgOPlDwPBjc05zZivXr+sdudQbXTU/B4XK69Qa1Kz4Ws4EdtU/5zT/SRnkk7yuYOct
	 rbvHun1NmM3Gep7uq8B9daLOZUBbdeimcfX1srASewVC/GDEqAR88Sk4M1Xxt6b3H15oF
	 2fI67ivqg6CWnxVchVHy5D1wZDBrfv0CxtAnPyVw7l5C5Y0IMGeosJ4jAwrpEID5ebQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkzbIkbX;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2134B606A68F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2134B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkzbIkbX
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so2773261a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743343; x=1797348143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
        b=QkzbIkbXybNhkvqcSLytpJKNc9ijh1cIw7a1fOIFkqIbqMUySA/XuXGxj5WLS4uQkE
         l2whDDTUstN0Wo1jhLuxhmPgIPn6yjCG73wu6zRGfw+jjh4S65u5yYVIO8cDH9HvT1Qi
         ewjiheISs+vbsk6sMiI6KY1xYz8ZQR9PELUqZtmcxLXHPYMPJPkowyTo7cSI10kF8gqP
         NJOAXiHikUTMFbTiFRVusPSeCwkts/EeVj4w+YIcGsFwZRd9enPW6H+4EG2db6fwGopu
         g2qygqheOPoEeqnknQ3dfQ6LE/gvjuC4T/tvdt7tzQrGE97oY6l0I9j2Et/X8tttoZdJ
         swow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743343; x=1797348143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
        b=WjxF3uGKYitHw/aB0Yl/6ljmB7utw1JsneoI6AWC7yCIqXMUAwQob+OaVsADNJVrZz
         ZICXJ2T8JeaUXHdh4dV9aIV8+P07jW1XujkQMxG10Y7SsR2ZZqmtXWMhrSkwaLuvzUYI
         LUZUMUVY9qwMXc/caKqoR1LZvtXvFZIU8E2fmjhDheQv6TRz51fD4C2q4S4i+1OLjv4F
         qFCllymPTIpAFUrUjrgdKy3F1RyRa94J3VEMsHK8KHTOCJ1wINCgccXRpLPaWhmLNFbr
         gyvgqjDgvwrIRoNv9taprngYli6DOzMVwydOJIZDCbJpDV+B9ZHhNlpg6aYiuegOa8mr
         ww1A==
X-Forwarded-Encrypted: i=1; AL+hErGKStKFvVEMVXxaOH1e2bSMNbtu08dZD0XFmsztsWe1AZ6aYeICaZRQyIO53kGMIM+wP9AiorRV/xgVZR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlTGlI+uDN+7ARgst0XvcbPkLmM4jYK1qisIAxBL94lsC8RkT0
	bLM/lm9kfBvUGEmzqc/N7JQIXjQ6G3Kltu0PHDl+sWUDC3qHTNwPms7Z
X-Gm-Gg: AZFdTZe6D88BkuS8EilRazmuEtxvQ/Fa29XC0whfOlfLM0ouXNIWI3H86lz0jugIasF
	RmkSRHTbo4m6BIzfh/xfkgSOz3kkj3Jcc5Ch7MxQMtGoEI9ZUOLVqPPH3W92Dxl2QannIQxN4fL
	P1Y1pDkvT9pj4YCI++R35cXMUaRTTRCCgjFp9GwNqvuYbzl4C3WBpdJJdR2+nq5Mtv8vpoNhuCO
	JnIrycRizQpAhPBbna95ssuRJyHzYaqKsY4BrZ3XVH80iYHrWXdx+lQYLV11u4JqopVccGOw3zt
	Yh6deMvSBeENIwBqwOoAYW/zqXWd6Qcg26E0RIWy58//VpCnYt8VEV4vSY+P7vjSM7m9Ktuu8p4
	pvRfR5wPlOWrjU6PcRlW0CaZhJ2lcEXGDWH5OGxSo9O3RAiDzziFH+m6t3UmHECX1n2r8u6wvMI
	9gXkP2ZUja88oB3vsP0sg9O0u2Xa5X1/RS2h/zi8hHtZGM6V93CF8XVOoKHnzqmgXQM/MIM3hjb
	wnCy9KVvugcqwA/gmWkgltbZy1aEPwdWjYrLaZ44a0i5TzlHc74L6OHiWANAbGogyDqDxKkQ14c
	K3Mt47+WbzRkKpz608bJ8sNKkLoU+bs=
X-Received: by 2002:a17:90b:54c3:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b5e0553c02mr12571194a91.4.1796743343490;
        Tue, 08 Dec 2026 07:22:23 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:23 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 18/30] dmaengine: ste_dma40: convert per-channel tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:35 -0800
Message-ID: <faa72e707ef94830f227b898bcfdce81fe5e391c.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ste_dma40.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 74dd4cbdc3c0e..b246878d1834a 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -461,13 +461,11 @@ struct d40_base;
  * @lock: A spinlock to protect this struct.
  * @log_num: The logical number, if any of this channel.
  * @pending_tx: The number of pending transfers. Used between interrupt handler
- * and tasklet.
+ * and bottom half.
  * @busy: Set to true when transfer is ongoing on this channel.
  * @phy_chan: Pointer to physical channel which this instance runs on. If this
  * point is NULL, then the channel is not allocated.
  * @chan: DMA engine handle.
- * @tasklet: Tasklet that gets scheduled from interrupt context to complete a
- * transfer and call client callback.
  * @client: Cliented owned descriptor list.
  * @pending_queue: Submitted jobs, to be issued by issue_pending()
  * @active: Active descriptor.
@@ -494,7 +492,6 @@ struct d40_chan {
 	bool				 busy;
 	struct d40_phy_res		*phy_chan;
 	struct dma_chan			 chan;
-	struct tasklet_struct		 tasklet;
 	struct list_head		 client;
 	struct list_head		 pending_queue;
 	struct list_head		 active;
@@ -1646,7 +1643,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 					d40c->pending_tx++;
 					d40d = d40_first_queued(d40c);
 				} while (d40d);
-				tasklet_schedule(&d40c->tasklet);
+				dmaengine_schedule_bh(&d40c->chan);
 				return ERR_PTR(err);
 			}
 			d40c->busy = true;
@@ -1670,7 +1667,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 			d40c->pending_tx++;
 			d40c->busy = false;
 			pm_runtime_put_autosuspend(d40c->base->dev);
-			tasklet_schedule(&d40c->tasklet);
+			dmaengine_schedule_bh(&d40c->chan);
 			return ERR_PTR(err);
 		}
 	}
@@ -1730,13 +1727,13 @@ static void dma_tc_handle(struct d40_chan *d40c)
 	}
 
 	d40c->pending_tx += callbacks;
-	tasklet_schedule(&d40c->tasklet);
+	dmaengine_schedule_bh(&d40c->chan);
 
 }
 
-static void dma_tasklet(struct tasklet_struct *t)
+static void dma_tasklet(struct dma_chan *chan)
 {
-	struct d40_chan *d40c = from_tasklet(d40c, t, tasklet);
+	struct d40_chan *d40c = container_of(chan, struct d40_chan, chan);
 	struct d40_desc *d40d;
 	unsigned long flags;
 	bool callback_active;
@@ -1786,7 +1783,7 @@ static void dma_tasklet(struct tasklet_struct *t)
 	d40c->pending_tx--;
 
 	if (d40c->pending_tx)
-		tasklet_schedule(&d40c->tasklet);
+		dmaengine_schedule_bh(&d40c->chan);
 
 	spin_unlock_irqrestore(&d40c->lock, flags);
 
@@ -3076,14 +3073,14 @@ static void __init d40_chan_init(struct d40_base *base, struct dma_device *dma,
 		INIT_LIST_HEAD(&d40c->client);
 		INIT_LIST_HEAD(&d40c->prepare_queue);
 
-		tasklet_setup(&d40c->tasklet, dma_tasklet);
+		dmaengine_init_bh(&d40c->chan, dma_tasklet);
 
 		list_add_tail(&d40c->chan.device_node,
 			      &dma->channels);
 	}
 }
 
-static void d40_kill_tasklets(void *data)
+static void d40_kill_bh(void *data)
 {
 	struct dma_device *dma = data;
 	struct d40_chan *d40c;
@@ -3091,7 +3088,7 @@ static void d40_kill_tasklets(void *data)
 
 	list_for_each_entry(chan, &dma->channels, device_node) {
 		d40c = container_of(chan, struct d40_chan, chan);
-		tasklet_kill(&d40c->tasklet);
+		dmaengine_kill_bh(&d40c->chan);
 	}
 }
 
@@ -3141,7 +3138,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_slave);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_slave);
 	if (err)
 		goto exit;
@@ -3161,7 +3158,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_memcpy);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_memcpy);
 	if (err)
 		goto exit;
@@ -3184,7 +3181,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_both);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_both);
 	if (err)
 		goto exit;
-- 
2.43.0

