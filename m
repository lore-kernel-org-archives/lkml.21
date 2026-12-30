Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624781;
	b=15AXjM95cbuZBZhuIEh/aD2vqgI7ktw3Ww9NBaW9wbOgnVCxQ6/yjK5+yNYEbymCKD3K
	 S3j2MvtVWYYNQZK2GDpUGcN7bUKwAqLqAdr8fPSEB88vS45cIc81PZtOpMQG6EO3bZxBH
	 ICN+ENcfW+UxA47aToxC89MoCz7sGPNla46dgZaFXXu3LPjHJ0Yf/thJMuqe1egZ891/V
	 ibF+2ho+Y4uWQbTStU/uAKx2Oz3tgdyXj1OdsEUJ827Q7z+gGocSTkn9URlXYXzc0FHNh
	 sI5kEtn4rWj6sITaUhxCHrrUGTBO+Iz9kdvRyDyBRFlUFLkxP15n+fUr+xan1FKa3jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624781;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9YIkhJCqzOqUCthf/G0Jd+SncYQ1TlZZ1LqrafrtctM=;
	b=QC+tadqzoIoKnXSy75hGxSgQ1IictCEDvJ5ORFekMFLdz2zfiCG8BptQcl21hLhYeieL
	 c6BJLusayRkd51+zD2BOFwQ9mw+BnTlt3LXv5lVTOiEkgPbTmOmF+Vr1VzNrZ91+XUJpn
	 sL4URrQ8u85t2yYsDMJwjeduOF2bTBKYCw6PXxVMhiu49Sb7VI2AQd/Oui8REWQ2d6gHs
	 I7RNnMsvrwGbIDqt4sD++eGUl8S2ZXda5/BcUbYFQIhhtendrx2h8vRoeHGAPB9V3gkkW
	 2DTKsewLVeuDO8GnK2IHZlxcC5wVAzfg76hGaB+PCfusbxCN78GVbuAs294Q1u/lXwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E5A606A6B2
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E5A606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4211874f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:59:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624779; x=1799229579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9YIkhJCqzOqUCthf/G0Jd+SncYQ1TlZZ1LqrafrtctM=;
        b=0x+wgwaN1cwT05i0dxuKE5zNDilEGH/V6JPJxsQ6EcGysjnPMEQRCsRgKfqHOyGmGP
         9z7y2qrjbOFNe9cQjib9NVkJsSHEae78fNYenAFCpjMHO8SVE+ifcDalgL8yH2f9b1XV
         7p0wJLzCJZtEUdbhuN8DQTB0RuuohrI/EwfINtl3PRD8XZZs/fkRiyQHDbe5Ax0cjXfn
         Ns9YjF6hHGhlQh9jgVcJEig9ld1DQK1SHeyj/1kouVPc/3cNzIc4/0MunydceB7H9QVI
         7MoEmu+NO++T9ZTTlkzCNW9EoRMHrqnEbLgPd8lYD8ur4tk0ezakLnnKOvc+mUauEo23
         ELEA==
X-Forwarded-Encrypted: i=1; AL+hErFKZ+Y7EZ8VqIc2vAIk+E3df5gSHT4PScIn4xavp+vamiRZCNmKrMcXNo1T5x5sPHgHft7zSGSkHKiFrW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUg9LV788pA3oJjVAEnrz20X2zH8BZxL66qwBpekqCQMtvf5OD
	zbIPiLvB6J7gbP/SlDVZZNYtVwuxEshlI+tqB079G+veoS3eizvf3H+8
