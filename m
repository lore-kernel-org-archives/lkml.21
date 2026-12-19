Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707767;
	b=nc1Kk+SuMDQrIH1tbmV07eC88qvSIQipKOiw3Zj+NKFkjgZkyQIy4Ob0ugfdWEDr2r0w
	 3iBdrjMix4R0Z040bqkxqEJzwjdBEdn8VWJ7SkEUFrHI8uEJwYzm582aUPUgi5Ql3LFIz
	 CAFP0qP5jORn+1u2FUqVMSdg+XRj+ffPdeMl8XrnfZU/1zCPKifkIO+hoWRHF1lixykTW
	 wUGSrNUKAQCMzHIgeADJ0bWXloHUSJs9CXhDRuH0VYswtH9qRptfMwTsBZ7tMFFnwJ5On
	 Bxi99YdYZsgZ+6POmf5z9HH8Q0MQGouEb7d8LN1e7YuzJTs46Bzqy3RqKgAn54KHi/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RzwLS2Mzm0QszW5rB7eEURStyNzmUWKdcSldsEtFzfo=;
	b=bF++3YegtqYJsq8BuVaG3ye4obROFAUsnW+AcmSxVZJiuTCFbkJRoax38rOk0LWwt5dy
	 0Bcw5Q/h4fqnOfH+Pi1cS3MA5i7eJp2VxUS7DTx69MW0md9cr4gT6cbhw0lc60WXsNyTN
	 vQmU6j0y4AEpbGhqv4fCT+dbpT1gsmq4kQthkJJEAbvTiecmCSzJZG+TYYJEGaoyRF5j7
	 4w6CJD5Yzxidetb3XKR1GvGruDDXtNL/1Nui0NGadXfy7878msIChXnTTVuIXoI1Wnkl5
	 4s97Pzc0qtdz/w/eGDSJu4Xr6wZfbkQeXwPX7AjuetqUCRtXSFeoLIAB5HgSPnF8SWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lWGEwef7;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F58606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F58606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lWGEwef7
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9247464b072so360536d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707766; x=1798312566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RzwLS2Mzm0QszW5rB7eEURStyNzmUWKdcSldsEtFzfo=;
        b=lWGEwef76CyfTSajWx3OiWQ3fCWOv3YxrYETEghgqVCQXBDtqgt5iAQxDnqyJuim14
         5kGtmJnRCoI6PRoFiXjxHH74yYY+1WtkNN3b/x+ZFowXvgGG9wQClK1iMrK35EJSJ2AZ
         wX/lGI4aqpFiHAip3lLbnHtqVr3glhLIUJg3OCgjq9NVIZKeolmlwQVfxUgfXvW37Jz6
         3pwq6iGXsuL/UIOMMRnHahbi4FuXf+qr76+WK1Qu9dKJpJxIvF208NzaHqjQLV3xjCfp
         TmVXWDlkwladwAx0E+dbxDUfLt8oH6YMnHwidYmFEO3VaZbBQrgrr/TuEYlu4jTM2vNQ
         dy2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707766; x=1798312566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzwLS2Mzm0QszW5rB7eEURStyNzmUWKdcSldsEtFzfo=;
        b=yhZBLbC3ENBbQrDdtuoA3i2Vsev2R2kJbkQ9BSAV0zHK+5n7Tx5dOfp4gZKxVz8C+z
         iG077aDxihBsy7k01vcNABQbrqGkWsBKWpeAm6s66lL4v4lvRvZIO/5oqPnPFl7C8wV+
         8WX56jPdbUVQQeZ4HNS8vTcEgvAlLFEcyUpFsnvRXpam3lnM18oC9rNDW94HKCK3f+92
         c6LQ873ye/FEj5IQ19krdAeq3U1BsMsfKr2CTNdok4B7kY2fkTycnQZJ77ozJZi+bhZv
         Q7V17wfTbmLl4bQql16CdYQoLpZsvvgBm30NTdiIZZA9Mi7hFKN9CCVBM2Gbf7HkXjNP
         XC2g==
X-Forwarded-Encrypted: i=1; AL+hErF9ZCVfAPs64HwWfgS++CR5b4s53ODY+Vg5aBUxuEf5ln2POO6InxeMH0ZDkNI8co/Teg8JLrPh9EZH5Nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg4+r7C+LSdlkE0uKSLFX/FwEryzTeRM7VVDCqCWO2Qqz+XGqU
	MM2OVoqzkf9XlAZiA6GCoth0NWrSNIJgsAJXtklpSYdRSZZw37v5+BfNKwN6Dn+XfpSF
X-Gm-Gg: AZFdTZdFhI4BzDNHEe4fm/pD6cPr82FPHgQqsG7DinQeKSfR3n8F3odP1M2bCZHJwJ4
	JZhM39WRtmkZWm+reN7aN1anPD62MKN9lpb3jtcFmktQ5WqAYEXyRM0qHCBqvFJkcpI/7gTFXe5
	BGZlklh+6WdqPN99P2z6KwCTrgBUcAibZcbd3xab01lbWPVoy3onl3aR3nH7BD/yrnDs38Q5iwF
	sfW/mXum0XifqFPA1+RmE5CTSrk3q5nfvnkjRId5kbwvZmN/1D9JVIIPlDxhhMiDGLe3MjJTdH3
	Q3Sb1A166YiDEuLhJgDx7K9Yb9Ky73W1W3nrTIlG80Nu1PPFnNMq8fQX4nZXZW+jAm9g/HRL9b+
	N58dx+2TQ6zCsEjk0/QhfY7kcheqtVjOitOzOgYtAVjZyMKverG9K5QxmzSq9RVT7rBWYNlMIVE
	tzpn4ElVueO4JXSYMqa7PAo6qahYzcZMmGh9uxTyK48OzJLJaBDk/INKWt0ZypgqaAYt7Tv72Lx
	nTep+umVSIbQgjJo0m2uVlNjEUJYYcrGuawQ9QBsy3lBxCL0E+rvQ/c7YjUd6PyTHTd5xkX6z7i
	HzlyNLYs3glv7kF66ciIykqyVN9o9JV5
