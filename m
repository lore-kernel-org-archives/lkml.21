Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451337;
	b=gBiFOR24SJN7x76p9KlvoTxlbimPfU0Y7wdEwXVaqZ+ixV47jA2hVWH0iV+j9E8M65sF
	 R5yJGlmqObdUo/NdSdg+Ndbfl59gccWSS07to7BAc0vYvHvVk2bHihtrBS3NcMLWe7fmG
	 8RQAL9JBirnUGXwycxr60BVn2qL8gxMSD3d4lriOJvlORe8rGFVpDXzvUaCYm2fmRjU8i
	 3yyVbwr4sg+PQXDYymcqmdfEO/WinRBe5qVJf8YU/79NQWlE0K7cwnQlmzEF4+agfXTUS
	 BbUClB3EwYxIW1mw/LCXu+WCnlMSWkp7/45uhBit/uAb4dS6WVLNP+gxxJ6X61qc0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
	b=cKou5c7+eJ8imfihveMnh0e4PLKBSkPmwXcDJKh5IqQFoqC0Hg4UI6Wl+r3JJxwa8UYr
	 QhT6yEHCrRy4NMEdPx1IRO+b6xBFgGr6HdUeJj5riF4C7GyVfD+46TMsrlCcN48wISaJP
	 rw/M9S3lSEKW9vJ3QYffK6PQ+ALiBNFe52ZlpKvF7scWVUZifV4S19PGcufSuyDJh0WxC
	 ouhmylK+QXKxkLAw4NaJtuOEUE6GO2m8NBoo0IghYQbDKkyMcC2OSHNR7riglfNZMVSvA
	 0SOf8eGDYpk60CJi6Fl2Yh86LpPvu5hVcE29IlvCrxBu4V8OGnKIZ/uryc47CE+yxcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKr3OSLM;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBD7606A334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBD7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKr3OSLM
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so3116732c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451336; x=1798056136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
        b=kKr3OSLMxXATgree/O1WMsHs6xvFafRGboFJa5/+WRe/TbVjA5hUVAqcq/8DLY9JzZ
         OEu0UqlGJCQmRV8xcKMNzwtq7U7cQ8mNu4c+gmQptT58zCBEE5C8PQR5emVWxa21pscn
         PAjbp4vp87S4BBVuLas2IxTkj4ouY9LLCsmzCsWIpTBoOYb0pVffI+WHITiapwyXgLo3
         1Qxm3RdEmMEjuMdaCEO9s2sIWScT4q4eQFsV+mNjOlukypJxJK6sUKRMwSmSh/Jk3Pnk
         G3GJke9Ul/adleaOJ1RzbZfnH0NSwGoQBd0hbcDMMumYZPZPi4BiLDsInx/iqBa5pozc
         R4Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451336; x=1798056136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
        b=fN8IUbjFW61nN/9FZmhz7aEZG+p5PgVvmuNKT+KikPMXMIXBoX3YKrZHbPJnKqI8wZ
         Gc0JgvGLWOekumJjUHCPAXcO7SyaB5BhAudSTVC2kkx7J1dlM84pavWCEif1idS0JtND
         QKsMmqSSUA9OjBVr/P9+LImdB0xSxHwwr7dDr9shUzQlDX40zI5x2/pq6s14Z4Il3sFS
         RnDaLtmLCszxVU4yee6s11lzBHX4JBrnPruYQHUiDYLlypyZVVhnvR4STy62ud751QdX
         PIsAShuS+anhPfK+jPKPCDV/PDejjtvyI+Q1kC3gfy+DyGDCfKm67s1vBtjLmFJd8h3j
         Q3bg==
X-Forwarded-Encrypted: i=1; AL+hErGDrnTadORQbHzzbdpOFB4w8uaBHDpWPFQUMiWi/8DIzttm1h3P4pnNQA2AJBAvZUsC7jFCSfVU4qgyVEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeiYxdOi2DMgca+XL7+kEI+JiSiVCSB9DfLahORmb1K+7dUYBH
	6n9i8CThjsxCjlEPUjgfYlPLpo5s2lkmMm0kjr5oQ3WWg8jS28W28w18+UC/4mQT
