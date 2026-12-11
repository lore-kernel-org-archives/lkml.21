Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012702;
	b=qD1kudVW+AIjBzkeApht7Br0sUwccNidakk0P4U6z8GozwecHa+hDdbqsIoeQRmGR3Ex
	 f8Jg8UX/yQu42bhPvx/aM7awmHDNTQXSUu3GYdqrnPpF8rt8RBMoG7yUf0+TLVfFPZPQh
	 yN4FKiEGCDaAyLJ4dNI6epj+RxUszcpRQ/yYh6L6CVSOga9OM7C/TZGlkANj12SsKH1Mc
	 peBYBucFd5beLBh6tHYc4SzdsXtRodGGd30hWaVZGoyMQCWYfq2gSooDZGqHi9/O8/eks
	 RrY5NbEmYDkhTmatg/YB2ZwVOg7eAaH7szjEDHFUS7OX22ooNCdzO12fjAq/JxB3BHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012702;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=FkD3lS4AZVo8CI9hkyQXHAy8biy5LLhJWlcJLYMwClQ=;
	b=EGc5yAqruFtJJoHpiBfuR9C/au9Yo/YiSM+iYFQwoc4rshnYTCWzSHxOzIpLyZxVHJya
	 oT8Q+8fHQhUVX1KoNP6zzLLnRcf3f7d2wXxWQqG3ntcoHOunVBzzEQVg5kNSO9JwaVF5u
	 ZBcX3/HKN5PtSNZblI040zQaBGLNhkXP2R8eOxfqsOd2xC2Le46N6lN4U6xNO9MVFAEpc
	 jwx2lKtyZFOnXoM/a3vYeidWKYNJxaitElBAOmvG3BmAB7be4JnWtpLqQF1Q9VrlEpMrD
	 QECT49kwoQmwyfcgbCNA26aenPVJetw10mWql2m8vd3GZU2GWvIW3UMxKGQYGZ2/47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Eszo80CO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393AD606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393AD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Eszo80CO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797012702;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FkD3lS4AZVo8CI9hkyQXHAy8biy5LLhJWlcJLYMwClQ=;
	b=Eszo80COUUwpuz3ckVqBM3COtwXtQ6wOU03Xcei1mcxM9Mf5uKM4YWngIqcNm7rp2Qky7w
	hDBtyhgymTo8J8RbnCg8Pi1AtdG3fopvknYzpVhn7DatB+9/HJbB2BPh5MzdvtX4rqYTRz
	fMYAsj/JBZhDfDE717NwcG5mpH2CQ8M=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-187-_fVMzo62P3-ubBAXGKPh8Q-1; Fri,
 11 Dec 2026 18:11:34 +0000
X-MC-Unique: _fVMzo62P3-ubBAXGKPh8Q-1
X-Mimecast-MFC-AGG-ID: _fVMzo62P3-ubBAXGKPh8Q_1797012691
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A30111955F73;
	Fri, 11 Dec 2026 18:11:30 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 53D651956086;
	Fri, 11 Dec 2026 18:11:23 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Cc: Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Jon Kohler <jon@nutanix.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Chao Gao <chao.gao@intel.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Panayotis Katsaloulis <panayotis@panayotis.com>
Subject: Re: [PATCH 05/10] KVM: nVMX: Shadow supervisor shadow-stack control of nested EPT
Date: Fri, 11 Dec 2026 19:11:18 +0100
Message-ID: <20261211181122.1179653-1-pbonzini@redhat.com>
In-Reply-To: <20261204-nested-sss-v1-5-57de06f58b2b@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes> <20261204-nested-sss-v1-5-57de06f58b2b@reusswig.codes>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Fri, 04 Dec 2026 00:49:18 +0100, Dennis Reußwig wrote:
> +static inline bool FNAME(is_sss_access)(struct kvm_pagewalk *w, u64 access)
> +{
> +#if PTTYPE == PTTYPE_EPT
> +	return is_ept_sss(w) && (access & PFERR_SS_MASK) &&
> +	       !(access & (PFERR_USER_MASK | PFERR_GUEST_PAGE_MASK));
> +#else
> +	return false;
> +#endif
> +}
> +
> +/*
> + * Return ACC_EPT_SSS_MASK if @gpte grants supervisor shadow-stack accesses.
> + * @pt_access holds the ACC_* permissions of the non-leaf entries above it.
> + * Bit 60 also allows shadow-stack writes, so it is withheld from leaves whose
> + * Dirty flag is clear unless @dirty: the first shadow-stack access then
> + * faults and the walker sets the Dirty flag, as for writes.
> + */

The dirty parameter is not needed if I understand correctly.  Here:

