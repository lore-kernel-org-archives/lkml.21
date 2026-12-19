Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664999;
	b=UTAi2q1FXlkhQNZhjb3/GvNVkeOaCVNffUFL6oxnwsFy/iH6bTuXjU41Psf5YGbExgqd
	 bWNT1IgzkZmREGYC67h7qXIvbaY3hPPKAtLKx7cMWlbH/wRaP71eF//Gtd+VlyZcHP32X
	 Qz6FKBPOQ4UtMBiQ3C4hODRe4IIN934laRhfWVg70IBkhbdtGGHNnS2lGvDK8n5+txvRO
	 8koLPdd5i81jOB2IKt/C1RP8gUsYq6U87LykIykhf913sDEY4CemAxsl93hspUtWdeQVO
	 TiU57uHIMQ5dMlS4J87rvkwdW/VaVuO77quFWhKn2b9hr8/bqpAYvGTMtVkHKnS3yng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
	b=P+qn24ZbrV4/Y3tTUGX46//usNFw2PEG1tMxyo8m6PAg0xNVCyty0/r+zPPeREo5s7ik
	 EjmawOKIYovkSCqN4/VEPl6LgVh0kDZm63+oINwju8dGRJky4VWUm58h3KJmpfbUBOll2
	 GOlT34gKh1A7X2ABh/W1dSP8sJPXI+gYiAm4UDoNZXL94pyRmZQ4MfrxxNCnHTr9ruZ5u
	 enwoWmE+YZncvv6530BpPKo+PYsJBwtFCngCjvOuP8Ln2HpxcXPEP9f7LnIrJ1yJNJiU2
	 TdQf5X4GpqBgruj0VMZRL8zUBJ5a9Kejk+y3g14K7sz42gc1yRBi4tyRyx/fXskCnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVBKxBfY;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E078606A33A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E078606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVBKxBfY
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8664d69383eso132324a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664998; x=1798269798; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=TVBKxBfYbKYUbABY7LH9wgwdN30Kv5YRmAYdLj8XGJL/3UzVyWgMxMkO26yzJ8L8qM
         2uT027jXSeEr7+Eq46IQK24ypeNUhmepeSFgu9KTzFtt5ArUelFA9tlwCUgisAeQUveE
         LK9O7L2H/Tm6f+d7J59MnrgeJX1C16GGYDoq4lxAZEkrAKrfxqGi+dAZs8AhNm3iWeNy
         HyjvxpkO2B3vxNUsovLYfSXOryviPIJmdSDJK2T8rfWhEjQRPJbGrhp2bGoZOW+zJ0kv
         Ekpr8U2JjvUUzXxpY/dyHJg4tRoUFqNt+YqT4OD3jfxn77L+u6Y8yrGkvCEnPTGs79jw
         5Zvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664998; x=1798269798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=2QjIAOJSz9v5hFDTMd92bsiyAczS2lTcGyPrZb7OdfPGE2zpgYa3dRshcNTN7tV6Us
         NiKnc0y/83QcaP9rIKBNQqQ9RuDLSqv4+1ispeLy5Tcw+9JozDzTHZ+PSErqyKqu7cVF
         z9mfq9vdg2hQmvPBzhnsl60jYKPAtjL8UGw5S9wwSvKq5HK3i/AG3lAw1LBWB7gAK27v
         F6PXQgVl73WERmtvbf7NTPDYcDP6Yu9lrLvbFR5k5J57Uo+M1Jso4TNceNv8DYjEv2SC
         31e5y5RHZOV09IDebSTYXNGEag+G/JXLpOi15rA19NP5BZ0ISeqKSnkD854W2pky9/Ev
         iCOQ==
X-Forwarded-Encrypted: i=1; AL+hErEiPfxY72gzDGhTKfkZPr/0SJZo9MQkyLxVpUAuYCXQ1rrP0vte+ygxAVcdkL0S/9ttKcMOI0SnQmyck7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1u2NS+wdZVOyKYkTMfr7xtCjRO2tbmWQ3JLGXr//zVywrrfr6
	xPo40F7179dKnt3gI832gzm5pRNX2z8XDeVxNSeWOXpVZFuMeY4/Dfri
X-Gm-Gg: AZFdTZdniS13QCvZIThcRfu6gbvHx/TsmKKUJVZqIqDHGa06GNT0dpe04UI/gkpZx0m
	hLkjXCVSIzYYUl8se7bbW96j8RmSfTvCwjajDsTPUSY78yHPnsHq1s+cYM/ADvQ0lr2wfxaJXuD
	LgQRV1rPM1abcRRlru3r48U9HbRFpOAfqt/tokZH7h6Cm2t6ZdOSLZUc0AHfZWvl8Qjs55SEpk6
	yjsWyv0PrnaNXlSHx4tlFcHjKM8Pk14o29KDzGBSXGSTKiwquWUpkMvC6Ji4mLSATJ5H5DseN1L
	GiMa7x+x17pPTeD0Ml47rTab/Sq3oDxG81xLrXo+bmXa9imwlMW/7S681bno9rFu2aSRqCNVL4V
	n3mTasEsBmBQcWmE1bpdSjDieCY6CZ2JiU8mwwfpe5Y9NNebbiEDW5xyb8B882gMVQEUo8N+5xG
	qJ2bcSkBxyPGqOKKiRdrc5zJG4/dp4MKd5kZNpaqM1juE0+W2tvvmJY2bnzxnwnB6cgV2fDyfrS
	v96l5grmGS1Bygt6Ic613xDUz0d3Fwez9l2qZ0T8vpuq4SmN+U3k/O7eWn2I7KN7sPG1TCM1BZz
	hcfr6vBa9SCm/9DG/oX1wzbfCY3G+9WipFSJHewK16A4nnCKCgvPBd9EIk9dgUiD5cG7ygThSMN
	1Waw1GVW9eutmFxE2FKGNdIu3OE6i7aF2Js94wEP2EkLrtUed5+JUBLQ0k6kbgEiWibCoGzkUFt
	gLjk0mG7jQZxprP5ntile/fqFNfWoyEl7Eo6+iQFnWOHSORljFi2BwwUQwCyeVtUScBsQfM3xxZ
	Nw=
X-Received: by 2002:a05:6830:4492:b0:862:bda5:b876 with SMTP id 46e09a7af769-8664ba7cce2mr822314a34.12.1797664997961;
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:06 -0700
Subject: [PATCH v5 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-1-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
cyclic callback and collect submitted, issued and completed
descriptors. Retain the active cyclic descriptor until synchronization
drains callbacks, while returning the other collected descriptors for
immediate reclamation. The tasklet remains responsible for descriptors
it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..5d47c330633b 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,34 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @retained: active descriptor which may still be used by a callback
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Submitted, issued and completed descriptors are moved to @head, except for
+ * @retained, which stays on desc_terminated until vchan_synchronize() drains
+ * callbacks. The caller may free @head after dropping vc.lock. Prepared
+ * descriptors remain available for submission. The completion tasklet owns
+ * descriptors it already detached. If @retained is non-NULL, its node must
+ * still be linked on a list, or have been detached with list_del_init(),
+ * because it is moved to desc_terminated with list_move_tail().
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct virt_dma_desc *retained, struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+	if (retained)
+		list_move_tail(&retained->node, &vc->desc_terminated);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +260,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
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

