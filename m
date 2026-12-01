Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796161424;
	b=lFMxqyr5zFPyPbITjq6iannU04GetlvXJs0ZWaoGSDNBSiLu+RyOkiby3VpyaF/tYl+d
	 2j8KQ7J5aWNP0ZMd3mEJ8C3ruEbr2ojWaL9KFy5Xia04ASZjRp2X0FASMt2g5v135OHr/
	 iGUwgnXLb22f+oppL/4SAUv5CgYFY15mXl/eDuJF+NGvHvEauHyF5voX5m21jM98dIL6m
	 1XEZWAjunJRzFSaIMJNQ63RP6/FmyoN0gkvPTVRgvKfP/P64S7a5AVJxWidqmZeewaHd4
	 VZAO+JSNy2GaqFAyacPFbPU/iuBTSbs5j1+LsD/CdDRnUkS+bvezzG8/JwgSY4a9wwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
	b=ZJpjeKqp99w0iryYLxPTy7aaFInuWj95gSgYuBDlryk+WuegP6Y8WsD5FVywpDMm19cT
	 vSrbl79AXHPixuILSZOVzIOh47ndQ9tyT91WzJCP4grNdJ6vK/NS+1JR++zjnT+vMvHtn
	 29H5WiON7YXA/T/lOaBs5tRoXtI57Jqjxqie486o9oSWaHH7HzZCG7QjjpTgmWa5BiBaO
	 ZuBDHXdBO1B7wnhN5LEoJG/7fHwra5kYjMDEo3JRryGpklT2WWVIvS901OwyjHOA2CGr2
	 6lbU74rpVWJ4knFUmFR4xsxfNaO7RwIJwqXkJCKTOVj57g4+3ZHysRR8dEEDZq8kSnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FBnhPpby;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919C2606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FBnhPpby
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so61349485e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796161422; cv=none;
        d=google.com; s=arc-20260327;
        b=YJNmlg9Sb3kNyBWunLsY0PxY/7BW9OkY/wLel4sq3alkv4T4/eKE1gF2fyzAa/TEup
         HB5mzHstFJqyu4dgx71hDklX8riaxfZBt/GySAWOecoFt0ezfWRoEYn+9RMU39waAcdK
         ETM6uiN/eU1ANuznN7+ezjsqTLWcSW1SONKHCz5agtvkO0La88KRI1au94ab+kYm5+uM
         UCoNe7YUifcPoCONLSKQ3DyD6hvf1lPiprtJiRc9uB2b0yg4PpypLmvfT5mjkgt3r+Ff
         N8/y2jTaQiUjnt+xNjH/wYAZHwjbYfqW1a5Vr35hndWJA9AmInR9xJX8ZUVY4IAHgoe/
         vMbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        fh=okI6+ynkrxgOXIKYvG0DMRSzEWPlmkIHjJcoaw7wvhE=;
        b=WQKTbwnwdaVDYmDARtTWPR6DJyUGB94rfXmcOyLmMc3yTV4lwAX6mGAwFH9uTVTfrn
         2k1eMEDXTFQO2USC1htnjJ/65+2ZWfMPqMkuTBmNjHnjekbuOu3vMzngWl5ReNOk8Uio
         VGp8cbzS+KID1U5a6dGNMbWVPDCmX70S21gjdWrLN9J2lSJjGtkvmCLSpWVcXv1HeZDe
         ruS4HcgqiOkRjI+Cm30qJ9v3D+o3pdqTUpkY9Pl4bG/zdmk4hBUAhFtcqYKsw9eyQleS
         8Ghdyexdv5//WhCLPwC883ctR37lPqd2+O95CV8KtavevKOm/lZmW1pqOaRVo717pC4g
         zvzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796161422; x=1796766222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        b=FBnhPpbyNtkHouQh/oFrKqJxT4baUGgeZliANNDCZiOVicM0qhw126EDOea3SSSmWn
         0ojpo+r+zklrGPxHeWa4AUpvms4/oC4MnAZF/PMbqb8qyZE10ZjbNzdT1uA34O2NFjSS
         tzGLz2B/MP/g4qwFJd9BbJ6w8q4beaitsq9pgwwgOpsVIDT8edawCiRLDcRxrmU3hbs9
         LSDtCXYYqN/5BjsQbKHTqth7x0dGiOOO3uk7eDcB5avifTry+20ogZyeFTlQLo4zGa0x
         4DrpYjeK5qUtARAYnYS5TzJ25HN2RhC4YOv/mg1Yb5QqkTJltMcXRBI7+Dvo+A1xgUkX
         wo6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161422; x=1796766222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        b=xE00SxPw3whUZ632gktkRnSTPj10jPB9hlgIJ+JxiYImDPTLvPDncqv79mNwxEa8/A
         rSETqOQhlOUteQC03kKLzcMH9yBw7mgt/3I1AvJ9khRF6XfQCntXjpwqu7MNoXwSsDdN
         O/6LVXHvRXanawa2+l3H4zjEMfF8Wqw9fJlqJTKe56ucf5tTfX3AtHl4aoneIWmnYQY3
         wc5ao4/Nk/7o36yX4z0ukuq/nDZM9ZVmDsPELDayX1j3/qh/9YUiN/BqCFnrU+Qib+5v
         cmZjFcLIW0t6Dv+D9S4lugmLvJoq+yqx0drBcLVZqHtG7ybNsUOGzrZZhJxkcvjg3RE6
         sdeA==
