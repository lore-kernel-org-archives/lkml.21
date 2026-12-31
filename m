Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733561;
	b=MWrmg0AgQ12bkMZRorbKX2lfqT/sXQCfCpd83egaA/pF9+dyvLG1+ka/A4lTRKea7znC
	 F5OxI17WSahHhRflP5dMEP8r0yShTWuTNZ/rxafFNWdRIHFbrzxRXosM0PLKAzLluggCc
	 LGgwtlzm66WeWou4WT6Rgk5zDkd5+aWS1yTy/r/cslC+3vYfKFZWOuwxItZ5wyojKyWNe
	 cK/RskqA1YVUNl7beFTmBA7M3IpYohj45/M0JIa7ZrLHncCZZ6jzUG+vjzA0SLAP9Shb2
	 kZ2udcrUQXmmoJ1LNLRYfkChPhl6ePmIV/lKLovW/ehN20/yoqcAEniqS1zRN8/0fhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
	b=VAd4grW5Kji4yDs9qudoWXpmkviv2AO+FRrOEl9WAXYqSEKigbhO/QrhGdPf8yUy2NHA
	 jpF31Y49EHw7L5Kp7P0RUWwqRamKd7RCO2Omtgbx7aTFXPJOroof/LAltcnJNuzvhQwgz
	 5rOx6djMXQH3eJhzZa730ZTPGiJh0yaiNMVrZlBt/AERfIrHCRa+yKbRJYQv+X8dxfHBn
	 jC4vDTVQ40q9s2dgcMbAsHXlLsbrgSzaDSXx6EbQgn8iq3zQBCDf/+agnIRI3BieOuq+E
	 SKyWf3c6z2d1icGSW2EuAV+mgNHd6KQXgyyUTnMEvx8proDbvMiWlaSFTAfP1+oJapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuXqm4M1;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640FD606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640FD606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuXqm4M1
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-75badb9eb0fso1147564eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733560; x=1799338360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=QuXqm4M12fAYnsRUXFH/voodfVXTnn7QO3ljGuLorIIsyuSsYNdjuCSWpcHvaNTqZv
         +Mi7BW0oQ36U7Gq0m9oCbEVJLUobwfNhsKNQKo3h4PoJiu/ycaDcadTnihpzEFhbE5m2
         g7DWuIJtLYsTgD1Ym9srcxEh0+GCi0Pkj0eUyFdu6ZcUAbTAz/K0/y2fF53jY4iK3o91
         K+LQN/2YVtjGKK3qK6227FNX6tfUkPgZPO13I0gVZeWmMjrlxGoFjD3KWlNN0c9Vxe9r
         Mh/ATNFSmaIQqoVJlXtJ6IJbSc5E7BFXSiVjDVxZGvVa8ypKk7UwwhT89jIsgWCoarRT
         cWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733560; x=1799338360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=SBUt+Wx8n0t9aN2VVBM6HQDBfb+7v1IU3GwAMa0hhq2Af16qvkgoNVsSsaLxCPIh5z
         8nB170EU+SX+AsF3cPtuS/77RUvd3GW79LihECC/XFaqjGnuWjAps78k1F7Akst2/82e
         snk2n5FeEhcT4uMFYtdsDf4xHa4CkPyYTWX8L04qiu89ePdbbkRANThw4SauDW2+kvAC
         xID3WBF50DMhxg+JkR8AiC4IAp2z8zC6oZ8JpUybgIkeqqHUAfaJvm2+7+uMYV3kuZX8
         dZXV1Squf/4st3SigodbkyQj5Pk4rDUhdDZbXhcW84kFYJw3ewfEOIT3UarfWumverNr
         BtNw==
X-Forwarded-Encrypted: i=1; AL+hErFKkmVP6wEhmK/o8fqqxApygbivzENg7xm12u29zS93okqie8txT22JWFO2t5ONosUVCHX1rVMIREiNB80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBmP4UiayvlOpctD4hMnyLU1bWY9UjiI/4s2TVQTu66/2nF/0G
	PFVHipi9PzYsFOOB1WbFvshd/cSer+GyqbbD4HXPfReMrV7t2+Rl66u2
X-Gm-Gg: AZFdTZdESDWM8gzbA0h+krRYDNKQz7K/FGdTYhsfsijTaVthXyh9PP8p1u99PKcifsv
	mTaTOUVLUijthra0d+zBorv6I/jFlea9EP1rUT7e81j5g97nd24wmUGCtdAv/Ti3hMsHAR1lvup
	MywDm/PymcMUcxHI3LIS0oDveC6Ij1DsIOXeaOAU4/Dh5yTadHQCVGpQlxBaMXNfMi4ijDWk/0x
	LtuG5HhEs87DbI0wSCN8cND15xsYe4MY4RqdQf1BJV5t2S0I+YniBk4tXRt61ZikWCGfrO1jLBo
	qv+Kat35y7KH456/2Gwjbz7HIXKXmIM0VxG0lJsd2lLEZHvDAm5V1hJZiutBaTLmVm9ueklPVnM
	157cC3OsCfo9lVrUKrtkugWUNQKXYTJ3tqy4IEEdUrfccZlxTe5eFcQjE5HgoZoXDC0ivCzV+kS
	Fu5tUqTc8eg0q5LBP3MTlDab+1n5hhto6yEF8F2ua5Hk0je76bc/0gOTZSpQGEemsAv4jrsWY7c
	wV3L5/xMhHpz8DyxZCvaKsYaMflj/L+8nEd03NIrGh0vZlhnolh7yPn2D4v5L3UgegHprFiq38c
	M1C1Raw7zJnf5QFUEIPLpePykojgn639hW/XUs7YSFJKc188Z5QGGT1cCrej2zq2NlxZ+94GMrt
	aPFgG9T9UiSwCmkTHrGMcIY3qEvOZgcRq5xRimhcr6LXlHhriaL/6YB8axTdQ91sHuzZboks6fA
	Xfy4wZBuzbQcTDEqBNiyyOSYnb3nHWLoDGJYeJSf7kO8xSXyCk+Sfl7TAFs85h6A8k+/FYZobdg
	pls
X-Received: by 2002:a05:6820:c0d1:20b0:71d:fe7a:6240 with SMTP id 006d021491bc7-73ac78c409emr17121026eaf.65.1798733560347;
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:30 -0700
Subject: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed descriptors
for immediate reclamation. Drivers first put descriptors still needed
by callbacks on desc_terminated with vchan_terminate_vdesc(). Leave that
list for vchan_synchronize() to reclaim after callbacks drain. The tasklet
remains responsible for descriptors it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..41d7ab557f5c 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Before calling, detach any descriptors still needed by callbacks and retain
+ * them with vchan_terminate_vdesc(). They stay on desc_terminated until
+ * vchan_synchronize() drains callbacks.
+ *
+ * Clear any pending cyclic callback and move submitted, issued and completed
+ * descriptors to @head. The caller may free @head after dropping vc.lock.
+ * Prepared descriptors remain available for submission. The completion tasklet
+ * owns descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +258,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
  * Makes sure that all scheduled or active callbacks have finished running. For
  * proper operation the caller has to ensure that no new callbacks are scheduled
  * after the invocation of this function started.
- * Free up the terminated cyclic descriptor to prevent memory leakage.
+ * Free or recycle terminated descriptors after their callbacks have drained.
  */
 static inline void vchan_synchronize(struct virt_dma_chan *vc)
 {

-- 
2.53.0

