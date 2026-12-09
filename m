Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850419;
	b=MlLC2+64UoaqukQVfx6VZYKOQM7Gd5+ELpXY82qU2k52Na1XnekaXqb2Zu6VyCbhao/q
	 TN92ZVcn4iAr4DLa+dijcmOA7UvRwv8L+RD3Ut21gaFzix4M415cvF17vUeSS1fKxtM1h
	 uMxg7RNe9ix6QqDz7NuCWeaOxoq2mHjmbVP4EXMlJ2UVBiuvkJw4/CqmV+pDBRC4h7BEA
	 X3ImFifp9p8HXvZ7X99nJzoBruLerh3TVrlRhIrx2B8WueJ4qiroBwoHzPnion+xxMo9+
	 p9IbftTLPcr6u4yznvyflq2+nJG7GZLsgFQlV5LkBzD+wj8SNYOKpwXJrQnSfSOGceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOTHhWLKF8ZGYxSWb33+VD1sfC57cpNhGIVC5+Qv7to=;
	b=arhgSqEHAZ9oofVCiKZWkCFulD0eI7KrindkrpB63fJmlX+ti0CE+u16zEo2S4mWJ8D8
	 5oJj44sEho/Mi7botOu6dayWwC6SFpj8Av8zeZ42ehqAV9EBUO9G44LXDTADOjDMVAVPI
	 rTR0/GMbXiE3iNnn16E0+yF46FbWTC2wcigHuzYZftp88pLNXBIWjb5D+AGhB2Bfuqq3b
	 5qloPBHQl/b/k9YvsdpJr/61lwj/9Yrkny1LfSRTcmQDHYhvqEGZpmTMHQIQF+1oc2btz
	 MHQRNi1H5GE+QbpdcMmOTEQby5iki+BIskReiHL7E+EK7Sj/KO9zdXPF3j01wBJ0l0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=ZaUXKJdX;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2870606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2870606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=ZaUXKJdX
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so925233a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796850418; x=1797455218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOTHhWLKF8ZGYxSWb33+VD1sfC57cpNhGIVC5+Qv7to=;
        b=ZaUXKJdXAEBaT+NJkFdvjBuQIHMmtxq+soJKFaX+PmLUtOzQRl70dw6B6yj0G8q7k+
         Tqq4IREQ2aAuOnzK/ReLOH09DtIORlEh0MCBSJtPf2VAWH1r98fdaceLXwM8gWW+zfsx
         vV6yoHsuHy/BrN772Z5Nb4FNgEyvMURkklZ/BgDuazPx0n+xpYv4npBOGkDy0JPThhyM
         SMN6KGErgMbDOGyfXjsExLAvK8/qWlmOQCpphvSthR8UDpA+adg1HCWoAA/p/ViXpKQK
         BJPpb7duA3aSkJyTJasl3VX4PSdvAORFgNbUETNHGZzhWp4gfHdZnnMK/750IqcDnXMa
         TVGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850418; x=1797455218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOTHhWLKF8ZGYxSWb33+VD1sfC57cpNhGIVC5+Qv7to=;
        b=E6KeGen/Lqqg0xiI7AqVTEa++pEzZw5noNUWdqAVKMt4gROkWx3vkGnBi2TYYeNrrw
         7D8DBFb5ytBRPfd69f8gSxMKR6P/fKf5VzQ7/oDtBdKpiF40Ys0D1TbYSj/PU091DOAV
         rBn5lKv6hqt0QSRMJC3R+JmHnHiCl2/5y2mYy1cKMNpVOMRGtd2o9tR4xSavT0Sf4Q1/
         tGKOJ6LTM0B+Or4nmrnILb3OYoFdN+WzTwH67vHuPO129Vxy2XxHUQdWfYQZTX2jDYXX
         T/Q2PkHiYv+/EKoALgJAve6g1nGYXSrFibT00O5a2AhS0TsqTmnAaX8fzcTLdj2da10l
         XS8g==
X-Forwarded-Encrypted: i=1; AL+hErGy2iu9YE/ZTVfEt5+CtOAD3Teexnbkd97ISitF99lVrZya2CVAzHFesw0oh6R+L00TeyqdjaQy57X3K2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVIDo1n36wckeB5+USdlYDd4OYpL1ofnPZKxd4bOXLkR63vjXI
	+cwDI0lBFKpRMMWUjXMEfVJzVDr8Dx2K5ybBdTiCiAPIpsGAFnREqNdkiIYPxRlss9M=
