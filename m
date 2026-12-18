Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622397;
	b=UZyP+rqe+0RJZuqoJ5N4hGc1JMhi0aJSD0V35tm+6+p8glHEJEpHX8lVnyvUL1HOOqNb
	 qtFrdKsHorKVQNj8nMl5IAhOlEfFIiVHyAjgToDpDjKi+3f5a36oap6/EgmWWha6TzSnd
	 lGr0lBX0D0sul7bzh6rB1fIaLBC7Ii9WLjs617QoaZFXHriU2CAltcGgEL8yqitYLMVCQ
	 GN+rwtvuslccLaypiLRGB/puRIIKObG+MhzZFBoZ9xpNfxa+dquBcqAkTgFPvTUlHTvx2
	 Fz/cDGQ35WQ01nx5wYHpT/a2lVEpvAWUOYOxmfM0ph2RXeuffXCZaTUjsshNUfp4KOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
	b=0eocYr64iYPyznCF11IFfb5aYkqlxB5so4QVKUrFLzdlzov5M0vMvsKH3Y8eb8oCXKY8
	 sE2mRxIWvnOnGqO2YCor4fmhCsJCFHDBPepOAR7xaitEqrlqN9LKQzc8UxqFB8+ZfJWTp
	 PM3Ty2RZOJnCJa2HavdPNUDUsPa16vRhOCLVaPejEW543I95ziEoF4YZr1CRM1y+itZPZ
	 XUywlfh/3ZPgPHpKIVznItNhr0D2rYx1TzORpJyqaw7514x8NRpzotZPkg57whYtY4+Gi
	 4YagkFhBr523G1bbHwN7UP1C4A8Yb/D1yKS6AIeAkhM6uhrT2QAPN+Gghe7fegb8BSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m2xufuqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FB6606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FB6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m2xufuqE
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365d26ccbdso26913771cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622396; cv=none;
        d=google.com; s=arc-20260327;
        b=dsy85SeItNtp3Z+NkOll+LN04ckWmdt65l+GgOIpVly7YfEG5vIqh9z8E3/ADLTUO8
         Mx3yvCzhDAAYFcrswGymPkHCSv8cypWrARN/gW0rsUVSagA7uawLIaH4Nh7aHyKsLutd
         5lReUegBqN334bMXwtZo33zUkmYkIYSZ1uwcyKe9Zt/8Ic4PdSb3oiOvyjkMj3Th3G14
         Q9xguSyhSstj9RnkioaO500IOhwABYzJovU/CBxZB/ef+bauxnhUgy6jZ6jtlxrQqKrc
         aaz179kOgYAdYtXftVWutMDZ9hHo5fE5EvP3Yc2HHE78ToLDM5do4nX6l62JnJ8C6Lp0
         IVgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        fh=eTBRdhHjS+h8heTUCMPxuAnMu7XH5ixtrdU3f9eGMrg=;
        b=Ei1ZVQUCwNKl75gckY0zYBfeR/f6mqzgya6xfyy2bvGNGkBIiDl2Pd01FjwwcWpS2R
         F39BZc9J3ggZw0aZz3pxCa2gWut8rMI8glL/KtRhanEJHYpXDHSHTv9iP+PEVXzd4abf
         PGsl2NJ2mXbPO8XYo6MsX7D39Uk/YOw/PIc7ZATVBwAPBwhiXBVSteRnRTqirGYLPJu8
         ZUxVSukFXZbSEfFh3aUiopYc92s7CjbvY4O8liTdfA+8esK2H01/KnqRHkWN3JhCqZ4T
         4Fs52YyGgxyBYDxTPgBUiQTibWPn78zIdepUauAWlkX2Rid5iUrCy7B3cstDRRXV7qoT
         5ffg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797622396; x=1798227196; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        b=m2xufuqEqNn915s4eRoa4sM+XLABiVXnIuL2ygDdkEGDjYbqbqcZPpamPKU1xtn6Fh
         68r1l5tRj7MWsIYJbvZnUdzJPSX42m20goVynAsS8KT4n2HCWOBFAnsrm2T/QY9mQUjd
         08CehzcEQgj6BSOcukxvTIllfBNKuLnQIjrZjRBble6vd6tAq68sI7rHjegBKGz1vUhx
         M4KzzdkPitb0CrVKQAAExle5IV1Deup663KFMf4HFRzpejIL6wWoFwaiDH5RsX/b7Tmw
         UIKFZ/CD8W2MWPGb/NzBBpbXQ/zMF+vJe7kElsDk4DJ+iwsWqelgeRn3XL2Vk/QFhF6N
         FIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622396; x=1798227196;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        b=oUF6hGUiupbI7WYGjTx0zOTjjG19NFv/YcL1W+8tPtRRsUAfvz8kLadqBhAPDbdi+F
         xdYVZxfzs1gPlbbwshw7uvwnrUyAv/8e6eHu20eJ14dZnPVIsqUueZIY2Nwv9LI/QcyH
         5dUX/dvot2L0nt2IxWAT/c/0SlmqQ2i4j/7T4aL9AcDM4tRHCFC6EdkSdklVuePMWY7S
         QH2aIyX3hSxCt7dObS+l5WNU8OTCAbXCCB6wypPoJOcM/m/Ndr2Up4XDww7Kt21y8m7y
         MUzIObf1ICQzHce5eNXnSHuPLcG74RtgO+cn0AU4shCd1C9u+NHqfl3sZioqCm+TW1A3
         KzTA==
