Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006905;
	b=ErTT12bJgpE2J2G3oj92Lth7MaGwIImZ5tVwznujTHbGsHAi8raaDplhqT/e6SdhZgQQ
	 r2X9BKe4aLmhgWnq/ggi9StwrfUN7F4Cf78/5gUZ8VO7ZVDmUg4qI2E3H5UK9c2xovmRv
	 AB+NEGhLA4zgIfaL67haFGW0tdeTjTOyLt8jslozE9fkXJ7a1uMLH/D0t8RdCD5RPjKtP
	 nWpKIydv43huFkbqOZoW0tg6gYixpecqQA3DjFIFfczt6/GNhOLvMq2EU0Xs1/B7is91g
	 sx0odW4QO6JYbRUEPjY1pRGFUjv+PgtyaAdj0dSlH2e7z87/oJnlGsqu+A3IaloKmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
	b=0Cirlq73LKWCA/p0Q5+lnPvFrlZV27AsCJ6O5vUj6lEoHe8eK82qbkfJJ8UjJ7pi1CRH
	 22z6mD/gdIYYmpAmWQC8o0W2V1DBEnyfwftJvEqMGvj+LVOp/zf12jlI6RWtiFK5LaGgw
	 ZfNGA7V01FVn3gj+es8+JSS4v6r4uswhddG0wsZFtqH1siod4RpUCgQAe1j3cC50/PGkW
	 EyW/z43DZo2lAAfVZ2G/zOPq5Kq0enlxTuO9X7S+69XEOVs37WqwfqCrAWgAp8lLW6kyk
	 fW7X4LiyEMjOeG9cI9hQ3vkz6Hmf0XzTd1u3SuE/ypVP6wub8HpPWxGcgFBUYbY8pYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reEN0tCr;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770A0606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770A0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reEN0tCr
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70059e4dab6so456530eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006904; x=1797611704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
        b=reEN0tCrH/9OUJsqar/nVBHCWCewZQ2/M7QxC36zGDSuhwX4tm+dB+3te781Q04czC
         4ZrOEXRaCr+DSnXUWiGavzPhjkY7hJ1Q7+z5kT9v2AhTklFfaO/SNm3cOeuJ2Ea4YGDC
         Nd707dEu1zLMAnsjqeM4jQQhnKZ2ipCEAkFl0FBzYZRmtSUegGx6qRDmZ90Is9dTtX9x
         2Q06wOWvkEHo7zCTgDJS41ZuZMlpQteQMQKqWLHUnzNn09aWgXZR9+NsZrIdbrKsJlTR
         NeccUGFIEgTnJAdLn8fg0ud+M/DEdtOEZ9gh2vFKUMP5E5HNztOMN04QY3U5NNHppZ/B
         /g5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006904; x=1797611704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
        b=qksSWtp04v3XHrDIFTtZu3lAPaxZS7awVVKBP1jqEhMvYuz4vTzNHyuP6VjO5y4Y90
         XUviJlEQCmUvwI7gwlZjdq1N/mZ7T+qwMl6Q80w6YWfPe5QaYbsqSXew0utoMtcCXpeO
         juFPgJ8LZ1GaX4C8cSWadfRnD1ehsRF9SIMlhTZbHL6e3p++1TMVnuE8uutmvG3BjKED
         73GzEcD0wxXcTF/dIpuu/X3iOq8esApeNAJv1RxbRJY6Pndn8r7PesM+zgvyhKs+yQ7W
         I3j44mhqjxH5vMjMLWkTkj62/Zdi/a/kT5h7rmrvhdT+EJjuoq8HwE0ZKH1nntZ3P74p
         kx3g==
X-Forwarded-Encrypted: i=1; AL+hErEMZB6W6YoNjkxyInvIBkr+4h67sS54xu+mI0c7qvrARPSB40sCfslWvtH6iCCYEVpIN6QaxagyaB4kwlA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VmbNaCwY68Sg6SQkdmpBhvIRSBx6e1DUSmgZotybc/fuisvZ1
	3ZpJC2/peK0DrefIywOpSe4lwIWqmtpCp1iycTagCDpjpLcCxS6RB8/3
