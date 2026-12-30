Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624780;
	b=Xo/DkWaWCwjNYQqIMZ8XiGqSfgzUs7Lod7R2b2od72PF7DLs8WgEovgh8xr08pMRy1an
	 TUO0upHLBbF6IKQxphfzZX+GJVr7pBeXnHIbvIoQKOYJdhPpYtdSvhkqx5l0pTK8p/wcG
	 G4+0AM3Lnef80rnO8WUMIoAfjO4quBbNokw5lXX81Pc+GkWWFrnN5Az8rNlPcay7n3IKF
	 IdNK2WkmRVBLGWs9Epx46eqIaiBC5RZ+sW2GeERL1x8AV6pK9CqwvLD9Glvy3X7VMiwGv
	 MXNR0kUysgnZE0ikMve6BEU4e+aooFgrZTBD6tYAiVu19YqKVrdQSed+9G72qeRS0Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624780;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SOjb5XVR+ZvdTZZ5ppTVF6UqPqMnA60NBkw35rPF+sw=;
	b=3JhimDnliY9xmuyJm5eYtYEcUtotpr0/JDRSatpEOhmhp6FUiNTsNvHm6KXN4buh8zpA
	 2Srd2MPs9HdmxX14J3yPlCl9R0KUSSLX3K90kkAmogBr4WrhVGcQTKDZuz38BQQJUrBTJ
	 rc6IxZM9pGxaA7w7sXmRzjqwIQk+At1V1WFWR8bd8VwSrZ5Vxlqa3OChAftOKTOR3ltRz
	 6HInVlh8HSYLl68vXRaNrst8i0SK5kyPbuI3y85m/Q6EUliFmwYjhib7bRevO512tahuD
	 B7lSh53S16J2wxcCQuODkNMjdm6vy0m90zHKqXIyhuUT8fXsr3BVYTFEIw+v0VisnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477C3606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477C3606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so64923625e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:59:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624779; x=1799229579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOjb5XVR+ZvdTZZ5ppTVF6UqPqMnA60NBkw35rPF+sw=;
        b=Zx78gYg+AqHW9cFkOwHqb3wEoXmjxKEDEb1PhFBfG4wwBSI+OF+EgitImdf1oYOijG
         4n4IKrptP6U4QaInHvg89etRoebu/bCTBTGvBQP82Tum70O3ZUoTG7LU6MvxdyPMnX1r
         K1no2ZzoHIE4xOsJ/smJFqgvCax0y7zarehGKYghLlbLv0bcDGwBW+x3kD5vE9mVbOhJ
         bZ8fDOysrfTC4gXBTobsHB5zp7bTVMWrJJi0iVRWCjbVJGIpNBJvsjNLFkZmR+QoQrDx
         75qGqIIaSzgcFQ/uxIjWaWKd3gNEzapRLDC1kMhzmhnIghXslaRD9g5Rd7WRooZ4aHaA
         68tA==
X-Forwarded-Encrypted: i=1; AL+hErE3sCOqCBPAMVBesW2rFDLZqwJMri3cFUejnBIlt2MIylzXqY8YxK9A+InOzdgNC8pbSN+upwExWbDt0vQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkIijiVqvI1iMcaIqigquP4FRvefGTkprTUzFrQCfzf0wyZH2f
	HxK8gHwnaud9Aw/x6/9xB2gRkmWXWmW/pTctMSadBiOxj/Hy1n7QilEh
X-Gm-Gg: AZFdTZeFzRAxM4nyrt4cDZRJ9lmy011gnsKlVhWI2g7Lo8DoeE+a6LEVkJAUc3+KxAk
	eb5Hcnxpo1KG95QpySk13iOdsINNECKsaZqNyQlz8GC7j5KW30/lREyH7SSggOCtDQUqi0b/jR/
	DJ0Z0Ko1NkeYgvKNVAESlmwqgUqC0qa5mE0Bfj/GOKGHHx/9byQ4DA77dWFrDAY4ZR2dUS2zFko
	xKzIFvXMmTuVgkX5atvPbnFv95an1IDgdU2lTYkrVgkZ5HjgMrON5ZPIJB0SdCDCzcUMC8Xw08X
	/XYoZMcp/+/DaXxkryxXkyMlofq9x084aDiiCkT6eRcE0OZ0xdat/VMq3B/5aZn6BSYbeRP65nC
	1KmZFfztjnk2+rwsvl1Xa3c3KCFbTkazs4g53/s2p75+wt6GN/HQ8MWbJbfq9KNdN6x8apsge2J
	CHn4ZboTmACTLOkbxkTVqtiQLLRS5Z1C5v0Oy95y7Dn79mxC1fER1SE3mBLsl/vOFca79eMnSnX
	DXujYGmd55LGnUAPzewjIeLrmBn4fxBVNlfaJXWvoQNDr1O9Ky6eLhMxyqTj2nszaUPFyTxZDrq
	72LN4rLhgCzMI5wKIOd+lRcycTaz8epAniCl5FThURygnvPxlA7+cIJBGbTtmIbY
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr402291665e9.6.1798624778414;
        Wed, 30 Dec 2026 01:59:38 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:38 -0800 (PST)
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
Subject: [PATCH 2/3] memcg: make memcg_wq WQ_MEM_RECLAIM
Date: Wed, 30 Dec 2026 10:59:26 +0100
Message-ID: <20261230095927.237372-2-mhocko@kernel.org>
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

memcg_wq is used to drain pcp cache charges. This is called also from
the charge path which is a deep callpath of memory allocation and we
are going to wait that draining work so we shouldn't go through a system
wide WQ but rather use WQ_MEM_RECLAIM to avoid any dependencies.

Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 7e6406805f3b..9b568475fc9c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6028,7 +6028,7 @@ int __init mem_cgroup_init(void)
 	cpuhp_setup_state_nocalls(CPUHP_MM_MEMCQ_DEAD, "mm/memctrl:dead", NULL,
 				  memcg_hotplug_cpu_dead);
 
-	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU, 0);
+	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU|WQ_MEM_RECLAIM, 0);
 	WARN_ON(!memcg_wq);
 
 	for_each_possible_cpu(cpu) {
-- 
2.98.0

