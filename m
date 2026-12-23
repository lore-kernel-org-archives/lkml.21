Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798068885;
	b=gfdvNSroO5UZxeOWoUF9dmJYZ6mWw5sQlEYKep9L4Cy6KAsfPL2amswq9Qsi47Id+24n
	 E2u2KNHOx/gWgo2k6l0laOf7p/CnyUUKp17x4cZwybR9j2H0UAYvU3jeKzlSF3zhoUECP
	 TAp51RPN1MTOnmz5190mzPcvhZrS5duMW/QNCYgi9ZhZIAoMB4OUJZ7vMypkiEU4h9SmU
	 g3hGDKWTioE5cFvJ+TPIBQhcRIfeGKDE7JO8tHo+1+hSBd/6tDc7cKIHCyMUJCVGfYCZ6
	 NtLsdJisGz+wmoUK1peYb8NC6EvD3DLrUoxW6Mi0t04v5rfQ7WNbdfxH86zerW3BkXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
	b=1sGzYZPJVVZ+yi120LP8Qf2hKtug0MlnmxqsmtsFKoMnBkT4KJ5mBViz8NlarigwBDKX
	 iO3AxBPvFDlZAZpKmomUrQFbMFSh/qGeOGxfL0OpNkYJN0O3hpCvYkw1NltpnsIaGlgy7
	 URvWFNPAtV34jQ/bRfNHyNalFTDITTdGNuVAIGpE0kEpZUFMQFgTgVIhsK/yXPH5QOHHv
	 b2EH5HQJnhYKNTqqOoNJR0jfDBQ09ucQ8A83moxovV6vxtvr4kVVzo8aV1JAe3KfTqIbD
	 cLCGC9yCqwtszNGYaHA7MaKxlB5ebiW+kw8AEiXKuoreDye/ClkfYBKeB/U7Evbdi8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cjeSsCuL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199F1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cjeSsCuL
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56076953dc9so868621cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798068884; cv=none;
        d=google.com; s=arc-20260327;
        b=lP7Cbi8UsqAiRF3bvRXJ/Rhpb3w8x5sq38stMcmKCiy2YKeiGdyBquoPpbTkBE8rDy
         4sypGUTb9aANbIyW4K0ymKzJPrQ8GuuOrcKU0rHVFoEG1YBvpwwCBulBUve79yg1JWNf
         NqjPTNr3S91nJ5NJL7GI1QMmEcsWd+2LhJz7PmiDfgxNwLgGRwGAuc6Ylbsq0vfaPi1K
         jxp+tLfR90wN4XK2CN8LSzr74RdoKPm2rPwazAOe7l7kIsAYj8EvuRizc/IlzYfLvJUr
         /BN2FsAOSC/1Mv+iPkH2UcbRj/vy/0QiP52g2Yit9XPxb3SxaYL5CHZu84OEWFcg+gGX
         pLYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        fh=dzKNbTLjvlPMyI77yYXNoVD71WJAEdFz2DufdLdYJjQ=;
        b=SCkjnC7LxDiCzaug4mi044lLZGfySYEhgaROs6v3/YDdwd8zHiEJ7u6cZuh4AN3ACF
         QT5q/kFSMcBI0IY9KbOBgP5ifcYsW9YsFgqBhtbC7KhJOUDaLZnN27MWeiKqm/DcfPdM
         6GkI7f3SyD35Sp+9HPUe+gATifKABu9A0JwhOnvg295DsV7eYtjdb9R+ugzrvchH7pJU
         MF3lWPI8y1AzcV8Yk4Iq8kWPyGxEtoWDiivXQkNR7oK9nup+7u4Xx36MOkR1Jlb2Hxcw
         HpMTCCHepOGszp2qMOACzvXrQlaKfJLsizt1hpUjTq25KTq9T+9O9N6bjfd3fzHzWf0s
         HpkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798068884; x=1798673684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        b=cjeSsCuLRnCKP+wE6l2n173VomzcbFP338p7OKpF6Cz9v8wy648VKAMGjv9JEHf3Za
         yQkR0JoW4tZ+OHJFCUUiPgAqw450u63SzcaZn/6YaWXDxYe3GnSr9Ziceh1UrXCWDhP5
         h48gsk9o3XOgwgbOg5u/jC2q5CUXyq6W+JesQJIJT1wJKiwucLA48g8WjAPJ8gw+Yx0t
         WX8dctPZGXM/t0iI2pXNGU96kb4+AKcSTwdckubWs9lZqpCw9xGdj/J2soVJ63slAgj7
         QggwfAyWCyvmXXeBnpjNGFncYRaM/HMCcS3tj75Ctlc7+rTQW+jWyYV7qKB2XC5jwZWP
         K4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068884; x=1798673684;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        b=2D/v9WecTbBBzHaeHGmrD+FAC6LO9OpQ99J1oPQGoKGSxZQgPgL9m+fnHKU6HsKGjU
         +/IQS+DyNUSSFw94IOjuklpggwBvj6JUk4rK1hT83SbNbukMBmM+xeEvnu3Mi1WDuXu3
         9o75EnlsMd99QbonIL5W4H2sFotWKNW3VyjpSDTcyOZzo3FRsGa63IYXloh1GHfJcQoi
         5RXjbmo+FifFsCSzz089FEt4YYYrzSlPab7SnIIyje7IMKiL7dty+j6PfM8IJa5Af/o5
         fYiPTwabOpXircg55zXfKaW3d1sJGAartyKpFis3CEwG7pS3Ls7AE+X/jL7cnTtYmMbq
         UGyw==