X-Gm-Gg: AZFdTZfWJEvMYwHovJG+I7Q/DDdmJPggT1mFiRlEphzYueItjZLiZQBbsH85S0mIDED
	4bHxb4nmI/hVSgF6CEKMXH4Q9+586hDMbW5kezNHr51dURAD/4xdD0zmfPGyncEqvS5GmE+WnOw
	KMDCxViDox8zJTMuCuFgxPdKaw/fvSZR4g06irZvMwwl7Ml4iSIkpS6ptjFN4XKBoGCbg3R9fJm
	85fXUZo1cCYIJAURKPEoBJYlOmhomxD1wk3Mk6szB+gVIt/fcmsnPC5CcF+WLgYLqiOjGaWcBWU
	p2LU40ljlb+qkI7QnCWF4t/aVYKvb3OZihfOZWdAlwuZn4oACp9vJdV0xhwRfcQSMuRZK6qzk8N
	+xI7CplpWypF7jTdtp9jA7/vELUIA4/ilnrC8PLAq1+iVSHCXDvFRBj1KQZdgWx0I4ZS/u54PZh
	sm51OVLeCgFTuRwWBQy27lcoBGTrAsLzny1NLVrAlsWyZ4ci9yB23Df7ISaZoLeiOupf8I45Cuv
	Yorx8tUrVYPNu16VZZr4jqUxyOTcZssp9ms6CiTjDiy7Aid6tU/kg6auhJTmugvae076NJoZqfn
	1LMQvHMUFAuWd6x9Ekfd+H1IfJtYN9HqGbVDRkzZFrymfph+GikElJ3adE5b9GA98AjAs7nqxdu
	g5965XA==
X-Received: by 2002:a05:6820:1889:b0:71b:7a02:9597 with SMTP id 006d021491bc7-71c4cf62d7emr2338260eaf.50.1797006904341;
        Fri, 11 Dec 2026 08:35:04 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:17::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadd209bb8sm2378070fac.5.2026.12.11.08.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:04 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v10 7/7] mm/memcontrol: restrict memory stock to leaf cgroups on v2
Date: Fri, 11 Dec 2026 08:34:54 -0800
Message-ID: <20261211163455.2088401-8-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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

In the old memcg_stock world, non-leaf cgroups in cgroup v2 usually did
not get directly charged, since new processes can only live in leaf
cgroups. This meant that stocking was usually only for leaf cgroups.

In the new page_counter_stock world, stock belongs to each page_counter.
To prevent unused stock from accumulating in non-leaf cgroups, prevent
stock refills on cgroups once they have children, and schedule drains on
non-isolated CPUs that stock the parent. When the parent becomes a leaf
again, re-enable stock.

CPUs that are not drained because they are isolated or because there was
a race with a refill may keep a stale slot for the parent. This is OK,
since the slot is never consumed or refilled, and will eventually get
drained like any other stale stock through stock eviction or draining.

One behavioral change is that processes that do charge directly to
interior cgroups now do not stock. Reparented objcgs or swap-in
charges used to refill and leave stock in non-leaf cgroups, but we drop
this in favor of not stranding unusable charges in parent cgroups.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 5f05a268c7144..c2cc014e107bf 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2231,6 +2231,44 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
 		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
 }
 
+static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
+{
+	struct page_counter_stock_pcp __percpu *stock = memcg->memory.stock;
+	int cpu, curcpu;
+
+	if (!stock)
+		return;
+
+	WRITE_ONCE(memcg->memory.stock, NULL);
+	migrate_disable();
+	curcpu = smp_processor_id();
+	for_each_online_cpu(cpu)
+		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
+	migrate_enable();
+}
+
+/*
+ * Called when a child's memory css goes offline. @memcg is a leaf again once
+ * it has no live children, or once memory is disabled for them. Both are
+ * updated before the child's ->css_offline() runs.
+ */
+static void mem_cgroup_enable_stock(struct mem_cgroup *memcg)
+{
+	struct cgroup *cgrp = memcg->css.cgroup;
+
+	lockdep_assert_held(&cgroup_mutex);
+
+	if (memcg->memory.stock || mem_cgroup_is_root(memcg) ||
+	    css_is_dying(&memcg->css))
+		return;
+
+	if (cgrp->nr_descendants &&
+	    (cgrp->subtree_ss_mask & BIT(memory_cgrp_id)))
+		return;
+
+	WRITE_ONCE(memcg->memory.stock, &memory_stock);
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
@@ -4350,6 +4388,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 	 */
 	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
 
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
+
 	return 0;
 free_objcg:
 	for_each_node(nid) {
@@ -4402,6 +4443,9 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
 	drain_all_stock(memcg);
 
 	mem_cgroup_private_id_kill(memcg);
+
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_enable_stock(parent_mem_cgroup(memcg));
 }
 
 static void mem_cgroup_css_released(struct cgroup_subsys_state *css)
-- 
2.53.1-Meta

