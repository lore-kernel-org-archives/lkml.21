Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088089;
	b=enn6WKI9JwwJpQFSvHihBB1ce0LLbmVdZAZ3Oy7syipUXR3XOK1xT9SUog8U/RN9fmNl
	 Ib507wsFBmOXeoNvCT9aTJu2Q0BEx9MQ5Z43r1pRz7d5JVavwCPppYIUGGdGEyOLX4OOR
	 gedrR9QpjIBvpjXjH+64iKUOKTVVoEGpzfxzh5RPAOwLo9IdHQJfhlQe/l325uIA1eEYF
	 sLMjyaqDbtO5mLOoHRU7OOEtCkHdyTMDvZ3umV594ddnNuHT7F5BAHHlb4tnwWSV5VnOu
	 36sYqG9/nfex8EsKmwHRfpC5wURQILyW32Ulj9++PWJ2K4E5gBd6W3D0nZkkltKkRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tVJEzbVWlUqsW050ZXg7245kExUEsnJeDem6bB5ks6E=;
	b=amX1m/xdVtuyA04VeK2YJVcIWzn9zKMR7NgdK0c87tAAJBSP2J0wMQ17hz1Xv5lpn99z
	 ix48dw8OdI92K50TFWmKiX+rN1PWhrFwe8vlBphq/xb/Bi8GWpysG9u810rBx5jITSLXz
	 Ni6xudawdo7fNP2QKWeQ/uNJyt/BgU4knGPtIKAuRP7qkETkMGXfu3hU6NRWfHu6abPIK
	 yfDWpC3In1XAUEbIJgxlPGN5NxcP39yInj5DwEYZX+EOTcaCzC9zsYEc8GZZC5DsYZPu0
	 EsnWtUlQwu8GrVWtGeWaMYmogYFIZB+/8KTsBEz4i2NqiUkcDn4AjaKTkzAwZXZdYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz7uE6RV;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DF3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz7uE6RV
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so2711534eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088088; x=1797692888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tVJEzbVWlUqsW050ZXg7245kExUEsnJeDem6bB5ks6E=;
        b=fz7uE6RVuN7/zvhMyQhwEYLH4K8Xfb04Rr3iGkls4JoyN9EgEVTyU71qZJLkG0Ejcj
         4hCd2JErjqQn1jID9yDYt/Le/85kZFvu1tff7wfnOokh8IQ12o8rL/UF1Chf7XwJNo0j
         eewCcty6Pz9DQeOBxYt82N1XiMvsjOW5NNxRBcdW9O/O2zawDBVJ7mtbhqznAPUXAXwU
         hqhqDgwzwbCBMIK7yHYdiYur2SYV3Wn1ZWphFeejuPWWo/uvukG7TQO9qA9EN3RfBZ/1
         31DHEptpxDU2UJhffo7Og1pOitlBg4oTJHGEp9NbCHv4fBZyaKq0Xiyrf1cJq7VcyTNt
         GqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088088; x=1797692888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVJEzbVWlUqsW050ZXg7245kExUEsnJeDem6bB5ks6E=;
        b=k+y+6iZpQBJLekne4EVbWVvMuXd6pVN+OFcuQYKCtqiw3vNeSzmKRjDOVEvDYY+FhL
         xzw0hWQqyqrPeSLts95KkHQXsyAMugpua0qH3uLzrmVEBU53nWkyOxNeaWl1aiobBP+d
         AbGRWT2G+OxfiIrkSheIp+ash/hdLjUDVS+2ByalpHwDb48ZkcgLVJn0uTmNsh1ksSF4
         tnPCmA3kI1RAXk7SITVm+DwTPxs21NQfWkf6hmLknopWas3DO4ge2VcYmpWYTByZ411R
         nmfgoECdRNPEzzxYV1nDaeA35KD4ZsxRyuPovcW5FiSknEduxhZ7TuCkWd9hbNcdNH/S
         99Yw==
