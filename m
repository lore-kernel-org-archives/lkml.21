Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205302;
	b=QVpN2YGrXaW4KxTmr4fF9zPXBVTCEmeHGpw+eDzNDDkKkthVM8LaYVbc77K2B4l+Yzlf
	 5DoH1Ls2LwQSRc4Oi81MH0wtW1CkbJIkerbSsO6pylP/XRSI98aym0OLgElR/sYQH7LHK
	 mVzusAu1w39+NjTG5KRD8aMEpUeVNi79ndd3rtkEi234EPcPbzG65/BrDDCWuBzUeCgV9
	 ZXEXoM2fKcpKwlc6UNz8cJp9n9zbP2tLds6cYe0jvENJFwK1BLFqwyzWRcYLtkDxAf9S5
	 Jo1oFVLYITwfKqGeXA+dJ1NsqW52/FdFbzXxgmhAzyXLbQCXgFLknSnHpMZPaTJtASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205302;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LhpGT+V8dcamTZJYtgXliKND0+4+4cGaJ3/2FKa1vHI=;
	b=gu5RIljgEK6iZE0nNsSFz9w3BeauaRxus+JzJmsF9hyYGAB6u4HmBPbZZmko7aKabHay
	 6JYGZ62BHbBbneUxBFGcQqQYfNefagOTUemJEpM9zFMAqyjEnhBYBZi8BR+Pa20emGn0p
	 ntO6wM4QsKk37LBHLF0s7dDo9FdnyRpJFD2x6e3ZDKVZryeAC+de1tcy7qbciGEt5iEcA
	 mORgsBx60+AUgH9VQq4pKMt7L3ZIctauGOX+cA5ZZ8JNOCB494mV4du85kIDnxTnjSUUB
	 CKhm8+nFesGQ5loIHSmyz5L289SOTFehurfhQ9A93HlkkOjGgspO/EMEmOgXY6FrLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E21606A6AC
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E21606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so161655505e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:55:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205301; x=1796810101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhpGT+V8dcamTZJYtgXliKND0+4+4cGaJ3/2FKa1vHI=;
        b=W74yQ4x8SdesnKI4umi2dwP+xmPzaUvFQn7MWQyp6zcIOo9rZweGPaLDPNkvC+kXu/
         rxmJeW3yIqitNBvc9Xke/TFMHg//sSHVO+ypSI8PMrq4lUUV902KKTybQW+hGyH82RmN
         s1w6QtRa0hkefa3iWWk5IMThyJ69Hxy+PvgUx3kcCB/lBHPIsYVm/2K4nyd8A7JRiCcR
         fDN/sHr4/1IFDNW39PSPGo1mla4d2etw3szEMLtLxbywv20y6+Km7SHRdddO6pquS/nF
         HINchGxz1m1/tBr3yvFOzneMbwugHDQF6EpCGoGz8/jddfQClIy93XrSQbnaYmUDCV4w
         l96g==
X-Forwarded-Encrypted: i=1; AL+hErF6LsJA99tpfLZWfuC8nNKxM3JLWVtpdn9lRhmx3zeyAzOXZOua4nptae8RotT0Z8HpNAFLpzvi9qblgaM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2MFTH6u3Rgzo7/FmgooYFmHxsNlITP/xXCUQRJln0KE9kxHcm
	AsITMCLYUrO73fHxuBrHJ6tMbDuCFIkZ5kO5xl4hWfNft0CL6AzAdzkA
X-Gm-Gg: AZFdTZfBP7TTvo1RQjUFafIzaEEljB74fy3cMzDybSOA927ijnipo3RQfhjbTdq0MYz
	H/l2TXbBdKa/0SMkNmrzj1KmDQptpqovK19+57F2Osshf5+9j6DsptB6gFv41xog/oluwiHZTIC
	QOlTT7jOTrJrCG1Sk6VXHPk4W3LiC9BwIT0QYCfBPO/0eL0l+7PgL7KUo0uQIS1B1j3HhErYrPr
	7tFY9kw5C+mGa02sp27APHc6o7Tq+V46R3RgO1KIdekTr6Z/ZOgIns2dR0b+I95863fry7po+iY
	3sPof7RHWUqfaTp5JIPE97V9LA3CDYmnFs1pU36InQ93/s1VnzK3otoHXh/PKnFtaDIYle8fNbx
	h+JfxhW6AnBHPXuWwi1rOTw83+KUMCCwrp1Kqim9mgS37klD5DsP1UG7EpW3UP6M0TVL0v6qgBW
	RoVWDbj2hSRddA1qIWByCMfgX32NtS8iJg+Qj9tlyZj+9KoOnQGCVwA0GMvKheKaVaOQM/wTttU
	0Mk+TOSWVH3VdG1hOZmtuLJupXZw4U/KG9jWZvh+bXnAR7bNXhsy8AFfL/duPOoR2vRepi+arIS
	KBWB4RhcpoQbEbhUKoHnHjsVKPq/kpUZnHetRFk=
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr281505945e9.7.1796205300967;
        Wed, 02 Dec 2026 01:55:00 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:55:00 -0800 (PST)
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
Subject: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before retrying reclaim
Date: Wed,  2 Dec 2026 10:54:00 +0100
Message-ID: <20261202095450.296675-8-mhocko@kernel.org>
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

In a memory cgroup with a small limit, the OOM killer can kill a task
while most of the limit is taken up by memory that is already queued to
be freed after an RCU grace period.

Memory that was passed to call_rcu() stays charged until its callback
frees it. The task_struct and the credentials of an exited child are
freed that way. With MMU_GATHER_RCU_TABLE_FREE, so are its page tables.
Reclaim cannot free such memory, and call_rcu() does not throttle its
caller. So tasks that fork short-lived children can fill the limit with
memory that only waits to be freed. When a charge then fails at the
limit, try_charge_memcg() reclaims and drains the per-CPU stocks. It
then calls mem_cgroup_oom() without waiting for a grace period.

Call rcu_barrier before retrying the charge after unsuccessful reclaim
(slow path) to reduce this potential issue.

Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 84f4a8fd4d16..a8dd933273c8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2800,8 +2800,11 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
-	if (nr_retries--)
+	if (nr_retries--) {
+		/* Wait for any potential call_rcu memory freers */
+		rcu_barrier();
 		goto retry;
+	}
 
 	if (gfp_mask & __GFP_RETRY_MAYFAIL)
 		goto nomem;
-- 
2.56.1

