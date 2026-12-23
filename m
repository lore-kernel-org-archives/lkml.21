Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798029645;
	b=kycGqer1n808UmoxlGQVuzJ+NXaPpnpp8jVqy3NxpM4GSOTOpKrxDs+LmY9ecT7fDITS
	 qxhkYxdaLCu0J++0z8AzIWsDL6rtmVgugFzpu207s5WpZyr77yMLhPhCNFYMXS3bO2KTu
	 qjUglVtYv4T6eK358s9TPMwP3Nd031pXFO5ydBAJxWONgGBVz5+cpAM7NUQGmOXuPZgS6
	 uc2bLJjsXWq0araeObXVKd5ny0eKPw9hzknHTw+MH+1SlaD9fXeCMVKVG4uVLzwKK8JsB
	 O0szRnPzcSwFvgdodandhftsWuQ8O1BrgNDZX6fawqXhpgy1tRcQSOa/UW7pWWxzSmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
	b=NumOdQahhxMN1Gjn8/5At3Psf9Crh7l8HedNF1hzR8/Xu0ojLn79qLkPVfx9ZOc3bfkl
	 p0PsmZWcTd840+ToH/MjtnCCOxcciGnOFKMpEhF+E1wSiXGl4OQxKvFtgO0GM4/6nN/N8
	 7xWBmQGJ5XNryEEiQz4KCju57m8N3DPPPFgltzDr4+CCIzmjRtWD82+0WK7zVorie8JfC
	 DhSvJby/5l9uq1gyIbrd5PUIWRLVmjEB1JpZVECN7yXpq4qIW5MogVMtq7I4CiOiyNZ21
	 t1e3ejWv+96wOpcLDpSwMGnJbFAaNUqUVB/adRF+qgtbkF1f9vXDcL46RKGol2hKxEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avbBz5X3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD6D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avbBz5X3
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c53f6d81a6so135693e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:40:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798029643; cv=none;
        d=google.com; s=arc-20260327;
        b=BYm168XeCIwfLoapM2U0CYpfbPC3pawVb8ZEj8oznmAQMCri2NZqEuETFasIooVGeH
         sk3/4l1aZF0qdNjipuBFBLibB4ub9lLvVvoeS2TGDzPYsfcxzJHlSzJw8hA1UY+kEFkk
         o2n+g1rmJmfgXsg3pUiup+L3WeTY3Yt2Q0qTtS6Bn2RnoKSEKC8PteF71gEIPN6/fJpP
         pHPP1mdvzwLKuBVH8ap6vmv6jMvzqbiavgtR27JFCEq+0TLxTnIQ3ZPUV/YRyCrJGtUr
         ONwKGWgfKAVJNMZf43LxZwybagxQEAIN7UU7h1PUJJ5X8jOCQw731HKL6mfcSPVLQ9g0
         4VEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        fh=MVd8nyLlXiUeXy+eFr7qBVmqE6wKfgmCdcPEKyRVrEk=;
        b=HFWkpij34BxKFVrdAo0ArOCY5bEjCWQiLcBwh9q/PFIkL+st8VnoJIPfSuk8ZCDjvd
         bqmc6UqzpA8zTJL4ctti0Ydwrt4EgABs8qXDfUMWeTHuynGWBIM81msqpzVB9BiksdBZ
         sw0RzcnKwJFFPgGMSHLQUPLnY1gD0YDXFA1Z3qNo66flB3UChJT1G5XgYILL4s6ocEQb
         m9MLbTI1sN4dnxw3761py3mAvOoSS9JK2w84+vvYOjre6fEw1N/Ysi27+WIIH/cK9gnA
         nKGiydKk/wnd3CCVFuhzQUL0wlz9zz/to6janU03V5MuAF+zKRErBHd1Z8vtDe8eK3m+
         gWrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029643; x=1798634443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        b=avbBz5X3ksWnQrV+U+JJiCU1bnqYX7OTs8c5aLi2+R2yJIIaSSMU3/LSGpZIXvCST2
         cacTIWy2vAnVfuWvS1+Hbs0gLMrPHl1CMQhlEG0J3diCaMu2bPmfVhf7fI9if053+3Gh
         Isc6YgI8cC4OMjOIBN8f3Sr7Wsxs4B1gWOhCkJgMYM1OA4IgG7emS9YaV/Zx+ZBkxPqn
         8OGulFLq6+XKcZSOetmwChrNh5yAIAous/RQHCcJpQvktn3GRMWVKpbneoyKyugGYaZK
         j8xZ0kM6K0VcAlHuspa+fCSNzp8Hz2YR1Uz3UbuZvNSA+wx0QMnrb//dGL6wAIPgSPe3
         6bCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029643; x=1798634443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        b=GgploSRjddEfMs+um3ELHsAkFR+AH0lX6jcIKs70hiiD8ZK2f5R2Nsnyg+gJ6WdfMc
         a3/ThqaW5i9FmvwB74trl1mAyZLg1CRRumxi9JPDUjnjsMhI6jAgBYL/JcK4AwMaLcA5
         5wam8S3xX+Cn6p1Czb6G0TXuiM+oDd3oD6818UeR8qF3N8w5IOxyXyieWd1y/JIuux04
         z1oo9gZ8foUrPwDf9AJ29lGOs/mPHRI6WzX3TJ9j6IAhgE5i2wz8afOfTQzdyHzkYtbT
         UKtQvCcvP9+fkj63j4+6MyzYyrKlrbAxAE4SMqFYuKtLT1RPV/2dqgoIWXqRxuTbEcKU
         BclA==
