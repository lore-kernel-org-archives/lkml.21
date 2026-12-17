Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546705;
	b=Js7o7CvvS+WdRwWQBoYRIwrxBnWdI0uqrke0tbD4jJZ5Fc7+hBLCpGO6cao26Ip8k5oD
	 x0GWbKwx+3v0iHwTTOuQgeOXppIozJIGKYon0t06IwQLa+JNWzuE91d011d+gpiAjmQiz
	 Oe89SdKFp81iXee/dl/vsJsdObEhEm8P6fu521azennhSXDmOBW4VRrvWNbhbED9ZvZTy
	 1Vszuuj/NJU2zHJCWEoFFPNItE62S1NMQHiJ0rsWhYZoTiV1Y2DSVlKSnslgjG98eeelb
	 eCH801cMNu9EZYlSDj2dPeZVJWhZ+P7TWIOC4KVk8iu9Efx6qCHER+ki/6nEmt3Sz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f6PzzVwvYvimD4S4sJgHrSxVEm5PcbMpMYWsmESTdmw=;
	b=yq8l4w1FNBZd+cxyGVtlJTPlJuGKc7LbI5rAP95ssN5mNM2dfOZMjrXtxJsVCqNAo+QA
	 UKdsnRxnEoZBbQkFLyks8/13QygwfhwXN4yha6fyRZKMHBfWJyZvJeCn5JN8GDmJS6FbL
	 NdL+pCNLCeNnhHvV72dEMXG8OcYfCPvDdUyym0KHYxO+c8MmYsC8fFBuLkLyz467Boj5I
	 rpCpm9kz8H01TSgaz/Upkdhnu/O0bboLsdOzsx084uUcogQKiw3F0Xilf+I+jUOacaWUk
	 CFl1mb9YQVymbKVPrxeyjZxJQ1EXo9kut5oFLrvz/CGrSUCBDoiN8ruy5J6gVqpgnvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nzjEsnOy;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D946060A262A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D946060A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nzjEsnOy
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94caa6bc4d1so172391885a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546704; x=1798151504; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6PzzVwvYvimD4S4sJgHrSxVEm5PcbMpMYWsmESTdmw=;
        b=nzjEsnOyGkcFxw7hTs7DmEfg6aZ9CTQDIR6BLwZHDYBuKvun16wykLLSvsX8RmRpot
         PUFNixGHM0+CC4cecEFx3E7T1HaaJGbJ5kUWyXJgNFkR3eKKRRjuL0EnF1nTITIv8icb
         Q6cSYP9/XsxGjFI1O8vA+3YP62NddYRhNpVQxxPLRcbxa0myysfpXSSnCfAqxk09LM1F
         duUHRfNO/i2WZ8t0bSCmYV73OW63UfCEQYMSXtG7G3CA8DYd7tZvTU5qLibCi3DTyKPC
         h1XwlcixAl4e5aKaZifunXEfjBWrT5z8MmBGVgOhN6DUp3G9l5O//W1MUvmu+rAd7fGN
         biTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546704; x=1798151504;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6PzzVwvYvimD4S4sJgHrSxVEm5PcbMpMYWsmESTdmw=;
        b=DRVyatBiZtaWn+SHoBbJu8jRiF3uZLXx3bvgyEUA/QZDtvgC5UJQbUr0mZmh5K1IJg
         x0Lug+VU3Hnz1LQIrvCgv01Ad8aj7cSCTYzab+FecbmrpnKnq+dyFvMQAffq63hVUoZR
         gpz0MJHPrIwjegdxBoYCuoCKasM5bY6re9s2QnxvWcnkAHyNNwHe4QCizvWaGykpmdIW
         Yh9gahhoHmGcHUmnzUVtFsfywol4cgUmUbbIBvQxY15z3N4/ieOpiAvXWYQ4/rzDwxVH
         nLa7gdVrSpPgnsYsUjC+H0j7cZ1focbI4oxzpKNJ9zaCnEotd9pRSU7BaFmGOcEnrH45
         xRNA==
