Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653194;
	b=KWDZzeFTeBftJGGX56i507rFD6O/iSlZYTZnMlcclI/xaK1eXbcT3pr0173DhsBlqKGQ
	 hDenl1vaJmV51dgYnp4JJiTiY50kFA/wr06DVa7KhMUCCP46z2SezVyaeiNmWq4ijoBQh
	 yG2KXQD4bZFpOw/FWY877XjI6H1mdxBoHmoxMGpCXhg2cVYrMHpti55jgkBSrZ8Cg5qeM
	 0GTa6EUEzQqrQGHYhfOUWVskJs96OGFyEf4loPuSmRnZBrZmRY8zqXsm9S3JMyNDRiVSM
	 sGVZ5DyaEMmkE5BaRRxmfv61puAnWw3axOT9eslma8+ITavY8xoyfsgBvkoJXPOvJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
	b=GjzdPLL0NRknPN2rFkCCL53hdYIORb7AyVLI1VQLL0b6YP9jnWjkL7vAVnljf+jKnGKO
	 1DwjTegvOKToE25h24YIV2VxrDA6tp033fSj1T2Y2VpHZgQjyFgNNJdKILqELrudFmQSQ
	 /dSaFIHu5B/29pkwtLsbnUhSSONoZb3qJiZhQ2YOnNWa1eHF57hn6KJB/77QsjGujuMZk
	 kMfOFxSnsb8xM+x56GeaAsFjQC2vcyZ7Wi9yc0+wk/QjP/9Wexp2TxCNjNtfG0guGzkMD
	 DIVvCX7tfZFJ0Jh3Ie/5hgZ6l034aOVkUo0xTC4BnA7D8XXOI/jsSN03onIzYWgg07Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deDeLWvG;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4643C606A6B1
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4643C606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deDeLWvG
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4f14642adb4so2051963b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653193; x=1797257993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
        b=deDeLWvGKjmzjkvSqVJ5b1Mzxvm1yEwkEyPhNEaeHfsud5wpGXztGaj714LVOBJURG
         xMVoP9E5AU9tDIQZioK+KomA9JWKaGNV2SrZBryyPj4jyzUE6iZE67KM6v0g3Ng//b5V
         bkQTJlqmhV/DOp7RQvfoxgyryhGN36heUfHPCRtSMMgZFZz2/kGxULIWYwBZ+1JmB9fu
         g2kAmjXnN44/KEWDLd11gWeYIlarePW+6WYvCeds7OsdgBEX4+9NAxPYCup86bGUk9KY
         tqxDJ3UHD0sT7u5zzVmym0naTKKGnVfq+765Y0pUVD7Y2Lpog9aGXX7BXG7aNOddMwk3
         bwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653193; x=1797257993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
        b=K/CdMfMzenwjQkxpkx5Y+0HAgQQsGzGqneoYrpZdXKipIeW4jHTEhzGTnC3fHxw25S
         GoXSPnBdF0lNPTloh3mLQfL0AzVT8xBalUDeC83/rOAofu6TfayDocMalFmhsSZNlsWJ
         mHDKo3gsIT890sHl4zgU+XJC+wDUmaam7Sce4/YzY9+LuYbKQ8bldg8TljzD37phbx/O
         Lbyacx68X4EnMOUSbfr0MhhEyJRgOYdflkZBTopVzQ3Bbpf0FnULAHVbflh8d4CHjXEC
         VzsvZIloKnrccQKFQE70CTfYRwWBkft+mtyCJ/kYK4o8xVNQgzE9O2gTP6OwwA5rWXzQ
         Hnsg==
X-Forwarded-Encrypted: i=1; AL+hErHYg4oXeywf66hczGGEgMsdL756d9Id3jyVcpBXCjMDpgLpIU8Ar0AfxKJ1ouNcziQ6PuiYpdXH1uPQpB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUo+tNmCzxj4kPEU68b0wyhaMasmfdF6fPCgpSP5sfr0deyvA7
	LyljSKPjoj0o2fjvleHq6icHI2bPcbSx0BYuXlKcatmH5PUR5vzTaqKlF0aJp0Vb