X-Forwarded-Encrypted: i=1; AL+hErEJBKP4V4hf6AF35EDn+pR4/HQTGut32HHD+51p3mcQRBJ+unGhvRePx4AEQ+tccBTxKPn+ieJG6TJUB2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgBpH3QqBz/9Zi9pEdGm7NpB2adOhcK+KLBYEkK35LIRKRevE7
	zQ6P8utdMCgWw0tSrRMP1vDsmnfTlY7pmCfAc/BaTMATU4F3zMp3UP8=
X-Gm-Gg: AZFdTZcg+XhS6Rj87bl4lqOD2Kvo/e/Xv0NSlhJtz/ED8dBZxbtJaDXVqtd0vVNze48
	Zd6ERW2ft0Vp+hMBYfYvKYmyxsYlp/RGJam5HEcmWqxssYAlfSHSZvk6y/h/EKBpedgFITD9qY2
	mstuiAyspt39OOKa6usFW/QGo93ej1krk7sTgjKwLAcchvcLPGTyd3qBWavXmzq7M61fz1mUWQ+
	tUbBFclYG8pBmQ8S5fO3HDgCotyPh+SNvMCFICw88JD0CsDVB55BovTFS31aJ6kcDpBFqQfkUsT
	wL2siulWrk7wIpzUDM6l7WRMT8W8bNcyn9zA/qzIOKLapPY5wTeyuY93vk/blZoLJQIBVmoqqrY
	LNpKvmvJ7YKqmq3hQUz0JWSTG+6sll/plbCZHpROAG/raOR63xRnULjDlMpCjQMSjZHHCFpd2nh
	Xs0K+BJBpmGG4d2ng9IT+sd3fFSj6wstOjfTx37otqc73d1r488tOqthQ5mC1h0LiXMy84AdZNX
	bru7AsJfwhziSrpFryRN8CIbIviY7TTRUVeXChNuRVNz6L6NTo8joh0i055kp7boKjrYTKTAvKC
	jECFuojk+XQj++ZoHBBqpmqkcJH/C27IB2LFk/111jAe6vAET0OXnaF+ZiIZx5pKSak=
X-Received: by 2002:a05:7300:818c:b0:389:ef33:6483 with SMTP id 5a478bee46e88-389f63a851dmr2237236eec.26.1797088088412;
        Sat, 12 Dec 2026 07:08:08 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm14743108eec.14.2026.12.12.07.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:08:07 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Matthew Wilcox <willy@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JongHyuk Kim <malhyuk97@gmail.com>
Subject: [PATCH] xarray: clear the parent slot before freeing the node
Date: Sun, 13 Dec 2026 00:08:02 +0900
Message-ID: <20261212150802.177832-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

xas_delete_node() passes the node to xa_node_free(), which queues it with
call_rcu(), before it clears the pointer that still reaches the node:
xa_head for a root node, or parent->slots[offset] otherwise.  A lockless
walker that loads that pointer after the grace period has started can
climb into the node through it and read the node after it is freed, the
same way xas_find(), xas_find_marked(), xas_next() and xas_prev() step
into a slot.

This is the teardown-side counterpart of the bug 9378306c5d3d ("xarray:
clear the new head's parent before freeing the old head") fixed in
xas_shrink().  radix_tree_delete_node() unlinks the node before freeing
it.

Clear xa_head / the parent slot before freeing the node.

Found by auditing the node teardown paths for the same free-before-unlink
ordering after 9378306c5d3d.

Fixes: 58d6ea3085f2 ("xarray: Add XArray unconditional store operations")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 lib/xarray.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/xarray.c b/lib/xarray.c
index..000000000000 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -501,16 +501,17 @@ static void xas_delete_node(struct xa_state *xas)
 		parent = xa_parent_locked(xas->xa, node);
 		xas->xa_node = parent;
 		xas->xa_offset = node->offset;
-		xa_node_free(node);

 		if (!parent) {
 			xas->xa->xa_head = NULL;
 			xas->xa_node = XAS_BOUNDS;
+			xa_node_free(node);
 			return;
 		}

 		parent->slots[xas->xa_offset] = NULL;
 		parent->count--;
+		xa_node_free(node);
 		XA_NODE_BUG_ON(parent, parent->count > XA_CHUNK_SIZE);
 		node = parent;
 		xas_update(xas, node);
--
2.43.0
