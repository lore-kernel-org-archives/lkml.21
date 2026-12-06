Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563153;
	b=L2cFDaTGUmIUgayOixevzlj0BnVgOJDKbPKK2bmXLD7pMUnhRev+93AYYUrtYwxZAYs6
	 q5DxfUE34mhfLyX5/AY0XZo8TIak0KQewfNeD8hoGMUrcXChcVl85wdz5vDDYj17DVbHG
	 Shf0q3tRgvFxneKa+ZCTmtntc3TAWeD1+rDVnfljXajEVxIKyLsyErYhpNL3geU0E+hUO
	 zNlfNpMzejvzyf+jQvYdlatmszbbmn4FkejpznaHi4CJYSTeG5phkt2OIXueALRiQQFOn
	 MvRUow68Cn43QALjtSV0XxOscjsy3HQqvvKxJFK8tL+SpCtQM8Mwub0/Qw8lgODvcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CSSbOhO5Bq1krF6dU9HwauoViRYP3MnSCwA3EqvM+a8=;
	b=C2tdMLKEsa3SB0XMiHUhFLkeoyIAuaAzjx2GUwauhgeZ33q6GPcAmpdv4pfGC1yGSvno
	 gvNNUz/NCAYiT1Xrgm2eUzF/2tDdxCGBaC0X5RsxNhxodCXn/+/xnIAXpz0QQKkCmY0gJ
	 Vw1Lz/QXD6UgBH2jfW4/9aDAwESm7YMnLk4OCitBUAjWm46MB0XDeO7JC8CZ1u31F3cev
	 G++vgIo5KQSVIQi96zXOH1d9P3Lwit4Oy/P7KY9TNtA8aM3BVc2X3IxPqIQ6dS9JP+uz0
	 8FEp6EG0luqyC8Zr+pPpiR92NOwk78KgJRANMK4ABdMLEZ0nHgEo+9J76AReDr27DmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ol7C92RM;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B161A606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B161A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ol7C92RM
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387609bc451so1143678eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563152; x=1797167952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CSSbOhO5Bq1krF6dU9HwauoViRYP3MnSCwA3EqvM+a8=;
        b=Ol7C92RM35HmZbftubD02SQUM/QuGrRqK4qV9ARTcp82jJ/CDm/H9WLUIFNrrNNswV
         HWQ1AflctKc2W0iP1XojCLzbWUPExR2eIIbz1jsqU6GXxuF9PQ7FJMMeofskuBiW8RHU
         SH1aopB/yi3C/fbUnRMoojLbUu1RW82f7/WBf5RUb9XMYUghNI5Xn17ZI23vz9ulCi2v
         ogjdcnck6cHTVL3TD6sUIo2IYOO6yhODZRV2ECUg4O49e2ROGblPY/SnpBnov6nouDjG
         YNgb6KKdrg5cezB35viVXm3uIl60HXdnv/cB9Zm5EzAL4WFthsNvJHu3blLrWYc5ukkw
         U1BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563152; x=1797167952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CSSbOhO5Bq1krF6dU9HwauoViRYP3MnSCwA3EqvM+a8=;
        b=uidXqUOrx4/M3Qo2xOxPfG88bH8njGiFhTFksqz8qYE+ux6gvYUIwagfUpyX6UZVsG
         yMQX8QiAJTtTdfk2F52U/ddh1CxWa3ZYRr9Xobd5GUrnygudRVLZLrEJZONk7Vjcvo1g
         uj5w1xqIauv7gkOFN74Z8kSuFtbtIgEIVINhHbqKL4LmC/OqHPhTrv4KfQB/QiYwV4CB
         NVmAI/LddxW/7wDDa8ur9eObAgOhYWi/8LJ1iB/fEvFSgRr5Rz/nyWpgatUEziie5NPH
         0tXjqErQAWrukm6603qWrEvPOYCOpHAaXjRmPLypZhQTY1+/y7iAu5ILsywm7eE5pyRz
         rCCQ==
X-Gm-Message-State: AB4q+uHLcvvmAZcqL5dJJGBZg0Tm9gwYqHGEIO/blHGm+lZ5DNr3CDq2
	wp75y5wPu+1bVSL4+BYiJJG7pI+HcpDqOJcvqPNDh+8Fu1FQsG0bT6H7YxOtvoal