X-Forwarded-Encrypted: i=1; AL+hErEQ1Obdu0VvFEh0cnEgahRr6Kfduvnk7yUdEeCWucTpwCttbjvYPGN+7qRdKvD2OPES4teNd+mAjQhAQAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uED0TstUIY4HfitVraZ7bdHZkePurnKXyD1RJzWq5Avh8OWtAtG
	T6NejoVrlyJHOcmGwi0HH/i4YE24e74JsZMU1Bv6+5U+Xxdh7IkZfXDhEQVNiHpYf38=
X-Gm-Gg: AZFdTZdyROJ23AlgiAicpW74UrtHsgsDI034rx2bBE4LxUj/mdJeStomHTrZQIaWZgp
	OeqEDkOvztAn4Sr7fPhsKNsMejy9R0hFqlfh3lMoFSpAQqZ1RnMY328DZrWNWIbbYnWsH0IjnUo
	J/OUuVZmSm7tqWUXJUfHLJII8z2XeB93wcfXJhnGFkX6u0gFxW90tY1akQu0SvCfBLhkTE7/ate
	3GDzpuWwFQxN2I5AZ5KINL6pAHaIQtHkwL4Asat81bI0LHBl+TSY+/suDZmHw8KBUNWQb5GPScu
	BZ/KQXIPD2X/X8HSF76A5N0BTgMIk/GRyqLpmBhSqzASKMpxABm0TBVptT3WjSXVW3nWcSAIgjO
	gDXcLUPsFky3BNJkE0rqlotC9AwYDKRCm4tz8S17AJP5Ax1PfFm6Hp5gB8sT9BITogwqjxThEeS
	hTAPdyhinkzi+jXjfhvuGqJqKwKWSPQ/1Ao8pk299FT4TWCDuglg/m5JHfQvaaUfs+z3FLjfNBQ
	lvOzNYq/fud1VR19XC+w2NTmijrtbLclxjc/P8Iho01eWEYsa/WQfHrG77Dss2hriQowFjK6Cec
	FpMmOTTKfqa+TsIBp5HFIshCK5xdnwld8Qb0oviC729ygh3V8wIuT9l2EVByvpApWpPBe53+R9r
	bBmSw79pTnN2FdSS2WJIiwSg8nTtL
X-Received: by 2002:a05:620a:a402:10b0:94a:d268:9d76 with SMTP id af79cd13be357-94f13943801mr461754885a.68.1797546703738;
        Thu, 17 Dec 2026 14:31:43 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:43 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:24 -0500
Subject: [PATCH v7 9/9] mm: use VMA flag helpers in NUMA balancing
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-9-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev

Use vma_test() instead of accessing vm_flags directly in the NUMA
balancing code touched by the preceding fixes. Keep the existing flag
predicates unchanged.

No functional change intended.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Link: https://lore.kernel.org/r/aq1FDhy00epXXtgd@gremlin
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 2 +-
 mm/migrate.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index de2de79003f0..42027c858017 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4390,7 +4390,7 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		placement_scan = balancing;
 		if (placement_scan && vma->vm_file) {
-			if ((vma->vm_flags & (VM_READ | VM_WRITE)) == VM_READ)
+			if (vma_test(vma, VMA_READ_BIT) && !vma_test(vma, VMA_WRITE_BIT))
 				placement_scan = false;
 		}
 
diff --git a/mm/migrate.c b/mm/migrate.c
index 3b6ef8d81ea1..f738666526c2 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2785,7 +2785,7 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 		 * See folio_maybe_mapped_shared() on possible imprecision
 		 * when we cannot easily detect if a folio is shared.
 		 */
-		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio) &&
+		if (vma_test(vma, VMA_EXEC_BIT) && folio_maybe_mapped_shared(folio) &&
 		    (!folio_numab_promotable(folio) || !node_is_toptier(node)))
 			return -EACCES;
 

-- 
2.56.1

