Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596148;
	b=49qXlXlAY5ncB5HrvQCXHno7c/Vwk0NsGmEnnYzcNFYjBWcmj1CXt8MRCECPNEIRrOfj
	 P28+ls30vlCTfvo0Qxt/8/I3aCTmTfGI+Sv6+TOKwkrR6vgtuHc6xYKsmrn3Q0bJqlUxn
	 fiUQdekjGuxOmcoaPAcdaqCzJuP49/ivbaeB0MQE8uDnS59AGNw0d/e9juA7bcG1UOFVq
	 tah748U3bnZdY8d7160mZRAm6gm9k+N0lRK89LRUZzTkgbbaq/LQbuW3APkgqtLHFF0Sk
	 NzDpVcjGMB8YLePHJaBwWnXMWVv+WhaTP07aFi34oJtTK4YoMRITxcYcFALk2poOtaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
	b=oT+ZkY4u5h6GGM7td4oMmz2WjzmlFSpqb/cLeYLkPz1zPTW3fiOFPmgctDPiYV/mR0Qg
	 rNkIOvSy7iuLqtrHtyJyNo1utz8565LBnfS9gHh+ek/CX3YEmhluQy88pd3xf7ReH9Q6h
	 JK93ZNOZRWH51ky33m/s4NJDKatrAdLGkPDEnSzOQgWhqVCW7GwJBmMMsY2pjKfatWqQj
	 FLI6e/JGxfEGMnhTrtt73sEf5ANpzy7Sj9UgnjYpUXT6JlVBoXqYJChjEZ0hOK2v3ks7h
	 +LaCMblxXSvJMAQ54kBcElintZdpwzWntQl+c6ZW1pzsOmDl2eYyhDO/bDcWlw+YhXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pddO9SgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DB6606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DB6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pddO9SgK
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-74ab99038afso1225915137.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797596147; cv=none;
        d=google.com; s=arc-20260327;
        b=RQBNP4ks0BsMgsHOvYMI78r3OdgxjMrih1Rm1CqQTJgpAVlD5RY3FRRF9t7oWzNzoz
         09EX7we/8WKWrzIsRQEgEtQG8Q5x0wrSGzAm8AqVyKIgbZkk1fTAMR5NFm1b5nMndY0I
         honk+W+5EIOTZ912dR417tcWCj0OpvcYHpfei4Sek0sNtRM+OSLcA94tXWw4kTrBop+j
         85Lsb2ZL9xr9WAPPEdhXgDDmoG3UQiNZs40cw4jmrR/AFf6JlxKrmeHSXmWooPMI7nmj
         4a36G2+nTQPiM35QqtMKWkA1h2IVRLv+qjnfP0PRIBU7ythYbRAYVg6GzEN4dcgAfOko
         Z7hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        fh=xpYCAHdIf9GMR4LuomtNNBq4zjzSn/EPy5Nj71HKYzI=;
        b=W3SEF3ky5rqAcXF/oh776fNZClmiqTCQjqV437zalOgA15Nn/Z8JTbqcTlU7nE/1K+
         t5Pgu8jJuefuOyvt3Dk3SGBv8gUsbEtz1O7LCsEryN59qKHJ4l2tnOzt60oeZfHA6h29
         oJDAMAIMfMAPVt46y+4M73dm7y8f0jORbEvXkO9btKvtYm0D/epE14/urrZZ/K+q3ocl
         tSajYpOO4tkyki8QsU9/aIPmS4LxWilQRAz4zD2TY+LoEGVCN7mKeQodZ3YE+xK6Il0Z
         UauPcqSzuxRVPAtD6BhaY4raYfioGiqQf+mZt4xcvBXznvww7CaysZMFpNjSI4yJIVso
         Ijgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596147; x=1798200947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        b=pddO9SgKSErX12NDoMtopGQAPLLY3NOCYaDzLtd4kz0OI2CbGwjWIYoFgKOFZBAYJB
         xlvk241CmNfDPBZKwd52ns+uZEDTcuoLyvNR7FCihT25L7K4fO7qBXsp06j+eSFtVilC
         vWY72M+1T7Urb5DGioNSlSFmnW8OT+kn62xXMRV+WbxGXkaMQApuebOUba4lmL7m7+Jv
         gfIsj035ejoDD1AAeb+uJ951pVcnPNqPMvAH3UCfVfjg8W1Hxw09hEaODFzyIYZl3k7Y
         uUM5KubFwCYhJ1GEMk8+I+oLd9M5Z/RzKTuB5nZCS1ejAyG61yEErzWCpDKTwkNVeuer
         K1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596147; x=1798200947;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        b=IPO0lQE/13Y7UEiGIvl8Q3r5HsGWcjea2FOueQeOP15ebPaLd4XTgN2u3vbJy5m0Ma
         eJidflBlk+lH7vowh9bx+uOAL9nXv5AFl+9lyrbx32rU7LJoRpUUAD0+/5c/e1HKiEjR
         jGbMDaDjVUrbxx+XBysIaUiBN/fOgp8jgdzomcE4mJZr2Mt1MUfmzDMkcAu4uFLn+igG
         29ZBxgF/H+jheZ3X7+qVMu2J4UyY2fiSn7pqfh1KRuQ7gU2bcifM4EScEcBPVhn3B8YQ
         Qh0D8TkDH4gc6Ud7KfkDQIecnB5KOa4vpoR9Rgr0b/elWKIArPQmlS+EmuOPTuFN1H3w
         YTqQ==
