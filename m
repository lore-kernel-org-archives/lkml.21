Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007142;
	b=2V5ARU1+tOfnhBUIZFKNHVexRPfv19zTiCTniEelQpev4g9FLNF76t2pKiV3Ov2ng7cI
	 axbVuwKjiI/EpfA3pHyDyhhkpZmoKPV21wsi9N/ZagSd/hYlCCmVFWzu9xaarrdnviY04
	 O53EQ7YdrzEZOvkBBxehUGhzEfqA3+w83AVL9i9iwbeDc7iK3or0qHWYhmsXdMZo/TZTF
	 mQP4uou40iqQght8a52Sd0OjxeDHEX2cLT7bp+zBNsUHF3O3g0z3D+IQIX0+kPYv6bW93
	 sNbYhGNv5wh97HDxtU5H6vf6S04+q/9Y3yD5/otCyc0UOjPOBxkAJ4pwnrHSkmH1Vew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dyFekv8r5MgUHnQQTMXFhpO9+9EmfCcKUBl/AtfwEaw=;
	b=s7sr/N7qo4ko9z9LXQLCWsIYrwTBA5NVRNg940/9PO7zcE7x1NiAGirKM+Jacr0pm8Az
	 +J5JGgPHD0k1p9oWOQwoUN8GNLtt6sRbzeRjlnx7rxUs7QD59rxoAA7jCl5NdTNuQeNWr
	 stmR7yDB03DcSp3Ls2V5Gf3hTMD0wGGeRhR2fmI72gHQ4HczOfCjsST1871SAU4Ldiszs
	 onf0HaG52rsh5ONdOPwZRkS3NJu7toC/47gX8EHdIzntFuRJ1DvzSba1dTtTmTxfI/ZeN
	 PnSPYtcncSIlDpBTqI9tc6t60SwYZ4IhbSQAbYMVPuHMwWE9QIg3iulBETsFGjF7l6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KQMfGBjo;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29A2606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29A2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KQMfGBjo
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d556c05dso8719316d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007141; x=1797611941; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dyFekv8r5MgUHnQQTMXFhpO9+9EmfCcKUBl/AtfwEaw=;
        b=KQMfGBjoMG8xYrs2a1cEnPTeNdfxQXJgTf1rtHKhkJmlQkv+i54hU/9sbnAToeJtHz
         latALja/md3EyLhf6TYO50qAEE+XUM6VcbDKsMa2jhgrigBdK20vLropHrYU2EFJZCC3
         lMjuC0c/S7kMIsys/E4F7iOJwxKeF06eEU/Ic1vIwfNRraC1gGbmGtiiuq+022HYH2Ax
         wm8AuGSec9TB4GnZx+bAFglvn3snJD2aTyM2Ft/0ORTbUxooWvjdm0eJyavI4r+g+jZy
         mzpy9Tddtm/OEG103MADuRsdiK2D2C1PpGOIkc48PMwv7GBftnm3EcU35/7MZ579sORu
         xDVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007141; x=1797611941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyFekv8r5MgUHnQQTMXFhpO9+9EmfCcKUBl/AtfwEaw=;
        b=le5Zc3ckw4o23oCkqm0JE5+EKv5TE3VK1LPX3zKOjN4oi/rh8dLxvqlLZJVrnsvapZ
         rDOxR85nUPhx1fOiAbqVKFQeeJ7jtwlVYH3h70gqfU7LMuwgaELAh995t2VPcyy9CJCg
         SH92GFdk5BoV44pXoVmhhc8oXXzlNpR0b7K2Vo7Oqf20SouvggVC8G7wMSfwJWhsoTNu
         S+zc+PxOJ493vAnU8Jbno3mKSLUz38LWGpBQM+Uz2Fg+Z916aIaTcHzpSUPPCbX6f35M
         QHdFI7kf0jZdjK58HClon+TuFYYCLbGJO+i0exipKS27ULjexAcUZ4Wkq5nKzTMAXjIL
         Oocw==
X-Forwarded-Encrypted: i=1; AL+hErHxOABPxaz3kDuIJAyiq44ZJVtHRqP4WHJW5J+yPOLYqbg+MSERRYLoLdqDP0QQZwq/FzfCOtglCD1qct8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWJVG3Yh8Kxh3K06VdCOG+txLon6LWrtPaF+//4EDiq/1BaG69
	yn9W+VMFeYMMsQcQdiSuClpBKiTshUvcFebBTIALs4bopi4P9zHnh0bQqEUmGIvX1E7Ps2jYVNl
	KxYn2