> +	if (!dirty_fault) {
>  		FNAME(protect_clean_gpte)(w, &walker->pte_access, pte);
> -	else
> +		walker->sss_access = FNAME(gpte_sss_access)(w,
> +							    walker->pt_access[walker->level - 1],
> +							    pte, false);
> +	} else {

walker->sss_access was already initialized and the only difference
is dirty == false; so is this the same as

	if (PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK))
		walker->sss_access = 0;

?  If so, perhaps you can start by simplifying protect_clean_gpte's gross
bit manipulation and inlining it:

diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 05d7c6b681bc..43817e58c9a7 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -107,24 +107,6 @@ static gfn_t gpte_to_gfn_lvl(pt_element_t gpte, int lvl)
 	return (gpte & PT_LVL_ADDR_MASK(lvl)) >> PAGE_SHIFT;
 }
 
-static inline void FNAME(protect_clean_gpte)(struct kvm_pagewalk *w, unsigned *access,
-					     unsigned gpte)
-{
-	unsigned mask;
-
-	/* dirty bit is not supported, so no need to track it */
-	if (!PT_HAVE_ACCESSED_DIRTY(w))
-		return;
-
-	BUILD_BUG_ON(PT_WRITABLE_MASK != ACC_WRITE_MASK);
-
-	mask = (unsigned)~ACC_WRITE_MASK;
-	/* Allow write access to dirty gptes */
-	mask |= (gpte >> (PT_GUEST_DIRTY_SHIFT - PT_WRITABLE_SHIFT)) &
-		PT_WRITABLE_MASK;
-	*access &= mask;
-}
-
 static inline int FNAME(is_present_gpte)(struct kvm_pagewalk *w,
 					 unsigned long pte)
 {
@@ -491,9 +473,10 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 
 	walker->gfn = real_gpa >> PAGE_SHIFT;
 
-	if (!write_fault)
-		FNAME(protect_clean_gpte)(w, &walker->pte_access, pte);
-	else
+	if (!write_fault) {
+		if (PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK)) {
+			*access &= (unsigned)~ACC_WRITE_MASK;
+	} else
 		/*
 		 * On a write fault, fold the dirty bit into accessed_dirty.
 		 * For modes without A/D bits support accessed_dirty will be

(separate patch) and build from there.

In general, it would be better if possible to drop walker->sss_access and
gpte_sss_access().  The walker operates by mixing the ACC_* bits (allowed
accesses) with the PFERR_* bits (access kind), so for example you'd have:

  const bool ss_fault = access & PFERR_SS_MASK) && !(access & PFERR_GUEST_PAGE_MASK));

and it would be __update_permission_bitmask() that adds VMX_EPT_READABLE and
VMX_EPT_SSS_MASK to the mix.

One problem is that then PFERR_SS_MASK is not contiguous to PFERR_FETCH_MASK.
For this reason permission_fault() probably needs to have its "index" computation
use a new bitmask like

  #define KVM_PF_WRITE_MASK      BIT(0)
  #define KVM_PF_USER_MASK       BIT(1)
  #define KVM_PF_NOT_SMAP_MASK   BIT(2)
  #define KVM_PF_FETCH_MASK      BIT(3)
  #define KVM_PF_SS_MASK         BIT(4)

instead of somewhat abusing page fault error code and PFERR_RSVD_MASK.  This
new bitmask is shared with update_permission_bitmask().

Then the bit manipulation code in __update_permission_bitmask() grows something
like this to track SSS faults:

  /* Faults from accesses to supervisor shadow stacks */
  u32 sssf = 0;

  if (ept) {
     ...
     /* Require bits 0 and 60 to be set for supervisor shadow stack accesses.  */
     const u32 sss = ACC_BITS_MASK(ACC_SSS_MASK);
     sssf = (ept_sss && (index & KVM_PF_SS_MASK) && !(index & KVM_PF_USER_MASK)) ? ~sss | ~r : 0;
  }

  ...
  fmt->permissions[index] = ff | uf | wf | rf | smapf | sssf;

corresponding to the permissions check

	if (!is_ept_sss(w) || !(gpte & VMX_EPT_SSS_MASK) ||
	    !(gpte & VMX_EPT_READABLE_MASK))
		return 0;

You need to increase the size of fmt->permissions to u32 (accomodating
for ACC_EPT_SSS_MASK - which I'd rename to ACC_SSS_MASK as above) and
the number of items in the array to 32 (accomodating KVM_PF_SS_MASK).

In walk_addr_generic() I suspect gpte_sss_access(), once the dirty argument
is dropped, can be merged with gpte_access():

  /* Pass pt_access in order to set ACC_SS_MASK.  */
  walker->pte_access = FNAME(gpte_access)(pte_access ^ walk_nx_mask,
                                          walker->pt_access[walker->level - 1]);

Out of curiosity, how much of the series was written with AI assistance
and if so with what model?  If you used it, I would have hoped it to
fare better... or perhaps the MMU permissions are the last bastion. :)

Paolo

