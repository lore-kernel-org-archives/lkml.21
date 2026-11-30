Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030521;
	b=c+mErIhgyABlvCdm7gVJwMSrMCKAiAtcGqRCMiTyFsR67cEgcG2oMy+JHgYFpX92I9G/
	 P4Y0PHDLQasSptPFCbLIXYG3NmBE3z9bLgt1BU9PHIS9lJNMlCTv9aqN75S18zx9Fx4c0
	 9mcKW986MwGDAHKgZUbjBQ+j/qQWsSNlP5r9T9o/yGMthn5jxvuMVEz9EjtWCrDkPLcXK
	 U/D6C1u0yF0emjElNE0GVchQIusYW3/VrEOGWh5muJVQrVsLBkvVbApaCk8hImWCLYIU5
	 NDklMphd3t+WddtAS67LoIKu0HKV1sq77TYSkKWiA1GVmQsd9+CY2t8hDBTxtNqSpHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
	b=yqU6L2O8ieVzqfuwBUm6O7CLhVimwRXneJpYn4f+fuje2Zgvxp47gL+B68Hr7h6aicxr
	 7E2HO/w030tEuBtJcXsXklXJ2WsvXiGUlyrRD83uNbUHG7HWJD5Mc6JcSm3bigXLiRx1O
	 e2fM50VW9Qjp1QbTiNQV5zXFBO/b+1PcBwUwZlt15TGl+w4r9nIvgkn37SDAAcZoSJiF3
	 3qq1ipxMtkI5V+WjNj9cBzQLmgWtgYDgRKtcJzeEi5Cww9balN/suXnXpepLuc1/B8R24
	 k1xyPzEU9VvK1uVfGRHtc8KhClNfq/RYS2KU+1E/qICermbMuLX/sXUzSOTC3ARaXjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwUE29wJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54805606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54805606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwUE29wJ
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso8459099e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:22:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796030519; cv=none;
        d=google.com; s=arc-20260327;
        b=InvdqbQfVuOAXrlUr9eAxF2Flv4yTcbYdpjld3R15FkykZprDvEvb+6TE1WgOiXT4+
         Jb3rr3ucDqBDKuRAXdpy2MtfofLAv1V0yC+947/AoYyNcMMwyNyWevyz5aWp4qDQ/xD8
         r6xDZD1Qfg2ybcIniYVSDchDxGpMgsN15lpAnhe4i+CSjPadhiyOEK7HUvGnw7evC1qJ
         NV4Gz/WDA29gdZAtl9aB9XpVe/bx96HIQps+T8JDvkAsM+frrkAEdvvoi0tz6mn30iPW
         uVnxpD9dL6O1W5eh7E1A0vCpWwx/irunpKpThFCvmygzzczXcvYLits4p8/+ScusJZI0
         K+3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
        fh=Ji9ZORR6zEgm1g61cJW2Cytu8UjX4hmF9mjdpeFnoLI=;
        b=ZGpDmSUK/RGmnODInEPk3TAYK4Asqsn8a5Q9rR62pZaLcVPMQxWUcvGpjJXxYNkZfk
         ZGnlfTk4n7B1W+VPV+0+z+/XQO9SSTGzkfvETAWXi+OaESil6B5CRbHfPKGXoJ57kCgO
         YU9P+YhtVuN1J5kEZeTffbfLrhW44I6ZP6ubrqNg8cswSJ9+npQXoCBUS5tMssOX169D
         BOSHt6PkTYx9Avi9qnbtBpOyMa6usGSyAVM7i+viO0e0LJilzGs6V1hFXutM8gcKulLj
         2gzSJjoUIYTlHhkA9Qb+/FCu+oy+9ECE3ABptO8Mu6L2JnMFeO/5j9oKX3/KF62ZVfKi
         eHTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796030519; x=1796635319; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
        b=VwUE29wJHv9TQ8W6W5g25qxjozhGvFbgeolplsPt0l6Ic7VfJ1CN+TuPlVATwg3WUK
         b5WUNSFRKaj/H/wKzD5JGywoc1sC3tNvBNx2q7BfDpwnqcE1Sq9W+AIKLHZiZkP7orQE
         /WWKWhcVv8fCBT07W+CSheNKdpee+efWqE3IPIsnWQYVbiVMNr7R4V6Zte9D8J14Jbp4
         fWERb1tZXPEgp5ZoCJGv4VlvPpiPkgnJDCAThMbmjTogNa9RgMiE0UgWR/+NfOS9UlsQ
         CmHgxmAQnkuJq7/06OBtm52PQSfns9Q0MPEdD+9LmJP+BwGBGZVo4Pzwac4As1WVchGe
         Esug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030519; x=1796635319;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
        b=PpD4Hb56Nx6QeCAMr45zfLwjmVHky7Zf47EFGUt8e1Az7hbe/WkvZRvStpWAAvUmrF
         33gCjtFSJU0FTIjhCUi3cNIy6gyZyogA+F6npJxDMV/kVk+7Qs9F5VZSm3t91U9n5TPQ
         6g4ii8ZJEJF9hrHUJ04ueUGhuOEikmEYXPVxUASTi7x6lW/yWQ2nGii5enlu5//uEzII
         yp/czO+uFDO3184vUIXYtU8zqHuAiXZ43ZVGfp2UJOBrB20S/Pj1p1JLi2doxPGuMfkj
         RVYGsxZdcBPjOt0GDFPpw4o+GiwW4Q31Yv/wbNg+Ywa5VmvPz4krFhsyytQ8H4eg9VVl
         u7sg==
