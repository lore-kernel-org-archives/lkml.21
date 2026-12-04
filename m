Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419085;
	b=dPYQAcVJBAPuZyKwrUNvnfwBGlevcX6h4Da3czWjVLbI0Wn0AAXq07K1lMpI/aAbgcIt
	 bQ+tQjjCph/cPVXBYZNq9YnMmJotIKgdXbCOpDZRJ9GLwn4HtKnN5dlfIzGU9O0YFgbUC
	 uiWcEW++b3AQ8jkkjuSsCuI3Rgsp6pxchiTc9FoKMpPNnGUo8lhUIIB9zvVB1lWYzyF2E
	 ku5XCm/too5SENxcLNN+tX1qb/8NCQE76ew6jthoxbs+GP23xGa1+FcRK1o/cNxTYpRoy
	 JgM8AVL3xQ8ozCQz3yKtPQIbM89R7Q7GjvrnJfKVqu+sKLrQHbxU9aPkzW5HB4focDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
	b=e2i+AydFpd7EqifHFcr8w5HvoE4QJ9YWW6VJQPn5WXeaBpY1fEljKX2nCS3uzbQ8LPKY
	 VtxWSkpb8HbTD+yC4q5vm69r8vN6XP7Q+H/tkGnbVTFQ22dyuuPTfolf8l00h3c2iuEYe
	 +dnUSxku2RRe78QvTIKOsUCep0gis5n6Y1QfikVwPzocIMzb4eaJmWQWWsrUwPAHfm8e/
	 4C8VGairxGvcvtckMYVw8KScPFmUq4yRB1c2jzQkPu4hvwtrT4yaAKQ5ReyGtwwTIbtdv
	 4ZfrA+nziS6/OfRQIfSkfQBtPQTc+J45L69Ory9fffhfR2oJCF97kzpR1ped8hczzGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA0C606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso13114835e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419083; cv=none;
        d=google.com; s=arc-20260327;
        b=N5KF7uAHLQB0kfPYIqXiCj2rfW/+M/IvVEW7EPX5DvwaX7vCYpFL6Aplq+Awjx9wsa
         OeWvRrx2rTkUn4NEpCy4w+lXFIag6/03WB5qQsy4pDgJRFx0p0XTvS9K760pMWkZgJUo
         8GN6Eu7Wz0mjS6ANcRwpyyRHzT9k904mR9OSn9fhMHjmfJSw4SjPkKONkBc5APnQEwHM
         tCQlB4Qq6k3SXinjeH6MLUCw+mWjo481DLuKPDsRZYzUmXoeEW1QFk7+adwgFLhH7e1W
         Sq9c4ycpcebdxpBBgZdbnOy0RICLRHiFO1THxg1z1Rk1RRJAI2sHTqcqpqubVUQEWBeS
         nFVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        fh=FM7nF5zuHbejKluoFB8eb6XyDr3yti5XI0kNZ1FQrus=;
        b=erj4q4sKzzzOE9oEnr7dFnpRml3rl9WTM2Tycb2GnbEJVbItgy3CYrBGOl2auMN3cQ
         5ZS51EkyzNe1HXgk5vNfKdKWrUkRdhfqp5yJon8MrIfPuoatKUPXFMIMhU65ChwxmJGu
         GO5N/wbrzVAuV9YxyNvygilUdrqAxHptI0g9A+8IsRL3+z+Tze2h6yna+5Odhr8RwajV
         P6PhzlPQCwYuDEfjzgzuA1QHSVMfonEZqMBJp9DRfsq1UcHsDC8RZKzLJ2S63Y24hzEJ
         ROfssHDGvGFSKpCAFH1j62e3QUncK6SFFnRogwTvE48QsyfMTQrkymgNZ/EAp2F54hJ0
         Szyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419083; x=1797023883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=ipWNtmR4jn3TAoKqwo2W+5fef+roJB/KNYwxMx4/mDRrzLKVMy1b7lhnTbLY9jO9E5
         xWUavQ56CNcIg6bOx2ji36OdaDuy2nseelJu0PgaszN+P01foWH1rhLg7PyeGMfnvser
         fjaxk1i4VOVpmd0BX2gzMZ4KiQ+niMcstMeBuqISToPfvSl6YYyaOltT+mL4jVXqUexC
         omXFn2Q7VFnpb+YbO06E5jFLWNu+PzxdkXhmra0jNJcy6o34JWTc/0ZOkgd8iTHlEPs/
         0jvoz6loGH9+Rpd7OCoCacxYGg+OfolV27Hckmm4wN+z/7IoL8TzDOh01x63tV9gkdZJ
         FV5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419083; x=1797023883;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=ttOL4Qq8KwufctWQd11RPZ+ZGpu7+PxlETYt985SlGg1fV1CDs2Y/39oEPsUoEngeW
         knf6XqPFuB6Fq1KEwbfnbX06ATzK2fG+g+/o79kKYGhHYlT89cNsq9XrASrb7tPKnldh
         7cJZDsOu7nYSCV2ReOuyu/6Z7Q7GsKm70UGwK3EaeVAMWlH1lf3lPiAl8sR/UQS8AUNG
         nTiydUuU7uvQdMYBf7jOmYPjj904Ftia3HFwi6jS/dJjbKpuY7iaeSWXifHuay2Lg5v8
         QcQdX/nLIKQIbCox+mHX2y6yI04YhwchZRzuW62WN5S1VFXcQW5zOT3TBKuQDX4W9Phu
         60Xw==
