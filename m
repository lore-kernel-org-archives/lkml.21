Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006904;
	b=3ouc5jI7NTclAJr2Jlp6ys9aiiAsD6dtJbbsD7CX3q3fGcRJZ1ORN3UiUVbQZ6DWNmr8
	 TDXGwsEQTlr0BtulYk5hGQtygyRAERlurAUeuzvbcQRKaumeCl7AfyAAHX+AIBSJfPUaV
	 Z//+VxM0q2Fy8DrSicSsBufp3vVgz8UwaA2aNZwooZjJtFVOYX4grVvbUbRoYirCa6za5
	 LRoXdkFDB4T0emifRGv8Jok/i3kSc21rLoRqD1o7eXdZy/b/OqasMJ3xKkDT5orFrMn6E
	 +yNNG6KeojhqZJUdGAWVPyxNnRupEqtqitv5Je+0alKipG20J1bJpvOGxptp1IpTvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
	b=43NKkb7Vji2er7rTvtH2ZTWngxXCJWS/TQvwQy3Xon7swRLtzNTtPTMxoygZFUPCuA3l
	 U55xOvuGaQo3ENKXhKeRmrvuIpaY2CQTL2xP7mLVdgB1HUU2DyKz4YidJGcBoVFHUozEC
	 NSVO9or5R1uHVmfyWcWMlXGvmmgE0titlY7e1dxvGxDKMRQurY5BDIsjB29QTYuMRCYrl
	 FArw8Z42A4UGkqi60wpQIkdpDYbg0U1Q0fFsIGVYFgAVhug68Zw87IKzYD+4XEPPnM9l7
	 7Zp4AohuuoaigSK5Qxx0HsyoSeLNumTSlwPVSJc3lxtSgBx9TqGlx8bmMTx1Pho84dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ8wWF9Q;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BAD606A6B5
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BAD606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ8wWF9Q
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-864496f9cffso596989a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006903; x=1797611703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
        b=vQ8wWF9QFOEvqaZG6/ZPv2DY6Su1NcfTUAhW3G9C0E19eg4juCzpgulj/gegDcN/cG
         ML76A9LK3Sb17NvIgVr3xMmIvbdXdw1byF6c4gZxqLtMrYNcY/IQwRcXBZxLWhOe8k3l
         srYbU0ah5QV4k83bGXxpJy2QnVG1asdNRa+uDJdipnwlqo7WHyEvGgk3h64YXfcRtfP/
         MaNbp4k53Jb76c/TfVqnC5eBfKjVfb6y0YCiBzotY4nODNEKVQr0Z8NiDoYbKJdO+qW5
         eP9X7CX/gqQZWbpPCsNYk58w8VR/0P+PinzAHXiSi1nY1Dxz0008yy4w++DvWvEyi+L2
         NMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006903; x=1797611703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
        b=A67z+FgxOKZcqJeJm/ZneHGT5oq7YUD9zJaOt+VnpcXecNgIuwn/3u+nCido+TkVoL
         U1WoQasODBhb62ATHAw1mXv43RAYSPnX4ehlH/bTI6jwYdbgFOK+/UcsCFoj8nY5BTYr
         fa6RlHb+XKqtxYqpc3z1UOksf9h98NEK6fI/+RkC3FO+xnULfVs6gKghjbYnAAikjb2a
         0wJI5qnxat2cHTK1IcapOncf2eiCNYLdPWOSuWTnxZ2Xtx42NUncG60176vEX/2je042
         3gO3h+33oItNPZNcU64BxYnOWKonKLUzhbngkZPOl5kuxu7b0s6FFiZ9+gQQHskOVhxX
         EL9g==
X-Forwarded-Encrypted: i=1; AL+hErECB/CdV97upcQbBwU6QBXi43ps+y058w9SwD2MdKZWDSRsaYovOgE0A+tO6wYyKISp1hGaW/gRG1YYkgk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kQzxBwmUL6zoW6PeVAGGYeyT43nyMSdWe9F8f5eDgoIKn4okx
	po8L1HUQqyOSIcUwUpghtL9J2cYJ0Q+ypF7ug9UiqgZJAfWZ4oiB2/IV
