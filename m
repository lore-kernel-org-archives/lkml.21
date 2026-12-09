Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795330;
	b=KDv61ysoN6emF/0qbWS/JOn7KMbC3yWtR71ea9dDLRXMTMpaek00bXh7dYUdZJlJ6yZb
	 m7bIzUNwyesfsfYaDlJRDa3zd53jrQizW8GyBijtzTJKQ9sw7vqzHIQ+CZGAkwnP03Bub
	 YGvnDaWHRDUEu0H91C/raub5LSGwGbxjOEI5RmqCC+09PXu8xqMZq5/DVGZ+Bwk3fWg5c
	 Qtrp9+Mf9uAMtHORaMWTHq5jhy/v+ut4SkcAhMY55lfrShZXKBgHm98CTfI37EIMwXeng
	 qQi+3VPYvwpYVSM68Za1gbygXhTpqYn4+wNBGn+gjwqqUuZ40oc/qtatDSOqCZ0mTnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
	b=sO4FHRd2xbdBhTAw/HB1dUR3C1cNJ5UWQrMbTtcXn9IeobrZWp9C6oha4FJaDJ7QMm34
	 5ZOKYCJscvrqoLFhRogbJ4tr8M6YRm/+JQ1ujaMytuUqDtFyTLz/nnuaEn5L6OFKliEnx
	 4azXcL2gYj9NVWd2LdlpfuBwMjFdhlQ7kC06Fo8/AQmncpc9WUAPmBcg7iyHiQ1eYo6rU
	 HUlT34Zad5UA57XSkjUbB9+JCDuS/RPt0W2A9jFHOxTRL3CO0/QCxVfQ3sHDsYR8G7RAT
	 vMCkKj1pXUTYtlswuvAf60+v39gWleU0JFN9WGPvjctv8IFUP9GwB3ElgE4NN6osetA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d4pMN/lI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9150D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9150D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4pMN/lI
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5c0d8a835so6525457b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:48:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796795328; cv=none;
        d=google.com; s=arc-20260327;
        b=fgr843YzS17CrWBbwdB0k215cKKiWaLdoNaHsuqf7gb5UqoUKZt1ju6Hv0Mrm4ZrM8
         iE+spPw+vXaEahmzwo4qNP3lxyr0hLckBEig58RSu6O4i5XbfcoJILCFyumFelTWvMMK
         fm8wqNaJ0lemNwhpsOCyO4THWkUHUwjvJLdm8vUqT4j086wQHJiQoDGz9LCNKDIeNhew
         RVGfe0k/qGLKEmcsK7zf4AEqwBzMzpsTSzCpwVUQoDAq4MfdySD7X03tr5IrRp9vH5Y2
         prBjEW/Cs4XY9RqERumOOfbYJm+45bNnkmF9o7wBqdtSEUzYUOeuIkOC3+p7WBk8AuUS
         eNRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
        fh=apOfn4pAbONYbRrooYCNZ92rGgWtudKvOimgWUN4Z4w=;
        b=oM73a8hrGcBOpooxql9kVbeWR81BUQBM2Zcq/Z6uinxJXj+5IYpmF3GzHY+Uo7I04Z
         N8ZQs5Aa/SziZh3aTu/FD8tNmFtzalPH42VVrTShr3SiJm5wguJD7jZ7TusJsl8zvuJm
         PD7Sh25kAXgAcQhfpe9gz2gS79lH5sb1/jdIXxDXE8IuE+THHvDwwlXv81IL9Ys+ckWM
         sYoP62O/6ylQx4HhYhc4kMorKXZ3qsFpNZ1XOdgtZgxCV+nTxaoZ8xE3I3+2WBuh0ef/
         YaCDsDlUk6e/5poqrNA4m2I7blfxPIAWkiH6u8hstdtgpL7BDN0pqjREp7CGyFDcn7gM
         Tl7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795328; x=1797400128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
        b=d4pMN/lIwS+xBCUWwWKGmy+YX5NkZ4aG12jqsbNSK739Oj/yVRAKUHOs59kAe3/SrM
         DA6zU0NjsS6EokqP4xS6X367ERm4MFMCf3llhecrQ8nyIkXR0w4tXpr0LVIWaaP+nOMX
         JCCTFsRK872j+YiiNTbBJ6SFdS0bi+zoylbvTPdwLaUQUlaD7fw8rqw7ZAOGbRUI0Vbp
         daslZVnEI8tvk4YRhSa+6QjxLFNcQ8CVSW9cBIyJHAcpSB0rrIBaL8mZU0j1xKimRid2
         WCAhcpS8Lo0qc+ngakUprSoB4TP/tyPjWY0YZZHtUERV+W6Yquxu+sg6T3hptmnKTnyM
         XBJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795328; x=1797400128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
        b=rlScGu2dWOPTuKCI61ETjTjZ06T5ZDgPm+fphPkpDj7TO0b+WWZHakQDdWOJxyK4eT
         zxDiO9qf/YckaAyuJoDc331+Uy2cpLZ3RT9gsU6vqL8OUmUlCd95xJWFZaqOmwBshBnZ
         aGdk2Gz1aXjDhjvb3WHLR8U14GMBDLcA60Ing0vCw5CsKGkdtYKJO5wBQHdBRB8WQQ4Q
         PoCRulobVgZ+P09Q2dWWwk8aRVoKVCNkiYcfkQdRELz9k/viLosltOtwJrrKTRUt4v7y
         5VtvQTtsaNoaer7TE4IOYuE/m/dfCfWtlXhoSi+gp1pcn0l+UczyzV2wvUyW6nY/f/ON
         Yc7A==
