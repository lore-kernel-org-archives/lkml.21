Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796153348;
	b=2yWZtwhJh0tknFA2zWWx25V9R7K4V29NYHbmESSQsE5WUI4PRC8WMb/wWuos9OzITxME
	 VwXvxhq5wgIs0IfOMYjy+4YlWu/YXofcWuEvmFy88LJSNNa87NozNO4xEEqLGS4X7RS65
	 6Joo8wrAwxiKBoP2xKgagp9YGV42gqCmAIwqo9lXBSL2nxfjyPOvn1TkiKHJhPXbx0Ci4
	 PBvnJtoBthgOJBhZPo1Y0AWT+cG+eFH74Qkv+huahrdFmjXbzjBMGDoRIc/EodEc3Mvie
	 q6eihtdV0H0Q38Upw5Ty8Gh7pX1KCvHvTQ1rLBjJ5lBrcMb6V0q3nMw0XS7IJRNAwGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
	b=fs9AfuRF/5BrIexofcv9bt49d+QPZlsgVkAztW9NMMKh0+y3BSTdTHGD48TBERI5O3Ia
	 EKDvwmkgC84MvaUf5Zv5EUgG9uG692HraSN5m8S0ZvXAk/hdICFGzeB2hJTaxzlaqlN2C
	 FyL2wjoe0ZwUQuVsIDj4tdfryx9aAJbNSRTc0H7VDHYDTCu3QBhvux3lY1IADxKfd2zQG
	 0ukLlpbJtLqbvjZtiVjmCyJXWH2+dxtRxW4utEHXww2khvRIiVk3C1DUVY42Kxav3jvZw
	 a7J1V/wra3zdd4VNNNTxxnujQ5rBvErQ/U/M52IDITQkwk5jiQTtDnzY25OKwWhzuOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sa12MEvR;
	arc=fail smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6204F606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6204F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sa12MEvR
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so1708a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796153347; cv=none;
        d=google.com; s=arc-20260327;
        b=TCRhmtSnEizqFzSmOPre+7MkqgiiHxYJ74BYLf5xaayLaasxx9KK26V+6H2lo6mWnD
         dVnxOgesltwa7dexq3WGe4KMuXXzhfal9fMQL1haxm9b2ePJoSGfcjwBrhZRIisy3yA4
         CYP42zDmXjb8AswjCtmReC1f13Vj0G4aZZ2Rea4L+nxCpnkv0HOOAThHJPyLAbZN9Szn
         hXu8v7tHbCt0hASeV2mPtns54r/DjLhRNfuwXkPC9CHUa28C8t1JTFppIi77d5wd8N+Z
         iI9PtcFKxozzWNQVnzHKdSwVkoeNNs4IAd5OjZwHnkWTXlD2cLqvfcj4Gu/aHJyAcPOR
         5YEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        fh=EWP37IqO+U5651P2OB3IsctUO/3Tm+WLagk80ewnBLw=;
        b=qqdMjA370eFa7Bd2IxYTJjB14e0+G5HhaNUgEFbzpLO/SssjdEIOlr/qcpiTWH7cQr
         PkXOUaK12H/rQMP3gIUWikYC5p9BL4r66TeL2c6zwi77WJnkCTZT3OQsaLMztWgK2dHq
         52irz3caIt+ndFrMe+gpJmxwzimRt9BnJHo98GjTf/asMKaC1uyC6KQ+idaLEl2+QphA
         mVvrqEXVPv5Qw4+ZdiMsBsFJGNAX4lgBtQCLuGsPhVSgEB2GcXyB5UVuxQh7KqBJIkv5
         YeMf9Q1a7+ir38vgenstt4cNtfwp5ODr9TkKnmz1LE4Q2s94EDMxPw3llg5iRYV6x15Z
         NRYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153347; x=1796758147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=Sa12MEvRDLGHyYlsij3DRdZEMOfVzQzpyAPgJ98FF6nHjA9twssF/DebK2K6rF6Edu
         cg+3LGA4g2J0VQK2gdj4uKJbu4E4zZGJXty8N0Q5I7gGgZs0uDzpaSJqlyEinrqMFKh8
         8UkSaglb/OOKrub+tHf/MccKxqZoSFPCWiZTihil2xxr8tnDoYx34NSOuDbLQKyqOPPe
         CZxyk05HuZPAHhey2q3hgerAMnaO2BEXY1btj/eCmiWrDFsm9/55hHQ5oNSdx3kLa9Gj
         ZlQWSYHtIeAF0qKz5u0RRV6X5M++ZD8/VLMVghFsxcZA5xdu5/uC4kQaCHjXZqQEYPCI
         H7bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153347; x=1796758147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=awr2RQwNyN3nqUbgKdASMi56Y9O36sBDxkYSH/AAON3EkCpHHRW93aWRmXADn0MAfc
         iuv9CsU4saL7ud0m9nfek7bfK5iE0teIjRpxa/iLG4E3lXPaaW2/9IbN1DoF+w8SiFnE
         50FohFh6U56AAa09y8wZ2aowXjrFIqpBXy9qf89CmDYLIpWGvFITmiVweYkxJSaHq2ZR
         YR/CHcwSX705yIaUo2C1Z7H7zEfsfK6kUwiu/yOZzdGQ9ZJ8or/WKyAK0do29jGpRH8W
         H+Ybhk6howu6pSRhRYB21zrYITlzZsEABXbbgTI5m6kBdm1gfX47RtW8CBvNHbl00eC2
         VtaA==