X-Gm-Gg: AZFdTZdP6lcKc+xTt1cRE6lVQQz4tiybwI436jYe419O9zNTkezWpkEPmeG6M6fFq+z
	J6CvANOc7Xfmqp810YjVq314nEdwH3oUCYKN1fmJPVrEa8Qhc5x0j8XDp33JoYiXThOztypa1aq
	/6/B/BXeyRYOFOMBzVfJt+11pyXSs+kPphxk+RYlTa5ixKCrUm9ssobt6sOUXL/gQ+ewHHgpw8n
	HHTXrYviZmL4PQjEqSnyOyBKKCjXYGaCeEV5uGSPbVG15LfDtVzML8SbM9GRWKjUm4WvTVX8SIv
	X59kGDFXDraWcagCu27fyX2VXkU1xZdOnwl3+zeiJxq3PDHEuxLgRpOnBRxs26g1uZhRP5J7NgC
	74nDY5gnl3XQs0WQYFoqpLmkl/nMUudSIAsvW4izeNN2bDdQCcAxuClrHbC4oLmBigpGVf4yCbv
	JV9UyO9M3GSF6diuzZzhB4D0JyfamKMCN/S6mHVl49m/guOgyCfOjMHk2P7uS/US7yhIkAj60JF
	oY/Hs0tymK1T9FmTrdyEFnimVGVJoqJLVFBV0osCpp2By2w7JaPvwlQuRI+8ephvXqOG5zKmWbS
	qrzwFEjUncl4zcAHT/o04qe32vODhkGKPtp7khD2mh/6MDN1+S5x15svbqSP
X-Received: by 2002:a05:6808:50a7:b0:4dd:18c7:544d with SMTP id 5614622812f47-57f207123bemr10263680b6e.31.1796653193228;
        Mon, 07 Dec 2026 06:19:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f4316d6sm7886083b6e.2.2026.12.07.06.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:52 -0800 (PST)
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
Subject: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to leaf cgroups on v2
Date: Mon,  7 Dec 2026 06:19:40 -0800
Message-ID: <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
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
cgroups. This meant that stocking was usuaully only for leaf cgroups.

In the new page_counter_stock world, stock belongs to each page_counter.
To prevent unused stock from accumulating in non-leaf cgroups, prevent
stock refills on cgroups once they have children, and schedule drains on
non-isolated CPUs that stock the parent.

CPUs that are not drained because they are isolated or because there was
a race with a refill may keep a stale slot for the parent. This is OK,
since the slot is never consumed or refilled, and will eventually get
drained like any other stale stock through stock eviction or draining.

One behavioral change is that processes that do charge directly to
interior cgroups now do not stock. Reparented objcgs or swap-in
charges used to refill and leave stock in non-leaf cgroups, but we drop
this in favor of not stranding unusable charges in parent cgroups.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a9f32e31369d5..ac7f67b535446 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2229,6 +2229,22 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
 		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
 }
 
+static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
+{
+	struct page_counter_stock_pcp __percpu *stock;
+	int cpu, curcpu;
+
+	stock = xchg(&memcg->memory.stock, NULL);
+	if (!stock)
+		return;
+
+	migrate_disable();
+	curcpu = smp_processor_id();
+	for_each_online_cpu(cpu)
+		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
+	migrate_enable();
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
@@ -4341,6 +4357,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 	 */
 	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
 
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
+
 	return 0;
 free_objcg:
 	for_each_node(nid) {
@@ -4393,6 +4412,20 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
 	drain_all_stock(memcg);
 
 	mem_cgroup_private_id_kill(memcg);
+
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
+		struct mem_cgroup *parent = parent_mem_cgroup(memcg);
+
+		/*
+		 * The parent's online_cnt counts itself and its children.
+		 * Once the current css is offlined, a parent with an online_cnt
+		 * of 2 will become a leaf again.
+		 */
+		if (parent && !css_is_dying(&parent->css) &&
+		    atomic_read(&parent->css.online_cnt) == 2 &&
+		    !mem_cgroup_is_root(parent))
+			WRITE_ONCE(parent->memory.stock, &memory_stock);
+	}
 }
 
 static void mem_cgroup_css_released(struct cgroup_subsys_state *css)
-- 
2.53.1-Meta

