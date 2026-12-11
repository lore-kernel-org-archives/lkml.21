Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971636;
	b=MvDJ9j+wSCUk56aMHZVBkk3TrJ8i8O6TgPfAogjk5sDmnF799qAIUYhVuLf4PDnD11dR
	 jqXMHPqfWGJ+5QkaKdrcxXsGEelr0C4Tx4gcWIwPPKPdwzeQ/dpnMltNY+SGCQTK0rLOu
	 SVgmJIiDov4ntB2QZdA201u42J/H3SYfy44y/T23bMhAYsnn0e0U5qm02yRTY48cvy6yv
	 MSbvTqqTQ37QApw0GmQDiofkjApEWoUZ6VODYFkdSXOwxoKJtaR1rbzP1mnMl+DVbCJNI
	 frVm6DW27bjMu/AS1eQuFwZkXjmHZW2OprrtrOSEnKNsUpDQ4Y1IEW2nyf+Z3A7y8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
	b=4wn1wbsP5XGEdJ8cOF7vcwT/DVpfT3935Z4VdS5AhtPgMZywATWCFt7AvPVMdvtrIs09
	 gqlL6PGEDW2vQveLGYuvDZmlYKdQkVqvrSkfPf/XTM1VeZWOZnJGS1QUhdtpjWdsYFnRo
	 CB/9YGNnRO9gSsWWtkkDZjVHZAihrBL/F8kRzmpOB/BbLREBjChm6N5i3AIksoA406fJr
	 4ZewhRZwPwK0b2TGhqgcHx69bTPfDQNfNE9FHMRfqjXyMG4AISTAXZxkAGb5aKMMAOpyr
	 9xyKG4uHibs4bTZGV0Hi8SBcUtopQEJg1oOtGYIoYnrp1oLb03zArS/6+pHByE7CqnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RsoGH29H;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E86C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E86C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RsoGH29H
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso2986517b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796971635; x=1797576435; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
        b=RsoGH29HAhZZCIO5vcYYlSAFbUAiiYvsB78h4tSbXLVdUof6IlPC6FHKkNW7pplNRE
         ZQU7kPoFYInxoK7w7MPIRQBnM63Yw+dXIiK5nDTIs79giRWWP3z6RrEwltFHmUDmN9I+
         U5GOUDcdHdAbbP0OS5kGx84VyZ/g8aP/lTC5E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971635; x=1797576435;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
        b=GIKrCMaKTibIcJfwxTADzSk79gd5MbGUz2JIkVzAIpFE0pwrdiyKQD47QCPPaLrEnq
         Ve02WoqdAkIQFTf7RvRpuviF1f4qef7itn0fKj7IYssi3wI8Tv5ppPNpZ9fkJllW6aco
         bOkf9Eg1bJJsnGGpUPWQ7oi1Q66Lz5MABGuTH5yDz4u00NJ08O2R+61m3xUbI/NON3sn
         R8Eg/cc6tXlOaqqzpWk4J8z3OqNLH3vkeyD73gKPKtdvYMRNaymQUEJFiIdBUfOFp9cd
         Zv3qVdzK+X3B/VV40ti/omXwtc+5pVzQxEhk503RW6XfS88UHbismsUTf1j42pYyKhEm
         0zyQ==
X-Forwarded-Encrypted: i=1; AL+hErHFyfu02jg5oGybSVBXPCtnudOfmeWYCB7n8yMIPf/JMbCzwP8oxJvAd8Q3MyqIPzMJZmIJ0w0fCkEq0YU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9809J7NJHUJmmzL+NwNYLaoB2+kq3VMZUS34eUa08Zl7Marj2
	mV/9SHpqOIc+JsBis+YKs8ewNzD1luHDJeTIHiiVMY1H6AyuHp3Jw3dn7OJQOej7rx8=
X-Gm-Gg: AZFdTZfcxGQBKxD3lxRM9BmGrqSHAFIXVuK+dN6ElxeMK7JCT/2qtshfDGNz+Rz/Zsp
	FhACUWTenhnC/eZjg8e9gcPbklj3W8sLRcKAUINUXF6HlURlN9BwbRCyiCJRvocI5k29MU8cgk/
	+ksGVZsymqzjqLUVyJlqNIeZhwVPcZ3zj5AI/wOeWj/eVm0zKIp2T+8R0Hdxdt2DwDzuODdBJQb
	86sJdiJPiZgzAlxOej+GEsfxg0KDr4OrLh9TViXNHbENFUsQDWykVHN2/SUCo5SZvjAYoUcLsMv
	Hcp7AVjJHrxB9lMgzUOHmdb6Kw11RSuglR0aJT2AkxzpBxesxkzo7GaaA8Xap94FqyAmoWgZ+E5
	AKQRqsSmqZAMO/ETHWNxOSiV5tqbOkCztE/5h50oPiuKaPBPchzIWsdY+GIitzyRF90VGAWzJRA
	xiS+6F70QlBuoJSs/rbbs3MWRF2QCc+d8k5A6E+Lo3Zx6AgYf93fnAqXi5bPSgmw8dNGMaJvIiN
	7jxBdJ+8cuAWHeL35nEXoPcZ14mzoltNQwNB//RGm8bbuuZ0HqvhSSRX04/KRNqrBAR6q7ZClyb
	d+++RxbsBgcs/qYaRgpbWr/VYhiV6Bl2k3PPt8r6FmuBBSnMSNSo3zttHtqBqk2sjSRUpupsC49
	1Wjl/zaAKIATuvMikOTmnad7gCg1wkxuE3WKWiLQMPDd+leQmjehpjBvLIwaQccM2k28t90VzwY
	j96ZCvjeBlPb7c9n7/9cXje+WAwiZWihNBcGc8D65oZAGbfH+xyxe2Ozxy9YH308FLO3YDJZpbe
	QRw7X3qFR42vI5pcOCr
