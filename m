Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255787;
	b=zAGydMFV2DwSDeS4KftEvn9HyLSDZnEy9iFLwHqQSmf/hmkh0+mfJ5Lq0CCJp/kWznvG
	 TUX1OYPYj0GmwDMQxG5wU253gDycKjkkMqCPlAP1y2RfMxd6g5pOkTr37J8+vEGePKA1g
	 E22MOv4h6llGZzoMCh7bPWG35M0sRJTKo0D0j64P5zQdLxI7ubWMGoJJ/iRluwSP6Nbn5
	 KOZiTHZ7Geqr02ftPL0gaXIJtqYa1d7pLx2BSZvYeb/o2r5oT7HNu4mjhGXYss3C/FqRH
	 mFUGyMkhFg/8Kzg3ik27yN+vMAfHMPuJtqmNSU9b80It5rXeyOsG5a6UPWv/lcbMn0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255787;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sfm9LHxCXPhhgeL63YgJtxR2MxjWFts1xjgU2112wMg=;
	b=Noy16mlfbviCJPa5BaVJZg84K54p+m03sSjSmA/jqpKqRtxrItTiiSLsKb1qrpa7zIsn
	 xhC9tlQpNWHY/dDpGK0pe96nbGtdQL6VwdPR8jY1Bfas6eg7Kp1lHTEdE0+3hKqNK+LWe
	 lRnvlr4Rsmv4M0Zw8sQAMpLqFmN9I+xc6ZiQgXAU80OjMsMczVaBu/fQmrDxQiykdNgvq
	 mGX2Y3rn7CsOsZpe7UqhwDWKvJi2q7/7P5mnA2F9EO6xtecXUkElSpVZD/ldfHf3cVI5Z
	 9nUPF8CUrRIhDxjacKkAy7VW2/xm47PQgv8odAPg+JtXyjKT7K3DLnCX45T/2ms3ovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED69606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2565652f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:43:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255785; x=1797860585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sfm9LHxCXPhhgeL63YgJtxR2MxjWFts1xjgU2112wMg=;
        b=KUyZC2tCYaBREfXgXGZjHi34Q+sD3kUn1Y8S1cQ2x9XC0ZAXdmiFExeoLtHOd0rVDR
         G3Bi2ixjYWUra42sByMkeOAXW3sF4nhqYCMfpUDDLEzHbQcs7s7W1enc6dTu3D3Cgoh/
         UVaNbLhXMBodRE1R/w48zzSXPNRtSnyPu3kEKzgYiaT7JsrctXjvsLc/hjrrlqViddRQ
         VDnhS7ue1RLXFRvNkoZ75/lL7XQZzwbwWNsgfKNnsRHUScYW7Viq/TRAhhjT4GTH4uKH
         KXEKkPYrxlS35cGWlOhYO9EzZfbRHiHuQrMgoMhTHXK120qgSBLWIS6/kFiu3cKonwms
         GqcA==
X-Forwarded-Encrypted: i=1; AL+hErFN3957OivVG5yI7wXiiWVMySI2mvlw0XBQoK45YzSnGowo1XpNZ7SKqa6oeFwMQK0YxVaqhIgODDdPIws=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tDJ0p0xKFO1mqQH1hGeIOV9mATbKQorECZwZ4AusZK79418tE
	Yk4cR/8oCK85cKRUy3+PeMj+rtWDJUdYE0sb7jWsSrR5QHcVpxK3q1ZT
X-Gm-Gg: AZFdTZd4+oropSKOxplfe/CLNcI0L/kdmq+4wxcv3r/qG8JCSCszeV5LUq9wXqV99M5
	ukznGLUAMH2g0mREeosseP+0HammkJNQH1UCDJSB/jJzUaQyxhLCWSm/xOt8M98moxbFcWgfv2Q
	aZkdYuftNSjqz1FwHaPPZYs42VbmBWontSZLOM+4wp8zzBx5fTC+8jvw5biSEZBUOE6WzXRaSDp
	opwxlvnviiAGMGx3/zrSr0fAYzmEn97FoAzAuIvX3FeZottc2Cjrz0dHlXqBilxUF9jEpFA6GrP
	Uy+qlr80R85a1nwEpF+rB9r4ENhgcrWLMDhZaknAd6DBMDmKAArNuAnD/U8Z9VB//CZWiF70y8L
	5AKLMVKC1V4oBWynqMuUejnNLdjyHX1iJLkEGN5vH91tMmcMKYgXPSMVk5kCweS3i/hG/vUIsLs
	2nkPZqS2IcP75hbLYoVRxtHeYvyjcJD9vzJ9QQ6Nft953anyX+GdnqpvoyJlDP6ETLAcjTMDHrJ
	O6XmQMsdfqCe1gwSMDUYA0x2MXeJ9Oa4xpq8IH5H8v0r3ok7xReZduXkX23YnOX2SxNYlrE5lJF
	/mFEHR5b1864d9iuabpS0HtCmr5C6V/gPCe+8nxh8xKtiw==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr114615235e9.34.1797255784521;
        Mon, 14 Dec 2026 05:43:04 -0800 (PST)
