Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903403;
	b=AcALejZg+ITHMjwVUiHas7CY17l2QRlIzeKw+nnXWRyoXTvxRJM4JL5Ca/DbSG05SNjY
	 WbqeOBylnkOcr9MTsoSVmdhusL6uX/07AuuxTF/RRZ9Dyby1KbC2LI5HOo0TFQ3dUGcHe
	 sEh8A/fqeCKCBfJ5VGM12n5sABq4vwOXp37B3Q1qIqSATI3ppDp/tue/7eR+w96kjj9pV
	 I72w4km2StZCZTXcssEU+edXp8DceH0B+ohSkpIMDVKdPM99FiDHFpCCPVwhaZug+TWqX
	 4572P8obsE7DJg5tQA9U7h5ANS28QPPbsI/1KxZhm1cqrCv7q8f+6J7GhG+L6Xdzlrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
	b=QH4mgA0E7eg5wveks3lyA40l6FZn/NADyyytJwz9BQ7JDbp9HwGJzrJ0dU9FLVJp72Iw
	 if0cJJ6828OuKqb75ebhdqUsYi0IGi30+0Fz/ByQ+iPPPi2hsXuGJzfXqnKH36Rg0Kp3V
	 K8TGFbzKA+llPTDy6shWxQi8U85F5wmVBLzh5WJYdNaG/0IhXqsXPlH4bbaxHLerNm51I
	 utSdHXhAUIcJ3s/IUTlPjSeL/wu3Jm5H+9iZ+R7OVpAHZr6zADbfOKOv/adnGH1Yv8B1y
	 Onzn6IvvrgHV+QCdM8Ubw+Yt7/0zDdhYtLrKlb3EU/khxDV7qyTUHF94+HPlYXCt6jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=pDCKpWi6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73213606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73213606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=pDCKpWi6
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7db1113ab5eso328279137.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903402; cv=none;
        d=google.com; s=arc-20260327;
        b=K5hIPDmxn4Ob5JqVrSCSkK8+l4idgzsA0ocFfTRlDHDyAZnUf86pp/UDyblz9GyjOi
         xp8x/8oVTf8kT0PD/JCFvE3LVQOR2IegqHVgrxXaFrs1qDx1OEpfC9qZO2ZfmQ6ofiHC
         OQgLU3lBnhZJWkD6TN/qOOMY3I7GshslaHrS4+w8D8RjvomqyfWd4wBLwiglnGGrKH7K
         kOk4JBPzL99MDKB6uiIU9qaMIy3FtvMf9LvBXhboBnynMTptxz0k4AmkV+fYt6VhnbQc
         ZY69EiSJRZU/yrLuQLSYoZv7LfbjddbuJ37qb3u16+D8EamRwIS2Ox3V7GIyvLnczIC1
         d7UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        fh=SAtrARrRTOpf1qGMBIh4Dfxiz+Xf59I0JSEAku3+0Jg=;
        b=cyJZBi9wvLeJcr+VC9+8mLhVjsxM60D/w69dW1ZHjK4I6vWyjTvrGYznj8xZ+599XB
         53e3LMltzJX9wa4xWq9ub0EXYTZpbv1/fDhz+XHiwm6eKpityrIeJ3yz2GXBEWXOLWmp
         nrFOp4xQFV5SiMhbtYO2HX0+QN7kq8qFWsH31f0ukeMiZrp2RHiPTWyxjKOSY6Jl8r1W
         eRlCIdLcbcNi183RDQXG++VM82TwWr3W06l0oT7mOWdVw9qqO+X3xQNdRqYod9zWdb2X
         SxSURE8GiatrynAE8V9CkrqeiMDVWipPk1t3hmXVNxwgirjmbNeUEsG+X3eNEq2sBXpO
         d/HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903402; x=1797508202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=pDCKpWi6LIUAVXOjnHL5lIikbQs7ajrbcTAOfa4GmzH5ED3vRto/8Gctq2aavMH4Nm
         9UI6z1mdOMNjeopP++4bwcofnoq4+ORnsDcRliPwpan2F+hHU0F5rv4dLVqGEfH8FIaw
         ni6NkvuuOCGAU1Tywb/o61tb5DvGyKLfR+LGp+3fEjc5jxOLMOcrFbzDYPuKR8u7sfmL
         KkgbpIzxATsKH9qTRUAJ3GJeXH8+Wv/BWC987lFzvyPOydXqxLWN/t3h7i9dsH0GHH06
         YYLOkuf+40/deh/WdSX8x0EHqgNMw/RRlWdVskojCyTNtaoPPGxX2RHOGmcuTp9/YnO3
         NCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903402; x=1797508202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=rmUExFnLjuNqwmdLZxhR9xEpCfdHH4JrSBAApBsyyEIq8PYhK8F5v6KDxmVuWDUbQd
         p2Gvh51NCuMGx4oA9WeRiZ+k8zQNN+LdjRC50tM5JP3OGPn2J6X3RismEAkem7V4mVWP
         w/ZxgGlNNnCrYK2BZADapHOHZB6ZFGLUa50Y0akF8fWdESO/P4tTTguebhE49IT76Go+
         8epAi090VzMjUSyrXFYmoABfnX/6LYKPmFpVy2AgayiQqmVOpHTuwCIppEc+8vjKTzvJ
         uSLsNidUoyamqajjeDEZWQ9U6hYINWq6MjsV56wLvSL4E6eqOg311gw/C0yKDUZOXugj
         tE/w==