X-Forwarded-Encrypted: i=1; AL+hErEPCG3wIJ6K8sluy/X/J+sQP6NZEc5H7oYwyrI2EL/oziV1rFLj6Uk+J0Wc/KCxL0tSCVbg/lOpOpF+WvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z5t8S5faXE/mmOILsYj5P4C1frPq2c6limbkrkKVdpLIzyPDO
	DP4GCu9JuAtnOa6/gdIrYg4aKwg9LLOFPdTy6rkyS/9FFmdAysZfsqTqUu8qc8zlVT3AFbLwoWJ
	KMKdcSK0+Grf/Ca8FVUvXuRSjXXPZkQs=
X-Gm-Gg: AZFdTZeChkpvJ7q8C4/Ff2E3lZKnNohLFxKPXFWPEQTeQI5+H4DgxCBSy1OJ+KADmTg
	uJdunbRA6l6gyw0YC0+q0RWI68Y24M+YFeWb8MVEHyUHHGPtCwLfjbbrFFP6FOCzlwpwskyc1VC
	zH8z0G8mEHZCRedxTUvD4RtgPrPWGOV8yATKwECcI+U5ATKUMvfd2a5mOt0Hi9wAh+Oz7mn2jEl
	TIFGEXto/BXMPo8QlrBaE1mKJRT1YzsXdXCjkL9IPcKVkmr3QnsYetU5E0ti6cJqsuGFM26q24w
	WA5AvvUtvTydlNhmC9/XcSlneG0Db4B8BFaz3OUP7ECtBPS+8eDgV1xoCNFjaH8M8xCBdV+8n3F
	0oPaLdwWfH8PtpvpfIniGymy2U/dzwzwHGJx45kZZyG0KDVuWMRUnHCp10gu1uhK5+mgwWf64v9
	SdndZstwBTYEHDfHqZUunxjChxQ8UGdWHxlA==
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bbeb850fa7mr63649945e9.6.1796419082793; Fri, 04 Dec 2026
 13:18:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org> <axF0VqUwSjUTIZWY@redhat.com>
In-Reply-To: <axF0VqUwSjUTIZWY@redhat.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 14:17:51 -0700
X-Gm-Features: Aa3M54rfpDkN5MguQo_Jn-79sdCW5JjxaNu2id8WU7YZc3IHQaPUyay8GSci_sc
Message-ID: <CAEf4BzaV--9sZ5S8PsV21xX4SPf=CBktr7yimY1b4CD3LcGhWQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
To: Oleg Nesterov <oleg@redhat.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-mm@kvack.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:53=E2=80=AFAM Oleg Nesterov <oleg@redhat.com> wrot=
e:
>
> On 12/03, David Hildenbrand (Arm) wrote:
> >
> > Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> > find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer che=
ck
> > the VMA flags, assuming that a trap instruction in a VMA implies that w=
e
> > installed a breakpoint there. But we never install breakpoints into
> > some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> > trap instruction at the offset of a uprobe, executing it in such a VMA
> > will find the uprobe, and instead of delivering SIGTRAP, > we let the t=
ask
> > loop on that trap instruction forever.
>
> OK, I guess this can really happen if prepare_uprobe() wasn't called...
>
> LGTM,
>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
>

LGTM as well

Acked-by: Andrii Nakryiko <andrii@kernel.org>