X-Gm-Gg: AZFdTZcj8alMkLaQaXf9QORSh/7gAsfq+FivwkIFgkTTj0uAZAkpzDft+dkeFbeVYT4
	BdX5YUp90eiJggK21ZWycLpCubyg42m9vQFoN8rC/iNZHO9j6HvHnGd/BYjbFplPPcoNI7xlNp5
	7zU4jBUaf+sXpEifE+xONcnfXUUoPuWrT9ItuIa1RCClOVHnU6E34TFbiLhGU/LqH0FFpbWj9YU
	YtUI8EjbbESxIqVi4TZ04nTXkMzU5+EptkOmjW1kxgYUq4dQ0yDiThsLQBXELnwitL1+8Uicl0k
	ShIOkyK1Dlpjo+QGYfXR3XM1A5umZcFLyw+Au8XZMzutyqFFHDXgZHb4XgTLKNmT6Vg6c0XTpL/
	cpfT0vaeXBBCedZB3NnpA6BqAulq17PBLvqj5VmYj4o5WCMsgzChtzcalEcyDbS1FTQ/GAGVd2j
	agtbakWxhlgeLaqvldCUwlJUyAZ5CH5QpP3nagw3XxCYq6n5xE6BbNuw7orkeZNYS0mP6YvO9rH
	mXJWn6jALtalskousqLvrhGYGCtkxnfNeCzHs4Y4ooF/22ahkT2tP5dCgvjKQPnWvZGo2nyf+Mc
	7pzvWA3dRfGTrh2RGh8/ZuWOm9YrToXZ1787nAH6sg9a9Xv6+vqin9W71+RiHsi8kUWSk04nQnT
	J3NKUmVszQFe4q6St3CbfMoT/UBo=
X-Received: by 2002:a17:90b:5188:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b86f08fbbcmr4446249a91.0.1796850417720;
        Wed, 09 Dec 2026 13:06:57 -0800 (PST)
Received: from alpine05.ht.home (107-190-31-93.cpe.teksavvy.com. [107.190.31.93])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05289f6sm173105a91.3.2026.12.09.13.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:06:57 -0800 (PST)
From: Emil Tsalapatis <emil@etsalapatis.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf-next 1/2] rbtree_latch: Add lower-bound lookup
Date: Wed,  9 Dec 2026 21:06:52 +0000
Message-ID: <20261209210653.7460-2-emil@etsalapatis.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261209210653.7460-1-emil@etsalapatis.com>
References: <20261209210653.7460-1-emil@etsalapatis.com>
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

Key-ordered enumeration needs to find the next node even when the
search key falls in a gap.

Add latch_tree_find_ge() to find the smallest key at or above the
requested key using the existing latch retry protocol.

Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>
---
 include/linux/rbtree_latch.h | 43 ++++++++++++++++++++++++++++++------
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/include/linux/rbtree_latch.h b/include/linux/rbtree_latch.h
index b55a3a01bc8a..fcc48776a5a9 100644
--- a/include/linux/rbtree_latch.h
+++ b/include/linux/rbtree_latch.h
@@ -104,25 +104,28 @@ __lt_erase(struct latch_tree_node *ltn, struct latch_tree_root *ltr, int idx)
 
 static __always_inline struct latch_tree_node *
 __lt_find(void *key, struct latch_tree_root *ltr, int idx,
-	  int (*comp)(void *key, struct latch_tree_node *node))
+	  int (*comp)(void *key, struct latch_tree_node *node), bool lower_bound)
 {
 	struct rb_node *node = rcu_dereference_raw(ltr->tree[idx].rb_node);
-	struct latch_tree_node *ltn;
+	struct latch_tree_node *ltn, *best = NULL;
 	int c;
 
 	while (node) {
 		ltn = __lt_from_rb(node, idx);
 		c = comp(key, ltn);
 
-		if (c < 0)
+		if (c < 0) {
+			if (lower_bound)
+				best = ltn;
 			node = rcu_dereference_raw(node->rb_left);
-		else if (c > 0)
+		} else if (c > 0) {
 			node = rcu_dereference_raw(node->rb_right);
-		else
+		} else {
 			return ltn;
+		}
 	}
 
-	return NULL;
+	return best;
 }
 
 /**
@@ -207,7 +210,33 @@ latch_tree_find(void *key, struct latch_tree_root *root,
 
 	do {
 		seq = read_seqcount_latch(&root->seq);
-		node = __lt_find(key, root, seq & 1, ops->comp);
+		node = __lt_find(key, root, seq & 1, ops->comp, false);
+	} while (read_seqcount_latch_retry(&root->seq, seq));
+
+	return node;
+}
+
+/**
+ * latch_tree_find_ge() - find the first node at or after @key
+ * @key: lower bound for the search
+ * @root: trees to search
+ * @ops: operators defining the node order
+ *
+ * The caller must hold the appropriate RCU read lock.
+ *
+ * Return: The first exact match on the search path. If @key is absent,
+ * return the first greater node in tree order, or NULL if there is none.
+ */
+static __always_inline struct latch_tree_node *
+latch_tree_find_ge(void *key, struct latch_tree_root *root,
+		   const struct latch_tree_ops *ops)
+{
+	struct latch_tree_node *node;
+	unsigned int seq;
+
+	do {
+		seq = read_seqcount_latch(&root->seq);
+		node = __lt_find(key, root, seq & 1, ops->comp, true);
 	} while (read_seqcount_latch_retry(&root->seq, seq));
 
 	return node;
-- 
2.54.1

