Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206995;
	b=jaTZGIuj2gWTbnPO56qcVtb14mBmOqunvbWgKRWxNJnKDHHZ7bFNC/5UBHuFOmP2PTIL
	 FwF8Ub2TktZ6o7pa80N+/GhAFFMV2nDrPUBGeY6t52Dn7X0SOT+nBQ/LM3xbsJvGDd73L
	 BpX8P4hl7zG9g1cW4VI8OgAs8EZDpjqRg+q3uhvEj5KQ+PWPt71nzdBBbegcmeqLDZO0M
	 X2Q5jVJ+b3gmDltbqTfHT4Pe1Ql3hGVPEJDedSg4u/nZgBSIa0BSUAWiV81F8/PqO+SWp
	 pCmm3aw7Hp7gMrTAA8vlsHD4EICBmTPC9jOBuqBVd8gx7fSGCYSeFox8lGg7DF3IBrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
	b=k1dWKiGbHx6ZRUf7C/dPf9EFU9aNhxdOVMmQcoxO8PWw2gi+C6CMviOwn4JO3aM6PP9A
	 2vm729xvukWjmypLxyjafqrw4jkJGIfVC5/MbExxaC3HVLmOSzrL33VFQfliWyvBsmYkB
	 5bxdzCsDIX4x2EBKeZvfyaYtF72vPdD5jyQ7eEl1dOjGEtK3iVxLTmodK2+DvKGYPleQp
	 iYgPogXGER2jUlGVhX1gqUdXQPT7BJ7qjetNkglZpqA9cfbyA46lpKcqxbRMBHpTIl6fP
	 rBqawyeOwvaP5tskAzGXUM/9PRxmxMvp4emTCrdj7/t0NUoACdBkhrVrd0yYWEuNL5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMOCPh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C538606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C538606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMOCPh6
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1543819f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:23:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206993; cv=none;
        d=google.com; s=arc-20260327;
        b=sUaXzs6qrPrBbXOtu7QbjMbmX3kYADmuBtNwlG4G1CtUPA63+dVCSuHq3OHBG/dg6G
         W27ByZmwgkT7exY1tS+Lh5gwmYaVnjS6vCjutysQ8i7kOhbS/GrLSOLHex0Bbbx5tkv4
         6E/ihuSJ7Nr4/jb32GTs0k1nYJeUIgME7DW9fQuO8WCjuZ5UXs6/lhVX6jAV4+ecY2z1
         5jCfO50VVdg2k0QaHwgjcmwCQvuGTjBA/2JmhegAEWnW9EQ2sN15vnJk0rczLJtWueN5
         RsdPc6h3o4LL6z+4zPmeCKZWsycYfn8YsJ7CraZ8sd3+mJ86jKjDcnaaskH3Mz+QVc6k
         B6Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        fh=O3eGAi9rbBsqBuoQ4L3wYKKn261YORyQ7/HHXz6LbuU=;
        b=A3FTGxvLERyydgm4iYVB/r6qYWBP8vRNEvboxM0KZMTiQGILsqxShiNt2E8kDFWzKB
         IYMQzmAEV8v5WajWC4PzwZ2IiZZ+rkvOvhcYIN1sFZbHkhmH4nN/kX8akS4almuV6Clx
         sajbYwiH3h42xE/zz2+qYe7jQx3tc9XIoq8DEVOqUL1xYNVs9MRbiNx3oCg1SjyCQ0g3
         UJ1DGVrNCWURJwf+/BnzrAxuhXv2gMVB2xELSN9RYk1VM4OX+FDC2v0ikj479ZPkBPeZ
         gAPMcBG2sbb1EfmRZYpw+gesVy4eTZzC1gU7jpVUsD4B8BlnBgyQIWf9u4vxJDLtcXFy
         KAlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206993; x=1796811793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=xHMOCPh6weCVkFqnH1tknRiV3BvUx18lTGj6HIlYm0QOheD4/RlrvQNWD0uYq7SPsn
         BkYAXXAojC2T91d13nTZO2S1Ng6PHRKWBeCT5o+QMiX2ywBKjNAq559AgokStP6VcVSm
         mDUxY3Lm3Tmxh9RHL3RmG3P25t2FmIfCmLh8UceLQCWUkeye2bevVQQmEjqZ0bol4PFO
         yHZb+3EqV58L20JJFPXrTUdjGOnoRX0NQhKEeJ2fuz86EDXXy6sbkhBXcm0kETrzzS6q
         135QpAZw2zSN689oEADvUizfiGqxNF1qCQjULHCom8hwHCZVnedm1UTAFs8uu5sIMixj
         tfYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206993; x=1796811793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=MlAi7vK5cegSd8uPoQXxSjBHrAuYil2/LLZYbXU0UPfCAXWoQY5BjEHrUYizQ/5tDT
         v9ETG3Sf6jTQmsUTdt6zeSe4iarjCrwNC2rDjdc0kUf8KeKrD/+QogoiKj2rOtd01KPT
         EAp+XGJBMkfrXBKKVpGwZKsgpjHBNtJcn8U9KvBgkBL6gBaI9BAIkGs9XW53hPSVj3wt
         vWAMbNZpP/6kutPdjiow/b+LIkb+/EV92t5lYKs4e7IEc02p4kRXFXeUTU+7VdFPFclu
         0gi4QWYHRGTj3+74ytWV0OPBmig4Uy0cC8LTpkFa8owFlE7/6eQK+D9EXldjKSyGuVax
         nnZA==
