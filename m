Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732875;
	b=IwiGUXW9D9Iw99wC2n12D55HKgO5Mk6rcgeHwPVU61feoJPR14X/LCO0Ihtm6D8+hjzu
	 Ohzz/8BKtKr5B0n7ZTW3gxX1sohZiy3Angar9cg9sMMwrTsPeuJWmLnDvqEzn+2rrZUgs
	 6eSan4NuwyIl0C2d66/m1eKoTabfJrVHuDwdj9Z4bdVvuo1MTkZdFp1yKb0jz35GzvTdv
	 xRsCaaj7XK7DAxiVGTV4NHZj+CnByQMMsL4KDBgRyCy7DO1LzoQKAShK1G24e4Kzk2Vts
	 F35WDWHw7ZNXUH4viD+dygsfzklCLLfJnMvj2mJEMzIzsYuxwWZj0esX6+hoMMbh8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
	b=Enmt1ZMNaEYayz1mE0qn2gXwiFP4FV/KQrDM1VVHdbJfnrey+QeHgIFR3gxFddD2ouwK
	 zoIBtFg3AXyRi94XIlT7ZWQV5pRBwjKIZYKuVfRZGalkZzXa0J26D9eB5XyYFKfD9lma0
	 Ue8I80tfvQMcMfzmfJDKb5lR6Dwi5aCYADd2tGsLhXP/IJm0npBLJWtRbhL67EffuIJAu
	 +SPDGIvNtH8Ae2P5/H6rhlFGFd0g0Msb0Zk3jyp4qI1sBBHBklJoDLkUECcusQcY5sgtq
	 CttrY77+4ee5NjfWbGV/KyfpqHuKDmhGwjkgfQA/6U3TtqgMrnurt/eUVMell8TzeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stT0ThkA;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD20606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD20606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stT0ThkA
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5df1f13so5196006c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732874; x=1797337674; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=stT0ThkAqRkbmS4+Q1oub3RZAVrQy4WyN4R6gbJZQtX4h+x9rDAcafJBMK9GvXl4Q7
         gBYVrROjfTYMOha2N1i6FRn2dUtHydNUV5FwWR4afuzDiB1oUlE8dpgggm54lG80apVO
         GnRoJtsZCvirwTl8LpR2I9FPHnd4s+A6CbCx83HeYwH/aM2fo4ejBZbvqFSNgXMeT09K
         C/nllqeBlranw1ZWFRufRLMmretH6Bo7ed+iVwa9B04qjPMmePU8b/dmb9Khx5PQgjKo
         scMsaI+b/cIv8Cta967pauOiDT1R8MwsT/mrFJIyHc04NRpDzyGeVvUW0Aj5kgBcbRVo
         UxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732874; x=1797337674;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=2lVBWpPnHpj2j8c3X6FF15flHBh78mCp3HCh9/ut+7BpsjciG6HZMFSQqbxcr+U/bc
         I32dNAnW9tb4xq5oHzI4lM8xKGVRhWKYl7cHRQI9tWcps1sHsNOCGr+y9gMYLXhMjYYH
         Al9pEuX8d1UVGyMLN3bDEbBmMpJ9E9Yhgb8+02fM99nRm0r0uckGRQIifbJPJaD92sRh
         JGoX9wSsx+M5KIrXvmfTC87YAaFlz9BwP3VS5ylE0FiiHuluQTouFOYHxxK4ddMEh5J2
         idwVKpgqioXFrKxq0JNp9A9ldkiBtYmw3TU/G5BTHhluqQ569yXASrAMEIznWOcMnljD
         /ABw==
X-Forwarded-Encrypted: i=1; AL+hErEIxRt5cmJG9y4xeNO+bOfdX0w8dDcWKtYnc/9A+U7PeVPxv0ZYsQ5q/JR7kUwK1lq1yxtl9w9h+k+rS64=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DJn3OIHfAC8i96WuGyTPr43wTU7j10nKAjCquflzBRWbRp2Hq
	hafbFOJ+k4PjYCyX87KhkkNPg5gOf5ENWBVypspgsVp0sg26BF7wpIHG
