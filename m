Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542737;
	b=iOTkaeEetJkQVY2Ve+krMgf84MuFX5ZUgJzNamf/nRyVANsl2+/kDkHddOLvCFoDuhd1
	 t1kxGlnu9WYMSvG3ECIcGSifTW5c2MieNkuMTC6u1sxcSUOC6usClsnZrivFZ/06Wd1mM
	 n/X8ZS5jtR700b6o7bWZvvhjGER2ZcQA3P85grty/iibTY5BLkR/gI83Q0SH9jvgaogkX
	 Uxi4e4IBossACL6L+7jfimFcty0N7A+1dQ1lkC+RBwT5ZIDQUIeOVNOVAsYClqKgc9VnA
	 evYMnr06V3/8Tw7gEywosVGE7Z2QwvWBsumUZ+XtjRuxkqOQghYmKlm91pTdCqVRynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
	b=41nRez/OWTDKzmYRz86vSPVbysb4Wk7bJZdzlGpw+PMtrw/wRtUxawQm+uTN/w2CoXwV
	 K8qVS3JdShSBSaIdhd3+x/wa51MRSUMdB6uOijWSRK76Jc9p9K3HH8mHA8eRl6b18jyrE
	 ueAwP0hXPscuguXFKQ3wxZaCtnsEQUIdcevqhWLw1JJ9IH3YsNgs+FLo+wpUz9KqmmU1Z
	 MAA/jrQxQz8XD6jZa7UXjkgMBVvOVIFIPtJanZ2SToVUCT+mFf30vMGh4/oVaVHSf6Xgv
	 F1b5aEmxJHwiAL2wcy2drsdbDXJulRZfytVPdxOpmkrIZRmu41tGT7iJBvlcRTNuRpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EO6lgfla;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEA4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EO6lgfla
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02f04a426so9211575ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797542736; x=1798147536; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
        b=EO6lgflaewfwpWoX7RTarc/K3NFXPPtcBzU6V95YNeQ3SLkRnbciT7fZ2ueJXobPF0
         hQZEmy/lOp3ZSRnJTY6o4puzPYpR8asYIPVe2rtvKYvZUyiAXtBHszXNHw2tdCFGfGgD
         TVbno+JrWqRjZnQXo7BgwNCYALt2GOrqNnYO2nKvauv1+pNzAE5aH6ODbtEbyU1uh587
         oXxlChlOpUgjPdGagpESG2cbz84ueGpMzaWN3VE62zmK1SNAXdQHfdcMqrErQ6sAOea/
         eWu8jmp5JsZsWDgAK0ClC6YN+Gx9ZVPZ8xZmGqJ5sKyhgCwuMGvoqz1+f3j72+SZUnxC
         LA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542736; x=1798147536;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
        b=e2jrgWBl/nb0VCYAeIU4RCHEUNDhEDFCdWBTC8UD3g3lGn1shKsKypOh8FMCoQ517+
         IEpw1ELiyd6vvKOqRQrqGlS50hWRPxhZjtMglXuTfZqh3N1dPhCzRi4YsPK//6LMLAB3
         M6xvTUtMJWEP7JexNl5DpFJ7821UuVU14BYtDCz1nnZXHjpfLsEOUL9I1eBlCE4NmJ/O
         FR1fBlt86ZOxf+Js119f1sqnxI/Huh1gbnVZnvGRGVe/HLJRokeo4yiZSocTlWJD28Qa
         J5v1Zvja2e5PKPxgPeMiJ+9NdzxfTBoqkBuLuU+jPR1LnHNoI7xjMD1HQPSu4LmF+ZIU
         I8dQ==
X-Forwarded-Encrypted: i=1; AL+hErHhrYWfoaNWYCOXP+UzIEW9Kzd6DopRV5x2Iy7txiIM9Xpi1+JqDfPRIBxftOudFEePuVqaXFTWJXhJr5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0LLZZo6pKUn6vaC91Hh+vT/wj880Q5oW/8PDgSZraQcPy3Rgq
	TPQihSbtv60TJ2zB2Ju0Ics30BAFBvSSruIdeSHh2Awf8WDTI7NUFGfvRmd7dI7ajg==
