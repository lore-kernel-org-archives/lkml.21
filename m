Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896851;
	b=upkMbqL9250ER16zDXrZJkwGmFx9AEfnCLLDk4mi7NsVOwUzT1uWJBigOk0UmFHyyes1
	 qSr/Nc0+e/wWYWO90NpUlVvtX0fK1+QPhFuOSOutBmGPD12nfVclswvCvDS74YsHttgf5
	 J36WiLn3dfO6+q/3EYAFszJ8QbxthNmkdntpux2Os3FBouADOwlvI+vrQsyzPOhdVyKAo
	 1nalTYyzFQdBJBbfMwy+/pFN3+Rqc+wD7fxjBIBi1EEropsENVGRwwG1cNUggjsTeYLBt
	 AATgCeDSRgJL9v3o5zFbEex2OJjiqSq1j6UNYvA7+Vcv3K64Ox0PEi3Wnhr2WMxQ7RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896851;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
	b=G0fZjBrWPrwPJ68clCct++cxem2B3f8O004KTTXsokToUOJSj8NW+9myBB8vL7AmDBA8
	 5cfxtW21UvX97Ur2ysGt12oAgWIkM9e0C0Wi48mI5MiRJiOPIHTarYQEO49TONGtR7ac/
	 v60th/MFGu4HuwDSK+lt64w+CPzMaDaFpFJGwzo++Ur+Xz2hC03AZlHCC7gwr6eN3dOj8
	 mXk3abLNvQJ+n2AetmtjHbrBzC7mNPElUMzZ6oLsomuAyVY90C5LvacuyBtWoHhcLyOqQ
	 OdTPr+kQ+OviabH66Cr4T9QnFVUkb74qKMm75o49i0EIJnJklvwYhs8GRbWWsrmsV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BggDI0qB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JKElsnlp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2407A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2407A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BggDI0qB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JKElsnlp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796896850;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
	b=BggDI0qBnf6bhS+p4vGMRE4wLO1fLRtjZ6d1pmtpSlcaRAVh3hSBST51YwafG+94+wdpcW
	+KwMsk+ZQ8R5xh1dLLe4ofF3NW3y2IRmci+xNmOjbZeWF0IE2Ja2MGR87yjIMaxJnpQhgp
	AHmoKB5Tjfbcz2IFacSWTPbMaVkUcwA=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-Agnyd3YMOpC7PcqMZoJ4bA-1; Thu, 10 Dec 2026 10:00:47 +0000
X-MC-Unique: Agnyd3YMOpC7PcqMZoJ4bA-1
X-Mimecast-MFC-AGG-ID: Agnyd3YMOpC7PcqMZoJ4bA_1796896847
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso436294a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796896846; x=1797501646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
        b=JKElsnlpvka0PNsD7IhF6YtmB1I4uJe0J+AbvoL6x9b13jYhc9VIySxIWFd6+ScR1n
         ydu1xSyNtS2ka0QHyyOJatvYm8OXNGyA23hHdnCKvjqUd8ch9gOoh6OwP58ClqnemM05
         R/oPl/tCmhxPkHzFbDH8Cg7Mne/ucMAVo48/Z83Oss4LCcbaZu77oj53Ngm3daPDpJRm
         LR8GjB39uFsoIvichDaNNqLe5bJdc0iaerPPdULabyNx9Wu1HtEz7+lfLI7a6yJYgSzf
         5k8QNrB2HabI8bLNmL0ftuBrVdPZvmln6kXj4TfDpe/896n0IRIx6ZA1t2sJSthL4XOF
         e6ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896846; x=1797501646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
        b=MMptNqa/bF2VKzC+4DpnBQDqwg0ISxXgE605VBuSLBompulxQkebNyZJu85s0JVtYl
         MQ6XRpLdX6fIFqonyEsYSiJhKIonC+XzvkSJcSA1OkQU/wf7yhd5O+BnIjWb2NQjuG1a
         qjFccvFE4sy7J868VjVTM+W7m5MFTDUeFjkDNAO2N7v8oQ8hKYu+NbXHZ5NW38UWTgBt
         5YhtpIm3Dx4BrlnDcgYDDcs2fplNdWCFwDhGZ3I/Qq9KECWke7wXeIbioAjJh9ZQEuhM
         VsQAaREOnMkH0SNfEUtf4I85cdOyjzZThHVGoaAkyCs0La9fZ0ovwCMI0RsC9IWbqXPW
         w2TQ==
X-Forwarded-Encrypted: i=1; AL+hErEDkQXX+YegJHUTH0sk0bJyzrBPma/FrfHy61MAgNbjQa9PCVqVcN+AWJBMvjfn1mzXdmx6t9SoAD+thiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uELeMHhHVh5EPjp3kJ5/uv44dji0xTmB4SoP53usvWB5Qjw9O5N
	huz8wc145j+0v57s9Pbjx72ew7jTs+xiK5DX5vXMSuMvkL29NYHChOlQi0LWZTIHGANRLqn9joa
	cHQ8JJ6yHAJRuIL3Y2b1BZhdQgyu2WcuTXLfchFh+tkMfoOXoPqibHszzNp3/sJrO8A==
X-Gm-Gg: AZFdTZeYu001yrBZlrA7+r3oo6KaE99YDNyVVCx6wdn1kgBO/6uInMNBWSfazUrhLqf
	H2WrHUUohZRxjR5s+XpCyrhp7k+6lN1Rh8H1L/YiwG02AwQD+OBrdqK6UT6ub/krrOMJx5YxXlC
	C/svbb033FQnnXe7910fLSh6ID7V+tjm5dZcmUod0mBM7oCxJLVFxWA2TOSVhbaJBUBNeFZWkQ/
	ZiUy0vmeQfLDJJA+XrpB1L43UKUmcjQig20fG/kPM0CQ+m2puvmOC7kHpTqo+XVsTY2qI56TUio
	00wCgLAC+ZLgAKLljHcH+oFxpMbUOlUyqtnbfxDtrKBYSdKC+TsDfzDqaldGsE58/m1gh3Vu76T
	JykaSbA8d1Ugij5+ve20d9nbUSJdW0fGLiTiEARE2Odz5nLZySQTNvmFXRuxe2PHm/49P
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942681a91.31.1796896846509;
        Thu, 10 Dec 2026 02:00:46 -0800 (PST)
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942645a91.31.1796896845955;
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm3527151b3a.48.2026.12.10.02.00.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Message-ID: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Date: Thu, 10 Dec 2026 15:30:39 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axmSHD658nhKrC8r@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chris,

On 09/12/26 11:08 pm, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
>> The panic quoted in the changelog is a latent NULL deref in KHO's
>> error path, not a direct memtest fault. kho_memory_init_early() leaves
>> kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>> free_area_init() then calls kho_bootmem_overlap(), which dereferences
>> kho_bootmem[i].
> 
> Yes, you're right that the panic itself comes from the error path. That's
> fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
> series [0], which sets kho_bootmem before anything in
> kho_memory_init_early() can fail.
I hadn't checked your other patch at the time. Feel free to use
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> 
>> So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>> NULL check in kho_bootmem_overlap() alone is not enough because it
>> leaves a stale count behind.
> 
> I still don't think that's enough :-) By the time kho_memory_init_early()
> runs, memtest has already overwritten the memory the previous kernel
> preserved, including the handover FDT. So we should still make them not
> selectable together, especially given that memtest= may be carried over
> from the previous cmdline innocently.
> 
> So unless you have any objections, I think this should still go out, just
> without the NULL dereference in the commit message, if that sounds good?
> 
> Thanks!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name

-- 
Regards,
Mukesh Pilaniya

