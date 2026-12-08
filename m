Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750011;
	b=I8Lc4tozVEMohqkEmSuElbYLqLste4F+YNnwMpqfhWswr2u/ypyInYuHBPzW35dDFw69
	 0kkuGhYiqxSft6s2JzQSXLa5p7qfRvQt7j2Um9Kdw89AR9hYJFUWWjbUuxEYDFNQgsR7y
	 6XC9r1rWkFyQKn8GvRQCTNOgrSMhfNdBM8Ke2TuaFja1fLEtxu5b1cyaZnHHtrtvuGtrG
	 1lYn9hXj+h5HPLkx7bkJy8Man/yCzzKAH0vOVmrXG6vLE5Q0LAguL4tdkmozSQirDjIV4
	 jcOo1fp6VHZ0wMKfNy3n1cEXgo687VfDRg7SSz98z9J7ELay7TLWlZf6oTbolH6E25A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
	b=iTmYs0NrVaGgwF+5B93d+CwV7gpnlPDGDnEsMp2Zy9uNoA3qFTs2RZYFZtSUBgMWGuCj
	 P0CZXV2fesddG9JyuNFdWal3s55Q564DiaShNVGmBxSm7Te+Y2pAV1x5BpdiCmxpivI8d
	 i+m5W2ZleXxs+n1WgDJpoh6ttU8zvO1upaV8oHZ9/q2RFOtJAU52YdxBmSJooJ7w9glQt
	 EQGnNf5xnwZdH4YAQnQmmsAdQWD1AOr23OteBvbwRezRtnwtogf9oyQfVRGcjPqILBDZj
	 lot0xlpfxpPChnNfpsjSMLaSBz+EBjGJC1TjGq/5TBxhYtbm6sM1Y4oQ6XcmKyuy/IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQHRbs5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56C8606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQHRbs5p
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso8691836eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:13:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750010; cv=none;
        d=google.com; s=arc-20260327;
        b=Jrvoa6aAo0l1cVY8/7rDrXD+Iq+1hoR8QWdblkeKJ8j0dNyuw7FjwMrblF2JysLOuN
         XBfwkbDL30onXz1qXoQbvVgt0J+HSu/eiPxHQ1kxG4dXYb/2ejl5K241pDApqrpUUNtL
         LTMykP44RO5G3cp9KQFeJINtpNNwF5N0wu5S3RVrK25eqNRBEqgBgOYLnh37Jz1p+9Zu
         GPlYvQLLQMx4GyYnIyR3aO8tOVuysQtkQsRdvDV5eGkM562IYbONmxgCY8BnY+80M/jT
         wrJf8XMBHYdkMH7L5PXgQqcZZN92UeeX/qE1kLlqzgGTZp/MA1gQKF6lupgGxBbksqjP
         uHtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        fh=ksEpHLQFKU0xo8A0sJRyhn5n1koBLk3jMcfpya8uck4=;
        b=B1WxqxYUsNisPG3CtcBBhYBOIiWc4YUHsoTIdumoYZ8OA+9AEkdmC69kNZeWYFqz6U
         5jIfEaOdnKOm/AQMGwnSKMoO2vYN5gpYsBT+KfrwfUPkNz5lCJuj5t5TevwA8QvWd0GJ
         zwqM6xwI2GByU3tmq9SVGhgHcQuvl4pgBVnCc4Vi2gJT0qxaVXJoAEKtg43Ov8c0M3xw
         YrynyzS8Pss6W/0VP4ir4gl7q1772GGq3OqXuE0jtvs7wQNGmRLbMOMyriWOtQjCEO4v
         CX3DP3lw9Y2HE/n3f+DzRTCnHXBiBDO4d0FxaDUZASin+pNWUfDurkINJA9xvxy676hu
         SOUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796750010; x=1797354810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=WQHRbs5p4674OhQHTECQ9yHypJrQ9PjSykLm4jnuSo/yxdQbJs9hFuQm9vRMRoSRDE
         VhRyB0Ly3EN9JCB99itv6di+7c7a4DG75jYOjA/+kfJj4Thw/4+7BLjIztx6754p/V12
         UYIM5QwFZOQMuKRMOCJshgjIqJpKsVc0MTWN1GktCd3q9pHPY4uY6hckimLoAiBFz7yI
         doGkDuUiEau02NKGbvwODhol0jvhvOyLXu29M0JMd0SbQmXaW+aDxEk1xwlROMH5MuIs
         RWDyrq+9sOFb16IrIflbrDfiHzYJxUwskdtb/E73RC0IybOp1U8dC8CLlwN9HqAvV5HZ
         mRZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750010; x=1797354810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=AUl/NTlTSHK5C90BTw5wZMFoUy34LI6BBkIBfghzHH4JEgiz+l4tcm288j8G6T4nZN
         Yv1omwnyEy00yHyvP/OMx3cniMtfDFjPuJ6jl3sN+23SEgJbAySn4mGIo11tif5CQwdb
         viig6LWNefXygd6uWzl19cfioKa5VaZxjGMfa+zN9m/rto7GY42LjJ2S0Agm+EyPKPYA
         JM910J/zhmW9kMtwPr1zf96x9mszWGljgt311gdQkAa1TU/Wk7pDq6k0czUAYUsjVSr7
         LyvOW8Dej9w5GHChFMzbVinPJZhmyztewM0yhNRBcY9NIyiZ9k4EqqIn6ERzQYKUNz5+
         FnbQ==