X-Gm-Gg: AZFdTZcVuryfYxxiFTRQtwmrhJQAw+pE/AFikUSefar8Jx/VhPI8WAhswb3+XZggpxQ
	zG+T2L8FsIVWxLyzZaajLXYk4o20hGwlqLN+LqVbDurZCvpol9HDaeoOQUGxknt1jEfD3vJty0Z
	OVJvMAPXMwYIX+meC8QkMZXnhUDPOom0/+VAGWRYfkSZ4Qr8j8NpNHq0FgrhKAMBTvvfIJZs7yY
	IbOMMDzH8iU+yCPjB9kClj+E+A41KvBbsEjxvoUknG8eUhXnlGMZ7M0YP4ybQyDo53pruUyhyGp
	jXAqC0CaLeJdiKTEqABr/7hdMwFPQwy5K8jN2L87sKQ7DtzqEhsBPeL1BuOL45LO52SO6wQQmY0
	QKHVApIN33vr3UbOJ1H5yL/1foyizqKpGh3qwIHouZExAERIfmoK3q+l8su7IIYNH+7421KSBpo
	wx1P6Cx4B3tS+ZS+bG8a49uyuJQHDbn997Efws905o5oLe8YoklgOWRUVUT9nMzSkF7VGyXm63o
	VLYM48EiSxE9wGhQDyFHUc1K2vfzBoFpECFYPViywZ/hYYgIJGNV5IIJNJI1CKG9tBWLEPhXpt8
	tcFUeNfP5HYagFH3WEOaU77ZafPSTg2ypXIVBe+abXZmkv7CCrCqp31cT0Zw
X-Received: by 2002:a05:6830:270b:b0:862:af88:e9bb with SMTP id 46e09a7af769-8645faa1271mr1680416a34.1.1797006903171;
        Fri, 11 Dec 2026 08:35:03 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:d::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d98bc3sm1880991a34.22.2026.12.11.08.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:02 -0800 (PST)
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
Subject: [PATCH v10 6/7] mm/memcontrol: add stock to the memsw page counter
Date: Fri, 11 Dec 2026 08:34:53 -0800
Message-ID: <20261211163455.2088401-7-joshua.hahnjy@gmail.com>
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

Attach legacy memsw page counters to their own seven-slot per-CPU
stock. Charge, refill, drain, and hotplug handling now operate on the
memory and memsw banks independently.

Factor the common drain scheduling into schedule_stock_drain() now
that both stocks use it.

If the memory charge fails, roll back only nr_pages from memsw. Any
batch surplus the memsw charge already placed in the memsw stock
stays cached, like any other stock slot.

The separate banks can hit, contend, evict, and drain independently,
so their raw counters can temporarily drift by their cached amounts.
The previous patch preserves the user-visible cgroup-v1
memory <= memory + swap invariant by reporting memory.usage_in_bytes
as the smaller raw value.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 64 ++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 16 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index bd14e6b84b726..5f05a268c7144 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2103,6 +2103,13 @@ static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memory_stock) = {
 	.base = &memory_stock,
 };
 
