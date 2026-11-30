Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053282;
	b=O7ZgqV/1TLM2v9qLQKHgUqeG2mhrddCGPU+XG5eMNyxHdDLZI6eWK6Hfxvpt0liEQboJ
	 T9HUnUV7NOGoPq56ff9c2xjASL/ohHZZodLLhl222BeqvE9Kc/Zi6uxmAQq5J650thrWb
	 CuhFG88uRAffoNcrLgpmVDtgfDKJxNZU8/rv8794mpYY4csfhbS4IfsV/x71JX3+CnnTL
	 KQQnC6AAV1Q2CJNwBIYmrp1shzY8GFbRdGu4jYueG4Z74qBi3egBHwfo7CimskMvVzf0P
	 Z4TvztmPm4F2OW+39Vuaagnk58x+RDzaiEos+rn+GISSGu6f1uxjONmRl/1BIDKjRPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
	b=loiviPyeUlh3rkUdLR4FH2lVnm30Sx0QEkc3EvKP9Hmpxc/OoKlCHDVMki4vKquJTSNl
	 LQNeP0So6Dy9pxc3RNPGlDyumcDllu8A83tBaQftLREvZj3r4NuZjtLO+LjQR8ax+R86B
	 P9crIBe1mKNoXXoGMQL3E+4hF0eD71vCYlED9DH3yVgfLA7uq8rodrKBt9r9q+2EdVk2+
	 Zarq0VAUrQAR1RGh5K9sB2WYC1Esicq0WWXjryynrh+iHkRwRebXvXxPjwNK6Fl5JAcs8
	 P+BW1zleCS8nDqx19PaBAy8jZWTRAYonZUeq10AqCGRwza5x2pPuAsx49FTQSBTLVwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaHdcJmy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1AD606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1AD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaHdcJmy
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso7363955e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:41:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053280; cv=none;
        d=google.com; s=arc-20260327;
        b=WXsm3HIpbu57RWkTMU6j7+Rnt4SK7SjIRXn/B7kaiNt7ISp9jEIyY5sFJo9eQjW0jD
         hRdCdsIz5xmm0O5vEzJuWkdW//QGqMaAMiWp1d58v7oOnU/6B7/rDaygOq2tC20xVTBl
         Jm3JjUIQ7Fiqd4AP3sbKV8Ia0K2h2txd1ToLAc2Sf6yQtmgVbE5LI61XnCfmwWZ+KeFU
         Dmb0T6WEBokdlJKhIXGoNVVslwzJeySucrCJWqi213D0CALSiHFalXAZtFUsQE70C9np
         qA/EteMDh+sLPXuamOWeqr9a0lgWk4lZlZQikUXMc3gJFGaaXP5tX/eacQJVHNOdOR2S
         wjMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
        fh=RytcDFIjOA3i/iiBrDYna0wPFYaukqvqpVB/w7u5RbQ=;
        b=OsNrdasLoEKk2YajL5v2kelRgxiD0k1EN2VJRFEYxBcbKnXjbwVxGSyTGK/PmE3c+K
         COCV5BrzaSUguFR8NXTv03Vt2A6rf8oWID8MUO6Y37iNGQseuSzs6wqIwNbdkfYZ6KSm
         ZLXzWyRGP2XG7DqVHDshfmQnCiKxuGHagk5or/4aHpVeuSLGPhNqWvRUboUbjLASU3UW
         HRWGwcyHve3CJIHwIjOMdZOpcvFrfNqkvJV4wWTHXoc043vHPcVI/tqeXityFzTaAFRa
         jpa4HI1A0t1WM/Ux2Mdz7FYki2SrTLzZYpMcwuOqRkE1U46HapJeITNuX+rQNt9Cqcbr
         iA2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053280; x=1796658080; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
        b=BaHdcJmyzjTcL92YF3Iks9QGgC2MpgJWfdcl0vH2gr9BPibfba7+0VltFz6WbwgM6s
         rD7VkqKnGCjB/3cvSqzoJzvLTtDGfgmIqcGYiaCcT579cvqm4qHbCQEItnbNU5UML0Xb
         pA0srGX2MfhZclPNm8MU+zbd35s+MNu057oqcJa35UikypnBdnIwVW5i/+7cbRDk2Kq4
         v2ifJ5a20owxILSCjiqG5MqFnFXM32u8BcsDGgL4oonyImzAU1wq9BVlf6wPQtWXB+fy
         rc5RSvGCPAAqI8Ql92OVG2xYMp8cVC9c1a8kYNrQn2k3sWTBlcEgpSVJBVtDyvaCtM1W
         XLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053280; x=1796658080;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xm4yHp0KtfPW/OVT3Gqor+xgNFUcA4bWbvdg7O++c/4=;
        b=EbUkVaNdwW3Rv6eqemF7l9vIgJ4NACpgvwKA0sh1eoFVVumTijAuUNAX7Mugn1vMsE
         DUA+E9c2e8ADokSdKQ5dEpr0+X6DfIFaPsc5bsXKnxrro8DbNao3E3z5aFRz7Ykgz7t9
         /KqNW+MyNHOwVDfZ2IPaaAPQPT1p3TdT++nBt+kYqViVDwinayuuDxuL90YVD8BHwakg
         QKWdB3cQq2pcln+DTRCMzG8kXJbEm/FKcml7GfQY9zBVzy02YJLSG4pgC3L9v/tjyEz9
         qkYEKURuuOiM4FBo9I8sZN3/oZMxIA1LIsEabAKgPvsMeF8uhOj2PL1eSejzxOlW41cC
         tq0g==
