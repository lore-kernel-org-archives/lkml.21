Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002739;
	b=xebXRU6JS9Edeu0mfryQbzyeeuEiskKKV73lvDV6yrilZ0xVF+CNv22zvgOccS1UhwPU
	 NqH9AWkLMiIzKxTSIIUpJrbW8YOoqAArPFPrRp/ClLzAJidOt4W1d9Axn9nqUdXKnK4Pz
	 3FuoQCJqwpDKGZ2TEof3v0x2qkHgH446p+oW/yBmPlUo26SkCwF7FwZzHumajr4NFlpLE
	 UwoMAE4YMBRr87JZS85dORm8516KJQrd3AhU1y5pAyukFvAjlsroq87Ohx0SZ5NV9hlgh
	 DSgcXmqe8V2lh/UT1GsjpMFEX859lU8sdRKZpha2mi2AUy1IwEBN5a5xZESBUhqRRAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
	b=WwBX3FAwyW8WbgHtxn1t2uc8TXTMi78di85SHsANx6Cs84Ji9LsIQZC8KF5Hhpu/f2dQ
	 plaiYliVbTpkww+/IMnzyjDoxo+rwLIuyZMG+lkBI5hji8rNSQwxYHEjoe3AGfO3ZCF0b
	 oxeNqBd9+TJ39bQhA6MGiAz+A+xIjZID842OZTZfLzurFATxtOYXCLwqYFx13/z5JblmK
	 09JDGxVymkwxuLsDPX23g3vbNBdIX0q/WmcXSysJn/iAZjncyk7p9Xpd9Fbz7UgXjJ+jZ
	 mdQX6EVhjpzOpwbjXBYXUzs6aew8Uw14+eQQCtMaA2fMqOQGOWRowUUvToHOLJNGIQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q+d0qVMM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813D7606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813D7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q+d0qVMM
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1070330c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:25:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002739; cv=none;
        d=google.com; s=arc-20260327;
        b=OXciwwvrXMU0X41asd2fjOrW55fVHrlimWpPTDIorSgNubaz1Z2CyDBUNbj6M6LBkW
         KG+96V61VMRXWZGuw6gKF1SfcYel78dUlFdPqyfOw+V1l3U4dh0ovBDtS/5ePXvYy0kY
         8ZU8ZmEvhkEWOAo/HlAMJNH3pRJAXA0Kidt6naNzuHpQgU7L6dSVayUYsLAJ5JBS4bLe
         izePgwQYu/3nyL736jUzN5iSWTNdlhcKQrzHsR61tQXtc0qrvtj0AeWSu6YZMQcEtppt
         4gk+b5LKvaK6eJ2yyG6l1zEKz1I/jLPX3cpaLtoMn5YLFaSvRObUvoDa1g4vNFnAe3cd
         eG3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        fh=9xMuJwNOomTbmOEaUDGcpcAfIvkORAx46xTwBZWxunU=;
        b=riGU9KeM020zrvXp7laVBx2GDJKVN8VOtWm7UegdQHpYkUM/juRKcxa63hmFZyJSba
         PLKa8xU9oraICLakZTWv5obIR3V+JUK+8Xo/EO7nckySDfayPDEmJClZD/BCi6rIXgpm
         2Hl1kl8SnJDgG1McatTlgg8GLZmpAjF+ihEFM03E1OE9VwjZbX5MMvzL6thNAuf69zMn
         WiAM2EGFVeVkkkl3pgh1fuP7KZ7a3nfKLseJV86bNxf2rHVjLdTBLbBzVX2jmpcNrhIe
         GnaV5Yvuf1OobVHD6sz8PhZLsmjqSnOe68BENatK0gcFLYN1A8PzW7TcymKpgXrivqZn
         zFIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797002739; x=1797607539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=Q+d0qVMMHoYdBYecGePPymb0FurY9go1DGLQWCDWnYLVuCblxDjMDAtHYVnpCjPCLg
         0xYia8upsKumNYj992tQnEmXamEJOKJcSROGmaDmWJv97DdsdLDWh83HhlJvt6OkJGJP
         FZyX+u68Xi98VUqdtDmUKgZXzxU2BQTATCtd9fah0ySr7S1Tgw2EhNlNLvF0H8xJyoCy
         94d5jk/qUZllsG9MvBd/gLcLnvhojaO/3jdsYobEgFrLIt/AzT7NhlWIdEN+rTgOAP8V
         aAuDW1Rhn6t46TFjdR8yUfALoyESA/3glVtRx4IA0D0NNDpO8dd075M+WbF0+b13UZ09
         OkDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002739; x=1797607539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=B8vdEc5+030qDN6bdlvZRbbBnOKMKP0YEjvtnRMroWE1kN0g+AbvJRxd698Cm/wtyj
         U5qyyjZnIZb1C61aNCm35B4WOUELaRsqa9exsD9tvzUQtsjeykkyUoDyHjMHimuUwgxe
         90lA3xiwrS/FWm/ico9yVOIjIME6fSvDQL3jou/DBM0InrLV3K7ut3bAcf0YDYm5BPBc
         8Sxwr+nx7cMMDCuQqcAD1DN4uKafIzCWN9nx2/WwW/8U9wnSdvcFuG6UQ8SGnsTdxoV3
         C7oGaUpL8xkZedIO89xnDUAnghIjVydCRew8K8ZMG3JHV75EoTess1YktRGmHQU2B4zY
         1Gbw==