X-Forwarded-Encrypted: i=1; AL+hErHCkXQdLkp1GirVaHl4QDdBSEMg9RV599O5sEQ8u833eb/2EETA2qTY2eaxmQ3mULLPWvJ3rY4/4KCRz6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0a20V249aP5vWpxEvD0z/ZXRG68LBia8uNR+1IV2uluflvU7V
	GKmleagFIFMT9GXii5kg+dT+8cVtjnZrcjOkQUssxX25E6f/UIJnd/ZAD259NzCmOAnGojY4kCX
	gLENPOtW1WDKurQ9GLIvYc1bblIap4QY=
X-Gm-Gg: AZFdTZeLNzfkxxGH7dRN/Nkdw1XyVevDbrG3Hz/wl93xPs6ZArv26GMdA6oBfAeVIfj
	eqlwFeJ07hzPuLDgFmO11pdte7xLUrYIFpcEG3iKlHZM7Cr3FRdlRAQQD1gRxnIdxP//NJmtGOF
	7fxzQZiNOrh+kts6HbApfUWrIGGx/xbzp4PGvYiBiSQVr+OfS/p65vm8z4HwLpl3ilkpR21rRKy
	6ZuI2YmBax+86P8lIj3S2oKW+poNdnmfmr5E2dcJ/T7xYkJ0DaTwwYKr7bNvc+IsMBJJQV3Gkna
	wZBnBYsYzapi/pI9jL8AkspQYL+5iE+0eg4FmpDZjUj93xliz0+UmFGtPfIMjxcTCAU+Zj0vNjB
	yqrAW3B9qn0Wjva6bPnNZ3KQfmMoUvH48JnvFUTUjwcrCQBtRfZ8mQgqUf+BR8bxn1WfJSQ1r39
	veXrtgxqwv/ZtJFJs=
X-Received: by 2002:a05:6102:2d09:b0:7dd:7bb0:7e01 with SMTP id
 ada2fe7eead31-7dd7d0fb7b4mr646457137.23.1797596146923; Fri, 18 Dec 2026
 04:15:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
In-Reply-To: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 14:15:34 +0200
X-Gm-Features: Aa3M54oJg4DqyIoNqRvQ7lSm1sDh1gSw-VumPfkemdByKIYQXqKPufON1S1V-_8
Message-ID: <CAO=70tTbK2ygoshBUHwyKgTWosdvgdmw4jPsNuzO5Nh+wuosnA@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: "corbet@lwn.net" <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: virtualtable email: whatmanhere@gmail.com (main for github)
https://github.com/virtualtable

=C3=8En vin., 18 dec. 2026 la 14:09, Daniel
<florindanielflorin2020@gmail.com> a scris:
>
> The /proc/meminfo guide gives administrators only the ratio formula
> for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
> so that formula yields just the size of swap.
>
> Document how vm_commit_limit() adds the fixed allowance to total swap
> and compare both settings on the same system.
>
> I reviewed this change. I found the issue, drafted the
> patch and commit message, and checked the example.
> Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
> ---
> The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
> for 4, 16 and 64 KiB pages. No documentation build, runtime test or
> checkpatch.pl run was performed.
>
>  Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1219,23 +1219,27 @@ WritebackTmp
>                Always zero. Previously memory used by FUSE for temporary
>                writeback buffers.
>  CommitLimit
> -              Based on the overcommit ratio ('vm.overcommit_ratio'),
> -              this is the total amount of  memory currently available to
> -              be allocated on the system. This limit is only adhered to
> -              if strict overcommit accounting is enabled (mode 2 in
> -              'vm.overcommit_memory').
> +              The system-wide limit on committed address space. The kern=
el
> +              enforces this limit only in strict overcommit mode
> +              (``vm.overcommit_memory`` set to 2).
>
> -              The CommitLimit is calculated with the following formula::
> +              When ``vm.overcommit_kbytes`` is zero, the kernel uses
> +              ``vm.overcommit_ratio`` to calculate the limit in pages::
>
>                  CommitLimit =3D ([total RAM pages] - [total huge TLB pag=
es]) *
>                                 overcommit_ratio / 100 + [total swap page=
s]
>
> -              For example, on a system with 1G of physical RAM and 7G
> -              of swap with a `vm.overcommit_ratio` of 30 it would
> -              yield a CommitLimit of 7.3G.
> +              A nonzero ``vm.overcommit_kbytes`` replaces the percentage=
 of
> +              RAM with a fixed amount in KiB. The kernel rounds this amo=
unt
> +              down to whole pages before adding the total swap space.
> +
> +              For example, take a system with 8 GiB of RAM (including 2 =
GiB
> +              allocated to HugeTLB) and 1 GiB of swap. With
> +              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
> +              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) change=
s
> +              the limit to 3 GiB.
>
> -              For more details, see the memory overcommit documentation
> -              in mm/overcommit-accounting.
> +              See Documentation/mm/overcommit-accounting.rst.
>  Committed_AS
>                The amount of memory presently allocated on the system.
>                The committed memory is a sum of all of the memory which
>
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
