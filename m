Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711380;
	b=Ofp2rEXei4HJaa9ytZ07QNZyk7v9pqmeinYWLaJKGGf0Bwqp9//kzvK8nEDfsfBoCbrQ
	 lNao73jiuh+B8mhobwKhCEO2wp2+OQ6EHqRpuPZOxyLD4DOhn/emLYur3qDDNcJApgQjI
	 75Gbt5ry43hQL1aomjfjogdCvlnA8tiKU9Jk5Iz9zD25qYUlZjBX2rCBmtFNyUdQzo+Dj
	 uM0inzmjyX08rya9czn8VSuI4G0jsVhRuQvQs24fIw5OC/t2VvT/o/inzQnwUFUf/Zola
	 zlHNJMyiQy0d6dNabvERI2xpwxcPaix29SJwMIKRfob7TcYCFI6vkpox8S2+TzTnPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AbvI0YJMXSoy0kVdqB5cgUh+U6i+d/3Yn9G2vRcOa0I=;
	b=0W2l0T13tV6DmFNIxCHv82PSkDMoHFKbAlIdHqDapPR5NN9/lrs+zbe5JAPW+N4pq1uq
	 OAdQbhJrzrgs/0XrKH45AZzm2dCjtzST0xPSSBlykkfsrJq7fukGcpjmHN2SIGxkYw4ro
	 nL/WJeXEzvW+SvOgQcoU8usUsMyFhIMBw4sA/fhSFT4X9a+lkFhJ+JIRUbzLR7n3Hk28Q
	 EnbrNZHHA75lNy1cEMObqxFuZ473RcOTagydRpYxlRPQk00b9v24sUPUwzxiMNDY8zt5O
	 TZm4rcH4qW0OlPKLFRCLKOjkc4ojnbdGIUAc6nbhrTBAqjtgiOmcsrNfRBi17AbNqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hari.dev;
	spf=none smtp.mailfrom=hari.dev;
	dkim=pass header.d=hari.dev header.i=@hari.dev header.a=rsa-sha256 header.s=google header.b=IyEnAxqv;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85B0606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hari.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=hari.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hari.dev header.i=@hari.dev header.a=rsa-sha256 header.s=google header.b=IyEnAxqv
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so30022135e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hari.dev; s=google; t=1797711378; x=1798316178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AbvI0YJMXSoy0kVdqB5cgUh+U6i+d/3Yn9G2vRcOa0I=;
        b=IyEnAxqvym3AD+rhG56mIZiD08/MHx4Bo8igQ4+fa2IP+l1d7tQkLNpfKJlrGvAiSb
         oNqy2TIIxABTMj3M2ZBTM0hyHUOm6p2hQio8XduzcvH9kjeteE3iKJRH7IkmX1feQBAt
         KZJKHXUNMmyh2Sc0KKbM2xRXRtrRzAr9zf54A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711378; x=1798316178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AbvI0YJMXSoy0kVdqB5cgUh+U6i+d/3Yn9G2vRcOa0I=;
        b=P3/2kAcYTFnLkuC9M+SlXK4izYmR/G7MiO+nXHPeXxcrqLw/fA5P7+6QZJqnrmmrHG
         4eVaDCEgi9TRFNGt1KJ5KjZfRyXjb1lFvDdTg1eqStVOzbOyLIBILeeAB6lMQ7UtfPO6
         G8/yU9+ULAzgsCaUiT6Cs2to1BXVOK100dF4d+k+37Y1UIz1m8WUjSinx0CyLIgjyVzP
         PSeMLwuQyMGl93MjTLOn4N0C3igDm040U6l2Ew6u9ZbOJA9TkdE11qOD+RIN6UHT99vX
         u4cPaeAGm/wtj01wUZbg6yivwomYk1pPXKcRkkIaomGCuS4kyuQO8vhITEnR/2z6/GwB
         GHGA==
X-Forwarded-Encrypted: i=1; AL+hErGTnhFXnhQwQl+mAmFZoQBl+Opl9UZhBJzxBba5zEtLB/fTyZdRwzbHRTTxrw6OqEDqKlC3lpJxlPau4i0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDEk1DYeCRxKwZf5/va034erJQPdwDdt3nhrSbURmnap62Fo6S
	k7LIYL9bw3agH+DyfoW5JT9WBrT+AMSnamBhIEKoxdfXnvOu8Y92xfv3041GJb1CpQY=
