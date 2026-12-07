Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=zG9hUMddb+zuArEPJHFsn9K+KXfiq1Eyx2jLzZejNI9L/5uHL4rMVBhjTmumEcTcUFv1
	 hAqt4wV1UJH9onmB2Hm0589850hIuM91TGawjPXjoi74PPV/WtiTTwAQfFeSywaoDijis
	 /x+dakezsiVIrQBeiuWoJIbtQNADAFm6ekL4DK88lk78hd41jbmvPE7JjYIrk1j8DyNEu
	 2unu4Ms/ATXOJDDR2QXDpapw7ZG3stIWi4ixvegi3fVyYuf2fbki6qAyiQzVeIh7qNWjv
	 ZZhGMhMXJxo/56PsRiE6hQub/vs8ewqHPbPSOM2rXEOsRbcH1TTjttgVtYvKXjmo/Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=zz7kYdHFQNGmCdh7jt2Glxa9sCop8zEAUY5nUxhSY4fivQIXlLlQNf1PfwnRyHT4t1wB
	 pt8XgQhNknXl3QDNLgNMk4ttdg6IUHerL/EIBjBcbZZ/Hcg8hlBr/FUkdeocBQ/Qxxwte
	 TnCxDP13jsXA8A3iQxNOXxFLxpNDXwvVP3pw3ycYJEUtBI0Tb20vWuXoJ9FmlrYutBJQy
	 fLPdNwmDD+D+g4u/g/FVNfbCU5z+00hH2w1z7MU23A5LhAIUEZtla29tIoVuTC13crwn2
	 nmAnwjIo4mUGcOWw01/uONGDjBfruHUK+uxQPpV6yuTGMCspYCjxUxUT5FkD6yp3K+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B60D606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B60D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55be673e029so39791cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=Etk1C7O/285DPrLpEAhLlYPkoZRG22aZH1KjlpAcZbZo4DruzlycdJaDsbT1mrLgE0
         3LiN/srENoBu/kemMSk74fcwtjS7EFdOfgU/VLOjb7NvbD7XJgv8rr1l2wk9sgWQG3KH
         K1OXWsSWojCquNmvPsH60D16ZBBmCtebkDBRvZM86GZUi0HSATsR+NLeE9WzPUU94jFA
         gTtSuT+Jnx1E4+YHyxFYXOM+FklyXGiZuH6ufHh4D7aMNDCHIcTNR/jrlrsFBnrvNDlp
         l4x0FmDitMJ5q1e4XxEDly8Q+AKtixCohRSskzJV2zJsHIneS7p3aNbOicFIORBM8AHv
         2rgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=aMBqwrF7pqII0VOifgj1bumiPNyB7HRmAkKJZS6m9OY=;
        b=Df5ZTOMzxyJSQu7RzkZT+LTqakhGI+eJ8qCwru2xYECQJrda7QZCnh8k+so1qPaT9T
         ke3ssP5onEp1EB1/qVtI1aoicOEk6nIiYyXl49z3CMFQojCMo0pIZEJWlkKZF1m8XVtM
         gx7yY7bIEWeQh/kSsj/EX3v9QkJqt2pCFMIUyxFNQOfpBhIrJVrWnUP41npF41JAykuA
         oFfnyaBbU0SB39KYVCysDKHhby6kiq4IzODNup/Gvf3l6Q6x1dJhovZww/+HSqIeUfQL
         YdC32PtDju66GEpLPQzYLOVdfYNbgPrCS7lp6QRgVtGedNAhsneehgu9bDRi15UTqmZJ
         PbCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=bJem4OQJhDb4IB95wOLdJRft0mB3IzE7THXTRcSFQbfLiSQWC73euEhh8GHJouhrUH
         eMaVhir8pm25LagAoOY0IoARRbVS1Xju0PuAYd5/6GGtpyCnbKEbLQ4fP9/9Bfw3595X
         dbcqaOkMXY2zYrdpfbA03BCwdsvBAQnAUEVYA3ERA9BuDO1Wa4seygZGyD4B4g5VOaKo
         cECp1CAzSGE2mLfAwBMDgkDcc8XIdiXE9u2d+TxLxWpLa9JmDGAP97tL+vb1Ba5n9MR5
         /oMDM7D/amWKQxTX0lAZarUXs2sNm4NjJa6a+n0ioxNG7Eb3U91Rcnk2uLiUcWyIgaii
         kKjg==
X-Gm-Message-State: APuU4Z9XZ6SjsjQWuAxxgCm0zdop9AV6Y/i0IwW9ExIMLBcTLa5t/Ubk
	yuOzVBm9aP45b0jP13ZV9ExBo5HFjQrGUhLdYBk7iTvrXUK0uTFqopbRw8poKMoK4bp3vdK1JHY
	xLG30O4Ti+ny/bBQOqe9yhNOAmyX44H9N6jWGaP1K
X-Gm-Gg: AZFdTZen33b8k5CA8MrfxAvwRcDFIpKCcvCpsCIuzh1LX2HQmAe/7QRrk3WZ4WnjE8v
	ixtyNX4ZLMd7mK+UpTfVIaTpN3JavZ5PgJFY3KLIO20eb+13edwIr9nF+Dnve/m6aYwQNMlyM3o
	2JLazwtFZSjPKU9GO+6wtQRwVuDcrhKqbJIvfc8nF3TRJryk+bzuPBwKvprz8JhKKkuAx1dBEj/
	SigIcivRXljHXf+nmU6szEoosNGW0zyUjzqTuA4nYIIi6i7VmN94Iu+IG1kcy9+8G9jaSa0xLtP
	i9hoqVfrI7hvSy5u6llpXd28R7k6fkav0/HxolmNAH0Y79TpmuMDfCz0qRMTGWZTr9gKuHYD4pl
	LOrTpm8ZFBpfL4ALSRw/9qi6z3106H4iknhKQ/fup5XNQxvg+BugMTQYGvXKYGKDybck=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