X-Forwarded-Encrypted: i=1; AL+hErEW5VeQt37M6yqmqblspMd3a5KAxqYo1pp0TZadm1FpUG3XEhkmkSSx7uf7dTwS+X5nsDgLegSo/df3fmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i1QVniEGrT6XYG/6B8IJQi8FwY4QJGDbd7vQmluWCPv0cGNxx
	7sOmlt2IarRA0FanFAtY4EpoI9eecRfF4KheqiBmwYyFOoYK4/49MRoJD4rPv1hEahn1TLVglW6
	BK/o/QgY5fRxaW2FsrDJgCcBoWziRX/M=
X-Gm-Gg: AZFdTZf7T5Wl4qNFdiursmEWsRWAnVoKJEa8gJ8A5YDYm+8T03Urrt5r7V7tIZVGzSu
	w3U8bkq9zXquQ4iJnaR+0fcBHzDjoMflo7TnRgDmCKqWJHjFFT9J/hXtGhvbRXrnGuas7NLZqeh
	PV70jWASCD7TSah6eEJoVnNRzDDYxUthfrPbxtf+iBk8fwtuBOMVb+OhzJXbeSH1wlpWgPyJLXR
	Cl1DXJN7vBhtnYA+haH+P7G09LXJGrKw4HtnFAzWfV3fPpE/FKC2sWCNzGuwzqN4P+lkxNumvHF
	xLypHKoyZbndKC+TUPvIE1m1ohU9rcE2st/ZcQAVot5Ssn+6aRJwfuCy7jKcYpzt8XVWr5nlSAA
	dOJJpqVPNsx6lRf7ioDfODunh6/s74E0fHYszFP1f2jppMBC3sx+QD3iwiH3XeEPRypcV2MbCqD
	8sMsmox/tKAMZJzARcshdRxQ5xPUQk
X-Received: by 2002:a05:6512:15a5:b0:5c1:4cd4:8bcf with SMTP id
 2adb3069b0e04-5c1bc813da9mr11271827e87.45.1796030519185; Mon, 30 Nov 2026
 01:21:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Chengfeng Lin <lin2530632123@gmail.com>
Date: Mon, 30 Nov 2026 17:21:47 +0800
X-Gm-Features: Aa3M54oYiasAWFmY84YHDe7fo5NCXbNQ1whs2j8GS6UqGCS4JmcHzhpBkgwgpbc
Message-ID: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
Subject: mm/mprotect: testing a zero-offset fast path
To: Dev Jain <dev.jain@arm.com>
Cc: Pedro Falcato <pfalcato@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dev, Pedro and all,

On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
benchmark used by MMTests. Before timing, it writes to a private
/dev/zero mapping to populate its pages. It then changes permissions
between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
took 8.1-8.3% longer on the commit than on either parent run. I saw this
both with and without reading each page before removing access.

To isolate one cost, I kept batching enabled on v7.3 and skipped just the
two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
At offset zero the subrange starts at the first PTE, so neither the old
nor the new PTE needs its page frame number adjusted. Nonzero offsets,
protection commits and TLB flush decisions are unchanged.

Means of nine uninstrumented runs per arm:

                                   stock before   guard only   stock return
  libMicro with read-touch,
    us per 128 KiB request            2.462113     2.377241     2.456938
  Separate 16-PTE fixture,
    ns per NONE + RW round trip      2669.41      2591.66      2676.70

The first row averages libMicro's default usecs/call medians from all
nine runs per arm. libMicro filters batches within each run. With -w,
the pages are written before timing. With -t, reading each page before
removing access is part of the timed work. The result is time per
128 KiB benchmark request, not syscall-only latency.

Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
baselines. In separate observations, all 8,192 batch queries returned one
page and all 16,384 PTE advances had offset zero.

The second row uses another private 128 KiB anonymous mapping, with
64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
the two calls. I separately verified 16-PTE batches in both directions.
Time per complete round trip fell by 2.91% / 3.18%. These reductions are
for the two tested workloads on v7.3.

For the native workload I used gormanm/libMicro at
976d502afaa2d9b919564d7fa8a08fec286dfc89. The single worker was allowed
to run on CPUs 0-19:

  taskset -c 0-19 ./mprotect -E -C 0 -D 30000 -B 10000 -L -S -W \
      -N mprot_tw128k -l 128k -w -t -f /dev/zero

The v7.3 comparison used this diff:

--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -127,8 +127,10 @@ static __always_inline void
prot_commit_flush_ptes(struct vm_area_struct *vma,
         */
        addr += idx * PAGE_SIZE;
        ptep += idx;
-       oldpte = pte_advance_pfn(oldpte, idx);
-       ptent = pte_advance_pfn(ptent, idx);
+       if (idx) {
+               oldpte = pte_advance_pfn(oldpte, idx);
+               ptent = pte_advance_pfn(ptent, idx);
+       }

        if (set_write)
                ptent = pte_mkwrite(ptent, vma);

I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
unconditional. I haven't measured that revision. I'd appreciate your
thoughts on whether this small change looks useful.

Thanks,
Chengfeng