X-Received: by 2002:a05:6214:301c:b0:924:3abd:ec8 with SMTP id 6a1803df08f44-9246eb562cfmr58475256d6.2.1797707765881;
        Sat, 19 Dec 2026 11:16:05 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15fadsm17892436d6.12.2026.12.19.11.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:05 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Vlad Buslov <vladbu@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/sched: cls_api: prevent tcf_block UAF on concurrent chain detach
Date: Sat, 19 Dec 2026 19:16:04 +0000
Message-ID: <20261219191604.112025-1-xy@heapracer.io>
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
Content-Transfer-Encoding: 7bit

In __tcf_block_put(), when refcount_dec_and_mutex_lock() drops the last
reference to a tcf_block and block->chain_list is non-empty, the caller
snapshots free_block as false, releases block->lock, and continues using
the block in tcf_block_remove(), tcf_block_offload_unbind(), and
tcf_block_flush_all_chains().

However, a concurrent RTNL-less chain detach (such as deferred action
teardown on tc_filter_wq calling free_tcf() -> tcf_chain_put_by_act() ->
tcf_chain_detach()) can remove the last chain from block->chain_list
while block->refcnt is already 0.  tcf_chain_detach() then sees
list_empty(&block->chain_list) and refcount_read(&block->refcnt) == 0,
returning true so that tcf_chain_destroy() -> tcf_block_destroy() frees
the tcf_block while __tcf_block_put() is still tearing it down.

This leads to a slab-use-after-free in __tcf_block_put() (for example in
tcf_block_offload_unbind() or tcf_block_flush_all_chains()).

Add a block->putting flag protected by block->lock.  When the last
reference holder in __tcf_block_put() sees a non-empty chain_list, set
block->putting = true before unlocking block->lock so any concurrent
tcf_chain_detach() defers destroying the block.  After
tcf_block_flush_all_chains() returns, re-acquire block->lock, clear
block->putting, and destroy the block directly if block->chain_list is
now empty; otherwise the last remaining chain detach will destroy it.

Testing and tooling disclosure:
This bug was found with AI-assisted static analysis (Kestrel) and
reproduced on an unmodified v7.4-rc7 KASAN kernel without fault
injection.  This final patch was built with W=1 (0 warnings) on v7.4-rc7
with KASAN, PROVE_LOCKING, DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled,
and verified in QEMU/KVM across 2,000 iterations of the private
unprivileged userns reproducer with no KASAN or lockdep warnings (kernel
selftests were not run).  The patch and changelog were drafted with AI
assistance and reviewed against all tcf_block/tcf_chain callers.  Per
Documentation/process/security-bugs.rst, the reproducer is omitted from
the public post and available privately to maintainers upon request.

Fixes: c266f64dbfa2 ("net: sched: protect block state with mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---

 include/net/sch_generic.h |  1 +
 net/sched/cls_api.c       | 18 +++++++++++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 1acaadb3e2cf..c0ac260616d6 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -499,6 +499,7 @@ struct tcf_block {
 	struct flow_block flow_block;
 	struct list_head owner_list;
 	bool keep_dst;
+	bool putting; /* protected by block->lock */
 	atomic_t useswcnt;
 	atomic_t offloadcnt; /* Number of oddloaded filters */
 	unsigned int nooffloaddevcnt; /* Number of devs unable to do offload */
diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..4e4b8903f3a5 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -565,7 +565,8 @@ static bool tcf_chain_detach(struct tcf_
 		block->chain0.chain = NULL;
 
 	if (list_empty(&block->chain_list) &&
-	    refcount_read(&block->refcnt) == 0)
+	    refcount_read(&block->refcnt) == 0 &&
+	    !block->putting)
 		return true;
 
 	return false;
@@ -1336,6 +1337,11 @@ static void __tcf_block_put(struct tcf_b
 		 */
 		bool free_block = list_empty(&block->chain_list);
 
+		/* Keep a concurrent tcf_chain_detach() from freeing the block
+		 * while __tcf_block_put() is still tearing it down.
+		 */
+		if (!free_block)
+			block->putting = true;
 		mutex_unlock(&block->lock);
 		if (tcf_block_shared(block))
 			tcf_block_remove(block, block->net);
@@ -1343,10 +1349,16 @@ static void __tcf_block_put(struct tcf_b
 		if (q)
 			tcf_block_offload_unbind(block, q, ei);
 
+		if (!free_block) {
+			tcf_block_flush_all_chains(block, rtnl_held);
+			mutex_lock(&block->lock);
+			block->putting = false;
+			free_block = list_empty(&block->chain_list);
+			mutex_unlock(&block->lock);
+		}
+
 		if (free_block)
 			tcf_block_destroy(block);
-		else
-			tcf_block_flush_all_chains(block, rtnl_held);
 	} else if (q) {
 		tcf_block_offload_unbind(block, q, ei);
 	}