X-Forwarded-Encrypted: i=1; AL+hErHlKRBjO8sMZqv7ISTiFbaU/N+Khq4/sn2sv+RJd6iBRnwVnt4qc6v1LeMw728J6jlrA7o13AktJr69GnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH8rwob6b8oxJouS1TwCk0wOPmeZjjp0ON8pKvOerFc2OSzrqA
	wc4FjJd7rrB05Io3LUqCRqnKO546htBkYO7yQ/h95AqKbdvmQDQRCem4IbIza0ZSVp3nKqZihzu
	IFsswrpisNKcCaqFrEzvxO4kX6iZNyfdEY2fGk3uu
X-Gm-Gg: AZFdTZepk/z6cxE2PM4PdGWexs0hDMRTLMBZsxOSduXWwfI6+l+gg3d0MZ+rsWz06un
	DNVuzdW5ps4gn2A544WKIc+CMzycdFf2VbLjvyg0Bg97HsBPL+d4xskOin8AKqKnxhABMb19Jjo
	c1pBEka0msG20Q11KmiX3JQMNc3XghyQKXGfRP10IXbzgFbdhOsf05nX0+9AUE931ywhU/ic8Dx
	6QiCGLgBRFqwRtRHE/luUFjrkQte3tPWJRfvDDs7z/wTUT6kODwpNPn8k6w35SIHdtYy40tqNXB
	OV+21Xws8qyFAVNUX8xVZmNeunScdRbzsgBRsOY3sH067SDukTTOLmba+gWOrTZ/T51EaZVXxhu
	WiAiM0u7A2UeF5VL88KFhoDKD0CAqxW+hWnxyV16fwtN7hXBnCXp9jOgtyn+GqyZhh2syertAi3
	XC35I96R75OrPygNkqIGZWnq8ah3xTN8VCPZCjOLB2V2FZ41TM
X-Received: by 2002:a05:622a:8ca:b0:55e:acdd:e93e with SMTP id
 d75a77b69052e-5608d71bcadmr29071121cf.8.1798068883315; Wed, 23 Dec 2026
 15:34:43 -0800 (PST)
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
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com> <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
In-Reply-To: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 23 Dec 2026 15:34:31 -0800
X-Gm-Features: Aa3M54quxBJovtjRzbxCWU_U7lVdH1QRtvKply18zUw-RdNDDZrr9j3G-VNvmQ4
Message-ID: <CAJuCfpFcYBU_AZouxZEbd=E6V2_sCUBK-po0ztfFbi=gyETUuQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Chuanhua Han <hanchuanhua802@gmail.com>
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

On Wed, Dec 23, 2026 at 4:40=E2=80=AFAM Chuanhua Han <hanchuanhua802@gmail.=
com> wrote:
>
> On Wed, Dec 23, 2026 at 2:03=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> > Sorry for the delay. I went over the patchset and I'm also not happy
> > with the amount of custom code used to walk the VMAs under VMA locks.
> > We do such walks in other places with the difference that they fall
> > back to mmap_lock while in here we just trylock. Have you tried making
> > the fallback versus trylock behavior an attribute of the walk and
> > reusing the same mechanism?
>
> I agree there's too much custom VMA lookup in vmscan.c. I haven't tried
> making the fallback-vs-trylock behavior an attribute of the walk, but
> I'm fine with trying to reuse the existing mechanism instead of MGLRU
> having its own lookup. Aging has a few requirements of its own, though:
> it never falls back to mmap_lock, it skips VMAs it can't lock, it locks
> the next VMA before dropping the current one when moving within a page
> table, and it needs mm_users pinned while it walks (that's the part you
> commented on below). I can see which of these fit in the shared walk and
> which should stay in MGLRU. If you have a preferred API shape, I'm happy
> to work with it.

Yeah, I know it's not straight-forward. Maybe this VMA tree walking
API can have callbacks for cases when the VMA lock is acquired and
contended to do custom things like unlocking the previous VMA on
success or skipping on contention. My preference (obviously) would be
one configurable API that can be reused in MGLRU reclaim, in
procfs/maps|smaps|smaps_rollup and BPF VMA tree walks and anywhere
else we want to do such walks.

>
> >
> > Another detail that seems very fragile in this series is walking the
> > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > this way anywhere else and I think that conceptually doing this is
> > wrong. You explain why it is safe today with regards to exit_mmap()
> > path but this sounds like a side-effect of the current implementation
> > and could easily break.
>
> I don't want to keep relying on that ordering in exit_mmap() either.
> mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> prevent MGLRU reclaim from pinning address space"): a walker preempted
> in the middle of an mm shouldn't hold up exit_mmap() of a killed
> process, and pinning mm_users for a whole round brings that back. The
> current way avoids it by keeping the tree alive through a locked VMA,
> but Sashiko already found a data race there: exit_mmap() clears
> MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
>
> Both ways have a cost. I'd rather not go back to pinning mm_users for
> the whole round, so if there is another way to keep the tree valid,
> that would be better. Otherwise, would pinning it for the round be
> acceptable? I'll rework this once we agree.

Hmm. Before your change we are holding mmap_read_lock while walking
the tree and that is the syncronization mechanism with exit_mmap().
When you remove it, new races emerge that we must contend with. I
understand the reasons you want to drop both mm_users and mmap_lock
but then you need to provide a clear and explicit synchronization with
exit_mmap().

>
> >
> > While looking at the series I also realized that trylock_next_vma()
> > should have an end parameter so that we don't lock a VMA past our
> > search range and then realize that we overshot only after the fact.
> > I'll incorporate that in the next version.
>
> Yes, that would help.

I'll try to post a new revision tonight or tomorrow. Sorry for the
delay, it's crunch time here before holidays :/

>
> --
> Thanks,
> Chuanhua