X-Gm-Gg: AZFdTZdlzB8LUQWhdKy7pd+C5/juH6FUiYGljzzmpbtX5IwIJQ22tXTt7tPSE6dM1M+
	Ag8Ydw9mPdVik+PGTFjzR/jq7zgrn4RjgSrsvpR8r5HKATMAdSp5WZYWKkTWqLwe8aXqogsdfAi
	o+Poo0RDZx2iuxZCAENkm66XWxAVqHEmvPZ5FC4c6vHHjp8IvTH7dVXdkrqhUpddypX4niUfwpj
	Vyucj5fhKbn9YPDHFty2Cx5pLqZMtv4PnJFDki5pbpai3+ma3Ly9K8qsqdtxwxMoewHF0xYfWhH
	Oipy6RljVXbroMW5KHBLejRv9S71noY0ldsh22trOCmDqv1TDB7NpGo0ZH150HTvEh6fzh3est/
	91W0bN2kRojaWcAAYQzYe8l2rYV2HULJPaVT+UlJsIq0in1TnVIHa/CevNGVuUpFQr/XvkzNWS6
	SH9q3Q6POQsTXoCvKcHrspamSir/YiTJXx9TcDS7WvEZa2AqjceHeB877OKHUKrIFkdUIYjqqia
	9NHyHgoZAgNyM52XaaZRqRgzqaTpdf15l6Om7lW/H8yxE1vn7r7gJqUJqJRkXHiuwIGCmZEbgzW
	r8AxIbG2ajVBXpy3hrMgMM2o2PuKdTiSGY3EDqL9KxTapzvoR8nMdv5I/1B+4i6eMJQj8+NZikI
	ybzqq4cPBGAmlhZJ96SCs9S7LpJaXznuQnNI08RMbg2QRCQ==
X-Received: by 2002:a05:600c:3e0c:b0:4bd:99d8:28ec with SMTP id 5b1f17b1804b1-4bdb28b5f97mr45181755e9.14.1797711378043;
        Sat, 19 Dec 2026 12:16:18 -0800 (PST)
Received: from dev-server.fox-bleak.ts.net (lewi-26-b2-v4wan-175340-cust134.vm4.cable.virginm.net. [82.15.155.135])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm94026015e9.5.2026.12.19.12.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:16:16 -0800 (PST)
From: Hari Kulendran <me@hari.dev>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] cgroup/rstat: unlink from the updated list in O(1)
Date: Sat, 19 Dec 2026 20:16:15 +0000
Message-ID: <20261219201615.4031644-1-me@hari.dev>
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

Releasing a cgroup can hold cgroup_mutex for tens of milliseconds when
its parent has many children that have run. On a host with 128 possible
CPUs creating and removing around 16 cgroups a second under one parent,
release took 22 ms on average (7 us on 6.1), and cgroup operations
waiting for cgroup_mutex reached a p99 of 320-410 ms.