X-Forwarded-Encrypted: i=1; AL+hErGvPQWITfLOM4t6yaH4TQDhzr4OEyQHmrMCl2ojQ0OLuJ4qOWsLrw+AB04bZeqm5rsncnnVtVm4NjP+gBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SFi0jLa98PFLICoVVz+ixK7LfATT0vpo/QTqvVhKYljg6ceJp
	fabekIvFXcHMJr0gMoLAuLIm5Xxys/JTtZwWREm3Y1d2XFqBsnyGOU9aztE1yUo9Pt+370iJwfZ
	YncBoGEZRN9LMk2LXaXj2TGNeHSB/lJA=
X-Gm-Gg: AZFdTZeKAcz8vDCoMNh8+cR6Hfh5DNZBOGE/RkLO9i0Sz9Z4WnarVrH3qujV92QsZ3A
	+FFGVR5mQqMcEGJO5ElZ4d+wX8DYSiSN93ks/FKB+s3BCE+VqZEO0E9yhCPZnwI+ZSWXJLov1vs
	U9fTcJrHYX1IU6/+pzo1rnVyuhvCBBr1YSurUvks7JzjQDi3E07qQhzQ0EvsT89yBKZTl3d2jvI
	ffhjfwRTPZRU6j7DmDyvqihSdq1qunxuhN+6H0F+ROpOSBK/tUKn5g5eHegFiSLnNS54i2rc0ol
	SNIAeRL+Q8cSU+8TvrdQEjnCgVEMWLEilsbGxp7FeLEf4o8+0ARVwgrkEs4JAamMCtbCXWBQZCr
	e2+ldOi3pjr5dOfr50x3/YsvPG1HCgen1qQjNorSMxvQhOVVHy9FgzKaTbofCkLnQZr/r4g==
X-Received: by 2002:a05:690c:c509:b0:8b5:bc99:860b with SMTP id
 00721157ae682-8b735a6a261mr7745357b3.30.1796795328337; Tue, 08 Dec 2026
 21:48:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207175806.82385-1-kanishkasolanki456s@gmail.com> <axgcEs7KZ0QZhwve@thinkstation>
In-Reply-To: <axgcEs7KZ0QZhwve@thinkstation>
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
Date: Wed, 9 Dec 2026 11:18:37 +0530
X-Gm-Features: Aa3M54oAb_NrKbSt_4-3W666jT2k58VTIu_dQyjCiFRlXZ4Ooru3jrDSZA_VCPc
Message-ID: <CA+khhQv3Q8Zef4kE2MMAPhQa_rVBLw4HNW26twC7_KqiYRkR0Q@mail.gmail.com>
Subject: Re: [PATCH] mm/page_owner: use per-CPU buffer for saving stack traces
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:45=E2=80=AFPM Harry Yoo <harry@kernel.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:28:06PM +0530, Kanishka Solanki wrote:
> > Currently, save_stack() allocates an entries[PAGE_OWNER_STACK_DEPTH]
> > array (128 bytes) on the kernel stack on every page allocation and
> > free when page_owner is enabled, increasing stack pressure in deep
> > allocation paths.
>
> I'm not sure it's worth the complexity.
>
> with the fallback it doesn't reduce stack usage in the worst case
> anyway?

Fair point, it makes the worst case scenario slightly deeper too.
Thanks for taking a look, let's drop this patch.

Thanks,
Kanishka

> > Allocate a per-CPU struct page_owner_stack buffer via alloc_percpu()
> > during init_page_owner() and synchronize access with an atomic in_use
> > flag. When page_owner_stack is not yet initialized or the current
> > CPU's buffer is already in use (such as when a task holding it was
> > preempted), fall back to a stack-allocated array via
> > save_stack_fallback() and adjust skipnr so captured stack frames
> > remain aligned.
> >
> > Signed-off-by: Kanishka Solanki  <kanishkasolanki456s@gmail.com>
> > ---
>
> --
> Cheers,
> Harry / Hyeonggon
