Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730729;
	b=NMTDBTctrd8NaZuBKvdmDGBBnyMfLXN7hJ8MBOX/qvTWX9QzGI5KBErnNnRVxPROraiE
	 n/v/ZOKSixykPwJTDXlNfWulGG71y0zvN4XL3HLhyybqRjthjaUU0zq8EblodV87/TIve
	 X5hgK3rEOVvc38kf6bNCeDtEpkIi7VlT4j73a2Euxd7EU99rZZuG/PdTu774R0d1rOBcy
	 ym4xSE+BtsmVV3unVnd+pM1y7bwXZwTtpws4DHJe4qTFNYIoErIcaKwyZ6brPc1aHvTjy
	 XRqpm4xiJok5K6lBPcsk2kjmwE2eWwRk9Z8y6u/+xNK1sZrgoaJmc5ogSomN5Aqewug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
	b=L5E5sTstXEcOraLB4Y7unSyMR1guQnrqK4btETBfiBahEL4G9eYWSVSlLF02JPYIEYiF
	 GBUhr94UDNU3Yai5r4LFaRDJy93UdRhvD4kqHlWu/R2I1DGzh78sfYucOEWjLLQkTWMUP
	 MJ+VL9VMPtS2NRatnWm0Dr4k/+JACpHGHnjl0FgfstAaHHtHwLcKaV1oC4WhJcEK0roMn
	 GuNfz+b5JylJsxINv7iWc6m/RHm4h5llHuU+rykalxZ/MhjcwEDoZ6TLIAcd+69SoP5dM
	 ndPRiyYBJP2cqifO2Nw95oRXANwFIKECc4Z2gfsYOdBldXxGH4KDZgJI4ps/eU7pcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z9U/lYzg";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAC3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9U/lYzg
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so5277675c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730728; x=1797335528; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=z9U/lYzgk693Zj7Q6b4SSOJh0i9R8ZCrdKycd1ktNxN+NCiu3wxUhwpPyV5fMh1Nuh
         YBfFN+zfpSM5OUVppqJU/MP+x9/prQGMxMOOoV5Hk7zga2N4Gr48BBbBaZIAC0PGlGad
         wuiCD3wzZtPrcniZAzRnRoz3kM2iZUiBo0QBp+vEL/KW+ryzoWf4wwWqDqrnSa7eetjE
         f1cLAJySYDLD/ykM5lR3P3iQ2NPA3CMQIeN04JsZWMtSMYi8p4zaLTnOc6ZT1wacOb6V
         HLGATZU/0rfGNdg6PS2Y4ya14zRE4BR6kuQgss8XEJqDOOXFT3/v4JaLWKO8g4ShAHhy
         K2Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730728; x=1797335528;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=exCVGEmrqpTobqiV0vWTe1qq2LWhjHVOKLWX38Q0DubcHK/Dt+GQg7SfUYWXZj5ewu
         S6YorAlIt6y4gzdIico3UZ2J0+K9gYaZIFUw4nP+kdMGzk/XnlnFk2HM9HTKHnmbjPgr
         lxgLKtv85vL3IXVfzHwlVDD2UcK9IUBLI6K99xYMCDNBKl2GAh/0BCuPbKsLeDB7f8N2
         uicCShZFG2fd44gWqw+aZAe+e6xtfvYTymSEZf/ZkNVwLs+7SILVSurefLgaqG6x5sKT
         QADjuoYBEjTO0DTlvCKw2EAzFLYisJ7P7iubulUZcTmHstWAh/V8ms6d/O3id7ml5Ou5
         JJYg==
X-Forwarded-Encrypted: i=1; AL+hErGE+Q2KqA1yb1yqc+6ZRT5agaAic4K+iR+VuvXMnYAgevqXfp6faVqqf04jRzmssL+i3jedvi9FMYnhFrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Sd3GgcXIr3Igdwatc0srdsaBXIV7ko2otekB+qEn1pvIjk5Nw
	WXgHzbnWqJAOe3bjO7ktrEY7pJnns5XXKog6mfziYUhHuzthZ6YSE96tukdZ9w==
X-Gm-Gg: AZFdTZeJ80iWRQwfJQY6icY0tiaOWWpfdQqHhhK4a28/1Ht180XNCSvUtdbX0WOYZl9
	kuXCcD/IK/j+Zs5FfNCqyct2UzyUqRRVgH8R59ujD35MSKqmIqxyLqj/ixdetLuc4eiM5UCD2Aw
	2y5lUTSRKALKjc30+Rl4hnARYFPxWFZUZDo80SEWiS1W1wFpf2WLEhRBxwcR8HQsv+Mi492+7ZV
	Q25HAaDFbwwY7/Ir5pNJL1kLebUYfu7wlbJNWAqMieMaCs/1iObtnyeRPrNL+yoXPf3QB5Mz0g/
	Lq+NBzV4XxJqP0YFzMv5m46f30HkRC34gQpgU8ock5OIatLhIBqqUqTVF3cbp24UawkMUkHnEgc
	ldgXXgMsKX9auUfLh7ekGN4hbvrVfgOV6Z6KVKwHK1pCOGbJf4DWGqkDf4Jd1peqELwgK8bOnt+
	IGhjj+4ncif5PY0xtZjWWJdJWilZWD8atrN/lVWKo7fdB2mPtN1l0PlhB6/J9O2G56hna2XDjj6
	W1gA254Be/XidbA4CQImpjeXjvSoHWuoRSoWgjVh8p8Jr2053pJfNQZXVBznn1KPmodiTYmubF4
	+Y2vxC0OjVVNmgdJT4OHsp1BirQ=
X-Received: by 2002:a05:7022:ea55:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5ed0cb45emr5530205c88.11.1796730728236;
        Tue, 08 Dec 2026 03:52:08 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm44779157c88.6.2026.12.08.03.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:52:07 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <aw7bdETexi6sYIdb@gremlin>
Date: Tue, 08 Dec 2026 12:17:12 +0530
Message-ID: <ld60uv4f.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list


Hi Lorenzo,

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> Pages of a secure guest are moved to device private memory with
>> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> memslot is getting deleted.
>>
>> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> IIUC, ksm_disable() was introduced for this purpose itself in commit
>>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>>
>> Also, it seems there are other existing issues in current code.
>> For e.g. The current code can turn KSM on for the memory the VMM never
>> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> it's memory.
>>
>> Note: This was spotted and reported in one of the series which was
>> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> powerpc has to call into an mm internal functions. Besides, this is the
>> only remaining user of ksm_madvise(), outside of mm.
>>
>> Let's fix the existing issues and also address the reported concern.
>>
>> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>
> Thanks, PPC guys should take a look

I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
But yes, will get an Ack from Maddy on this.

I was thinking that these two patches should go via PPC tree, however, I
guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
upstream yet, which can cause a merge conflict with this patch.

I can wait till -rc1 release and then rebase this to be queued in
for -rc2.


> but I love us un-exporting ksm_madvise() lovely :) So:
>
> Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>

Thanks for the review!

Sorry about the delay in responding - was on travel last week due to
other work priorities. Cleaning up the backlog of patch reviews this
week.

-ritesh


>> ---
>>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>>  mm/ksm.c                                    |  1 -
>>  4 files changed, 40 insertions(+), 57 deletions(-)
>>