css_release_work_fn() flushes the cgroup's base stats under
cgroup_mutex, which unlinks it from the parent's per-cpu updated_children
list by walking that list from the head, on every possible CPU. The
memcg periodic flush used to drain these lists every 2 seconds, but
since commit 5da3bfa029d6 ("cgroup: use separate rstat trees for each
subsystem") base stats have their own tree, so a child that has run
stays listed until an ancestor's cpu.stat is read or it is released.

Add a pprev-style back link so the unlink is O(1). On a 64-CPU machine,
releasing 5,000 children that have each run on every CPU goes from
10-34 s to 0.2 s. This costs one pointer per possible CPU for each css
using rstat, 1 KiB per css on the host above. Reading cpu.stat is no
slower.

Fixes: 5da3bfa029d6 ("cgroup: use separate rstat trees for each subsystem")
Signed-off-by: Hari Kulendran <me@hari.dev>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
Assisted-by: Claude:claude-fable-5-2 [Claude Code]
---
 include/linux/cgroup-defs.h | 11 +++++--
 kernel/cgroup/rstat.c       | 60 ++++++++++++++++++++++++++++---------
 2 files changed, 55 insertions(+), 16 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a07..26f4272ed4f0 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -407,8 +407,8 @@ struct cgroup_base_stat {
  * become very expensive.  By propagating selectively, increasing reading
  * frequency decreases the cost of each read.
  *
- * This struct hosts both the fields which implement the above -
- * updated_children and updated_next.
+ * This struct hosts the fields which implement the above -
+ * updated_children, updated_next and updated_pprev.
  */
 struct css_rstat_cpu {
 	/*
@@ -418,6 +418,13 @@ struct css_rstat_cpu {
 	 */
 	struct cgroup_subsys_state *updated_children;
 	struct cgroup_subsys_state *updated_next;	/* NULL if not on the list */
+	/*
+	 * Address of the pointer which points to this css on the list: the
+	 * parent's ->updated_children or the previous sibling's
+	 * ->updated_next. Only valid while ->updated_next is not NULL and
+	 * the css has a parent. Allows unlinking without walking the list.
+	 */
+	struct cgroup_subsys_state **updated_pprev;
 
 	struct llist_node lnode;		/* lockless list for update */
 	struct cgroup_subsys_state *owner;	/* back pointer */
diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index d72fe721cea0..949da10882b0 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -141,6 +141,7 @@ static void __css_process_update_tree(struct cgroup_subsys_state *css, int cpu)
 	while (true) {
 		struct css_rstat_cpu *rstatc = css_rstat_cpu(css, cpu);
 		struct cgroup_subsys_state *parent = css->parent;
+		struct cgroup_subsys_state *next;
 		struct css_rstat_cpu *prstatc;
 
 		/*
@@ -156,8 +157,17 @@ static void __css_process_update_tree(struct cgroup_subsys_state *css, int cpu)
 			break;
 		}
 
+		/*
+		 * Insert at the head. The old head, if any, is now pointed
+		 * to by @css, so update its back link.
+		 */
 		prstatc = css_rstat_cpu(parent, cpu);
-		rstatc->updated_next = prstatc->updated_children;
+		next = prstatc->updated_children;
+		if (next != parent)
+			css_rstat_cpu(next, cpu)->updated_pprev =
+				&rstatc->updated_next;
+		rstatc->updated_next = next;
+		rstatc->updated_pprev = &prstatc->updated_children;
 		prstatc->updated_children = css;
 
 		css = parent;
@@ -257,6 +267,10 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 				grandchild->rstat_flush_next = ghead;
 				ghead = grandchild;
 			}
+			/*
+			 * The whole sibling list is consumed, so there is
+			 * no need to fix up ->updated_pprev of the others.
+			 */
 			child = crstatc->updated_next;
 			crstatc->updated_next = NULL;
 		}
@@ -270,6 +284,24 @@ static struct cgroup_subsys_state *css_rstat_push_children(
 	return head;
 }
 
+/*
+ * Find the pointer to @root on @parent's updated_children list by walking it.
+ * Only used if ->updated_pprev turns out to be inconsistent.
+ */
+static struct cgroup_subsys_state **
+css_rstat_find_pprev(struct cgroup_subsys_state *root,
+		     struct cgroup_subsys_state *parent, int cpu)
+{
+	struct cgroup_subsys_state **nextp;
+
+	nextp = &css_rstat_cpu(parent, cpu)->updated_children;
+	while (*nextp != root) {
+		WARN_ON_ONCE(*nextp == parent);
+		nextp = &css_rstat_cpu(*nextp, cpu)->updated_next;
+	}
+	return nextp;
+}
+
 /**
  * css_rstat_updated_list - build a list of updated css's to be flushed
  * @root: root of the css subtree to traverse
@@ -287,6 +319,7 @@ static struct cgroup_subsys_state *css_rstat_push_children(
  * child css's if not empty. Whereas updated_next is like a sibling link
  * within the children list and terminated by the parent css. An exception
  * here is the css root whose updated_next can be self terminated.
+ * updated_pprev is the back link which makes unlinking @root O(1).
  */
 static struct cgroup_subsys_state *css_rstat_updated_list(
 		struct cgroup_subsys_state *root, int cpu)
@@ -301,24 +334,23 @@ static struct cgroup_subsys_state *css_rstat_updated_list(
 		return NULL;
 
 	/*
-	 * Unlink @root from its parent. As the updated_children list is
-	 * singly linked, we have to walk it to find the removal point.
+	 * Unlink @root from its parent. ->updated_pprev points at whatever
+	 * points at @root, the parent's ->updated_children or the previous
+	 * sibling's ->updated_next, so this doesn't have to walk the list,
+	 * which can be long if base stats of the siblings are seldom read.
 	 */
 	parent = root->parent;
 	if (parent) {
-		struct css_rstat_cpu *prstatc;
-		struct cgroup_subsys_state **nextp;
+		struct cgroup_subsys_state **pprev = rstatc->updated_pprev;
+		struct cgroup_subsys_state *next = rstatc->updated_next;
 
-		prstatc = css_rstat_cpu(parent, cpu);
-		nextp = &prstatc->updated_children;
-		while (*nextp != root) {
-			struct css_rstat_cpu *nrstatc;
+		/* Should never happen, but don't write through a bad link */
+		if (WARN_ON_ONCE(!pprev || *pprev != root))
+			pprev = css_rstat_find_pprev(root, parent, cpu);
 
-			nrstatc = css_rstat_cpu(*nextp, cpu);
-			WARN_ON_ONCE(*nextp == parent);
-			nextp = &nrstatc->updated_next;
-		}
-		*nextp = rstatc->updated_next;
+		*pprev = next;
+		if (next != parent)
+			css_rstat_cpu(next, cpu)->updated_pprev = pprev;
 	}
 
 	rstatc->updated_next = NULL;

base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.43.0