X-Forwarded-Encrypted: i=1; AL+hErFz2GGYQJspz78gHOcxkwWv6wynDB7FteHJ7rMcbVyf9RxOn56PWfGlfBNK4nI5pgzVZGpLotz8BD6aA+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iN6Zbzis0sr8r1O5hw5vfi3WMwbpR7FmwPpo2d8Iz6F4iFyLw
	Khf6vmnlCuPCixCL22v4kOCS4dEFN3wMXQ5cA1XiXUQuXMTBj+oXuy8RvhJARm88dISdwijSx1V
	OPxL+xAe8MeFk7w0BEQVPkLXW/diqlgCTosIW9Vti
X-Gm-Gg: AZFdTZdyCwK9LEXyuRZ3lwpGCDIw3m378jyJu1IdnViKNvjjoG+vH1aenFedyoFvn60
	vv1RR7xjET4DVzEfocxOfsfwEDhmu3YEEGgYmVCIuQ46sw/CStuEkrE6Bx1jtz7Qi1pgNzH9NBq
	NO/gLFbZnyoee62hksmXoJklDQW3AjRoNDk5ZLJqdX92bf4xqi00VkwdAaSJnWxhtpeU7HQQMgH
	9yVx/UKAFtnccbH6E+bHF/64EUHr/GteISembXwDNKnbVvrnJ2ugD9lQXwycc5dqALyEvJ1FGYf
	sz6ZhLvX27GxM2U/lEKXnuUxG6ie9T53utIisM5/+tCZogYWbumixsQCzSLd9qkj6U35aOgGLyL
	B8EFnXHt7+csoz3zFim5JxA+ArlxIkac96ZHmWhKp+KZnQhPIV4OfA5IfQYP1Oaxi/YSiTzRXYJ
	KqDHEElnQsdfT9496MgBKZKopoVIz6cfDYhe3NRzOz6fOB6egJdLYRwko1IdXgRQ7M3BRev3AXH
	MheDKLg1sK2+7bokrBoFIGzMCV3BPuzJXL4l4vW1mNGq+L2UiYZ0bX5+A==
X-Received: by 2002:a05:7022:ea4b:b0:1b5:f642:c9a8 with SMTP id
 a92af1059eb24-1b5f642cbd0mr2294081c88.24.1796750008730; Tue, 08 Dec 2026
 09:13:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202193116.982004-1-weihsu@google.com>
In-Reply-To: <20261202193116.982004-1-weihsu@google.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 09:13:14 -0800
X-Gm-Features: Aa3M54rlOL6peGnAMq_12DK-34Qh3WHWg5FyyZGuzfUbuWeiuSJ_dlnVK5df-Mg
Message-ID: <CAKwvOdnmPU-gsyD88N0TQE7gSVNFtAgitSSkghRLKn5opY=vhg@mail.gmail.com>
Subject: Re: [PATCH v2] ARM: stacktrace: Fix Clang frame pointer upper bound
 and alignment check
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:31=E2=80=AFAM Wei-chung Hsu <weihsu@google.com> w=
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
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) before the
> call_with_stack() pc check (call_with_stack() always keeps fp 4-byte
> aligned on both Clang and GCC), and tighten the Clang upper bound to
> fp > high - 8 so both *(fp) and *(fp + 4) stay strictly within
> [low, high).
>
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kerne=
ls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
> Changes in v2:
> - Move the !IS_ALIGNED(fp, 4) check before the call_with_stack() pc check
>   with its own comment (per Nick Desaulniers). Dropped Prasanna's v1
>   Reviewed-by due to the control-flow reorder.
> - Add Cc: stable@vger.kernel.org (per Nick Desaulniers).
> - Verified call_with_stack() in arch/arm/lib/call_with_stack.S maintains
>   4-byte fp alignment on both Clang and GCC.
> - Will submit to Russell King's ARM patch tracker after list review.
>
> Link to v1: https://lore.kernel.org/all/20261130232454.176395-1-weihsu@go=
ogle.com/
>
>  arch/arm/kernel/stacktrace.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3..dae8ac614 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -50,6 +50,10 @@ static int frame_pointer_check(struct stackframe *fram=
e)
>         unsigned long fp =3D frame->fp;
>         unsigned long pc =3D frame->pc;
>
> +       /* check current frame pointer is 4-byte aligned */
> +       if (!IS_ALIGNED(fp, 4))
> +               return -EINVAL;
> +
>         /*
>          * call_with_stack() is the only place we allow SP to jump from o=
ne
>          * stack to another, with FP and SP pointing to different stacks,
> @@ -65,7 +69,7 @@ static int frame_pointer_check(struct stackframe *frame=
)
>
>         /* check current frame pointer is within bounds */
>  #ifdef CONFIG_CC_IS_CLANG
> -       if (fp < low + 4 || fp > high - 4)
> +       if (fp < low + 4 || fp > high - 8)
>                 return -EINVAL;
>  #else
>         if (fp < low + 12 || fp > high - 4)
> --
> 2.56.1.915.g69d5ec7298-goog
>


--=20
Thanks,
~Nick Desaulniers
