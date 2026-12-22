Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907953;
	b=4hkANLcih/IzvFDI4RyKg/GuWLaqLh/GNYnGt97MzTdwByjkvixjwQYQop0b3lwaIYy/
	 45aQznCDn3V/PLLOoypwQAV6cgig3HnLBbPfUC6oK3klUy0unRmvqTOzMRAJ+yXMU/Zon
	 XWPr3j940s8F+KEwXur+8FxgKft7r6CCblQ5oA/C6FfMh5v7LRvmK9KhEruf7U9lMYyQC
	 16Di5RtmTywfl4GZsCJKZ0hHOYFeUdgwedSAFcM/EqBEwpUmK5bdD4NHgS19REY3I6XNc
	 C6rTz4x0yQwMr3YlA8lOmHqjRmCaJW1SNFtfZaDWSnOHtdHVecHxTcV0IZX2oFLk8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
	b=2l+OUQlHCYUcD9Drs1gK6YA8/9tyZedFPMTYlNc3LGgk/bK775TrRJeSywQcr/kraEF+
	 /EpruWY36mxBrsL8lbNJXy10XD3FE2riWhBJgeQzPF37Sy3DGw9+5ahBZ8hteWIM8alJe
	 G3v+ce5SOoipHd82/BHTZoqgvrgNicEUGhdwFlQ72tAwcWVC4SGcGnhFEVmTWKO/qsdlI
	 eq7po+DP6o6GqEi7pfdCx5PpD19OZR/B1uBQXOtMxAsVsuIwaq4CgvvWT7oXt5YcVJ9FA
	 SH7iwE6WGl+XFMXEfF4Vs9iZezPsGgsxun27kgjzUYUZT5XeMDkT6L/lXyHEAbKLURQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt0gL9wH;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B19B606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B19B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt0gL9wH
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f156ce1844so194005b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907951; x=1798512751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
        b=tt0gL9wHRS85z1BOTCV2TtQvL6Pci4P32axNstm4hA4eYcBw48JBfrRwpk7cWAPqns
         Rxj/NTBXJ6TbbKQq+Vfbtuwqqz+t+30+c7TmclNS0O/6HhLy30VHJ+XT+4GfpTGAS5Lh
         1gK28daYBsDpr05WuASL1Xv1HewIzhU7GTozQpUbawXNVVfhsU2QlNh1JZTAlr47tNX3
         c1Y4iZ06tmRSkRHDC/fc16gfhY33Q5/K9Q+N9lmxmZ/jNSXkN5aZNVOEkXWkaQnYW7tH
         EIQGawsTWH2+MnOFvPIp1rix2yrFDDVisYPas0Q3wNB2rs0rP7HfGUP6Psfd+nh2rq2n
         IR7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907951; x=1798512751;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
        b=hQ4AJl1FLnDdRxnrgq6UFy1sKiJWUxnQdpvaSeeVKQYKcWg6m4puiCl25P9cuHBvym
         TAAHxx2n6c6S8cfW+f/4G+whGqo4LYBFvlEnZ5CJte0gN7pdpAA8SBqQhhYqa5RLFhzD
         IfTkiN04Mns2yH2EC74TKG2uqvc4BTDlm5KZTdQw5BCGcDQEyUuZcEPzdzMjtXJHNEJ5
         ldrmKK6BvbRXeJysBYjqTHD+2FoK2UEYzl9UOgfjeZ1kz33HYLfjLvqw2BC46pEr50jD
         0qMDAZyh0a9/0MPNz5kid9uAiaGwJEs6A4XJGnleyo3hVVGakbQ38A23i6nROsoP8vVa
         hR/w==
X-Gm-Message-State: AB4q+uGf/PdQnTGANTk7Vb/K2QKIMtsGivGbZNktVgN/GxRAqBmNlwSp
	q6DGPOUNA9S0jvouPPDJJFeLqRXc40gXU4NJLkSg4zNziXNm4vTsv458
X-Gm-Gg: AZFdTZf5KRRwpYtqfVUrloGlfm0y+rOH4KpkkRtyybeFPXBhjm26CfJjypd2eEoXjP3
	v9q/YgEW3J3LHS9qA1oWU6U3lKgaD1Pa+f+r13P8winTxMqMsrRbC6USQyp18yGtpxEuNx+VaUZ
	XqmdrXttiYRiekE2nzcGRDUUXlXtksm1kF7voxkPot0QZZcEbqDwwqGTLsjrfhtfrM82dO2oqWJ
	vBN/mpM+o/i/nXIV1CK0YX9djipEmGBte709vD+pEg7nbK2GlxP3YJJpuWqyKlBHY4Dv54aJbRK
	Rg04CzHrsdappVZtcD2mEM9NGLvILjK2YaoIA/5ReyZ63CDWAUaKkYn+2sr6DMkkAWSR/Xn3f1x
	XUPJf+dDLy1DNqgs/VkjWElrqFSCW6DSPnxpQg4PTJBj2nuFjeGOAvW7w9RgjTwziETm6+oz4Hr
	RuCGKoploboe51o0zKKQj5OJjlkKUVKnQaAekRxEalgDEzwtXfbBgrQCeBsC7vYDH5Ovq7FbPE8
	4yt/RVIRsdVsKT5uzUmVK07AZdil0CaLhtxq+KDof5BqtByCPLpsxtTacgRBqGgl/w4SbJR3WoO
	50j5vsyeRmHRqrpi+6/IT/+AlcEi+aSZP8MgJ/3AiVWv7vodwOq03I6E0tzL6yDykflYqUEAuwc
	r1cPm1iTt