+#ifdef CONFIG_MEMCG_V1
+static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memsw_stock) = {
+	.lock = INIT_LOCAL_TRYLOCK(lock),
+	.base = &memsw_stock,
+};
+#endif
+
 /*
  * NR_OBJ_STOCK is sized so the entire hot path of obj_stock_pcp
  * (lock, accounting metadata, nr_bytes[] and cached[]) fits within a
@@ -2207,12 +2214,30 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
 	return true;
 }
 
+static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
+				 struct cgroup_subsys_state *root_css,
+				 int cpu, int curcpu)
+{
+	struct page_counter_stock_pcp *pcp_stock = per_cpu_ptr(stock, cpu);
+
+	if (test_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags) ||
+	    !page_counter_stock_flush_required(pcp_stock, root_css) ||
+	    test_and_set_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags))
+		return;
+
+	if (cpu == curcpu)
+		drain_local_stock(&pcp_stock->work);
+	else if (!schedule_drain_work(cpu, &pcp_stock->work))
+		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
  */
 void drain_all_stock(struct mem_cgroup *root_memcg)
 {
+	struct cgroup_subsys_state *root_css = &root_memcg->css;
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
@@ -2227,21 +2252,13 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	migrate_disable();
 	curcpu = smp_processor_id();
 	for_each_online_cpu(cpu) {
-		struct page_counter_stock_pcp *memory_st =
-			per_cpu_ptr(&memory_stock, cpu);
 		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
 
-		if (!test_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags) &&
-		    page_counter_stock_flush_required(memory_st,
-						      &root_memcg->css) &&
-		    !test_and_set_bit(FLUSHING_CACHED_CHARGE,
-				      &memory_st->flags)) {
-			if (cpu == curcpu)
-				drain_local_stock(&memory_st->work);
-			else if (!schedule_drain_work(cpu, &memory_st->work))
-				clear_bit(FLUSHING_CACHED_CHARGE,
-					  &memory_st->flags);
-		}
+		schedule_stock_drain(&memory_stock, root_css, cpu, curcpu);
+#ifdef CONFIG_MEMCG_V1
+		if (do_memsw_account())
+			schedule_stock_drain(&memsw_stock, root_css, cpu, curcpu);
+#endif
 
 		if (!test_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags) &&
 		    obj_stock_flush_required(obj_st, root_memcg) &&
@@ -2267,6 +2284,9 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	/* no need for the local lock */
 	drain_obj_stock(obj_st);
 	page_counter_drain_stock_fully(memory_st);
+#ifdef CONFIG_MEMCG_V1
+	page_counter_drain_stock_fully(per_cpu_ptr(&memsw_stock, cpu));
+#endif
 
 	/*
 	 * A drain work queued before the CPU went away is executed by an
@@ -2275,6 +2295,10 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	 * the CPU comes back online.
 	 */
 	clear_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags);
+#ifdef CONFIG_MEMCG_V1
+	clear_bit(FLUSHING_CACHED_CHARGE,
+		  &per_cpu_ptr(&memsw_stock, cpu)->flags);
+#endif
 	clear_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags);
 
 	return 0;
@@ -2671,8 +2695,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 retry:
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter, false,
-				     NULL)) {
+	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter,
+				     may_batch, NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		goto reclaim;
 	}
@@ -3109,7 +3133,7 @@ static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
 	if (!mem_cgroup_is_root(memcg)) {
 		page_counter_refill_stock(&memcg->memory, nr_pages);
 		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, nr_pages);
+			page_counter_refill_stock(&memcg->memsw, nr_pages);
 	}
 
 	css_put(&memcg->css);
@@ -4239,6 +4263,10 @@ mem_cgroup_css_alloc(struct cgroup_subsys_state *parent_css)
 		memcg->memory.stock_css = &memcg->css;
 		page_counter_init(&memcg->swap, &parent->swap, false);
 #ifdef CONFIG_MEMCG_V1
+		if (!memcg_on_dfl) {
+			memcg->memsw.stock = &memsw_stock;
+			memcg->memsw.stock_css = &memcg->css;
+		}
 		WRITE_ONCE(memcg->swappiness, mem_cgroup_swappiness(parent));
 		memcg->memory.track_failcnt = !memcg_on_dfl;
 		memcg->memsw.track_failcnt = !memcg_on_dfl;
@@ -5872,6 +5900,10 @@ int __init mem_cgroup_init(void)
 	for_each_possible_cpu(cpu) {
 		INIT_WORK(&per_cpu_ptr(&memory_stock, cpu)->work,
 			  drain_local_stock);
+#ifdef CONFIG_MEMCG_V1
+		INIT_WORK(&per_cpu_ptr(&memsw_stock, cpu)->work,
+			  drain_local_stock);
+#endif
 		INIT_WORK(&per_cpu_ptr(&obj_stock, cpu)->work,
 			  drain_local_obj_stock);
 	}
-- 
2.53.1-Meta