X-Forwarded-Encrypted: i=1; AL+hErFv5Y3M9wy+vWTlmExDki11FxbLRYD+fHFYHfcmrdV3GLw0URXC4cqJ4Y3bY1cwNfqHauvw3p/nC8i7TW8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/25qxCbXTsBH4NpMhuqGco/5Yy/tHQBdWIT53B8UH+SGQJGMfO
	PXmLZsVjl3osvyuyCKe3twNSFuzOHieiDbs4CdY/fjHPKCCyOMXJ/teUSCqb6qID5iMTUXm8pMH
	TQGaQkhX0iKZOfkX+66woM9LyIXDhCuI=
X-Gm-Gg: AZFdTZf4pwW6XHUhkuU9wqdLKAqLmViZH1OCd0obqutj0Px/CzcufH0M6JDu3Q3hyDn
	mFIVZlygYSFXSkjtcg7B/5kUUbW3va2dp/MkqJQG1269gdFJd1CIapuAWQv1pQgBbVAAUaj8PGV
	1jEow8FkIAMLho2+BwGyEuEamZBLNxA9Aq2Nk4CEuL5I2ouSXUCyH6GSbAdG5IUn5I9frw5nDDg
	8Q5FIKwrOm7GY1ve6R/kCYnSq6jJal/3hyRkZokV6JjMv0cdYbJK/RBbiLD5/gKGzinmr9o+ztq
	0uLl910f7uWh4Emaf2wcr2RjYcY9xah9k55lcy3Bnz/cIRlqeuebm7k+zgCdgRVBtct+5040XM/
	LHk0882D8LhrixkiIWZ287rRotLipsoYGZGYlc0naT6/ZwfIHtEZPq4cKm1REDwnPmg==
X-Received: by 2002:a05:6512:39c3:b0:5c1:a8c0:6221 with SMTP id
 2adb3069b0e04-5c1bc7b438bmr10335439e87.22.1796053280166; Mon, 30 Nov 2026
 07:41:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 10:41:19 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: lin2530632123@gmail.com
In-Reply-To: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
Date: Mon, 30 Nov 2026 10:41:19 -0500
X-Gm-Features: Aa3M54pt7dHUGBaRCB3Yn_KEfyew0QRQ9g0KHbHMcVTZ2VdW8FC-3Ctesvb0VjA
Message-ID: <CANGjgdnsgCuKB0fytvmCxqjpqKZZknzzKmvG96qxrvJ7DJmbTw@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Dev Jain <dev.jain@arm.com>
Cc: Pedro Falcato <pfalcato@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dev, Pedro and all,

