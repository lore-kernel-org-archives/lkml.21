Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838124;
	b=vrHWQGcFtXeXWPNBnJbmymcxFvIWRuxNUJ8ApHbnshOZO3+jNmnktXUImBbbM8ZeW2kW
	 lQtfLFE4uy3a9I0/tH56IrJkQL+yJEkcZ+hQko4eZzxOnWKEld2Nb9jelePP3PZTZT/wq
	 H5GS0WgBr4PeVzKYymVjcL2u0fGL8vqjc/GItlnkuCHHUFlrKalMWg+7vi48lX4GdCB/9
	 EjgYQj5SNAOlzghlClm/jk+sh2SuZPu5yEPrcIb5IuESqUO4JNFZd0N1vVlpAqe4DZL7e
	 i4LVA+9bMmZQsek3+GRMS1f1jFOnnWkOfcZPbYw/ynUgGzpY61AVSSCOhbxKGUB7G4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
	b=rm2iEcApwtiUIbosKSBXwHkrxs+8xio+qc3DxSSVoMN/7fcSU1xsoEIPNl3SKYstbw2f
	 nUWA0USM2oFp6m+gZ/B1jYoOIzAAOGwBF3Iv0rkEX3qYU4kRnGO4PSI/zbBxK8kxNbTSv
	 nYqggMFPxnqJOoB3DKfI/3oIt4KxTBqmQsHc7Tn3XUTwfrD/Beov46kwkT8bx/28T16rw
	 FC7mSBp6cCsJQLLrz4u7n5xGWkmjIi0D1b15/Fvowellt3sSLO/+hTJ1t9kVIe6RVNg58
	 Y2YTrhWDj2cwT6YXuUqHS4uSSpJuMsi4+7olg5sqLXy69YqEnx6XcGBdhUSrIm3ZWNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HccYv3Bc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C185606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C185606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HccYv3Bc
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so902036f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838121; cv=none;
        d=google.com; s=arc-20260327;
        b=Atl4FBx31M56LnzvrnOJH2UUmBDzXNXc5tJD+zNStz3FNJf5WwlGjLj6Kyh7M5fJiU
         JOaIYicq94QaWgODhQvZ+BUCMSJSxBefanRsPzehr+dxCQn8aZtyKJRr8ncSldp5dBzO
         9WfDPgshNQPmLQBdsNyxBQNAeiLlqnuKOsFuWu3R0/vl76KKA9OtwcU5p/K335FLAruJ
         IQ1IRcrsAmkDSfUBsuXVvlkQW98a6qd5vmycXawR5/GwJqYmFaC0ft3Gf1qY+WJ5g3Hq
         e2FCTk3Yc8izbGKzvILd1i7KCWE6RUxlrGLqNka8J7tS5MccpZ3vjKqRyfcDBWl/H0M5
         tsHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        fh=K0Lu1nekzkqP2JZhO9CjibunSPPBRyXu2hOE65quEFc=;
        b=I/7ZBI/3pUQlldD4rCsXlCOK48/lbICyN6+ki5nVHsyCRnV1Gl0u5VEgV9uMhkf8Ad
         Q0i53y+UHcdV0Z7AFSUjXqHqd9VHsyl+oAKgm0tMQymq+VF28kCs7wBV+Z3zejh1w9jy
         6P9QMuwR1zlF1BR6gJQ+ra5xmZPHMBW+n1wisACWQYySzltbao3nXi5AyWRT7BqhTK/q
         Wf4yhEeqFN7yoC1AtJhHdRZPEjW+8iqfmo02YC9uaDItOaTYRbiguo2ZB1OtqR10Ragj
         jreoLUjuANFyVyqFCIAEMTy+Rp0irm8phIZzo2qKU0ww36LRpqQYa+iK4kl9oeZtJdXU
         FEdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838121; x=1797442921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        b=HccYv3Bcz1zJLdJLaufdtM9Hrp3sxGW2eSxqdycOBZ1mCuCsvmNInuYTTfPkjDceUY
         ES0B0LYYEfTdmvGd6nmJ/vfyRF4W0bMc10AZtJqGEtGnvNUIL6U0G0HWoiy0TxTsjpY2
         RUrky5kdT9in/fh2EuQxfZHpX26Z2iw/aznoP3eZMS7YH9R0dT/dpLXAVzYw66qnoPY2
         ALjshKgSvMGzJHiKVCxM3TX+mUSs2ean3YRYSUtg2HVeDhBS6Wv2BAaH0HA7PkKlrUOM
         AHZC14e30Fp3a7oGndQE+hnSJzKmBZDuRaQVgVAy/gptPncO23CfWdKabwOaGUSkqmAK
         yW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838121; x=1797442921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        b=E4ovQ58nc6En80QIqRUra/vmpENOjtrzhVSDwYDdGOE+UnZYrvWkj4RYbHOPW0L0WM
         rJlnWWD1KcoEl7AkHnGqOVtD0qIYHMp2RvYuR13psrnYpHkrnWRqqA8VputK1rLE2+vK
         JY2LWQSopW593HYUoPy1cwTP0Q+1kthqLjlI0HpAXxH1dnI64kXWLeC7oasBrPvvaDYz
         dYFDpTsuzDe71Jv2qNSUw3qHR9ylige75tHAUHsfVdZocNCuO1t8Bk+HLGufvIFiA9Cf
         JZ3swsNLMjHtJfvJ5LGZqH1xS7rNtdl/7/ahvu2s94/Zm+IejlRrvox6TIDbso4SUVuU
         3dLQ==
