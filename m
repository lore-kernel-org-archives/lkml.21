Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908260;
	b=IOeXsq7bqnKrX2Cv0MmN/+KtYQwEoLE4c9Iup1Z2AeiycNu2svQD24eQxJufi2ArudYy
	 sLluDDieN+PnCDBC7MSEJhK+wT01+K9636ta+zfALCduZr/O7i7AE5Zwjk9c5TF9RIHK6
	 ESscldlpQwasips62LphSAjn55C7p8Bwf67VHt5PTc00RxmLup0M6enQ6WfZJ2YyHC6JW
	 HkafP0C5ZG6vZkRphYJ/89vuVOCR9I7F1eb0R3OQNdN97Lz8ytEyv1js9EjmBosYbRT9H
	 haUfTZ6OlpQLQ3CrH6DkGs8pDY7BKO6F3XGZr+EjTlF4a8q4BNZw1mzkOZ8TAzfvEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908260;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ACtXLCaok8R2GDnnP4SAWkhCcgnOwACwjttCzADVcQw=;
	b=o+SuOieO/FT7mZ9DXzjoqhCBEz4UirOQSX9m7s2mTDx6r/GYoK2/jDupz6XZOCaviVTr
	 uBA5gqZL/HsLpyJaF0YwGpp+RRlV/J4vOQDUCeFKLlXnJjM2mve5Qg4CeTurTEgceCT+e
	 CXQQ0IrZZR65+f3pFxYnS5g71HFV7q4uEAuCoVccSWnceVG81LR6fsnchDxndya6m6Qf1
	 LSa2Cd9LdfxW14TOI6REYvK6BgbpIBGtiUfaP71DsO+scTPtL+TAuL0kVbusfKHJaGuD/
	 h+sQGg4KY0VLrpCvarN1BUmghendPQqQYjVZ+EYE6P5guIQm0fvkgtJQCMMCJyeTG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4E4606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4E4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S7;
	Tue, 22 Dec 2026 10:57:34 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v2] gfs2: add smp_mb__after_atomic() in gfs2_log_release()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806012.1290947.7595839390089923469@otcaix.iscas.ac.cn>
In-Reply-To: <179782946959.3834726.9439892894269840582@otcaix.iscas.ac.cn>
References: <179782946959.3834726.9439892894269840582@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S7
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWrAr48GFy5GryDGFy3Arb_yoW8Jw15pr
	s7Kr4UGrWqkw48Xanrtr4rX3s5Ka9a9ay3Xr4FgasxXw43K34xZ3W7Zwsrta43JanrWFWU
	ZasrKr17GFyDJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPFb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
	vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2_Oz
	UUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

gfs2_log_release() increments sdp->sd_log_blks_free via atomic_add() and
then inspects sd_log_blks_needed. Because atomic_add() does not return a
value, it carries no full memory barrier on weakly ordered
architectures, allowing the subsequent check to reorder before the
increment.

Add smp_mb__after_atomic() immediately after atomic_add() in
gfs2_log_release().

Found by static analysis and manual code review. Not triggered at
runtime and not tested on a GFS2 cluster.

Fixes: 5ae8fff8d031 ("gfs2: Clean up gfs2_log_reserve")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Add Fixes tag and rewrite changelog in 72-column plain text.
- Use full author name Yang Wang.

diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
index b55daf1e6..25f033498 100644
--- a/fs/gfs2/log.c
+++ b/fs/gfs2/log.c
@@ -466,6 +466,8 @@ void gfs2_log_release_revokes(struct gfs2_sbd *sdp, unsigned int revokes)
 void gfs2_log_release(struct gfs2_sbd *sdp, unsigned int blks)
 {
 	atomic_add(blks, &sdp->sd_log_blks_free);
+	/* Publish free space before checking sd_log_blks_needed. */
+	smp_mb__after_atomic();
 	trace_gfs2_log_blocks(sdp, blks);
 	gfs2_assert_withdraw(sdp, !sdp->sd_jdesc ||
 			atomic_read(&sdp->sd_log_blks_free) <=