X-Gm-Gg: AZFdTZd+aTvLGdXX7SzPEIwxxsOCsosNhUTMy8RICDvRGwKvziCG6PreKqhm6YDln12
	3kHRl+nKgasgu0il0etbvk0ARyttQWRG2sYMDsQ31BCULKv17WxKz+swM9PgEZgNc1AyPA6rmPC
	cjdwc1sImLdhNl6Cn1X2M1i9CpYJkAvUzxQga/vDDJapDPdQKAz2BjSJ9HzPjWWSX2dGlgHeqkA
	PhdQP+zIMC2qZH1livbYfYK0juT8ITmdlOLZTFNOad2+GjNxJefptjzxj3F12PVvKT0vfqMoi94
	OWWJJUNDwxHvooobpFk28kVPtHKhYZ5A6fZeU94In7z1o82KTRJl+c4PiPkVUhzJNzZr0zVPdom
	7aVVjeVdhP8wISql+hPS0WvCaF0FJFHFhcRoFiFzetcCiHuFmjUKR7XQLW/Siov4hkcMZlu2EJK
	ihd1I4MjUNtCHIWsG6tuZN4XEqnGbD7EdfhsEzmL+vuuI7J3PRvOu4nr21/pu9hSC95te31fhl0
	ngTlvGjD5zEJesT3MuyQQ9USbbEMkjg0kHm63XlUj1zW9aX8boDl1G+cOt6kJSC1xYzw6ke/ZL8
	2AU0wpJxtfYZAugvu1WxgGklqDPzOLOZKL7OvLCpAktIiwgwZWkrWgZ63Yx1QCXNJ0KadMeND0l
	DGW0IOa3M6Q==
X-Received: by 2002:a17:902:f792:b0:2f5:33a4:4671 with SMTP id d9443c01a7336-2f56b692cc5mr802555ad.52.1797542735506;
        Thu, 17 Dec 2026 13:25:35 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d11sm82262935ad.33.2026.12.17.13.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:25:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 13:25:33 -0800
Message-Id: <DNNBPVNBB9C9.C8HJEKDYWXVK@google.com>
Subject: Re: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after
 clear_refs
From: "David Matlack" <dmatlack@google.com>
To: "Mina Almasry" <almasrymina@google.com>, "Alex Williamson"
 <alex@shazbot.org>, "Peter Xu" <peterx@redhat.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Cc: "David Matlack" <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>,
 "James Houghton" <jthoughton@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Raghavendra Rao Ananta" <rananta@google.com>, "Simon Song"
 <xinmengs@nvidia.com>, "Matt Evans" <matt@ozlabs.org>
X-Mailer: aerc 0.21.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-4-almasrymina@google.com>
In-Reply-To: <20261211190049.1029532-4-almasrymina@google.com>

On Fri Dec 11, 2026 at 11:00 AM PST, Mina Almasry wrote:
> +static int read_hpage_pmd_size(u64 *size)
> +{
> +	unsigned long long val;
> +	FILE *f;
> +	int ret;
> +
> +	f =3D fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");

+1 to Vipin's suggestion to move this into lib/sysfs.c, following the
sysfs_*_get() naming there.

> +static int read_vma_smaps_info(void *vaddr, struct vma_smaps_info *info)

[...]

> +static void clear_soft_dirty_refs(void)
> +{
> +	int fd;
> +
> +	fd =3D open("/proc/self/clear_refs", O_WRONLY);

Same for the procfs accesses. Move read_vma_smaps_info() and
clear_soft_dirty_refs() into a new lib/procfs.c (with libvfio/procfs.h),
alongside lib/sysfs.c, so other tests can use them and the test itself
stays focused on the fault sequences. Use a procfs_ prefix for them,
like the sysfs_ helpers (e.g.  procfs_smaps_info_get() and
procfs_clear_soft_dirty()).

> +	/*
> +	 * clear_soft_dirty_refs() stripped write permissions from
> +	 * vma->vm_page_prot on the unpopulated BAR mapping. Fault it read-only
> +	 * first, then write to exercise in-place write-upgrade
> +	 * (wp_huge_pmd/wp_huge_pud).
> +	 */

Don't refer to specific kernel functions or struct members (e.g.
vma->vm_page_prot, wp_huge_pmd(), vmf_insert_pfn_pmd()) in selftest
comments. They will get out of date as the kernel changes. Just describe
the behavior being exercised, e.g.:

	/*
	 * Clearing soft-dirty write-protects the BAR mapping. Read from the
	 * BAR first to fault in a read-only huge mapping, then write to it to
	 * exercise upgrading that mapping to writable.
	 */

Same for the comment below about zapping the mappings and faulting with
an initial write. Referencing the kernel functions in the commit message
is fine though.
