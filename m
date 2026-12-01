Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151293;
	b=c1K9LDWYwxFQKUWunL6CGA0DAsIKZeAbJaaXdY20cPy6LDCcFM0Ms0irmQ9ESjeolZDT
	 uLe689chzXB06bTc0nxlQlT7Zhc8ERiMEt0XEStcUQcXr+aZGLRVaCfR8Oi9Sly9mMGIv
	 116BkmvMLulLpHnTxBCiO+Crllm94hNTeZFPgiLOxsZQCM0TxL87CaLNOsjr8a53Fp/Xr
	 VOIHAmtTpiBE3DpPGcbnwZYwAt2hroWJqrJ6TgPvir8NHbBL4nXbq4QC98gglm2ORuYjJ
	 TPqu41uO2/BpDrLV3n4Nh3O4AmqHVPjvqBrg+gf41U81mUb7QPyZm1QjQ8k/908+5LA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=31PA3/VnKf/H23h9jlyA7v6q5QHZe63sDwfjkKXfLhc=;
	b=mVEB9l4eP7b/o/gAnLvsDcxQZuIRWEi5pPZnM4Fh4bjGHbq9zytSbYKHPVYamFTpsnt4
	 ihx95kg0uTCreXe9iSAamkJd00mnDqeHF99puc7hFHJislIsufyZhSiqnCVt8PXwwjWiY
	 KsBlCt5ODcnDV4F+c/rWroP1IEBkKNxqBOO1K5UpwBJMjEDtQYkEfAh4dVTbOtGk4ykCH
	 DerGEVaLB7ewsQWl5JOfNWkSjhDgQ0VfufdNWx5XTYFAg+aEwYbvVGMlkgU5eTCWMToM8
	 J5I0Hl78HQsB2/A12PclI9oP+sHkZAoy5L3CFBmnHk0S4d2TLvKEZZiUBNw6b1W0Q1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeQoP7AX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E84606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeQoP7AX
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55dc111ae86so45850761cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:54:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151292; cv=none;
        d=google.com; s=arc-20260327;
        b=dV2ogV2nX74atxAOdlv1nkvjlTQndSRtZPssUiR0prR4uFTvfHQgiPrL1ZoYB6i8sa
         bPC2cxFyyLrJgVV4s1kUW7WJffnryP7ntcH9QJ5+DWQjhGtxxURsErtT7c7YCB2tw+pl
         B0L8KS1EqIs8zb5wnYZRWXdMeJKvB7skBi/O8PXJmOCCOi4aTBrsbG0fKUJNBdiAhY8F
         raDLBvlaQs0hD2IgLbhEScq1LvghpDCU9OwH/rteBqzsDj1s50AaCJDOQ1Nk6wbgs1gj
         1PbwVKR5Slbms53q+75kIpE7a9G142wc2+kPNgZvt/iuEUgRKmp334BXqDUspnnRRLky
         k7Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=31PA3/VnKf/H23h9jlyA7v6q5QHZe63sDwfjkKXfLhc=;
        fh=RB6zLlHAC1hbt0+bPLcfiuTrJjxm9aSuunwRtvS9M9k=;
        b=rRlEndFQwQggpOL7wQek7dSbCD4IYpmwDksFhOZ7Ee3FTAtsjvB6/fPxZADfmJlpph
         dXvdJ0h4xH7s5k4Nybt3z7AcvN/Yk6WU1A+6uF+geolZOMK29Sf5vsz2cT00aVLat9vY
         YAHCvMKr5KnDM6A32JrYcCVjNTdma2iRXj4FY0ycdzM8jZV92DJeOE6+4LgA1a6R/bsu
         yhaMmUG9Q6BsHtbg0LE+AYij6Lx1gMC8s8QUqY9Wg6VKEJY+18GyDxTwA6UFM5MChAmY
         HZp6GeYxtLUqDummD3hGO6X9P/MwFCnD2rapsN9nd2EJd/26T+ZWnw/QEolJleaf3/uR
         sO7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151292; x=1796756092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=31PA3/VnKf/H23h9jlyA7v6q5QHZe63sDwfjkKXfLhc=;
        b=jeQoP7AXJQVx3c8AAqmA5WmtTlkgVN+WmlmNx9PCnuyfdmP71CoxibWtWwFGhbGL0h
         FMtTMe/RDt10FUnhBfce1kjSsDGsQe30PdBz2OCyAzyv1w6d+sx9fmHs02LbblE1lvxC
         2qPAeNVsXoZ9x93dO3glRpR/6J3tTt216vVgNvhlFRuFMPvEs4PLiHksAMyuamyCSxLV
         9SpUgIUxS1Ez4IETLKTVkYvsxVtGhurkQMdcf1iIFZ7/RTBNdEQEXJ+QFuz7JHw7R8oh
         43lIAhD9iDVvomESMlRYY33wmDNrHidgmYsrBY9ZWN3Y8WVfCb5XJ8YwEVMszsr2bV2L
         AGFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151292; x=1796756092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=31PA3/VnKf/H23h9jlyA7v6q5QHZe63sDwfjkKXfLhc=;
        b=oIkLAFnImgdgmd4HnuO3dJgFN+A3bCV1fCJj/5gJnBWRZGXHesprnGko2W/z/g8FL3
         MRlvFRLXPVeZ+EeUBx7GESDmnYtvBibt8V0uEPmwZuXx/XcbWKnMx4TJdJDRkm7ni8VO
         1hCdy0tBPiBnpdULQt+4fqkGbyMww+wu/fSAp3lSeuFN1pN+NbC2BEzOrjXxjsUUfuAD
         n8HQBhbfNeBcgQa844Ul+JGf2vKJjV0iGvGepZxsmYQjqgqRSCTlHaRTo7Gx5pvwmzUg
         tyctcSh1/WOBor8fFndTMepXNBF8WQn11lZaPTQCmjMbXmgMVp2dS8PyDeZgRaaeRD7D
         +Hxg==
