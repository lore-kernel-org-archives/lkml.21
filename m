Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333445;
	b=I7+Ksgg4OUZZuSRt2fi7aoFTbSD31wRylqVfXLjUNUKUH8d/1efU06EkIkFwtfTD9H6s
	 C+KTEqGX2g8uK3sBkT3OGrNfDYyTmxUFenlW3uaRTmHh7dsvX/Ka+hVBUORirBF2greXk
	 2ap+L5mKJaBGSOMFiiBpeYOkj2OjPS/qDi1CC1ecWyRyRAoJgbxCyIHGZcicGN+bAKJgx
	 ZTuX3T77+jcZeHJ2Eo3hUyla51QjrF4+MSnW4KGDbQhkKvilbXpCZTbdHd0DyJcrNAkj0
	 CEzlvgKMfYQ5U9LHMuDInpxCCT5749I+kHjo4tx0jpuZk20wVFqD/IqlrYrzikdLmiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
	b=Sj5rXWPXkHh7sx4VfNs9NIPjhXJp9prD0gO4ylLTNvqho9WMTAKRr115onfAr2crmoDh
	 mG0ExKQ2vMLzJNHwi8L1YeQBAFY+eNoKV56X8Rhxwsfy1s0OFoIMxLPIEDEb8hxP98tR1
	 kXysYvrPhbiC+H1LSq0JY+hsPZkyp/cVesSULYWPaEuCmOYrZPdlHyRuynPxGRbkFX4QX
	 CJz+OeO1Lu9cEdXgrWgqXMQ2zL0hH3mqARACJdeTd+eHQIQsrmMu56u9C60t3jfgwodUx
	 k7PS9KQ0PxFfajKfLIjy7H8TZs0OnGvRDoLdaL4SGaW/fexRtM8vxextU7JWhDqzIfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYtjTnJP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D699C606A68F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D699C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYtjTnJP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso9321492eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333444; x=1798938244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
        b=RYtjTnJPiGSoNUxUYM/+Aoig2eJhrJNlVCHFsCoCccbalPUiF0RWGpB9qCn7ZxSidq
         KRJvxtHGT1U8dlhkd8xssu6gZuqAADDKh7du2MSqT1v7NInG5DERxoS7qhfJhur4aODa
         ikwYgecYMD3uK1hPDWFKHmxNbNyrYFTqddX0YGw55nnLQE6L+7t/xPPMS23c+CbyqVAI
         gcfZI3gJegodVEm02dd2MLzd0Cgyee2IBtRyPEJ0WETEi4jfO31r9bO4eFBtK1JeYbGq
         6iqj+zLDyOdIA843ih5boRIVmtp4QUmJQuiqxtF189xQSmZGG86vTkZBLhgB4yowU7dm
         thrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333444; x=1798938244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
        b=UAa1CvTh+bJQu+lJ7el8CaMQ4JY7tl47CiZA7uzqRTmuRZ8MmYsjxYsEcXyuCc6KnR
         M/d9JkT0BweS0J955Jx//U/iP69S8ghaEpOA8XaWgkGTDLWZPAyWcntDcJfTbf/dzox/
         DenVf7a0PWg4uCUix6OjZ15IU3jS22+VZXj0+1G/fvYIsS2xUXFFJKJV7pEDGbpWcBN3
         JaFDgUVXIqg0TkeYiZDsrfvEAmNelNWdKhXWr6kIyj1MY+4VT8yRQvuodXjpn1bo89p3
         XxijaGDdCI+QTTdeVdkblaD8zFLSHHc+HNotclX7/EY7/D6dO6WRS8TIxAtnynNb1kYg
         IC9w==
X-Forwarded-Encrypted: i=1; AL+hErE2FBA8IR5njOV4+rkPgv6xbUuCQfN4prjwhLl3ohU55E7WFu+YE3O4KE7+boKcIaqr4d6ehPgqEWREDCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1BodX4Srby54niNytzDIlxewgQA0YZjb9hAR9p50RUHzFP+VC
	wSQ7TQgO3kI2tff9KIChsIiE//Fs/w3jGq5xA+1+3yxjT8QRZNgOhqZB
