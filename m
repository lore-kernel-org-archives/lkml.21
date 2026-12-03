Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300203;
	b=Yu9KO3EB3w2XpaHOAeZu1hT5AXHDefpNDSV/3dgwuuUkdEn6DvuZHrBzEugf+gwFnIae
	 Fnr4FpOLy2P5tFHR6qJVTpKjPBB2b2jXliWfOv/jfvmYHDcNmqw1Iw1vMfQxyRc1Vw6ik
	 qE6wao+/JnSqAmKhrRzYvCEuyGH1cCiFNfcVMk6psvLN6+2RleDr4DRH6b8ymQQkmnZhK
	 lIm3A1GeGcEdEKKPVQzxvHdQiLxLTEu3LryzGIqYDNLQPVDQvts8aMt+lzKvKU0cQEQ5j
	 UqM6O6M3IZrZcWr88NuwgrMpC3B5eT6ZcH7b1KE2YFvk4cxOo3Z1h5le6RE+WZf9XzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L/+/Djdh5FHFJQ6PRvJDjeEz8fgymBGudOhOXre9JoM=;
	b=beUugTDOTdqMZVpFksOv+5K1PNYlw8gsVdNwKs8g/vipiTqv/hOj8FZ0G6Qf0yD/PiYz
	 or0p6VAPkjpJ0XX5ELDPKWJIbiByLDLRLpxHslXrzYFjmgwpmrj+H+3BLnlX+Zn24MzQk
	 E9JwC2r9r/ZYrNcfu2Lp84EPkZjWj1VPNNJ1gzc5SGKD26mNj+L/wlCinPljCcvofUkns
	 HJZ4hSMmMoQjNai14GvKVeQM1GZFWTpm6u6SJ9285t9wwaAuIaKh1Zjd281l501QespSs
	 sE2P8bVCF1kLeY/Tf5Ozv6cW6MYV5Hl92qbWYjqD7q0kzOFN5t2CmkfZFCyKZWgdShg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=R9gIUWU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960EC606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=R9gIUWU0
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862b76e3c8cso6086482a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:16:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300199; cv=none;
        d=google.com; s=arc-20260327;
        b=mev2/XJXEiS3iKEC3S9QByyIpLxoI0mOxzkVUPNf9/V6tU0nUVgVXsPc6PDp3e4DkX
         jfYVeSraNQlJ8+mO45gjuB7hpNVrUn11pqHGoLfYurBOHXY/VbcmtkpRQW9BZ9xJoxjx
         ZCcROALtad6thtCrZ+KX70dePd9JphY97Eg1lrZz268X8/oT9mJG3gV33tMdgbmDRb6a
         nuY85IRiZIi7hvCJw3KO6l/Gxf7KTomQC9PjLPuUPDKH0MtaQ0BS6QWMH5eJwxR0c+ay
         ehppKmBV7HiQhTjvG2+z5L60Knn3sAUmFCDxpGrIghiXL9XI6hMTYkBob7xMArPcv00x
         KzYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L/+/Djdh5FHFJQ6PRvJDjeEz8fgymBGudOhOXre9JoM=;
        fh=HpoFreABtx14m03ueej8GLhi4SehYtesAqe+6iR0Hl0=;
        b=FZQvO+Dr2Eot8HTn2hU0FHOsGlIbgLd3YcsoVg/sK07vRuwTDf8qlafuTOVGRVPmdB
         tmkze0piXIp5YRAGXEVziDiVpInPUeWL+IOyyAzdyhchPW9yocln+I79FwNHhG/rDHUG
         zBzHC7S2QYHrnPE/YUIe4vVo72Z7DqLagAaP0myD9OnUGT/vgtotIdiurbH333NiAzPA
         N8d8Dbl8q3xeVITowG0BXCLTNfr+ArsVjOkjCuPulfnBzjedDXtHuDqvNcn6V04tPCis
         g4lCFyq6DLiv7UFoC2dcT5nQs8+yCXCE/qOBPWG6aWE/7VrstoWF7EuEoOYK2AFSqIu1
         L8wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796300199; x=1796904999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L/+/Djdh5FHFJQ6PRvJDjeEz8fgymBGudOhOXre9JoM=;
        b=R9gIUWU08jxaI2y7je0L8w3L7vpb9VcNlHScWgB3+dQx76Xvd76HCH9W4jHJQ6qUW4
         R3KcBa3H10fqrs2m6HyB0bhTZwjB/UZ9jQTF5auASasQOgYf/Y/dnGwX+/x9T+xHRkdK
         vO1ItilKpy2vd8HO8bpKKjrdzVzANo85mK3FyFZBUA3JPxBfdf/SZmESClpKb2OVYwbO
         hrLR63tcJTWd2spIESI/GR+iWV6PA+SSTvUbDmnxxPpVW2xmnZ27aTlQ+GlzsC2LDd8i
         /t+GvPO47HbFB9UoLXpVyc0MPMQIABjsgOZ13KCgZNh3wSE2rkNsZdpVb/wETToZpULR
         ozEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300199; x=1796904999;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/+/Djdh5FHFJQ6PRvJDjeEz8fgymBGudOhOXre9JoM=;
        b=miXqyRLB1Jku3aMNZlE+SgrMPlOV9tabdOwcYyF3MM50gQPUdkj0unnOSA5TMqWso1
         E1Ya9SIcAj5ijkScS6x62xto4G14SvOFO9DYcIXEpzJMv3rF4mNSyhak+9eRdGJRorKT
         Qow8q6zK7verC+mbZDGGEaQHwNazzC1ssrhXJsOepJR8LuOfldGcESMU0q932H4+aADq
         zUlVvj4Kxqpa/4O8zV1tWFdRc+KBR6EEzpqR6wC3wQ7hp1RuN2wrwaxaO66kWXduGRG7
         ykZ0G91Yq1ExoQdblRrMeaEL/wGIm2PhglL/zMc5PuMystmiDYeUB9PZWjABsjzrsPcp
         8XEA==
