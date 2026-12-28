Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491689;
	b=ctq4RasfbYGexJeN8uSw+Ga01Tza+btUMvZEo3UiqdZp2f481V6YGQKyJ4ZJ2qL+sqTR
	 f0Toai5y+36aQGdTuCK4gTVyzkV/ntqOdhPw1JnRFirOK/eQtoSBI9IAbCN09pb/wrrIZ
	 EK1esQ5zYKuk1gv9Wcaq0qe2Ii3OoNgbjEXTDLQiy4oAwFOZ9eiWiitRTryIriMbeSK49
	 ZqdUW7AnXUU0UWY//PeNJNTS0XIWUIgEst+XVo/HFSyZfaO2Kog8pS3fSEM7g2/yI4RWE
	 1hIG+2N3JbErIf2H9Z+RMVWagMeTDnqzlO5xLnFWsSspWxR1HL4vA8YjOc8M5VHjvbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
	b=p1CzYSzLe2EjnrlK1X3ka0bittDYgFCVv6NuqM6OCLbbuONusGw3+x2RR+ww6E2mmUsU
	 UF+PzGLZ1B16iuoCHBrsADMqRjtm+vSWvUnx+x+A8YraGiJCnAxSfKPY5cmXN5GFmGYpm
	 I9JezPTpNVMewS2ncSvU2a2T/8GKZOzcnR/ZVyyslNR5ZaSOmoRsBHhxkYYQ0rhWyrXMZ
	 2eUJ6JThnuKa0O1J1bk5qwj8GHoE7QHec5rCbXywPhfLZuSCF4iWhqFVweuGRrJP2efA/
	 ItKcSi78A4C0TCVLhjhafJfngSlb1ptyY28fPKARoM0Zer3HRcEjq/1KooYCVtedIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y29a4FuX;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9440606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9440606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y29a4FuX
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71e022635e7so2851243eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491687; x=1799096487; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=Y29a4FuX+3DO+JgjLD4bSBquzuhq+WUIrLUir8yHzgtSOYnGxhcMDUCZY+Hr8a3CJ3
         atq4cozkS8dFBieQIiwBdD5ZY3emapCPjOOIcgVf+YTDSnRomZb3uxGErPcEAran7ex9
         Q44Msv0sF9bxY1Q5YpR81odfg4zBxcm74rZ/0hBZlPMzW1scgtqTFpv+Rd9Oe3ExwXqm
         +z2wQcld5orxv1N90sM69mHCkb8iId22ke1TrdMzmyQoZ9p78fvB3mxju2pv2Ah6IEJG
         Ogjyb4mlj/wvf/6Vhjclw6LX5AcqLGNaqn0ONG07j5jAbAL6xIHl6YJkGS7CxG5d9Z9s
         echA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491687; x=1799096487;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=yDPHwVnLP4pD6BCPJ0gyZD9buakneKIQkCcEUZtB/Wf2VHkfSL3cqLEOX9eBsIQldJ
         bAk/A8Zd+4QxiuELLJpZsI1BYWSe/8IZYQMEtHoArgTTiCbHwzfQyDkjhm4ZW7QSSmTy
         ngcSVmmEReBKPeG1a4IcJJANU272yrm61hWdKrEDHjY26NzWK40AX/XWi2k2GaaXt6D2
         ByLQqgagu6el9+sE3lMuwxwb40umDWkcTef/9Ka2uvzfSyKX61emdwwyWyrNFVLZZ51K
         j4HX6T26U00jkSPtCQRlZrINrtaarWo8IYzmFPfmg3iKbQkC+w2yGMqcUQESiNpGj5r+
         rh+w==
X-Forwarded-Encrypted: i=1; AL+hErFJwutJdt/rYhnYARMtGRSRHsA337R6Ihzlj8VYhn6gb4Za/BBJL7G43/S1LU2uHNeYBS5/zMt5AW9x6Sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPPnyfLrRbpKxhi6eBmHLLsgunJMFC9z2CAGZOYo8yox3d1Hou
	1rDvRqJ8xLO9acM7dZNum+0JT/nDfEHyWx14vjX4zrPxXxh1q/MWxtGsXQ7IgQ==
X-Gm-Gg: AZFdTZfhzcZfSW2Dj2KuSknkQE7n/ShlnoYeRAOONogHUb+UN1fiYC2OFn9RGYu4/Ji
	lwJHDds46xK89lNbWOZDjj7Zy9Tg+w4rtZH11JoiKCFaPgnK3QxtEyhC3AFscoMIDTMIHiX8jOg
	2vRiKugT6DiNReusYOAY8Se2aHwB8m8tJJiPZHUVbBxWrqd38AiQ1K5dRSrRfMWCu4/9zdsbvWl
	e9kqxnv6HDDVgrMzNNVmdiz058nsml2rEO/Yk0cNJ9/0JHelg9S4TKJtrxhj1mJTY4EwNNNBQs0
	TdJs2o+Z8cvsaJS/wB2NBNVHnEpU8LCapnNoARgH9fipnX5LlJz/wyiGNHFtq7fTsjMFrpS++n3
	nzqqOoZSafzIWXiInM8nNNGLSlVO5Qy+mgAyIPJ1TLHtAihr8d7rSzpH1n1Nc6guHsp9T0eDb/u
	DGoBI3gTfdDtQoABM8pdla+w0i6ac60CU5iC6o48FijPSMsgXKEBwTBUeHwJWLSPGAqrHyweqmu
	UzhYj0F5EZhl/lbtSN37FOEYQUid4k1iUKglvjJkE54kcRAF6HbCN7p/4mUQmORe3acs9RGOg8J
	TbPQkppU/K7yT8ZO5dnZbHadz5SvW6rWQhk4LeiJ3Non5ro6gVa0QsANe1ineHGKpHK+ZmikxTh
	FgQ4cys6FDhb+46G8f1zvMZCn+MPgB59CnF+/osVX2gKR8nFV3T7kkAz0LJuO9BuTGlWUrI0aYu
	MLkcwtqP/c6ctlHuEISMdw2+DGRYdjtp5O2eQYfnJnwVo+D9iNGr03kRl7epms5Gg6aZQEWuP+K
	QJ5
X-Received: by 2002:a05:6820:2206:b0:720:c441:597f with SMTP id 006d021491bc7-73ac5715270mr16561240eaf.43.1798491687392;
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:57 -0700
Subject: [PATCH v6 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-1-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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