X-Gm-Gg: AZFdTZdv3Sx/iuYOmnvOvLWQZxlz9svjFAiWpprJgOG6o6Kxhcp/i6Bs7OxBxBIOXDd
	G6KTgGeNthWnwwV8gtH67dx2mmDUxgtmmMtT55uPj6Hb1c3dZRP3k5j7wCK2W+3KV52gXIrVezV
	d2hfpwhmQimoNcmIo0B6UPBmhFh8KZt/+/ryIzJwJUge79VmI0fdM2oM87VYGM5d0FU5wYm/Hql
	1nRFm68N04cY5FXmt/9qPiObQ8B54ZS7RbOWQxR0uzKY7eut5Ffm2Y7EAyA4ymyRaTe61whw5L2
	2nsyvaUzXtuylDjB9lrf6ZO7zveILRUH52vA5/uuFZGa3BtrjSPzGjHHA/cgTs57J2z7zmWR0Rz
	UgwVBpOoep5q33UDC6aPSbukXDmyEouWGeU5WjNJDx+YlgmLS/cV2Fl2kmE97VLlILBD+yFS0Uk
	OMq8f4GDz0BfyqScM/qwvkOsItipAYFsSUsLoaizn7gV0oLfRlb6Rf+cIoIYny8DU3d8ID6TjbX
	g0ux17653mQs1O35FFSd2wXf1iViEgNiP83kGrfPcyVlymCEiAlvkOFakLMPrOESFyhaHwTNgJA
	kmUkrjMQgKD+cULXNwHriO0gA0QItpo4HdTwhjMvy+nuVNgp0VceSeYk+MWV4RPvPFRdl0AdKPN
	h
X-Received: by 2002:a05:693c:8310:b0:384:fef7:5876 with SMTP id 5a478bee46e88-38742de3913mr10089889eec.24.1796563151708;
        Sun, 06 Dec 2026 05:19:11 -0800 (PST)
Received: from localhost.localdomain ([106.213.86.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm51634876eec.18.2026.12.06.05.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:19:11 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Subject: [PATCH] btree: improve performance of merge function
Date: Sun,  6 Dec 2026 18:48:52 +0530
Message-ID: <20261206131852.57945-1-himanshu.bakshi478@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Add a remove leaf helper function that doesn't balance the tree and
address the TODO.

Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Reason:
- Existing approach makes use of btree_remove which also balances the
  tree. Over the course of n operations, log n operations are performed
  by balanced. Via this new approach, we make use of a performance
  benefit from O(logn) to O(1) per each remove operation.
Testing:
- Compile tested only
---
 lib/btree.c | 40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/lib/btree.c b/lib/btree.c
index 9c80c0c7bba8..d93a784cbef6 100644
--- a/lib/btree.c
+++ b/lib/btree.c
@@ -631,6 +631,40 @@ void *btree_remove(struct btree_head *head, struct btree_geo *geo,
 }
 EXPORT_SYMBOL_GPL(btree_remove);
 
+static void *btree_remove_leaf_nobalance(struct btree_head *head, struct btree_geo *geo,
+		unsigned long *key)
+{
+	unsigned long *node;
+	int i, pos, fill;
+	void *ret;
+
+	/* if head is empty, we can't do anything */
+	if (!head->height)
+		return NULL;
+
+	/* we take level 1 since we are dealing with leaf nodes */
+	node = find_level(head, geo, key, 1);
+	pos = getpos(geo, node, key);
+	fill = getfill(geo, node, pos);
+
+	if (keycmp(geo, node, pos, key) != 0)
+		return NULL;
+
+	if (fill == 1)
+		return btree_remove(head, geo, key);
+
+	ret = bval(geo, node, pos);
+
+	/* remove the pair and shift entries. */
+	for (i = pos; i < fill - 1; i++) {
+		setkey(geo, node, i, bkey(geo, node, i + 1));
+		setval(geo, node, i, bval(geo, node, i + 1));
+	}
+	clearpair(geo, node, fill - 1);
+
+	return ret;
+
+}
 int btree_merge(struct btree_head *target, struct btree_head *victim,
 		struct btree_geo *geo, gfp_t gfp)
 {
@@ -649,9 +683,6 @@ int btree_merge(struct btree_head *target, struct btree_head *victim,
 		return 0;
 	}
 
-	/* TODO: This needs some optimizations.  Currently we do three tree
-	 * walks to remove a single object from the victim.
-	 */
 	for (;;) {
 		val = btree_last(victim, geo, key);
 		if (!val)
@@ -662,7 +693,8 @@ int btree_merge(struct btree_head *target, struct btree_head *victim,
 		/* We must make a copy of the key, as the original will get
 		 * mangled inside btree_remove. */
 		longcpy(dup, key, geo->keylen);
-		btree_remove(victim, geo, dup);
+		/* remove the leaf node without balancing the whole tree */
+		btree_remove_leaf_nobalance(victim, geo, dup);
 	}
 	return 0;
 }
-- 
2.56.1