X-Received: by 2002:a17:90b:4c48:b0:3bb:2cd2:8ca8 with SMTP id 98e67ed59e1d1-3bbbb436914mr548438a91.28.1797907951400;
        Mon, 21 Dec 2026 18:52:31 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:31 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 14/15] mm/swap: extract the discard of one pending cluster
Date: Tue, 22 Dec 2026 10:50:54 +0800
Message-ID: <20261222102026.16f384397572-15-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Factor the body of the discard loop into
swap_device_discard_one_cluster(). It returns true when it has
removed a pending cluster and returned it to the free list. Keep
the discard flag set during I/O. Both existing callers continue
to drain the list in this step.

Based on the single-cluster helper in Kairui Song and Lian Wang's
v5 patch. Keep the change in foreground policy separate for review.

Link: https://lore.kernel.org/all/ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com/
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 63 +++++++++++++++++++++++++++------------------------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index f809799f0866..9ab45e3050e7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -869,44 +869,49 @@ static struct swap_cluster_info *isolate_lock_cluster(
 }
 
 /*
- * Doing discard actually. After a cluster discard is finished, the cluster
- * will be added to free cluster list. Discard cluster is a bit special as
- * they don't participate in allocation or reclaim, so clusters marked as
- * CLUSTER_FLAG_DISCARD must remain off-list or on discard list.
+ * Discard one cluster. After the discard is finished, the cluster will be
+ * added to the free cluster list. Discard clusters are special because they
+ * don't participate in allocation or reclaim, so CLUSTER_FLAG_DISCARD must
+ * remain set while a cluster is either queued or being discarded.
  */
-static bool swap_do_scheduled_discard(struct swap_info_struct *si)
+static bool swap_device_discard_one_cluster(struct swap_info_struct *si)
 {
 	struct swap_cluster_info *ci;
-	bool ret = false;
 	unsigned int idx;
 
 	spin_lock(&si->lock);
-	while (!list_empty(&si->discard_clusters)) {
-		ci = list_first_entry(&si->discard_clusters, struct swap_cluster_info, list);
-		/*
-		 * Delete the cluster from list to prepare for discard, but keep
-		 * the CLUSTER_FLAG_DISCARD flag, there could be percpu_cluster
-		 * pointing to it, or ran into by relocate_cluster.
-		 */
-		list_del(&ci->list);
-		idx = cluster_index(si, ci);
+	if (list_empty(&si->discard_clusters)) {
 		spin_unlock(&si->lock);
-		discard_swap_cluster(si, idx * SWAPFILE_CLUSTER,
-				SWAPFILE_CLUSTER);
-
-		spin_lock(&ci->lock);
-		/*
-		 * Discard is done, clear its flags as it's off-list, then
-		 * return the cluster to allocation list.
-		 */
-		ci->flags = CLUSTER_FLAG_NONE;
-		__free_cluster(si, ci);
-		spin_unlock(&ci->lock);
-		ret = true;
-		spin_lock(&si->lock);
+		return false;
 	}
+
+	ci = list_first_entry(&si->discard_clusters,
+			      struct swap_cluster_info, list);
+	/*
+	 * Delete the cluster from the list, but keep CLUSTER_FLAG_DISCARD
+	 * set while the discard is in flight. A percpu cluster may still
+	 * point to it, or relocate_cluster() may encounter it.
+	 */
+	list_del(&ci->list);
+	idx = cluster_index(si, ci);
 	spin_unlock(&si->lock);
-	return ret;
+
+	discard_swap_cluster(si, idx * SWAPFILE_CLUSTER, SWAPFILE_CLUSTER);
+
+	spin_lock(&ci->lock);
+	ci->flags = CLUSTER_FLAG_NONE;
+	__free_cluster(si, ci);
+	spin_unlock(&ci->lock);
+	return true;
+}
+
+static bool swap_do_scheduled_discard(struct swap_info_struct *si)
+{
+	bool done = false;
+
+	while (swap_device_discard_one_cluster(si))
+		done = true;
+	return done;
 }
 
 static void swap_discard_work(struct work_struct *work)