X-Forwarded-Encrypted: i=1; AL+hErFt2cu7lUeP2+pFL8Uj6ByCthK/DWgRGRjjkx8mKnsbETsanvlWotiw9yAxAT2Ra5EKdVGzFHFdrenqyRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA3vFRguJGkJOLi5aLIjzZa2LJRs+hFXhwK5usCtiXJRrDvVuz
	spGQnjVe7NzWFL2PG0o+VxaJp8F8IxPowVFBYdJ59enGRaU3qFe6PsD4HcyZp+FYhuN1y0+6YWH
	sOjymOi3FoHL+LdiipnbFvbB/pCK2NP0KNGK8myScCw==
X-Gm-Gg: AZFdTZckh7MRjiJYsLWnfxU2ItERciq3B/J1uutoI/7LM/q8wFEmYXKwKoPGfOiJVhz
	zhIDdj3WT3wb37us0sSF9Ms04eUiUh0F0x202dPHDg/itMkRpy//faM8lCLPkG3mrZaLCAq20JG
	/1eRmZ7Qe/B1RQ2Tj5hYO9uUvbZcs1joOQQ6sfUlBwJXCBPs6uIGzfija7RgmH7tbSET8ksTeFK
	+LjZz+GmZ0hLRp4IHMSiviEp5dQZGsb3KYcHi9yNv0StWlHrWoN6aiZFDbGDS5Aoc+WDI15bk3j
	cnxkeTVvxtPclEpcH02AyqawRODfUK1mlvZMSMgjiwA/ydSF6izl9AlxWv6Xi01DBFjqk+gf3z5
	pOT4l/h840ggCBsB67Nklh7puT4vkE/DV6J3SyFDLOWoCLBklmLu9QdXW1e10ocSM2QHv/ouIZi
	ZYvr+GCIV+/A==
X-Received: by 2002:a05:6102:32d2:b0:7db:2cf2:cf07 with SMTP id
 ada2fe7eead31-7db4902c82amr3247063137.37.1796903402488; Thu, 10 Dec 2026
 03:50:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <axqQpqETfz0db_qO@kernel.org>
In-Reply-To: <axqQpqETfz0db_qO@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:49:51 +0200
X-Gm-Features: Aa3M54p3KWAdgkR2CjxDFp9rvkQ5NKV9iewijG3h6_mZkTNe9TB3fgXvq2_VbnI
Message-ID: <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> Hi Avi,
>
> On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> They really shouldn't.
> Which distros do that?

Ubuntu 26.04.

>
> > Best regards,
> > --
> > Avi Kivity <avi@scylladb.com>
>
> --
> Sincerely yours,
> Mike.
