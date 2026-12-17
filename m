Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499954;
	b=sm88q91i3Iy4QUtxuLAqk38+M9tWTqz+hPvsIvLPF0KGvckYHs73Kpqe7/k9RlBS0ayz
	 IsMqyod57GQzFf3TJVonav2iWHn8hw5q2vSC/cLDwZUwnPP+j8/ByqegrzzeucrgzoF7b
	 RGhq/GCQV1Yqn1V/nwifL0dT80xozzKsVZWFEFHgOASOZG0qFLNKTRS7ZaQCgghK+MZ5D
	 aerziVUaxGGwpERgRdpwfytaNgbouFOYahY1UOrPcBXqF/Khp9rhUHIEQ3HGGEThlEFZt
	 aJv5yg0oyVeql9geCIGJtnFA4hs0SghdwSqQW3PQPtfIQMF10YqlR5KeMzCpM7pklVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499954;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U4dGninyDLdoc5+F60e05q55qJQJudh8yBXHmx+RYpE=;
	b=jWJvNMFyvBkLgy55Z6+A1McKk3M2eUG87B0m3OIUPyufH0GdXk5m9pIEom148D5uhCav
	 8foF/+vo+gfYWIYWL2ZPd49/knLEimpt4K3SRG2eJV/fRhnv/S/GVx572LRO80GwjAsk5
	 JObwAjo5CMKnlVGWADMGvVpLiMAmUUyGejHNJfnKhvtMPyvNsjdin5s6gyo4h4zykBcNw
	 3Mi6MC8MGvC9r9Mt43VwMVCNRC76EKbFZ70D0tdoFum8EFM/rU3WnuZAqjnTmcunI6i57
	 wx5SfGVhSKHZIUXAZOvGjg8Qh9FQ/3tJqb3iVZzp4tgAVNpiZ2iSaBLt5IeDkUQt9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/zD64Fg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B69606A339
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/zD64Fg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA95D1F01564
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499954;
	bh=U4dGninyDLdoc5+F60e05q55qJQJudh8yBXHmx+RYpE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g/zD64FgjrRzBHpVs6McWO2GBnmSMoN5QAvMlDWJ8lIUzJymyByglocJFvz2IXzzp
	 04vd5I8iXD/Krg4BkjUHRM6Xgv4R2oTFvl+DmSGU8I9wyLx48KVQEx3p2Lpa76FmyE
	 6c1csUC/fUF7v6DvVmQSdfSJfgPPhoK0YCvJl4UTUBRGSLijvjdX9+PyXH7sf7YyZZ
	 oePrgczwSfDaeGhc+kqKVD7XNgpwBUOvaa4PrNrfmPwHnPM+HOyFCrXTdGBct1m2m4
	 ipyzxgMl0b7ogEHXSX2SGD5ROSk9IxLEb4nqX+tb1aUs5s+BLxUfVtxMKqyJTmgIp1
	 hR9JWrKY/9IcQ==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so539393a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:32:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHPkxmW5b5DVR1Alzj1QYmWkRHHWUYpXs+1Z4eoz4ttaxbtuRcwBODg4huqfkEuqogFKzJAlVOd2omfH/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqSVKBXWraWZQwmRnPxaoCGUwlQOuouC8oti3ReCTQRXcn4OSo
	Q5++MTxNdw6tiKS8zrYUA2mbwOCjHquWS7NwziKTSAD3aYckhMYcMjubyfC7rCspYr9xH9EyAkX
	8n71sheXyxi1z2uzPMj/++FCC55i+vsI=
X-Received: by 2002:a05:6402:254d:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6cb349b8505mr747716a12.7.1797499952246; Thu, 17 Dec 2026
 01:32:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118081201.10498-1-yangtiezhu@loongson.cn> <20261204071102.14309-1-dongtai.guo@linux.dev>
In-Reply-To: <20261204071102.14309-1-dongtai.guo@linux.dev>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:32:19 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5x+TR0f-eh3dL8R3CvbBjEiEAJ+LfBOXGd2ibiSScWbg@mail.gmail.com>
X-Gm-Features: Aa3M54paJK5qxQjm8R7yV8M8l3V3N_YUV3IIWjiO6iLoO9sDOh4riKKQMNp5_Gk
Message-ID: <CAAhV-H5x+TR0f-eh3dL8R3CvbBjEiEAJ+LfBOXGd2ibiSScWbg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
To: George Guo <dongtai.guo@linux.dev>
Cc: yangtiezhu@loongson.cn, hengqi.chen@gmail.com, loongarch@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	George Guo <guodongtai@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:11=E2=80=AFPM George Guo <dongtai.guo@linux.dev> w=
rote:
>
> On 2026/11/18 16:12, Tiezhu Yang wrote:
> > Optimize these loads by emitting ld.d for signed 12-bit offsets and
> > ldptr.d for 4-byte aligned signed 16-bit offsets, or falling back to
> > move_imm() + ldx.d when necessary.
>
> Tested on Loongson-3C6000, together with "LoongArch: BPF: Fix the offset
> of stptr.w and stptr.d stores". The jit_insns tests passed, including
> the ldst_offsets subtests:
>
>   $ sudo ./test_progs -t jit_insns,jit_insns_blinded
>   ...
>   #196/26  jit_insns/ldst_offsets:OK
>   ...
>   #196     jit_insns:OK
>   ...
>   #197/11  jit_insns_blinded/ldst_offsets:OK
>   ...
>   #197     jit_insns_blinded:OK
>   Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
>
> Reviewed-by: George Guo <guodongtai@kylinos.cn>
> Tested-by: George Guo <guodongtai@kylinos.cn>
Applied, thanks.

Huacai

>
> Thanks,
> George
