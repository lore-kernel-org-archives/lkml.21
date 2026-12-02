Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205297;
	b=Z9biLpVK0qZuOE68MtWxSLwfNIwVAQS0IHjR/VNfq7F3U7VwKdI5EixCQy/brjUf7kO3
	 iNMdnI57OhlcBk1X68xY5lG+j4IIPhrgSKGXEgR0xV63Sgc9HoIeRdxn8G0zwcLbIL256
	 MDqrsE5U/G9z+QFSW8D3Vp2PPqXRtv02KyzeSNJJGMxywxROqPfyHYQ7BaT8cQlAzSEyE
	 wNMxPnAas/AAARc4FXqbAyJCXK9UvBqgWUkW7T7kLRo4y3i8AmGFQf18iEAPrarNjwGuT
	 nCKVNzcKKhEgZ4KxtB7sDSnyKaQKP08vkD7vtH9eMOQvHUGtbqYdjn9Z4WbjfPvA3Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205297;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F/rjYOwo2VZQ5My2yAAe9Tf2fyDNxCEZvb6B0ywXxHY=;
	b=Hk2cg2/zSHoc2T1wMrVt3eoTnz6DW6SODsfJWH9+mASVEB+wI6lgyijt4dH4Yn/BsPTy
	 uCkmWG9wQNoncWml7VP0p1LAGmyV7R+xjsaV3r8Ri07PRNFZ7FSKcdBAm6myaKYElJcRW
	 XyAo2Ndr+59fsOk0qYM7VSPi+DmKjmSvr3S15A9xxH5Vbkw8WMyaXiaosmPC+IsIz235b
	 SA88BxrrmDNIl8Nt/ytV1yLqu2dYH/Ac1afC3gfuSiZjbdkiXVXDgU0plYLtLT5Feq4Il
	 Qpul6aKV378nMIaQTfxxJojcywProVr6dAPXleoc6RyCTcG7jQnLsCNjmaEUw/dPEOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B8F606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B8F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so132492695e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:54:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205296; x=1796810096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/rjYOwo2VZQ5My2yAAe9Tf2fyDNxCEZvb6B0ywXxHY=;
        b=HykI+GW8pINnFG2MYiQ10T5F0DarQnE99Xn/nfI9CJIluuIkkwP2fy5O28F4QGjdm6
         VTVZ6Haqhm3FDjJ+gFhg3udXfAuJ1o3/9ua3ZBBiDopGnHiAiIhUaIidcYY//smuRvWI
         Ef+rvUS6hciD5n4l+sKIOtf6FNvrgZafdg6vTWjeW5zuvx/Es1FKRJM2Ig5y98o9YkZO
         lvjAVhQF5sXvNMHN+iLhFaenBY9TkwRDc0qGWcSH+vf+GoEk2vUargFR+FxvTtyR22z4
         hMEBQWzX0r7n666Fp2MH1Bb5COyKju3fmx2yRLFksxv8TOV7UE5ESvWsh5aIOYbDgxDW
         cESQ==
X-Forwarded-Encrypted: i=1; AL+hErEBS1+YsGmxxtqkglAL/S+qB8oo4pY6+q/ed5CHlOxSH/hmOR17aUfJV8IMYFAE7u/kOYdvEIA7mipLZEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LWFCIDHVgKVE6oWyXBWrSWxyf3njGzbUhEI6t3JefIqz6v8Ih
	YxtSGLsmX2QoC4EP5/BD2Oowjx6XsuruFM78YfoVe/se0qVHogL9m6IX
X-Gm-Gg: AZFdTZdaeRo6WFoeeuP75DaQ35Z/dm4VyIdOXAU84jYboNyn/42C0cgCYFt+5QzH0gm
	Bgv3EOz/rkZDEvLlHnwC9SzFU7jmm6D4egwn3W0Kw2PfAw+4ZklLDPX1Oc0CnZfPvFUWuDWe/ls
	45bHyGBj6IgJQcyIRPwfYYatH607/QHMVyEvXrkaL4Xjk638UzJxOY7NtsZPCrtwihRy9OBQfsi
	uyg9MyXt+v9A1flEbwXAp++HG+N6f2KGuvUakIIEDMltXWloMDLjQLgqnzQcBNSAGKWx1TtP1hu
	MALPOZp9GM6PZsdgrO5bFOtwKtuT8NBVBmeklgRTtRQvxxB6cJaH8EEKLN3HG18wQGuvJ5SCXJv
	czoBXIx6ZQbUvKprNRm12G0bevtb/R8OsP91Zk2zC0mJeSrkF0Th1465ErxttjcMWMuJBoi+blr
	f6PkkTrhLL9BfAmyIJdhst6Gd6pmtnaJjvckRmm8vh70BIW2+AAaVTuiOjgm7c71YRs8rxOWxsZ
	tHaH9Mk6awQkmhF5SPjTvAVKPvTw5xv3nwdVkCI940ToutccXNYeUa/xFEU1F/s1i/0VTpaZMkv
	U93xECVDNQcsbnm9c4SNayOF+xbbM9+rndtUupY=
X-Received: by 2002:a05:600c:e558:10b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbc9f80cb1mr97341085e9.1.1796205295742;
        Wed, 02 Dec 2026 01:54:55 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:55 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 01/10] memcg-v1, oom: do not sleep in worker contexts
Date: Wed,  2 Dec 2026 10:53:54 +0100
Message-ID: <20261202095450.296675-2-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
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

SVA device faults at the limit of a v1 memcg with the OOM killer
disabled can leak a css reference, or cause a use-after-free of the
memcg.

handle_mm_fault() enables the memcg OOM handling for FAULT_FLAG_USER, so
a failed charge can leave a css reference in current->memcg_in_oom. On
VM_FAULT_OOM the caller has to drop it in pagefault_out_of_memory(). But
iommu_sva_handle_mm() sets the flag for faults that it handles in a
kworker, and never makes that call. The pointer stays on the kworker,
and fork copies it to usermode helpers without a reference:

    kworker                            usermode helper
    =======                            ===============
    iommu_sva_handle_mm()
      memcg1_oom_prepare()
        css_get()
        current->memcg_in_oom = memcg
    call_usermodehelper_exec_work()
      dup_task_struct()
                                       handle_mm_fault()
                                         css_put()
    iommu_sva_handle_mm()
      handle_mm_fault()
        css_put()

Fix this by explicitly avoid oom_disabled path for workers. This would
simply fail the charge and bail out without triggering the oom killer
same as if this happened outside of #PF handler.

Fixes: fc36479db74e ("iommu: Add a page fault handler")
Cc: stable
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol-v1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..f2391eea4e0d 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1100,7 +1100,8 @@ bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
 	 * victim and then we have to bail out from the charge path.
 	 */
 	if (READ_ONCE(memcg->oom_kill_disable)) {
-		if (current->in_user_fault) {
+		if (current->in_user_fault &&
+				!(current->flags & (PF_WQ_WORKER|PF_IO_WORKER))) {
 			css_get(&memcg->css);
 			current->memcg_in_oom = memcg;
 		}
-- 
2.56.1