Received: from tiehlicka (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm258498395e9.5.2026.12.14.05.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:43:04 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v4] mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
Date: Mon, 14 Dec 2026 14:42:57 +0100
Message-ID: <20261214134257.37706-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
References: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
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

OOM victim could have consumed quite a lot of memory through page tables
and those are currently released after we set MMF_OOM_SKIP in the
exit_mmap path. If the memory consumed through the address space is not
sufficient to recover from the OOM (e.g. most of it is shared memory
etc.) then we could go after another oom victim even though page tables
could have released enough memory to prevent from that.

Move MMF_OOM_SKIP in exit_mmap path after page tables freeing to capture
as much memory as possible to be released. We need to wait for RCU
callbacks to see that memory freed.

In order to prevent oom reaper or process_mrelease to stumble over freed
page tables they are checking MMF_OOM_SKIP under mmap_lock for read
which is synchronized with MMF_OOM_SKIP set under exclusive lock after
page tables are freed.

The move is safe from the forward progress POV too because oom_reaper
will run concurrently in case the exit path gets stuck and also if RCU
callbacks are not making forward progress for whatever reason and it
will bail out by setting MMF_OOM_SKIP. Up until exit_mmap takes the
exclusive mmap_lock they will cooperate in releasing the address space.
We are going to see less memory freed by the oom reaper because it
cannot tear down page tables directly but that should be acceptable.
Please note that the reaper execution is delayed so the freeing should
be typically done the exit path.

Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
Changes
since v1
        - restore tlb_flush_mmu after unmap_vmas
since v2
        - dropped rcu_barrier from the oom_reaper path as there might be
          an obscure case when RCU grace period might allocate
          https://lore.kernel.org/all/ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop/T/#u
        - set MMF_OOM_SKIP unconditionally in exit_mmap path
        - reworded the changelog to better describe the actual problem
          and explain the coordination and synchronization between exit,
          process_mrelease and oom_reaper
since v3
	- do not rcu_barrier if MMF_OOM_SKIP is already set to prevent
	  pointless barrier (sashiko)

Lorenzo, I have preserved your r-b because the last change is trivial
and my crystal ball tells me you would agree. But please let me know
if you feel otherwise.
I believe this is the last version of the patch. We have concluded with
Paul that rcu_barrier is ok(ish) even if sashiko thinks otherwise[1].

[1] https://lore.kernel.org/all/dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop/T/#u

 mm/mmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 4cb18b217048..982d50690997 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1314,19 +1314,11 @@ void exit_mmap(struct mm_struct *mm)
 	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
 	unmap_vmas(&tlb, &unmap);
 
-	/*
-	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
-	 * killer will only skip this mm if it's already freed all it can.
-	 */
+	/* Free batched pages during unmap_vmas ASAP for oom victims */
 	if (mm_is_oom_victim(mm))
 		tlb_flush_mmu(&tlb);
 	mmap_read_unlock(mm);
 
-	/*
-	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
-	 * because the memory has been already unmapped.
-	 */
-	mm_flags_set(MMF_OOM_SKIP, mm);
 	mmap_write_lock(mm);
 	unmap.mm_wr_locked = true;
 	mt_clear_in_rcu(&mm->mm_mt);
@@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
 	free_pgtables(&tlb, &unmap);
 	tlb_finish_mmu(&tlb);
 
+	/*
+	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
+	 * killer will only skip this mm if it's already freed all it can.
+	 */
+	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
+		rcu_barrier();
+	mm_flags_set(MMF_OOM_SKIP, mm);
+
 	/*
 	 * Walk the list again, actually closing and freeing it, with preemption
 	 * enabled, without holding any MM locks besides the unreachable
-- 
2.56.1