X-Gm-Gg: AZFdTZe/K/w9TM4Rk2CbHFt5uijD6HRsHJVcff/c5i1dffynVNKVomojojYZqRjcjZV
	20f0GO4kM11ApL+zfpFq7qjGO+MB4v8zy+N7k4JLNtQJkwvdtiArdUMuLQSDYLg1vLXIuzS4Unn
	p61Eipa7C8jwWCj4xjaHtcUHGsd+cCnRE0e9GATWeh/d8XTy0wZVk/3L5867WzF4Zc2YIjIe8FN
	cCIgYKp+Vg4snSy/xLg+Q8hPqykzJgSMZgY4X5tZORONf8mJ4OYHHhGxgSrNN0sN97Fs+7n7/df
	4wcJuACAP12S/JmpsDA93c6HJ+VTRT56Du+GJW53s6qNDkPksmlviVkZjybD0PaZnkDqQRjpSmB
	nuzqAkRSJ8iic7c5NVh9TI57d+uGVyppxf8fkuxG46G8sIct/7zXEK/fmYsbno5JupzJxOv03jP
	CLYC0Gu7LB9JHC+0zT6ItURqs5RjRS6N2d5rsX4y3bFEFROpl3COm4JFdvsoGQesfxwFdUOxxR/
	hvgliCJTKefIvK3qycs3GJy7NJIjJ7ab3KVkG1BsoaQTZz3KTH8hqhoJcz7w/iZUC8eWcl0u5bh
	QSvZn9LMgyowyFBwIp2E5NIeBvjjbrfXOlLAGjZGskOU4XCD6UHtDtv5bWMRU8oetRwUbcw5suJ
	r0kf5RDNUD6u1Yi548gh7Jq8rjOMwtGw1xRbIJG/tXuA0b9Ja/MLuE4U1eldA4IZHKlWgqCmAMT
	4o4ydLBxA=
X-Received: by 2002:a05:701a:cc8c:20b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b8ebdf260emr3446930c88.5.1797451336084;
        Wed, 16 Dec 2026 12:02:16 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.02.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:02:15 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit
Date: Wed, 16 Dec 2026 12:01:45 -0800
Message-ID: <20261216200145.99303-3-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216200145.99303-1-alizademhdi@gmail.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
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

Since commit a3a81d247651 ("bpf: Cancel special fields on map value
recycle"), deleting an element of a preallocated hash map no longer
frees its kptrs. free_htab_elem() only cancels timer, workqueue and
task_work fields, and the element goes back on the free list with its
kptrs still attached.

cgv_node_stash is such a map. fcg_cgroup_exit() deletes the cgroup's
element without taking the node out, and the node is still there
whenever the cgroup isn't on cgv_tree. A later fcg_cgroup_init() that
gets the recycled element finds that node, and flatcg exits. On Linux
7.3:

  scx_bpf_error (scx_flatcg.bpf.c:901: unexpected !NULL cgv_node stash)

Creating and removing empty cgroups, with the cpu controller enabled at
the root, is enough to trigger it:

  i=0; while :; do mkdir /sys/fs/cgroup/t$i; rmdir /sys/fs/cgroup/t$i
                   i=$((i + 1)); sleep 0.02; done

stopped flatcg on the sixth cycle in four of four runs. With this
change, the loop ran for 60 s (about 2,160 cycles) in each of three
runs without an error.

Take the node out of the stash and free it in fcg_cgroup_exit() before
deleting the element. Also drop a node found in a fresh element in
fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
put a node back into the element right after fcg_cgroup_exit() deleted
it, which the commit above mentions as parallel users recreating freed
fields.

Fixes: a3a81d247651 ("bpf: Cancel special fields on map value recycle")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index e08b73fb02..02b5658685 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -899,17 +899,19 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
 	cgv_node->cgid = cgid;
 	cgv_node->cvtime = cvtime_now;
 
+	/*
+	 * A recycled stash element can still hold a node. Deleting a
+	 * preallocated hash map element does not free its kptrs, and a
+	 * dispatcher can put a node back into an element right after
+	 * fcg_cgroup_exit() deleted it. Such a node belongs to a removed
+	 * cgroup and is on no tree. Drop it.
+	 */
 	cgv_node = bpf_kptr_xchg(&stash->node, cgv_node);
-	if (cgv_node) {
-		scx_bpf_error("unexpected !NULL cgv_node stash");
-		ret = -EBUSY;
-		goto err_drop;
-	}
+	if (cgv_node)
+		bpf_obj_drop(cgv_node);
 
 	return 0;
 
-err_drop:
-	bpf_obj_drop(cgv_node);
 err_del_cgv_node:
 	bpf_map_delete_elem(&cgv_node_stash, &cgid);
 err_destroy_dsq:
@@ -919,8 +921,21 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
 
 void BPF_STRUCT_OPS(fcg_cgroup_exit, struct cgroup *cgrp)
 {
+	struct cgv_node_stash *stash;
+	struct cgv_node *cgv_node;
 	u64 cgid = cgrp->kn->id;
 
+	/*
+	 * Deleting the stash element doesn't free the node it holds. The
+	 * element is recycled with the node still attached. Free it here.
+	 */
+	stash = bpf_map_lookup_elem(&cgv_node_stash, &cgid);
+	if (stash) {
+		cgv_node = bpf_kptr_xchg(&stash->node, NULL);
+		if (cgv_node)
+			bpf_obj_drop(cgv_node);
+	}
+
 	/*
 	 * For now, there's no way find and remove the cgv_node if it's on the
 	 * cgv_tree. Let's drain them in the dispatch path as they get popped
-- 
2.43.0

