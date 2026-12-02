Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241664;
	b=aOkb+faBrFPdiKGZxgOBEaeRrHUd+j6i0H3vqASXU58nRz3yDJWKui2SVvI4OTVEQm/Q
	 zhoQbsefhHIUQYyz3nNFU+5BNMEEAPpwUr1tTpj9V80j+vGXXB95RJNMRibvTrJfGw4/W
	 AS9ekBdPEA7oI1cZrGfO/r9RsujW5viW8DcGFK1rXK9ZNC1Lvt3qRE7JhwRMsPWmXTUE/
	 CaaB6f5XOc+gKLVh0oYtdvRKQQdyinujGvExnt8Upet3M1ezNqjsGoYkcYyhhEAgZPEL1
	 EXGBQ+x25AcKTlxlr5GXqmkH/ONAoNd4CKylta1XqtWBgJu29ihndlrvLHSotu/uyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
	b=KzPv2NipG+k00MkVle4XF8dPTHPGR1xUAeqoctSuHLMSfQGY0+ZNuhgbAeukKY79+ZdV
	 7JMnz7/WOQzTPty4PLEU3z1em+nRj6GWqPNLaVSKPmfGYAfw4PfDvV03snDsmxrM1zuG3
	 PoDVkMUpjXNj5J+MluBXEM7ezpdjOzfZfJ7wQIA34yqPIjbM4bBP8Ha6sFMcmRd2q9bHi
	 QpNbEP0MTbELa4lWELDe2pMUAEMH52CTvpdNt7sUUV3p48XCrHj0zPHONZGHokLxNEgrh
	 XQKrRKD61w2SbcuI/mS7dObY4VALxOdOBarW9LvK2uzbHza0KGEP9CNWq7G23Kd+Jug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="flXYcrS/";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F791606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F791606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=flXYcrS/
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b597143a81so3900818c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241662; x=1796846462; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
        b=flXYcrS/gr04hSP4iuQynU8uiVAWu+7Xg2ZlApYsOjW5vUzL+wKMykYnQ1E5Q9+UTf
         7l543W3iaHeDoBc5mpPQvApxr1vK4i7L2SVzi7gTiDyzepGWQKSR/O/9xLPU20659O4c
         99tGSWlNZ4tiJeT8C0zSm+3xqmPyDwSye6RV8Salf+Q3++8wks29pelDvT7AHUNbT1TE
         kylemvFh07ttGWO5W/Ro5BU7r0sdR/T5KNyVi2cUUPN4xvCBmks+d1oTzXp4S5XzKV2C
         xv2norx3AUZOEX6lltBj5gwMJHazMYiW7kJmcxLP6bkjVd2Ueqa9Mh8yP8mnP+YPUIpp
         iPFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241662; x=1796846462;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
        b=EUNnqFP8II+S809kmDseYl/lB/SwCvFskzsvqJoc1J7Zvz2fTF7CGF+FvucW1I3SBA
         sSUk8V4Ca1rYr0mXQSqK26M1JRLf8QZCCXRh6iQoyQoELElzB4XxuVKqq2qnZf23Y1Z+
         LlyaZrrGbiO+xGV5lv8H9cifZPcMDEwf+1fO49BtnW1Lao0XwerWpYlaYinZ3l0F9Mjw
         giTqYk4fiXEM30cMPJMJrkgyY1TNV9x/HVitYvxcksprQYLMKxt61CqsYHMDs6V4DLTt
         ygTPR8BxmJczvDVq4f14QWL73ogB6580t7G704oWeJh4TpCTezI3pynuOvv26wCn7Rhs
         k5Ow==
X-Forwarded-Encrypted: i=1; AL+hErHrGYVPbD6Ht1IkRf5bqRKlZxEjNdkEtdRwkmIaB29O3Zia1hH4ZKju3DGNfJHEvq/QIA1L3u4um6bOp4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zMkxRlekfwq2WOAtzzTgFb+pO+ApFYuNI8xVJzug/hheATiP1
	jQmwJ34kwZW+OMRt7khfPJyNV9KCi0pLM1AmcZlt2+QPUWskG7HDxPaSaZJ6ntdRBJIjOyudWAg
	8Zg==
X-Received: from dlbpt5.prod.google.com ([2002:a05:7022:e805:b0:1b5:9bda:4c97])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f8c:b0:1b3:a89c:c456
 with SMTP id a92af1059eb24-1b55689eab5mr51516173c88.6.1796241661968; Wed, 02
 Dec 2026 12:01:01 -0800 (PST)
Date: Wed,  2 Dec 2026 20:00:56 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202200056.3555477-1-elkin@google.com>
Subject: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
From: Elkin Cruz <elkin@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

insert_pmd() and insert_pud() currently check only that addr lies within
[vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
mapping fits below vma->vm_end.

All current in-tree callers already validate VMA end alignment/bounds,
so no existing user triggers this. Harden both helpers defensively by
requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().

Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Simplify checks to addr + HPAGE_{PMD,PUD}_SIZE > vma->vm_end
  (per David Hildenbrand).

v1: https://lore.kernel.org/r/20261125221911.1425213-1-elkin@google.com

This came up from a new Clang static analysis check for kernel bug
classes. The fix is entirely a hardenning change :).

Thanks,
Elkin

 mm/huge_memory.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index e167c9ea4609..bea537e9c7c3 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1630,7 +1630,7 @@ static vm_fault_t insert_pmd(struct vm_area_struct *vma, unsigned long addr,
 	spinlock_t *ptl;
 	pmd_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PMD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	if (arch_needs_pgtable_deposit()) {
@@ -1771,7 +1771,7 @@ static vm_fault_t insert_pud(struct vm_area_struct *vma, unsigned long addr,
 	spinlock_t *ptl;
 	pud_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PUD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	ptl = pud_lock(mm, pud);
-- 
2.56.1.911.g883d8bcb20-goog

