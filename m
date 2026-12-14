Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242947;
	b=Y0EXbkTa38rDsPMLotkqOWscqlIgvy+hvHQXyxe5ndzT3Fro6Nx5o+TaIYIspbas4tRh
	 k7JYlhVoFVjLT9WHg93bontmjpjSFEfsalrS/doH1/7XS+4LX1UnUtr04Pc3xfuc6P4M9
	 UrtrG7UDUVhLmGxrHldHzIuCAvUftxvB1UJnbXAN2Oxot7+rDx13lKqEQUuyjLjLNmHz/
	 rX9BD2HuS2IY1z4pxXPdagBltsVNEW8Z103QVx98Z5cRztJXa8uwf6OZcYxwYUoLUzfoJ
	 S28Z5UyfsPXHu40P44U2m2TtV2zwyUmifAJTQjsCkcWjgl46NOvG5cRR2P8CoRq+K1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242947;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=IoXsg3WZe22nF9TaP6/yIja9KR88dovhn8+TbD2Fe7I=;
	b=d9O0MluHJEPC4/xJr3rUDxtMYVspo7zDqWNA/EGT2fYp1nuQocJQvrwFWwNsxTzZU8OZ
	 0kzQiY+LFZ5z0QhXAByhUZKC27Gp9YyCsbapEDl6jXUIW4ZJg9Q3/j1WvQw9vFWnZN7ft
	 Wv3apOqzL97+UPELHp9hRvv5W/RuKWSL/5HbbJBf9cZLqnhz0TlsPVVCqtM/8f+j7pnxu
	 o+16HtRBjh6R7Iys+tfMTK4Q6upGGgWfyj6wdzHcKcesUoLYppKlKqC1cO+QL/X1v+2Ie
	 3+D8WZ9DJR3QfyfM+cJdtp42KqKelCd3npobzS4YhaGKsqLD8GGexWTaE8pHJtq2Peg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eWYyTksO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435B5606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eWYyTksO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797242947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IoXsg3WZe22nF9TaP6/yIja9KR88dovhn8+TbD2Fe7I=;
	b=eWYyTksOVldJtwlz9tAaFeYWzOFxkkp9K/CQsmBmg0y7XjwXV804pDyB+ItLdLegKDn4bb
	8vVUffxUVmIvVZN6tDOC3k86bmI2+IfVSjFo6hN5/BjPq/l9o/TRI+YoHCKT1qs2RceqOG
	BRCI3tLimhlGC5akwLnK5CBfwJe+MdQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-590-a52rHjdEPfa8YnuEd-3SRg-1; Mon,
 14 Dec 2026 10:09:02 +0000
X-MC-Unique: a52rHjdEPfa8YnuEd-3SRg-1
X-Mimecast-MFC-AGG-ID: a52rHjdEPfa8YnuEd-3SRg_1797242939
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CEDC419560B3;
	Mon, 14 Dec 2026 10:08:58 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id BE2141800257;
	Mon, 14 Dec 2026 10:08:52 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Cc: Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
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
Date: Mon, 14 Dec 2026 11:08:49 +0100
Message-ID: <20261214100850.34619-1-pbonzini@redhat.com>
In-Reply-To: <20261214070831.115-1-dennis@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes> <20261204-nested-sss-v1-5-57de06f58b2b@reusswig.codes> <20261211181122.1179653-1-pbonzini@redhat.com> <20261214070831.115-1-dennis@reusswig.codes>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Mon, 14 Dec 2026 08:08:31 +0100, Dennis Reußwig wrote:
>> If so, perhaps you can start by simplifying protect_clean_gpte's gross
>> bit manipulation and inlining it:
>
> Will do, as a separate patch first.  prefetch_gpte() and sync_spte()
> call protect_clean_gpte() too.  Those two will share a small helper for
> the access of a leaf gPTE in a shadow page.

Sure.

>> In general, it would be better if possible to drop walker->sss_access and
>> gpte_sss_access().
>
> Agreed.  For v3:
>
> - permission_fault() and update_permission_bitmask() use the KVM_PF_*
>   index, first as a patch without functional change.  fmt->permissions
>   becomes u32 with 32 entries when KVM_PF_SS_MASK is added.
> - ACC_EPT_SSS_MASK becomes ACC_SSS_MASK and is part of pte_access, so
>   walker->sss_access and gpte_sss_access() go away.
>
> Two details will differ from the sketch:
>
> Bit 60 is only defined in the leaf, so it cannot come from the
> accumulated pte_access that the walker passes to gpte_access().  A
> leaf_gpte_access(ept_sss, pt_access, gpte) on top of gpte_access() will
> set ACC_SSS_MASK instead, for the walker, sync_spte() and
> prefetch_gpte().  It also checks EPTP bit 7, so that SPTEs only get bit
> 60, and are handled like writable SPTEs, if L1 enabled the control.

If you have to pass ept_sss, you might as well pass the whole worker as
in FNAME(is_present_gpte).  Whether to put it in paging_tmpl.h is up to
you, but if you do so the PTTYPE != PTTYPE_EPT case might enjoy some
dead code elimination?

> A supervisor shadow-stack push has PFERR_WRITE set, but with EPTP bit 7
> the write bit of the leaf does not matter.  leaf_gpte_access() only
> sets ACC_SSS_MASK if all non-leaf entries are writable.  So for those
> indexes sssf will replace wf:
>
> 	sssf = ~sss | ~r;
> 	wf = 0;
>
> Does that match what you had in mind?

Yeah, I obviously glossed onto most of the details.  Thanks for filling
those out.

> On the AI question: I mainly used Claude Opus 5.5 (Medium), as a kind
> of personal assistant.  I know the VMX and SVM side well, but I am
> completely new to KVM and to the Linux kernel.  So I used it to guide
> me around, to find where everything is and to see how things interact
> with one another.

That was indeed my guess as well!  I will review v3 once it's ready.

Regards,

Paolo

> I wrote most of the code myself, and the AI then corrected, formatted
> or moved it.  The same goes for the patch descriptions.  I tried to
> keep my first submission as human-made as makes sense in the day and
> age we live in.
>
> As a side note, when I went over your review points with Claude Fable
> 5.2, it agreed that this is how it should have been done from the
> beginning.  It only said so after it had seen your review though, so
> the bastion still stands. :)