X-Gm-Gg: AZFdTZfCXJu9aj/BWIS3OdnnH3IZ14cdwO51aSN6Ud6aDUnQ5UmXbN6JXl6xyxMsBEf
	2hKue/c9XuNGA1fERck5lOipI30+4WvqERWjbV45GySJYYnmhIaVcwR6YQTq13jaF6luysXlpoY
	1god/1tpmrTw7yr54l+UYSBvYIuPqMYNSADlvd/zTO47YHpKxbkIIRlXbHv8h3fF/pSj8eu4Rlz
	ADzj0kpdTT4kKuihVIWCrvq7pXoulL4AmLOXhO1UHlgUhpSEyID3XofYlI4ANpTTkegAg8/UOle
	P0OA0T870NNc3/K44xMz52mw4Zc1wcbfUaFWjSMClxxvWvjhdvWCBXcimeiVIu9BeHwPH5zLqnu
	Jh8Oi7ngkxjt7WMN1iiPJQzHSCGZfAL50q1b1su2WFIoZNCtUVaixFtOJt3/Rb+/g5GTPpm0buf
	PftUqz7dPNYpegyKHX1fDPxIpDGEZeTKWrvxSoaWDFkavx/JsJ8HqHfidX+CmC3LN6lEuD4YJT4
	+8rnnoyqygY/kaxMq/jvLO07/ozMSDmfDsqek6ZPNMjwdF9JReM4bxRGJ6mwDIF2fytDqAgxC39
	q23HKk8LSV6pVjkYvcOgrywtacH9Q336fPzjjggxBJjS62azxsmiaiChmy0bB0SohFD+HqpjDDR
	arjp8LAHQ+hEgqDDodqVR1I3eXp2Q
X-Received: by 2002:a05:6214:cca:b0:921:7c35:dd2e with SMTP id 6a1803df08f44-923eb420f74mr25253886d6.17.1797007140654;
        Fri, 11 Dec 2026 08:39:00 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:39:00 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:41 -0500
Subject: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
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
Message-Id: <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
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
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=2277;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=msqUFWC0JEJzrnBDRH957ddSC3pwz9Zd3Ca/QNQ1EB4=;
 b=KgiQMP0zOfk2sTefQV1PUTG5T2TDCVQiysofKjiib9xfG8iahct5mVk8Vky7LbgHAY+ZQYcMz
 m/qty+pL5QQBRDefF7Hxlnu0NB80gzq1KXelNFksHtGhzniJO4Wvdwy
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

Toggling kernel.numa_balancing while a task takes NUMA hint faults lets
folio_use_access_time() race with the sysctl update:

    CPU 1                           CPU 2
    numa_migrate_check()            sysctl_numa_balancing()
      folio_use_access_time()         write mode
        read mode

KCSAN reports:

    BUG: KCSAN: data-race in folio_use_access_time+0x28/0x110

     folio_use_access_time+0x28/0x110
     numa_migrate_check+0x1a0/0x300
     __handle_mm_fault+0x958/0x1ec0
     handle_mm_fault+0x178/0x3f0
     do_user_addr_fault+0x216/0x680
     exc_page_fault+0x6c/0x150
     asm_exc_page_fault+0x26/0x30

    value changed: 0x00000003 -> 0x00000001

Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl store.
The test needs a single mode value, not ordering against another field.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147052ca
Fixes: 33024536bafd ("memory tiering: hot page selection with hint page fault latency")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/core.c | 2 +-
 mm/memory-tiers.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 514c4b529024..d263c35bac59 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4762,7 +4762,7 @@ static int sysctl_numa_balancing(const struct ctl_table *table, int write,
 		if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
 		    (state & NUMA_BALANCING_MEMORY_TIERING))
 			reset_memory_tiering();
-		sysctl_numa_balancing_mode = state;
+		WRITE_ONCE(sysctl_numa_balancing_mode, state);
 		__set_numabalancing_state(state);
 	}
 	return err;
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 72a2e6841ff1..227c5053e515 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -64,7 +64,7 @@ static const struct bus_type memory_tier_subsys = {
  */
 bool folio_use_access_time(struct folio *folio)
 {
-	return (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
+	return (READ_ONCE(sysctl_numa_balancing_mode) & NUMA_BALANCING_MEMORY_TIERING) &&
 	       !node_is_toptier(folio_nid(folio));
 }
 #endif

-- 
2.56.1