X-Received: by 2002:a05:690c:dc8:b0:8b3:527b:d18f with SMTP id 00721157ae682-8b75ea81a88mr10012207b3.11.1796971635287;
        Thu, 10 Dec 2026 22:47:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff50sm6834687b3.4.2026.12.10.22.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:47:13 -0800 (PST)
Date: Fri, 11 Dec 2026 01:47:10 -0500
Message-ID: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] x86/sgx: use the page walk API in
 sgx_encl_test_and_clear_young()
To: Jarkko Sakkinen <jarkko@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    x86@kernel.org
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-sgx@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
    linux-mm@kvack.org,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sgx_encl_test_and_clear_young() uses apply_to_page_range() to find the
PTE for one enclave page and tests and clears the Accessed bit from it.

This is pretty wasteful given an enclave page which has been added but
not yet accessed through that mm may not have that yet, so
sgx_reclaimer_age() ends up allocating page tables just to find out that
the page is not young.

apply_to_page_range() is also an interface which we want to unexport and
eventually get rid of, and the page walk API already does everything
which is needed here.

So let's use walk_page_range_vma() instead.

Also while we're here, for a young page the function now returns 1 as
the kernel doc says, it used to return _PAGE_ACCESSED. Callers don't
care, but it seemed worth cleaning up.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
I don't immediately have a machine with SGX easily to hand so to check the
conversion I ran sgx_encl_test_and_clear_young() and sgx_vma_fault() in a
VM against a VMA set up like how sgx_mmap() does it, with an ordinary page
behind it in place of an EPC page. Testing on real SGX definitely
appreciated.

 arch/x86/kernel/cpu/sgx/encl.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/arch/x86/kernel/cpu/sgx/encl.c b/arch/x86/kernel/cpu/sgx/encl.c
index 3f0222d10f6e..38d96e06eb82 100644
--- a/arch/x86/kernel/cpu/sgx/encl.c
+++ b/arch/x86/kernel/cpu/sgx/encl.c
@@ -4,6 +4,7 @@
 #include <linux/lockdep.h>
 #include <linux/mm.h>
 #include <linux/mman.h>
+#include <linux/pagewalk.h>
 #include <linux/shmem_fs.h>
 #include <linux/suspend.h>
 #include <linux/sched/mm.h>
@@ -1109,20 +1110,17 @@ void sgx_encl_put_backing(struct sgx_backing *backing)
 }
 
 static int sgx_encl_test_and_clear_young_cb(pte_t *ptep, unsigned long addr,
-					    void *data)
+					    unsigned long next,
+					    struct mm_walk *walk)
 {
-	pte_t pte;
-	int ret;
-
-	ret = pte_young(*ptep);
-	if (ret) {
-		pte = pte_mkold(*ptep);
-		set_pte_at((struct mm_struct *)data, addr, ptep, pte);
-	}
-
-	return ret;
+	return ptep_test_and_clear_young(walk->vma, addr, ptep);
 }
 
+static const struct mm_walk_ops sgx_encl_test_and_clear_young_ops = {
+	.pte_entry	= sgx_encl_test_and_clear_young_cb,
+	.walk_lock	= PGWALK_RDLOCK,
+};
+
 /**
  * sgx_encl_test_and_clear_young() - Test and reset the accessed bit
  * @mm:		mm_struct that is checked
@@ -1148,8 +1146,8 @@ int sgx_encl_test_and_clear_young(struct mm_struct *mm,
 	if (encl != vma->vm_private_data)
 		return 0;
 
-	ret = apply_to_page_range(vma->vm_mm, addr, PAGE_SIZE,
-				  sgx_encl_test_and_clear_young_cb, vma->vm_mm);
+	ret = walk_page_range_vma(vma, addr, addr + PAGE_SIZE,
+				  &sgx_encl_test_and_clear_young_ops, NULL);
 	if (ret < 0)
 		return 0;
 

base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
-- 
2.56.1