X-Gm-Gg: AZFdTZcNMTUQZQ1gN9+p+ZwB5fzDM8xbon3tLrM0sxchN5OTIzW/iqu5C6bYZ/H2Uzz
	Fm6EAtu1oDeoh8M5ouAQUZnKYd8oOhbwpwgpSxcW1oZ75HRt88ypoSpXQhgpZisWUIn7+X0hKlR
	kDv0UsBG6CRQX0vzeCqabngQfjsvh5vx6zQrLThjFbKqTR9t/HVIhiu/RNriuMOnEmPWYMcK2Dr
	/1X9Bd0xgXgFRR4pGKWqnFUkBxA8mD8W5POXrYHO1bzvjuEDWV4K7YtCQFAPU/p5AJc8VNWZ9Gc
	betQvUtmi/DT0O39Zu95T2SIPa333WcvYqChj+FalrK+1ho2OhyOu48RU6/YJ9reCnW4UsYoHNC
	zr4SzITkYCGI1O+b4VIfbZcrG+y2OIf6ya8foIB7Tidkf/KBZwv+jGqrMXc0dRA+fOvb2G2v1G8
	g1MfHUW3gT4QWu9fgklMeENruXl5LbReSUIwWdbN2a34uQOAvXGHKbR6RFP2HTI9IOZEgs1tlB7
	a87pUpaWPG1Gm3kerbvzbkL8kQ7dyUye+fBjPZhCBqsnGOjkMfP+miDEzsO0pyd5hrPabO9lC1Q
	XV7AMDFPweyP7PoTkkQwYPamaoM=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1b5d705ecedmr13107550c88.5.1796732873612;
        Tue, 08 Dec 2026 04:27:53 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm9222734c88.5.2026.12.08.04.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:27:52 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <axfylkW0wUOBPu0C@gremlin>
Date: Tue, 08 Dec 2026 17:51:18 +0530
Message-ID: <jylkufnl.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin> <ld60uv4f.ritesh.list@gmail.com> <axfylkW0wUOBPu0C@gremlin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Tue, Dec 08, 2026 at 12:17:12PM +0530, Ritesh Harjani wrote:
>>
>> Hi Lorenzo,
>>
>> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>>
>> > On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> >> Pages of a secure guest are moved to device private memory with
>> >> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> >> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> >> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> >> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> >> memslot is getting deleted.
>> >>
>> >> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> >> IIUC, ksm_disable() was introduced for this purpose itself in commit
>> >>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>> >>
>> >> Also, it seems there are other existing issues in current code.
>> >> For e.g. The current code can turn KSM on for the memory the VMM never
>> >> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> >> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> >> it's memory.
>> >>
>> >> Note: This was spotted and reported in one of the series which was
>> >> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> >> powerpc has to call into an mm internal functions. Besides, this is the
>> >> only remaining user of ksm_madvise(), outside of mm.
>> >>
>> >> Let's fix the existing issues and also address the reported concern.
>> >>
>> >> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> >> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> >> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>> >
>> > Thanks, PPC guys should take a look
>>
>> I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
>> But yes, will get an Ack from Maddy on this.
>
> Apologies, not meaning to say you weren't a PPC guy yourself :) sorry rushing through these things.
>

No worries at all.

> I meant moreso the PPC maintainers in case there was any objection there.
>
>>
>> I was thinking that these two patches should go via PPC tree, however, I
>> guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
>> upstream yet, which can cause a merge conflict with this patch.
>
> You mean the fix? The conversion itself as a whole is ongoing long-term work
> which will take some time :))
>
> Is this change predicated on the fix?
>

I think this Patch-2/2 will cause merge conflicts with this change of yours [1].
Since both are making changes in the same file to the same function.

Since your patch will go via MM tree and this via PPC tree, so I thought
maybe I can wait for your patch to land in Linus's tree first.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/arch/powerpc?id=73ddf791f24945b66114d520a33935548524d111



>>
>> I can wait till -rc1 release and then rebase this to be queued in
>> for -rc2.
>>
>>
>> > but I love us un-exporting ksm_madvise() lovely :) So:
>> >
>> > Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>> >
>>
>> Thanks for the review!
>>
>> Sorry about the delay in responding - was on travel last week due to
>> other work priorities. Cleaning up the backlog of patch reviews this
>> week.
>
> No worries! We're all snowed under ATM I think.
>
>>
>> -ritesh
>>
>>
>> >> ---
>> >>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>> >>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>> >>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>> >>  mm/ksm.c                                    |  1 -
>> >>  4 files changed, 40 insertions(+), 57 deletions(-)
>> >>
>
> --
> Cheers, Lorenzo