X-Forwarded-Encrypted: i=1; AL+hErGJcYveIM6c6bs2F03L4liF/Zex/WV031DKivT555vBJjVX9u76Nf9aH3umrt62rRxhznE9bAVSnYg2kWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpMc20pvYVT6geGZpFmgmmDC7Nwu0CIi58oFOD+gNsWYXl643T
	Shk19Nf90FEFrtYq4zzYbKVpR8kERRIS1b5/N7dyDLXIaObDgQ5Od0X2HJE4fu4kjknPxPtTMkp
	5VWZMlWbt/FvwzswNZBlKi+uIVUVMnfQ=
X-Gm-Gg: AZFdTZfdiPWEeMtV5W5kCIHEnZlRbTWXBHMHxPPRdGsL8LT5nt70TEzVB0s21KzVkke
	0IuIb0gWoD0o1qPFfnoqz7vuu34XtJ3Z0w1DQNU5YAgkkODFCjHIT6iUQ/PNKkD1KJIiyYRdKeF
	tqILuuORgcuSHSHYeYj1778WwfyLiqXQ8GXVsT1tzw2l1chNa+FG16+al6SEQgQ/U+Gk20P3ejg
	RxOQ5tnPJ+XkvwCboNaQXIZwxeCYTZlaMCIOd5BeaCrcf15uywK/b0gW5I6K1vM1Ylsqvwiv472
	O97Jhw4jzthkTgG/j4yyGDGbiiBoW8hEmdUwI06RNBFsDyTpGeoKNCtAZGZRKuZtIsvVWenWudC
	xgw0+KAdTPH5sY/tOC8zHNzUbmhSwDUkTu3621ePiAnqne09KDmV/7Zaihz7FNVOzMzG7ddknV9
	K3V7gJ
X-Received: by 2002:a05:6512:3d94:b0:5c3:9d9a:1b64 with SMTP id
 2adb3069b0e04-5c5a3d2b0b9mr1577661e87.5.1798029643039; Wed, 23 Dec 2026
 04:40:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
In-Reply-To: <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
From: Chuanhua Han <hanchuanhua802@gmail.com>
Date: Wed, 23 Dec 2026 20:40:31 +0800
X-Gm-Features: Aa3M54pImJa-RbY01eXC2EQS07q0a2bFbnBL3vr8FwrDTkqOdz7OXW7oIqSkMV4
Message-ID: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Suren Baghdasaryan <surenb@google.com>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, Barry Song <baohua@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 2:03=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
> Sorry for the delay. I went over the patchset and I'm also not happy
> with the amount of custom code used to walk the VMAs under VMA locks.
> We do such walks in other places with the difference that they fall
> back to mmap_lock while in here we just trylock. Have you tried making
> the fallback versus trylock behavior an attribute of the walk and
> reusing the same mechanism?

I agree there's too much custom VMA lookup in vmscan.c. I haven't tried
making the fallback-vs-trylock behavior an attribute of the walk, but
I'm fine with trying to reuse the existing mechanism instead of MGLRU
having its own lookup. Aging has a few requirements of its own, though:
it never falls back to mmap_lock, it skips VMAs it can't lock, it locks
the next VMA before dropping the current one when moving within a page
table, and it needs mm_users pinned while it walks (that's the part you
commented on below). I can see which of these fit in the shared walk and
which should stay in MGLRU. If you have a preferred API shape, I'm happy
to work with it.

>
> Another detail that seems very fragile in this series is walking the
> VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> this way anywhere else and I think that conceptually doing this is
> wrong. You explain why it is safe today with regards to exit_mmap()
> path but this sounds like a side-effect of the current implementation
> and could easily break.

I don't want to keep relying on that ordering in exit_mmap() either.
mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
prevent MGLRU reclaim from pinning address space"): a walker preempted
in the middle of an mm shouldn't hold up exit_mmap() of a killed
process, and pinning mm_users for a whole round brings that back. The
current way avoids it by keeping the tree alive through a locked VMA,
but Sashiko already found a data race there: exit_mmap() clears
MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.

Both ways have a cost. I'd rather not go back to pinning mm_users for
the whole round, so if there is another way to keep the tree valid,
that would be better. Otherwise, would pinning it for the round be
acceptable? I'll rework this once we agree.

>
> While looking at the series I also realized that trylock_next_vma()
> should have an end parameter so that we don't lock a VMA past our
> search range and then realize that we overshot only after the fact.
> I'll incorporate that in the next version.

Yes, that would help.

--=20
Thanks,
Chuanhua