X-Forwarded-Encrypted: i=1; AL+hErE/HVbAeDh9Mwq6RNx9d1V34MG6MIDSyR6ylH+h/ZnaR0M6lz3+RveOaygEBwDUsflK533h20rFDLjAOMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO3v7O2w8YGxONvLgSaLsTYBNBMy3wNZ8gda1R7v6wzLS8W/ww
	X/tq459jSfRqiJQ2KPEuLW59taBws0aZ/Bzv5a1zt0xNDj6nM5RtFWV6vfOVRIPqwguxdhpRmPL
	vLIubyXmZDqc9fyISC4l9jhqemDFPOqMain7zEMHW
X-Gm-Gg: AZFdTZeBvPrfAcKLnhiRXblG9Jb4VdRNqW06IY6/EoX6wJhuXOmt1tdb8Pe4CCFFBhN
	T0GPh7DsFZ/x0LkEPSHMciStYsFpAS7vjq0t33ECs5XGi8WbxR+tbWPH+3C24UzYkCvH4FJOPS8
	ZvO3jpRL6cJ9yyLrzFrKXi6MsIuEJCgXXQqnW/YEWVp0QSQhq0CB3hAIo4rGd8CG40MbHoxlkoV
	pUFFhcF3zmYIaLNtJmiXS/pkiKEPCFkICMa1xkM/ycwpCdFZHVocAsj2/06KXSpeltj4NQZIdsx
	0uENu/i4qp/qDEQg5wQwKc7m8khvDZ1JXWqO/ckRDf+yx6zNGZdfS6m8TiIbrJ+6Go1/nwS50hg
	eGondlMZFs0v8td2Ksl7f6SXHOmlr1NdmEJAzctAy9/uyILrw2X5mXIEu+1e2pfpQ5yjAnTdFuZ
	Jo2TaYKsKZVbiHv879lBodEru3kieIfnVkzfkV2L3GT0aPsg==
X-Received: by 2002:a05:622a:99b:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-56050a1eb0bmr108312571cf.24.1797622395249; Fri, 18 Dec 2026
 11:33:15 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:33:14 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <20261214110452.500509-1-joshua.hahnjy@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com> <20261214110452.500509-1-joshua.hahnjy@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:33:14 -0800
X-Gm-Features: Aa3M54qkD2nquwz0Yqdn1iw8nSkdXnl0dyTsRrVDckVnEKNCmqi6536QiRHZr20
Message-ID: <CAEvNRgHggx1ep0JgYcWJXg1hcCnQcpBY5di=6gVUeNXJmgda_g@mail.gmail.com>
Subject: Re: [PATCH RFC 00/21] HugeTLB Accounting Selftests
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, Gregory Price <gourry@gourry.net>, 
	Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Josef Bacik <josef@toxicpanda.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
	Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
	Zhao Li <enderaoelyther@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

>
> [...snip...]
>
>> == Going forward/asks
>>
>> Given that we're in a patching frenzy now, to make backporting to stable easier,
>> I think we should go ahead with any fixes and smaller fixes first. My series [9]
>> will fix some more failures and the splat, but that does involve some
>> refactoring so if others get to it first, we should probably just patch whatever
>> we can?
>
> Sounds good, I'll try to put some time aside to review that this week!
>
>> What do people think of this testing setup (userspace model)? Keep going, or in
>> some other direction?
>
> I am a fan, for the reasons above : -)
>
>> Patch 1 in this series is a cleanup to allow mm selftests to use min() and
>> max(), and I think that can merge first.
>
> I know in general a lot of folks prefer to see these selftests grouped
> together, but I think it might be worth just separating 1 out so that
> it can be discussed separately. And I'll be sure to review that before
> the rest of the series so it can be merged first (since the rest of the
> series seems to rely on it?)
>

Here you go!

https://lore.kernel.org/all/20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com/

> Thanks a lot for your time, Ackerley! Have a great day!
> Joshua