X-Forwarded-Encrypted: i=1; AL+hErGtrPOssDs5iTUZLCDByeixCcAyzZTnwKWkTPAnfB+z8GDEw0CAFN4Lsi7ukfOD3tSZ89YONulY+BtNKYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rV58MmVzDhQkDCQHhMnHU5ouyouND+uIZmQ9MsXoZcOuSD18X
	vaIQ75WFNvP3pIpBJFPG7WNVYErSvBoOb9y5lSv/zqcB4Rimmj+qORTBEu1IpARVCDsa8PdrbOe
	d4eXSmAp6EIywzFKiy3cKVY79Q5LppG4=
X-Gm-Gg: AZFdTZfNW1+BebH3ZXkgoM5SCQ7yByKrvhbsX87kLd5nAeT6vb/tWNYN6VB3Xsppxve
	DuFAaGADZ3V154J9gqtHr3G9HxgxQ5pCjgcI/3UUuvdVkdY5TBG3KjCY+NVMO3UqUQlA691Bm2m
	5t8oz8sIIOAYSipawqqbrSim/3i73HVBF79dXXPFFtM0VoY3ykGlsAPU75FWEDdwS3eh8jB7lW/
	VpNvsVvqrPdbtjM+okYx2+sj4bg90gYMDLEeReNmdBJEZ1FQ4XL1j2AJyqfxtXhfJ3W2B811oki
	+zGre5ZEK6zm6BHCxS+LF+Dh02O/g6IEMqkmrZ1gt5WjuVUjReXZmvgyMRPVV4QCFBCtbiFzLz/
	fGMojM/QCLbO8B1UQ2NZ6LGsPQWAgFnwysfcVxkypjL+bt4GNSVaqngjNiwU=
X-Received: by 2002:a05:6000:41cb:b0:4ba:a47a:f21d with SMTP id
 ffacd0b85a97d-4baa47af4fbmr44278669f8f.1.1796206993464; Wed, 02 Dec 2026
 02:23:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
 <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org> <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
In-Reply-To: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 18:23:00 +0800
X-Gm-Features: Aa3M54oW9ETZHWU6G3O0A4CA_DDAT14kK5WNIroS5nztAcEj5RKT11Pahwhv7HQ
Message-ID: <CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, akpm@linux-foundation.org, catalin.marinas@arm.com, 
	will@kernel.org, urezki@gmail.com, linux-mm@kvack.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 at 17:45, Barry Song <baohua@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@ker=
nel.org> wrote:
> [...]
>
> > >
> > > Hi David,
> > >
> > > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on th=
e
> > > area until the mapping is complete, so show_busy_info() skips it the
> > > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > > the stores to area->pages and area->nr_pages before the flag is
> > > cleared. So this race is covered as well.
> >
> > Is this patch already upstream or could we still add Fixes and decide o=
n stable?
>
> It's still in mm-new/mm-unstable, so I think it's perfectly fine to
> add a Fixes tag?

Yes, the tag would be

Fixes: b944afc9d64d ("mm: add a VM_MAP_PUT_PAGES flag for vmap")

David, do you think it should also have Cc: stable?

Thanks,
Wen