X-Forwarded-Encrypted: i=1; AL+hErG9VmkxITe84QI4i83G3qop31maUYHIzMxnGxpZa8PwHmgEA3vFj3OvV3hlm1xLYa1lggI8ODgRe7Zfh1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pS+NfkktmRU4ZMsv9igZRqB9/dsMJobMuxc+78/43ttqZlkAH
	ixjYOd85kiFXcoENVXTb2V4QtmgbwbZzCivGqu0kJYo9g4QijVZwt9PWG87TRd+VGRu8T7xJ9ZS
	8a0CeH6ykyY6j/Ovsq/P3gdOppSwDnoJQeWtJNu1EPQ==
X-Gm-Gg: AZFdTZdhrVG5vfMUl2l95Z2MmytJsR9RNvbqhkL62UGmHGpeDmChsWHUlsQN5nCfZLN
	bSHhaGSawV05J+hJksmn4fL5pzY3e7thcXnJbN+Rsn1NjBp/RbhE+hPqgdRWyUe90KN6JRRW1mn
	OXwNygbdODcv+hFCnIxXDr3vBKXUuuS/+hePscARBBBHbJTiIvuDU5lX/x+53Ije4r0kRCKwyW9
	UIF9rXgYA6tOkrQKj9/WP0K/UABpisgnIMLTKRIUW7rQfTknACuwkxeqZ4nFCFsdJijfqFMfXYS
	KVgAYX4uMk5q0wzBdPe0VLPoR/2h6TPM4HrSgzlnlN6p5MjkUvd7q3ct7ghVkHnWGcc+s2W2A+0
	rMHSKqmE6Jk7P0fd8vStQ6JLa+Jjs63k96a49tU2Bg+M=
X-Received: by 2002:a05:6820:571c:10b0:6cd:3fdc:a932 with SMTP id
 006d021491bc7-71b3958daaamr25105598eaf.79.1796300199386; Thu, 03 Dec 2026
 04:16:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119050049.174124-1-evers_chen@163.com> <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
 <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
In-Reply-To: <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:16:24 +0800
X-Gm-Features: Aa3M54qLMibFl5GnSJzatflXaEvatx2VVX7r3FcEYPzgoV4qINtyv68yopwjxS4
Message-ID: <CAEEQ3wnWHMAjv8g0Y14iFmGwx7SgX_FGLoHi6WQEoyYhwuLOaA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: mm: Disable GCOV instrumentation in set_satp_mode()
To: cxg <evers_chen@163.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>, Paul Walmsley <pjw@kernel.org>, 
	Albert Ou <aou@eecs.berkeley.edu>, "Mike Rapoport (Microsoft)" <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Jisheng Zhang <jszhang@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Muchun Song <muchun.song@linux.dev>, 
	"Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>, Troy Mitchell <troy.mitchell@linux.dev>, 
	Nam Cao <namcao@linutronix.de>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cxg,

On Thu, Dec 3, 2026 at 5:58=E2=80=AFPM cxg <evers_chen@163.com> wrote:
>
> Hi,
>
> Gentle ping on this patch.
>
> Any feedback would be appreciated.
>
> Thanks,
> Xionggui
>
>
> > From: Xionggui Chen <chenxionggui@lanxincomputing.com>
> >
> > When CONFIG_GCOV_PROFILE_ALL is enabled, GCC instruments
> > set_satp_mode() with GCOV counter updates.
> >
> > The function temporarily enables an identity mapping to probe
> > supported SATP modes. GCOV instrumentation may access counters
> > outside this temporary mapping while SATP is enabled, causing
> > a Store/AMO page fault during early boot.
> >
> > On QEMU virt with Linux 7.4.0-rc1, the fault occurs immediately
> > after writing satp. The faulting instruction is an amoadd.d
> > updating a GCOV counter in set_satp_mode().
> >
> > Mark set_satp_mode() with __no_profile to prevent GCOV counter
> > accesses during SATP probing, while preserving GCOV coverage
> > for the other functions in init.c.
> >
> > Without this change, QEMU fails during early boot. With this
> > change, the kernel reaches root filesystem mounting.
> >
> > The fix was also verified on RISC-V hardware with Linux 7.2.0.
> >
> > Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> > ---
> >  arch/riscv/mm/init.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
> > index 070ee69eabb3..f1c778a82157 100644
> > --- a/arch/riscv/mm/init.c
> > +++ b/arch/riscv/mm/init.c
> > @@ -833,8 +833,11 @@ static bool __init is_vaddr_valid(unsigned long va=
)
> >   * The maximum SATP mode is limited by both the command line and the
> > "mmu-type"
> >   * property in the device tree, since some platforms may hang if an
> > unsupported
> >   * SATP mode is attempted.
> > + *
> > + * GCOV instrumentation must be disabled because the temporary identit=
y
> > + * mapping does not cover GCOV counters while probing SATP modes.
> >   */
> > -static __init void set_satp_mode(uintptr_t dtb_pa)
> > +static __init __no_profile void set_satp_mode(uintptr_t dtb_pa)
> >  {
> >          u64 identity_satp, hw_satp;
> >          uintptr_t set_satp_mode_pmd =3D ((unsigned long)set_satp_mode)
> > & PMD_MASK;
> > --
> > 2.53.0
>
>

Tested-by: Yunhui Cui <cuiyunhui@bytedance.com>
Reviewed-by: Yunhui Cui <cuiyunhui@bytedance.com>

Thanks,
Yunhui