X-Gm-Gg: AZFdTZe2jvusu1NEbTZihD8p4FbaLLgXjz1iK9hTMdUhSts/TuqbUZnRu6LVm2eTIrO
	LtZmb6zqaubHa/FHmGzHSSwZAbq3BWg9CG8t9ZWUO+wFNYHESch2Mg3BD3oGul4fuyTV39C37cB
	XemCoY8w9cAZ19zg4B/U77DomIZAqbLCus4wNq6eP1aVCXc8C3+SjGK8+alEbk8/VH4fvnwxZkO
	vH0DY2dwIrOdo8Wa2NHg8EY5Cr61wUCzT91Zp+gH1I6f6L+wbUm7Lov2rO7YONTY+ym8O8P2497
	aDeumwT9sTM6OPGvPRiZ9Y/LHpj0FR36ddQkJmuH/uYgmJXvB2rHFn0FoXz/wuByl7w3pyi4gVl
	EdOeABDi6C7BbSK6MBTGqpKvT0RpRN7HedTJmEJFe1fcnhoeEuLPEfCmr3cNFCkgsPlK5oBlNcY
	OjpHfclBsqvOfCrvfLs1b9AYggbIDHzdncAk/E63GQ7rpT0J2YD3B2dMs6PxuCQ5yr5gn8nQyqk
	kxb7i0XwdEfWs2ktKPoPxHbL1aIjKE4U0VQFhHLoB5cFZoVxUhZBWjcsnTxw+ivmS60X7l8IJ1B
	1UbgT98oe4ihD/31tfiCk8ZWjSq8hwKAdSz4IlcvDMn8jtzg9WFyZiM75W5546y5MnqTdjBPl9s
	0lgSWMspel1DEnAm3KXLddwphgNWMu0MXk8j1
X-Received: by 2002:a05:701a:8149:20b0:1b7:796b:290a with SMTP id a92af1059eb24-1c9b3831faemr13355421c88.1.1798333443882;
        Sat, 26 Dec 2026 17:04:03 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.04.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:04:03 -0800 (PST)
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
Subject: [PATCH v2 2/2] tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit
Date: Sat, 26 Dec 2026 17:03:57 -0800
Message-ID: <20261227010357.231-3-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227010357.231-1-alizademhdi@gmail.com>
References: <20261227010357.231-1-alizademhdi@gmail.com>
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

stopped flatcg in each of 17 runs, after 5 to 296 cycles. With this
change, the loop ran for 60 s (about 2,160 cycles) in each of three
runs without an error.

Turning the cpu controller of cgroups off and on again hits it at
once, as that runs fcg_cgroup_exit() and then fcg_cgroup_init() for
the same cgroups. With two busy loops in each of four child cgroups
of /sys/fs/cgroup/t,

  echo -cpu > /sys/fs/cgroup/t/cgroup.subtree_control
  echo +cpu > /sys/fs/cgroup/t/cgroup.subtree_control

stopped flatcg on the first try in two of two runs. With this change,
three runs of 30 tries each passed without an error.

Take the node out of the stash and free it in fcg_cgroup_exit() before
deleting the element. Also drop a node found in a fresh element in
fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
put a node back into the element after fcg_cgroup_exit() deleted it,
which the commit above mentions as parallel users recreating freed
fields.

This doesn't cover every reuse of an element. If another cgroup's
fcg_cgroup_init() installs its node before try_pick_next_cgroup() puts
the old one back, the dispatcher gets the new node and still reports
"unexpected !NULL cgv_node stash". That race predates the commit above.
The dispatcher, which runs with the rq lock held, has to stall between
scx_bpf_dsq_nr_queued() and the xchg until ops.cgroup_exit() has run
for the cgroup and another cgroup has been initialized in the recycled
element. ops.cgroup_exit() runs two RCU grace periods after the css is
killed, so the stall has to be long. Tao spotted the race in the code.
I could trigger it only with test code that keeps the cgroup on the
tree until its css is dying and then stalls the dispatcher there for
300 ms. Describe it in a comment there.

Fixes: a3a81d247651 ("bpf: Cancel special fields on map value recycle")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 37 ++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 9849306..29956d1 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -718,6 +718,14 @@ out_stash:
 		bpf_spin_unlock(&cgv_tree_lock);
 		stat_inc(FCG_STAT_PNC_RACE);
 	} else {
+		/*
+		 * If the cgroup is exiting, fcg_cgroup_exit() may already have
+		 * deleted @stash, and fcg_cgroup_init() may have reused it for
+		 * another cgroup and put that cgroup's node in it. The xchg
+		 * then returns that node and the error below triggers. The
+		 * window is narrow and flatcg is an example scheduler, so the
+		 * race is left alone.
+		 */
 		cgv_node = bpf_kptr_xchg(&stash->node, cgv_node);
 		if (cgv_node) {
 			scx_bpf_error("unexpected !NULL cgv_node stash");
@@ -898,17 +906,19 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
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
@@ -918,8 +928,21 @@ err_destroy_dsq:
 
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
