Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007140;
	b=uL5n0hg/16J08tWsCX1wueGKJxgEpO+nes4CvFUdRs5teAiu3CWCgPSTro5mRnRavA/j
	 /sVUvBkb68xm+ebTXmyQ0dTJGIxUMg4HfIK95AsL32zS4u6Hqe/spHuj5ucHiVIQQm3XW
	 yYNy6DBkoXJjm9tYVIVPQQ82d/ZEqh2+4unAZrDxYOCs4A48x/CmutmxB9sJuY1Di+aAx
	 oJEUhSN5QcaIgMBs1gt4x7R23MVrgwiwcWxoJNQkym70jwVPJuyuFqR3aYBj+j9nosT+j
	 6HVZe9zzd4PGW/jqrZJkQxFBiHwLZMK7dYvTEHqCEfvzJ2g1Yw4dfc0tQ8tFHI8AUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
	b=hpiCKNVYo0KjzkWL/0G20YFp/vuR9azIErm0pwbpHbaC5JBv6379tKJP0+UpWspzOQJP
	 G0xpRL+5c5nPjcC38pwfZR5WLYLy5DQrgYf/IRf6jBQ9rt8OonZYu26ZRn/CTfMCYIfTz
	 Cm7XIRn6dEl25smKssAeFkJVV56nahF6ZuXuOoteBF6kIZRChrliimjuk/JK7X80JeuE+
	 0I8ovxjLS6TPxDfW1eoi3Kj7ESyX5lsu+jXMlT4uMjvGRFYPHtHOLPm69dEiPsNPeSWAf
	 FWwK9QBNMm1syWMcZLDusLpaLfhwqw5Xrxd0yMd2eQApZuLrVlrDAGLeCtmGY4hoUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fklBNtHK;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5DB606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fklBNtHK
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2b4a99d4so9189851cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007139; x=1797611939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=fklBNtHKe6XLIrwccXkG2yqXA0hTHWSSrGBvzFg1SOx6+59gttTLFEP4OCzmbK8/ms
         ljU43LlRiFV46VB8qywhqRyf039wiSM46pHqloT9MtiSIHbm3zivw6Qv9fuLZSO06UC5
         QR3XH6VACGF+BUKO2EnQQiw3LUS04/egw2fttXKaC5VW1tx8aZQ0CvGtMdzcXFeGA/sC
         lG4xbtRYl84frxRNYCwHAcRgV8K4kxAPytv7/SIcijuy7FGq6LUx++MF3y/P1hS/Zscl
         gaYVrat73vO/J5qiot5FUVCP4gA1O9RYG7/IqaYn76SnMPWNkMkzKiQiBf85F/mojNYL
         I9vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007139; x=1797611939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=NWhI8BriXZPyfGebATAo3a5vNp54+l84Y2Iz6jUkCvteo8UK4FtIzj6lA55hOg28Jg
         y83VTaRLulzDzC/k+QUkWfU1d5gem24hpKlzBZbgGaBaD1+0GNmJweP/yGzQ0ZR8sgi9
         anvFiPgvsyXcUXVK6bML6XauJ9nfNl9jl8dqgXospcvrC8nmcAIn2wmCUADtnWLfnum+
         zLA8wrMDS5NfbaF1xWQZR9QRvFTWM2frJKIMXgJkNfpNaCoZJnT2uBeIkK6bNCS1rPNL
         ToCcnu1QM9XB/FCVa7iie6FFtf5GE6rl/TlMe5sHiCA9cvRHloOtAI8Yf5Z6wvIwcM9e
         zlgw==
X-Forwarded-Encrypted: i=1; AL+hErGHqg3F9Z2cVJdf4WXdOVClYmZPguLa5T7a+mp6W10hL0JVa40sAQsPRdp3chKY6XxgBq1TB6h//K/zLaI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y5GZNNhxOpfJWcBxz6wiZ53flxiGLTaoAdrrSvEodXI22n3sO
	gpdpQtrn75+u7Y8xD9eHbKMxCxZeSgk48zq4URlNTSBHAMCVUtCQD84B8OPJSKjDrug=
X-Gm-Gg: AZFdTZfLw0S0e8G/20KWse8pWEOcw3eK3C8fUgBc7KeyrXhZ4cO/tGGn0QEgVZ9DIC3
	L7eFFcsuu6a03BnlKUcxfqdqIhHh9jIpZsXm0fAgWA1MTDvINtSlwTXZHEE4ZVYmL/zR88Bt6kP
	efZN+f8ef30j291YnJoPBlZh8ueInOGIkEBl3smT9Q5WpYMvew4MtN02xhhZvf804/DCIOd76ZZ
	GaD95eZH0bxv4XrqoUxU18dgSWYh4rkx+L92DONYk6frZ+YNx4CVw84p0tQxH1cje/m5PG6OZVe
	vCF+crKlqxXpHGJFedEWNnE20g9lBLnjSFNTj2tmW+GS5rc1od7reJlgtYV2WscmAJYHm2SUdVD
	V9A+VikOV/ao34Ny0hwHRDKeUvhRsIYcf+MWvH7lY6dJTtXCJBARSqhX66fa0j3IbJ/AYd3Lof3
	/VeAnARmcrSXQ63yjaRLIYHok6No836Rc1OC//ynmn5VjWMkwPqtdjIqi9hTSPBi4xh0YZzhj8R
	XCebSsLPON2PgGil/XN+0gAEmrzXXhBj/bqoLAAEqnshWXJG6qNErXFmpxiiN1rjUJa/N2iEA+t
	YoWBx1QaCvo8qP8teGs7nPWigfEd9EatuNINzo6ej5u5eLdUFf0xMjmxBkdByLjRY6VCWJO0RlN
	mwuhnbJs=
X-Received: by 2002:a05:622a:1a85:b0:534:d386:fa67 with SMTP id d75a77b69052e-55e991b9dd2mr54338301cf.40.1797007138818;
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:39 -0500
Subject: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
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
Message-Id: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1501;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=eubpGiRdeJYIF2DPcyDXGGsPxl9Tf7f/5GXMw1DpwHg=;
 b=TVZXXe3JnqGp+7mR0jtKYQdItYvShZVEvuJ/teXvFhaVt//YyG1t7pl3EoXHTODzQ7CWPVweF
 USMxoM8pp96CjNQXByljr3iAMOFoMQn36ysb1Vgyql8kxXcBjCSDa9P
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

If tier creation fails during memory hot-add and that node is offlined,
a tier created for another node of the same memory type includes the
failed node in its sysfs nodelist. It remains registered after its last
online node is offlined.

This requires a new tier and an allocation or registration failure.

Set the memory-type node bit only after tier creation succeeds, under
memory_tier_lock and before publishing pgdat->memtier, so failure leaves
no stale membership.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory-tiers.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 8eda313cf619..72a2e6841ff1 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
 	__init_node_memory_type(node, memtype);
 
 	memtype = node_memory_types[node].memtype;
-	node_set(node, memtype->nodes);
 	memtier = find_create_memory_tier(memtype);
-	if (!IS_ERR(memtier))
-		rcu_assign_pointer(pgdat->memtier, memtier);
+	if (IS_ERR(memtier))
+		return memtier;
+
+	node_set(node, memtype->nodes);
+	rcu_assign_pointer(pgdat->memtier, memtier);
 	return memtier;
 }
 

-- 
2.56.1