X-Forwarded-Encrypted: i=1; AL+hErE2ksGwvG2FTvc4jytkiKGgDNGO1QtJlEhTG3x+tqmYL5IoxN1Q1Magnjz4RFe+OYaQ7nBGY2Ozwl+YT3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TVzu5HAbPaUZx9/wxlCxaPMDNt6ezDijKWpUKAFFjo8yp7k04
	VzZJZ+d6vl5czNbYvmIRsOaJ37R024tzr3LC+HID22PCPDAn8MYj/QGddF+otzlVIheNzSL94EJ
	pEPRVWG+PIpaL3PifbDd/Du+8zodiAi04u0v6m2m9
X-Gm-Gg: AZFdTZfB/Sy8lqSsyzLDU66GTLXuw8SXuMAYSOOvbFUPW1ficNYbNTBJKsOwLcAtR83
	l02yVtpL3uQBHrk5Z7pPoF+FRJSnNo8ajYm7NCHOqZwxF8sX1vZ2GZVvG8SoJFQfEBMO6EfB8pF
	sbQELgXqKr+OUkEoBmw6yYyxGU6YqmQ+hJ86CICl3Ww8mQU0VSmTkCQfvSqai1EVzuAUeHhXF0H
	gWdWuEtUlFrkMF1BSVFKjPnr8Wiwjib6dUpeQ5i3tQBF/NIlkNA4qLSKQZ/U9dOV2rR30jlnmvr
	IKbNcbSt8jrrDbAKEbzKVn0QdOfGTLiw8WvCCaDn6ME4n9gi/sPHdHVIzDYj8LxK+Nfd+yKKxqf
	6b+P1qsBUF6XW6l8HA0W1iHBgcX+iRSrHXoRRvVFKFDvQ/GiV7sDUYorCnnBkQPd35jODPRCx2S
	htdfCTkE9uBFJ0bcMDMSNS2N14vbc=
X-Received: by 2002:aa7:d841:0:b0:6b5:65ef:440e with SMTP id
 4fb4d7f45d1cf-6ba6edd314dmr633772a12.12.1796153346015; Tue, 01 Dec 2026
 11:29:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com> <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
In-Reply-To: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 11:28:50 -0800
X-Gm-Features: Aa3M54rUQgmXSqlzzdQy3_By1AolAevrwMKQbYZJlwBZEBAnZOKt3EjOImQmDOc
Message-ID: <CAJuCfpGoBMP_+KyNHmgKWFJnah2_vcE3qAMmoVo3ZGyCcCakwg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, willy@infradead.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, jannh@google.com, 
	ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
	ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
	muchun.song@linux.dev, osalvador@suse.de, dave.hansen@linux.intel.com, 
	luto@kernel.org, peterz@infradead.org, linux@armlinux.org.uk, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:08=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/29/26 21:22, Suren Baghdasaryan wrote:
> > VM_FAULT_RETRY is returned from the page fault path for two different
> > reasons.  Usually it means that the fault handler had to drop its lock,
> > typically to wait for something, and the fault has to be handled again.
> > With per-VMA locks it is also returned when the fault can not be handle=
d
> > under the per-VMA lock at all and has to be handled under mmap_lock. Th=
e
> > architecture fault handlers can not tell these two cases apart, so ever=
y
> > VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
> > retry under mmap_lock.
>
> I think having a separate return value makes sense.
>
> just wondering, whether something like
>
> VM_FAULT_NEED_MM_LOCK
>
> would be clearer while we are at it.

I'm open to suggestions, hence marked it as RFC. To be clear, this is
not urgent or critical. I just wanted to post it early to get some
feedback.
Thanks!

>
> --
> Cheers,
>
> David