X-Forwarded-Encrypted: i=1; AL+hErEHolLBy3lSqgPLyFM6WJHKM/ZLeik1xa/EgLe5CbRzteFx4jK+UK+7ztYZ3BSe4Hh5M396ovu6Rb/45B4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu0a37WCI7iBB6MI0+hhqkYXlajbshWWVidhghhUKETnUJZYfG
	Ijj2wvBkBVl0wGOfNtlnoeIDqUGWiKHuRLgOw/tCAc6TYz2AjcWVyqt0xD4cT4ssl/IVX3AB+M5
	r+F98b+/+tv56KhylRa1s+fVRjXEHV4ko/1MihKqz
X-Gm-Gg: AZFdTZcqDmZvp/H/zymJMLidh2wvQhjQuS3HiErvBeXvMwJ5kAU3w629PecSyJXP5w2
	OeCH3OQ6fwDamo1EuCrdTsSBaB36aVK9SlCIVPrlqWN9wV9pJMbK9PNtDIIFEDgiB9YbGIperBu
	abhBsck+SfjVy6ZdHRF/62TJIHMAnzNmHGUchi+YsHbWJJ5hivU5QQp7yIdGYu37SbizgsX294c
	p21t1U8QjgkVtH81jACSMT0jpZhntbu48ovIaRSrX8t4eVtL40dG0wLnlj0Z7nI6GpcIuD4XVNJ
	9HW4XjGaBhofAtXwtxsJFtlsDfE5O0BwDHP7LWwjcrOQ4WTCWoQZl31YlaJlEIW/HscEevCMSjU
	nohYhQnuiRw0usEk18DFMIoMAF44UF1McRRnsGIBpFd+8lUxZp+q9R4tlmNOLIJZ6bUH6HLmirg
	e+Y5Kt7FL9QDpiRgHCqTZYa0eWklzYdtEq18IoMuyMbmNvheY32fmd0bsG2uZrKwxrBTBH8n3lN
	mZhB9ShdQPo+WhI8QPaiz1swOSsRAyGe/KF0QKAc5XRbQsV6U+EfJViBmlZbLYF3Y9BqvDNw7ID
	zgyDOjnp
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4645298f8f.18.1796838120936; Wed, 09 Dec 2026
 09:42:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
In-Reply-To: <20261209092740.1055831-1-fuad.tabba@linux.dev>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:41:49 -0800
X-Gm-Features: Aa3M54oRYoAGNvQrV-JWZk00_6pQWKhE6FQBM87VtBxF7qjoopDovLmIxf5yaYE
Message-ID: <CAKwvOdnfxExr5EAuy6Hc7hoodUBY30w3SyYKJ8oJd==ZiEB9wg@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 1:27=E2=80=AFAM Fuad Tabba <fuad.tabba@linux.dev> wr=
ote:
>
> Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> that take operands with the "rZ" constraint. The compat vDSO includes
> that header and is built as AArch32 code, for which clang rejects the
> constraint:
>
>   ./arch/arm64/include/asm/barrier.h:118:16: error: invalid input constra=
int 'rZ' in asm

Ack, Mark _did_ report this to us. Would be helpful to have this in
the commit message.

Link: https://github.com/ClangBuiltLinux/linux/issues/2127
Link: https://github.com/llvm/llvm-project/issues/162567

It looks like someone sent a patch for this in LLVM, but it never
crossed my desk and the author never responded to feedback in code
review.  I'll follow up here.  Even if we landed support today, you'll
still want a story for clang version N minus one.

https://github.com/llvm/llvm-project/pull/166022

(Ideally, when folks hit issues like this, they take the time to file
a bug about it; even if it's a duplicate).

>
> Rather than drop the "Z", which lets GCC pass a zero operand as xzr,
> define the helpers only when building for AArch64. The compat vDSO
> doesn't use them.
>
> Fixes: 41503c80bfc1c ("arm64/nospec: implement __ternary_nospec() and __t=
ernary_nospec_eq()")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>
> Notes:
>     I hit this with clang 23.1.4.
>
>  arch/arm64/include/asm/barrier.h | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/ba=
rrier.h
> index a81bcdcf12bf1..1f7a4908dca5f 100644
> --- a/arch/arm64/include/asm/barrier.h
> +++ b/arch/arm64/include/asm/barrier.h
> @@ -104,6 +104,8 @@ static inline unsigned long array_index_mask_nospec(u=
nsigned long idx,
>         return mask;
>  }
>
> +/* The compat vDSO includes this header, and clang rejects "rZ" for AArc=
h32 */
> +#ifdef __aarch64__
>  /* See ternary_nospec() */
>  #define __ternary_nospec __ternary_nospec
>  static __always_inline unsigned long __ternary_nospec(unsigned long cond=
,
> @@ -139,6 +141,7 @@ static __always_inline unsigned long __ternary_nospec=
_eq(unsigned long x,
>         csdb();
>         return res;
>  }
> +#endif /* __aarch64__ */
>
>  /*
>   * Ensure that reads of the counter are treated the same as memory reads
>
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> --
> 2.47.3
>


--=20
Thanks,
~Nick Desaulniers