X-Gm-Gg: AZFdTZeN28dqqqQbiQ5GN9wGrHUK5I4urMZNngP1RCgBEAT/NgXak9XepIcEj8aURl7
	7VpXgOBXMH9NoMLl29gB3nuo+OKmWzKoDr1X3D+W7lACfpj2gYvRH2ZqQ/7SkvcXXienrTpyXpZ
	CV+GoIK2I+RFCzUr42N8FHLECXAVXqQ4dXbXw54cxcauydaoOGvma2T0Jy1Pn7Oei1kout/gp4h
	LNNIdQ2s7yWWk9oI8fDSdgNo5/dzG4K0mpKqO1ldpvLxKwOGxfl7MzLmf4PMGrkA7MNpcVYGV8A
	bxoa16kOHgZ5KPd6W2CvRYwRGHSOxilQbIdSG2M9F2Wh6DJolsg+pshpU4HRugT5D/0G3yWlAvN
	1b1TDLiNvSd1n0+jcJfjZFF5iWs8lgBIMYON+o8vtkOTtpqD23/Wk+hW+MoDf7kQdWiMmoQ+iDK
	qS46MqE2IgBQZ8a4Yj2+8Td9iZ+Q66HWNPeBTRcUlQ+gTcbbhpr1IJoyh03NBtpEJ0l8fWciHUf
	5gFafoh4JKmPJ/PaBMyqLrdeYTfN6YKZY/syzBxJcN4nmkKL9xIcWdjvSwWsw205kxVpP0ALR5h
	kmUFFfQ38vSTI0GLPWeemH2IgOv4r5l1PFbWl6U0lL8mb9iunvVPjE+jErZiiSpR
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr417947115e9.26.1798624779514;
        Wed, 30 Dec 2026 01:59:39 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:39 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: <linux-mm@kvack.org>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 3/3] memcg: do not skip draining completely on contention
Date: Wed, 30 Dec 2026 10:59:27 +0100
Message-ID: <20261230095927.237372-3-mhocko@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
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

From: Michal Hocko <mhocko@suse.com>

since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
code") drain_all_stock bails out if there is other caller trying to do
the same. try_charge_memcg and other callers will not try to drain more
than once. If the initial run bailed early while contending caller
ran under an unrelated hierarchy we end up reclaiming or even OOMing
while there are pcp cached charges still lingering.

Fix this by returing early returin from drain_all_stock so that callers
can decide to retry later on.

Reported-by: Andrew Morton <akpm@linux-foundation.org>
Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol-v1.c |  3 +--
 mm/memcontrol-v1.h |  2 +-
 mm/memcontrol.c    | 16 ++++++++--------
 3 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..332b3ea6c99f 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct mem_cgroup *memcg,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
diff --git a/mm/memcontrol-v1.h b/mm/memcontrol-v1.h
index 820139657184..98ad73ed298e 100644
--- a/mm/memcontrol-v1.h
+++ b/mm/memcontrol-v1.h
@@ -18,7 +18,7 @@
 	     iter != NULL;				\
 	     iter = mem_cgroup_iter(root, iter, NULL))
 
-void drain_all_stock(struct mem_cgroup *root_memcg);
+bool drain_all_stock(struct mem_cgroup *root_memcg);
 
 int memory_stat_show(struct seq_file *m, void *v);
 
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 9b568475fc9c..51f6aed05df0 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2408,14 +2408,15 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
+ * Returns false if bailed out due to contention.
  */
-void drain_all_stock(struct mem_cgroup *root_memcg)
+bool drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
 	if (!mutex_trylock(&percpu_charge_mutex))
-		return;
+		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2452,6 +2453,8 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	}
 	migrate_enable();
 	mutex_unlock(&percpu_charge_mutex);
+
+	return true;
 }
 
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
@@ -2906,8 +2909,7 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (mem_cgroup_margin(mem_over_limit) >= nr_pages)
 		goto retry;
 
-	if (!drained) {
-		drain_all_stock(mem_over_limit);
+	if (!drained && drain_all_stock(mem_over_limit)) {
 		drained = true;
 		goto retry;
 	}
@@ -5056,8 +5058,7 @@ static ssize_t memory_high_write(struct kernfs_open_file *of,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
@@ -5114,8 +5115,7 @@ static ssize_t memory_max_write(struct kernfs_open_file *of,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
-- 
2.98.0