I tested the same zero-offset guard with a workload dominated by
nonzero offsets. On the same i7-12700KF and v7.3 kernels, restoring
write permission took 2.20-2.45% longer with the guard.

The test uses a 64 KiB private anonymous folio with alternate 4 KiB
pages still shared with a child after fork. I timed only the call that
restores write permission. Returning the mapping to read-only prepares
the next iteration and is outside that timing. Separate probes showed
that both builds performed the same conversions at offsets 1 through
15, while the guard skipped the two zero-offset conversions per call.

Mean ns per mprotect(PROT_READ | PROT_WRITE), nine uninstrumented runs
per arm:

  v7.3 stock before       1297.47
  v7.3 with guard        1329.25
  v7.3 stock return       1300.63

That is about 29-32 ns extra per call. The two stock means differed by
3.16 ns (0.24%). This measures the effect of the whole source change,
not the cost of the branch in isolation.

The earlier zero-offset measurements still stand for those workloads,
but this result shows the other side of the trade-off. I don't think
the available measurements justify pursuing the guard as-is.

Thanks,
Chengfeng


On Mon, 30 Nov 2026 17:21:47 +0800, Chengfeng Lin
<lin2530632123@gmail.com> wrote:
> Hi Dev, Pedro and all,
>
> On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> benchmark used by MMTests. Before timing, it writes to a private
> /dev/zero mapping to populate its pages. It then changes permissions
> between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> took 8.1-8.3% longer on the commit than on either parent run. I saw this
> both with and without reading each page before removing access.
>
> To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> At offset zero the subrange starts at the first PTE, so neither the old
> nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> protection commits and TLB flush decisions are unchanged.
>
> Means of nine uninstrumented runs per arm:
>
>                                    stock before   guard only   stock return
>   libMicro with read-touch,
>     us per 128 KiB request            2.462113     2.377241     2.456938
>   Separate 16-PTE fixture,
>     ns per NONE + RW round trip      2669.41      2591.66      2676.70
>
> The first row averages libMicro's default usecs/call medians from all
> nine runs per arm. libMicro filters batches within each run. With -w,
> the pages are written before timing. With -t, reading each page before
> removing access is part of the timed work. The result is time per
> 128 KiB benchmark request, not syscall-only latency.
>
> Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> baselines. In separate observations, all 8,192 batch queries returned one
> page and all 16,384 PTE advances had offset zero.
>
> The second row uses another private 128 KiB anonymous mapping, with
> 64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
> the two calls. I separately verified 16-PTE batches in both directions.
> Time per complete round trip fell by 2.91% / 3.18%. These reductions are
> for the two tested workloads on v7.3.
>
> For the native workload I used gormanm/libMicro at
> 976d502afaa2d9b919564d7fa8a08fec286dfc89. The single worker was allowed
> to run on CPUs 0-19:
>
>   taskset -c 0-19 ./mprotect -E -C 0 -D 30000 -B 10000 -L -S -W \
>       -N mprot_tw128k -l 128k -w -t -f /dev/zero
>
> The v7.3 comparison used this diff:
>
> --- a/mm/mprotect.c
> +++ b/mm/mprotect.c
> @@ -127,8 +127,10 @@ static __always_inline void
> prot_commit_flush_ptes(struct vm_area_struct *vma,
>          */
>         addr += idx * PAGE_SIZE;
>         ptep += idx;
> -       oldpte = pte_advance_pfn(oldpte, idx);
> -       ptent = pte_advance_pfn(ptent, idx);
> +       if (idx) {
> +               oldpte = pte_advance_pfn(oldpte, idx);
> +               ptent = pte_advance_pfn(ptent, idx);
> +       }
>
>         if (set_write)
>                 ptent = pte_mkwrite(ptent, vma);
>
> I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
> unconditional. I haven't measured that revision. I'd appreciate your
> thoughts on whether this small change looks useful.
>
> Thanks,
> Chengfeng