X-Forwarded-Encrypted: i=1; AL+hErGZ7SRYdsVzfXAC02uZtvcjv7CLhQcCqFpsMbequMVwjWMzt7TgZHkWqvsz57/XAFeIis9HcaZUPCosWBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z//SbulDjzUj2Psobu7lt2jdPVQd9Dhe9uaR2+6dUfcRJ2wjSu8
	iuJTBBi62ag9D4KnmGJiyc9c7qKjW0V2Ve0quugwJPkf9VvQ2pnNDdXAumJp5YX7vL9GXpbgs1w
	vY7T8UndTfIcGoy7eHfaUjbUsrX7QKKX8+svkYTdJ45nhzBNd12hy4UPGLso=
X-Gm-Gg: AZFdTZfjzfsJJ/NjSzNSb+lvHkiBZTjlF53H4hJZkxJN7FUFSu8Kbp77vcaoQS/e+UA
	iIPy3A4d5xnRiMnY4WnFK9H2oslVtPbACdeV4GM8D2hOshOeJqSEbMJnl7+5Vq7dNTF/qR8KJ8k
	M4Fi24UC9K+xr+jcNtP3LGlDDUVuZzMQexX5aDoeTtkaa6pdSP+a/Jy+9EUor8e9E4mIM1PqUXq
	BK1aS+wTEf8OsX7yDcil8xoumtQor9N+AYkRaGSTuyoXnwwoxxobvLnJZLl+xFmP2zPdtW7FkQm
	g9WFTQvfKFrCf5YJeOYSGnbTt5Gm0CmBUvw/4BpyWlmyy06RSpGlS32l+HDLt22y6oHpmen9H3j
	2j21E5LAD+HkEfJMEQII6frA2Umelfprh8LRgYfyOGr39H+585mq/F+Fuu6gjxqADa+ZpjJvNqn
	PWtns6DzoDbGDnRoDkCiEcwAihnAc+AYzzJfwDf/iC6IgX5e2ZCPRae5q82xZBDZsU2UuPyUfGN
	XZWSdECghOm9tE4eQrAw41rK7hd/Oo5uyg3rQ==
X-Received: by 2002:a05:600c:c0c6:b0:4bb:b0d8:333c with SMTP id
 5b1f17b1804b1-4bbb0d8335emr251595075e9.31.1796161421279; Tue, 01 Dec 2026
 13:43:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130232454.176395-1-weihsu@google.com>
In-Reply-To: <20261130232454.176395-1-weihsu@google.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 1 Dec 2026 13:43:30 -0800
X-Gm-Features: Aa3M54o3sxJxAFEwQlhC3aymaA1HxtvAUgLRZn48zT_WN4Z8-BlBkPT4IShABaM
Message-ID: <CAKwvOdmTr2ySKyoXorwQeObcjw_35w12tXy69XYz3ZxrY4eriA@mail.gmail.com>
Subject: Re: [PATCH] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, ptsm@linux.microsoft.com, 
	Ard Biesheuvel <ardb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:25=E2=80=AFPM Wei-chung Hsu <weihsu@google.com> w=
rote:
>
> When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
> (CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
> at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
> bytes [fp, fp + 7].
>
> However, frame_pointer_check() copied the GCC upper-bound check
> (fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4)=
.
> It also does not verify 4-byte alignment of fp.
>
> With CONFIG_VMAP_STACK=3Dy, if an interrupt or lockdep trace_hardirqs_on(=
)
> unwinds through hand-written assembly that uses r11 (fp) as a scratch
> pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
> top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
> 0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
> subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
> VMAP_STACK guard page:
>
>   Unable to handle kernel paging request at virtual address f554c000
>   Internal error: Oops: 207 [#1] SMP ARM
>   PC is at walk_stackframe+0x11c/0x17c
>    walk_stackframe from return_address+0x6c/0xa8
>    return_address from trace_hardirqs_on+0x158/0x1e8
>    trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500
>
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) and tighten the
> Clang upper bound to fp > high - 8 so both *(fp) and *(fp + 4) stay
> strictly within [low, high).
>
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kerne=
ls")

One of these days we'll get all these unwinders right.

Until then this needs

Cc: stable@vger.kernel.org

I assume you're also familiar with https://www.arm.linux.org.uk/developer/ =
?

> Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> ---
>  arch/arm/kernel/stacktrace.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3bdd..3cbab5286f10 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -64,8 +64,10 @@ static int frame_pointer_check(struct stackframe *fram=
e)
>         high =3D ALIGN(low, THREAD_SIZE);
>
>         /* check current frame pointer is within bounds */
> +       if (!IS_ALIGNED(fp, 4))
> +               return -EINVAL;

It's probably worthwhile to add this check, but I think you should do
so BEFORE the comparison of `pc` above for a few reasons:
1. the comment above (L66) is more about the bounds check than
alignment; you didn't update the comment.
2. the caller of frame_pointer_check, unwind_frame, will end up
dereferencing pc if frame_pointer_check fails the pc bounds check; it
probably should not if the fp is not 4B aligned. Having
frame_pointer_check return -EINVAL BEFORE the pc bounds check I think
would help avoid that.

>  #ifdef CONFIG_CC_IS_CLANG
> -       if (fp < low + 4 || fp > high - 4)
> +       if (fp < low + 4 || fp > high - 8)
>                 return -EINVAL;
>  #else
>         if (fp < low + 12 || fp > high - 4)
> --
> 2.56.1.839.g22a8290db9-goog
>


--=20
Thanks,
~Nick Desaulniers