X-Forwarded-Encrypted: i=1; AL+hErFV26IAOlZTSJ+ErtsEJUVEpaoO7ld2+3+nn6nuurodJN38fp+iPvPiKsdJMnBlj9YFdnvmmayplEam+gw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s+ZW3SZiu4ISBR8InH1shvXlGbQxIKwAHdZdbhKPbcbGER9bY
	DBjx94SLZSPG0jMHeNcn3nB//r6zaDeouQ713/xAysBCHunL0p/1/C3doGqnHDNX0F2fc03XhvX
	5VzCl5S+AkqA+vD/KNs57Hi1NTqN5nQb77A==
X-Gm-Gg: AZFdTZfQPXvar1xBv2L+zMyxbwWSeRTz1IhoJcet9hNu3rz6G9osfqyNdKMRmUciA6r
	QgQzWVs7RQae2wT1i8oEIr5j8s3ELRyNzMBhGIQV0l4PtWl8ldBN4V9Mcu/kb1Fd5WYaynb3eHZ
	/fBgtkTwRDC6+384b/rBKpk7jK1AWxPZCBDLi7Gg4o2sZmZ1PHWtUd46AjV3WBnJFsfG0HQ7KNT
	xtkRUzbai0pdaXgFE2s7NdRe4W7JRrDK6Kb2ZKlY6JfASYxfOGOuCzmcVtsuAU/CMCRcb9xIK5M
	FKvF9zETLQtB7L7t4MPN3u3p5MfuNB/DdfiXsJNLxHqExHxS7D+aZblwGgjud86cOVBqyFQmQFX
	TOH2Hzc4klP4vMXejByQWAdyEv781pIcN/B9i674TbEfT+WH7h5buufjbcTKxl14s1OWUpSjBf2
	vxK8Z694zUQZLLd8Q=
X-Received: by 2002:a05:622a:2507:b0:55d:535f:fb26 with SMTP id
 d75a77b69052e-55d76a2070fmr719776101cf.40.1796151292350; Tue, 01 Dec 2026
 10:54:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201124634.48970-1-tf.joel.work@gmail.com> <20261201124634.48970-2-tf.joel.work@gmail.com>
In-Reply-To: <20261201124634.48970-2-tf.joel.work@gmail.com>
From: Trent Piepho <tpiepho@gmail.com>
Date: Tue, 1 Dec 2026 10:54:40 -0800
X-Gm-Features: Aa3M54qnWgo773cCaBeB90IgeBvVuHqgSYrbGP4VasFWcvryzmDFhmF4DbI2_Sw
Message-ID: <CA+7tXijFJAALJg_w0qxFCF1yygwynJu0m9FHohrhFp4ktQEWBg@mail.gmail.com>
Subject: Re: [PATCH 2/2] math: rational: add a KUnit case for a
 semi-convergent term above LONG_MAX
To: Joel Cruz Cabrera <tf.joel.work@gmail.com>
Cc: akpm@linux-foundation.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:46=E2=80=AFAM Joel Cruz Cabrera <tf.joel.work@gmai=
l.com> wrote:
>
> Add a case where the best semi-convergent term is ULONG_MAX - 1, which
> made "2u * t" overflow before the previous patch: for 1/ULONG_MAX with
> max_denominator =3D ULONG_MAX - 1, the closest fraction is
> 1/(ULONG_MAX - 1), not 0/1.  The case is written with ULONG_MAX so that
> it covers both 32-bit and 64-bit kernels.
>
> This test was written with the help of an AI assistant (Claude, by
> Anthropic); I reviewed it.

Your AI is finding "bugs" that will never be triggered.

This function is used to find integer ratios for the PLLs that fit
into 6, 8, 10, etc. bits.  However many bits the PLL has.  There is
nowhere in the kernel that a max_denominator larger than 32 bits is
ever going to be used.  I doubt there's an existing callsite with a
larger than 16 bit value.  The code could be kept faster and smaller
by just documenting the max_denominator should be <=3D UINT_MAX, a
restriction that will affect no one.

Values larger than 63 bits, like these, are even more unrealistic.
The entire point of this function, which the AI totally missed, is to
*reduce* the number of bits it takes to represent a rational fraction.
If the input is 64 bits and the output is also 64 bits, then it's
pointless to even call it.
