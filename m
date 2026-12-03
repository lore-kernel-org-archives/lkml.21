Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300188;
	b=4liYCkkeruarr+QfJZvt/cNmA9Jma7JCMgV1p4/F3rQQei0YwyWX78bRY0QAK85L2ge3
	 BDbiEZZMynURYqENt8g5x14pXROb2RzEc60vqAMzQJ4FZh/4OzVYJQlclp0rYxI+BlBx6
	 qjdYeInAMCxRrL4dtLLQgNe/3sJXZVF0BZkGCdEcnUdouqeULwk/F9gIkOmPyOuLYRiP8
	 Z0M+MF3X5WMjTZWnc0GmjxMr9YfZ1pgaaHA6xBrm66E6okPjb74W1KzMjvGqEKY6KVkfq
	 0CNmvqy2wcGXLYEL24YycsfOh7IajntKVTNUOljEsekLSy5RSNVGOZFnPcWfVvKmIjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300188;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lUxIzp5+I9jgMNcCJjV4IlzR/72xrPCtPyYqH3ICuAM=;
	b=lMrCVVYP1xSjC4gorSj0wCN3rJDsylaMba98FLN7d26raAncEnmnuWZgRWMZ4szIUgyI
	 dcTM+OeUFX3kNLVdkyB7SUxHJyOea8sz/UYlOc5myzZi7e6nffTSbZio5DiiTcqrNCknL
	 G1kJnXD2RPeQedPYUKSRgUpiFYWnrXERok26lbGYZ4XmCupBDNHCmm6D+N74sOM2Mb50y
	 RCRfytjn8Peg0lyRYG/rFuU/CjBcqovauW4bCNlD6nhXJP4hr18hXXpmmHbsLL9e7qvng
	 O1AwwoWr6ikx9S/xSzrVBfr9c3R06+vHvS6HKhU7CS4qQya2AP+1onYMQb5OuebOoUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mphg3nr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5913F606A696
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mphg3nr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDE41F000C1
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300188;
	bh=lUxIzp5+I9jgMNcCJjV4IlzR/72xrPCtPyYqH3ICuAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Mphg3nr7ucbz2s2rM0N8sxbmfEjyNOpDV6vWDKL6QpYiEBoQMqxujMm8tV814/kMq
	 8W+Id6KYG40x3y9Ksp6Sqlu9FZ3TPJ+uo8MMCSf3lDMn55SuPgnKSXAViSEhsCbLzx
	 6gHrQsCsHz2umo4SFOvlTopX+mlYP90wWwoUHrca+V4xMG0Z0U0y7puKsqca57zw+p
	 4dMx2SXE7891jjdsbDNnHYkOpx6SpnNOVDZwVApGu839m/Iq/g8ZXDOqO2mbumfUGK
	 ufhJxZeml5WZcMCoVdaTSBW/SuQ23Bx1siaekVK396YYj1VzCYEY2K+V+Mc4oFKRXk
	 6BzaJDtByX9GA==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso20141545a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:16:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHOpT7tuqDjguZIbhE50zcpTfEG18WrGXXPL2hwZg5sMOGCVxgGcs3OExy7RpDRsw5xG1jlmJ5tlghoBeU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GjfFrtkCR1HaHcoLb7h9U3ly7K6/dOdOZswrENb8bnqkCc6l3
	h/cUMtSM3/eEATTYX/0+49aL4kM5oWKBBx3iDXAMiG0kWIgcupostcokNmctzUKYnoTr1SpFISO
	8JjNcRhBXCG0Kjdb8YGc+EQvW5PMWXX0=
X-Received: by 2002:a05:6402:c6d0:20b0:6bc:3171:989f with SMTP id
 4fb4d7f45d1cf-6bc31719b9amr5092038a12.36.1796300186696; Thu, 03 Dec 2026
 04:16:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125041514.2431377-1-hanbings@hanbings.io>
In-Reply-To: <20261125041514.2431377-1-hanbings@hanbings.io>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 20:16:16 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6PH8nww+kOL0G3MJqPEhXJiCmnmXh69ZpKE5Oi+dVRmA@mail.gmail.com>
X-Gm-Features: Aa3M54oMCLt_1OZISJdKrLYEymuAaEdcfy38G-5W9KPVX2gsLXW5s7XbE5V9OTk
Message-ID: <CAAhV-H6PH8nww+kOL0G3MJqPEhXJiCmnmXh69ZpKE5Oi+dVRmA@mail.gmail.com>
Subject: Re: [PATCH v2] LoongArch: Fix off-by-one in bt_address() exception
 vector check
To: Xuanlin Chen <hanbings@hanbings.io>
Cc: loongarch@lists.linux.dev, WANG Xuerui <kernel@xen0n.name>, 
	Tiezhu Yang <yangtiezhu@loongson.cn>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.


Huacai

On Wed, Nov 25, 2026 at 12:15=E2=80=AFPM Xuanlin Chen <hanbings@hanbings.io=
> wrote:
>
> EXCCODE_INT_END names the last valid interrupt exception code, not an
> exclusive upper bound.  Since INT_AVEC is 14:
>
>     EXCCODE_INT_NUM =3D INT_AVEC + 1 =3D 15
>     EXCCODE_INT_END =3D EXCCODE_INT_START + EXCCODE_INT_NUM - 1 =3D 78
>
> trap_init() installs handle_vint for vectors 64 through 78 inclusive,
> and the switch in bt_address() also maps types up to EXCCODE_INT_END
> inclusive.  But the range check uses:
>
>     ra < eentry + EXCCODE_INT_END * VECSIZE
>
> which stops at the start of vector 78, so an address in the last
> interrupt vector is never translated.  For example, eentry + 78 *
> VECSIZE + 0x154 is rejected instead of being mapped to handle_vint +
> 0x154.
>
> The off-by-one has existed since the ORC unwinder was added; at that
> time EXCCODE_INT_END was 77, so vector 77 was excluded.  After AVEC
> support made vector 78 the last interrupt vector, vector 78 is the one
> that is excluded.  Before commit 4cd641a79e69 ("LoongArch: Remove
> unnecessary checks for ORC unwinder"), this silently ended the unwind.
> Since that commit, bt_address() returns 0 and unwind_next_frame()
> logs:
>
>     cannot find unwind pc at ...
>
> Fixes: cb8a2ef0848c ("LoongArch: Add ORC stack unwinder support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> Signed-off-by: Xuanlin Chen <hanbings@hanbings.io>
>
> ---
> Changes in v2:
> - Update the author and Signed-off-by.
> - Add Tiezhu's Reviewed-by and Tested-by.
>
>  arch/loongarch/kernel/unwind_orc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/loongarch/kernel/unwind_orc.c b/arch/loongarch/kernel/u=
nwind_orc.c
> index 9cfb5bb19..784edf6a7 100644
> --- a/arch/loongarch/kernel/unwind_orc.c
> +++ b/arch/loongarch/kernel/unwind_orc.c
> @@ -366,7 +366,7 @@ static inline unsigned long bt_address(unsigned long =
ra)
>         }
>  #endif
>
> -       if (ra >=3D eentry && ra < eentry +  EXCCODE_INT_END * VECSIZE) {
> +       if (ra >=3D eentry && ra < eentry + (EXCCODE_INT_END + 1) * VECSI=
ZE) {
>                 unsigned long func;
>                 unsigned long type =3D (ra - eentry) / VECSIZE;
>                 unsigned long offset =3D (ra - eentry) % VECSIZE;
> --
> 2.54.0
>