X-Forwarded-Encrypted: i=1; AL+hErGQz6WLE1JY6H8zA2eiur0yzeoHZP88OmDZwsYHO++fu7uW+XIvmBLL+q/3dvG5TKKDeSNCTWafGD5xCrI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iM1VuzUdmKLLkoidRenYI0ZTpsVbedEgn578bYlDRO5rbLQtd
	v5vpVt/GjS3B9kf2DkTIfrldYnqhAJuKCRCPIzwwPJaLaggymaHgtJnlCRXhAuAy00Jp3CYUeWk
	27O8sti/4/D0cdNEiUurQFJFCdchgipQXf/qm9Aup
X-Gm-Gg: AZFdTZfd0fXzmV++KZpppCYQMZlTs3XLdT+VKoq64e/+vBZTpJeLTedZyCf4h7/eem9
	BV98JuHKmy+0eTRxEjjtBMjG/iL3+Gy80lJRBiGPkqThbE+GmFCs8lTpQV3PVjBGSzZCCOWEV1n
	QnXTdKanBW5Z3mF46qmUNCzExgsqaD2zq2nlcjQ9T1viS67Ld9M38mmIc001YM4jtGasgoTt6GY
	ICeTeMpTvTikiumAO21m+CP2txrADqRl3R1oD12L7RnxrbwS3qHTanAsNL3nAhZqZQmwdd+wRqP
	A9IkL7vyNY63pWQBhI9OnEc1Tl05lqeNm4FDve4LOJd396Z8vNhuZIRJIu7EtihOzZT/mlOOU/6
	sFSmUfT57Rwvq5pYzuZNP5YMt5y2twxK0S3rulPXYhfSSNPv7WIMKl3UxzUZlo4f9otNSbn2OXs
	BdxONSbH5gNNu8
X-Received: by 2002:a05:701b:451a:10b0:136:c443:80e5 with SMTP id
 a92af1059eb24-1b614e7e302mr2212167c88.6.1797002737816; Fri, 11 Dec 2026
 07:25:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-1-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:25:00 +0100
X-Gm-Features: Aa3M54oXBOBV4WP_8gbKD2eM8GeO7D2k5DVxcSNaJpFjNmjP9qVGtdNKGM1Uosc
Message-ID: <CAG_fn=V94+4RdrwOp5TzsLyd__0XVdwXHvaHkeVLq0QQLZ2t8g@mail.gmail.com>
Subject: Re: [PATCH v3 0/7] KMSAN: Move per-page metadata out of struct page
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 7:59=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> This series fixes a KMSAN metadata-loss bug triggered when boot-time
> gigantic HugeTLB pages reinitialize their page descriptors after
> kmsan_init_shadow(). KMSAN currently stores each page's shadow and
> origin pointers in struct page, so the later initialization drops the
> metadata mappings and leaves their backing pages unreachable.
>
> Preserving the pointers around the HugeTLB initialization would add
> KMSAN-specific state handling to the memmap path. Moving
> kmsan_init_shadow() later is not viable either, because it allocates
> metadata from memblock while gigantic page descriptors are initialized
> after memblock teardown.
>
> Move the metadata pointers to page_ext instead. page_ext storage is
> independent of struct page contents and is made available before
> kmsan_init_shadow(), so later page-descriptor initialization cannot
> erase the mappings.
>
> The series first decouples KMSAN metadata access from its storage, then
> makes page_ext safe and available during early boot, and finally moves
> the metadata pointers. The move also shrinks struct page from 80 to 64
> bytes on x86-64 KMSAN builds, allowing HugeTLB Vmemmap Optimization to
> be used with KMSAN.

FWIW, I asked my friendly LLM to run a quick set of in-kernel and
userspace microbenchmarks under QEMU/KVM (4 vCPUs, 8 GiB RAM, KMSAN
enabled, median of 5 runs, lower is faster) to check whether moving
metadata to page_ext slows KMSAN down:

Workload          base      after 1/7   after 7/7   7/7 vs 1/7   7/7 vs bas=
e
direct_seq        664.5 ms   579.6 ms    616.8 ms      +6.4%        -7.2%
direct_rand      1021.5 ms   935.5 ms    893.7 ms      -4.5%       -12.5%
kmalloc           435.9 ms   346.3 ms    375.2 ms      +8.4%       -13.9%
alloc_free       6738.8 ms  5511.6 ms   5710.0 ms      +3.6%       -15.3%
mmap_fault       1133.2 ms   952.1 ms    985.4 ms      +3.5%       -13.0%
pipe              178.6 ms   159.0 ms    163.6 ms      +2.9%        -8.4%
stat             8679.6 ms  7094.5 ms   7363.7 ms      +3.8%       -15.2%
fork              967.6 ms   836.5 ms    899.2 ms      +7.5%        -7.1%

(direct_seq: 16 MiB sequential x100; direct_rand: 64 MiB random, 2M ops;
kmalloc: 4096x256 B x250; alloc_free: 100k order-0 alloc/free;
mmap_fault: 64 MiB anon mmap+fault+munmap; pipe: 8192x4 KiB write+read;
stat: 50k stat("/proc/self/stat"); fork: 200x fork+waitpid.)

Moving to page_ext adds 3-8% on most workloads (and is 4.5% faster on
scattered 64 MiB random accesses, likely due to better cacheline density of
16-byte page_ext entries vs 80-byte struct page), while patch 1/7's single
lookup speeds things up by 8-21%, so the full series is a net 7-15% win.

Overall the series looks good; once the kmemleak and HVO issues in
patches 5/7 and 7/7 are addressed I am happy to ack it.
