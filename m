Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835624;
	b=qfkQWwy0luJAxJXXiymRuLw6sh0/yZ1YJzVHdl+uzajExMWwEVIIhCIZqfKLTCJYuvhN
	 HTRlE1MICNztT1ANrJFJLmVYS3zDzCM57Q08AgdmH94oHoIja6i/iBEOtGM5qr2lamzMz
	 z8Zcqo6SieVehnuD31Y+m7wYCV5KlPIcdR055zcilSte62sBPtp6w15uJCGGVFqpf8f6t
	 nIXQuFqXUKWZ5RSx2RdlpKxul2e4wl3NOY2reaMsQWF560urIPXmNpaBwzEW0vFTYnbs9
	 51AXu28/+pub+6tRATiWwVVoRTUb+gZ62InwgLFgngIw3ocU5ohjT/lIwzvvIIojIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
	b=cubdfSZGbzga2NEPRVIRGG/aIEG4GEZVk1BOvRlElg0aEkWloOI0enLeXoqx8Lojzcwu
	 gQcdVmhhHJGhME3AIhnfXvjy1xc5vVd7eJEBozsDk0wTHshZNIzfjTffgBtSVmUbAu5SA
	 pf7XO1+ksL/RW5DGRYgZUr1yI52bWptJR/GebAs1LO8Wq47eCe14gKlMUXzjgSwIhdbDH
	 G9WVgmtk1/74K92kVIHS8rx1TAS2d3yqfAWpGW901jNj5Qk7LP+XT6H1JCNLgA28PTCnS
	 r4MJjybA1y1zdoatkEopevkJ6IdvI+PL+WQnmVUg/11GYY7zaLl5mJUEo2Nvmm1Rbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=bx3wByPi;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF17606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=bx3wByPi
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so6603966b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796835622; x=1797440422; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
        b=bx3wByPig+BGaiEfugCfRMB/yGkIlrd1WHXVR7PZo6T8FdVQpv1plrkmSp/QoJv5Lv
         vO7BviYXesz7j6DfcOZz/rE6c1DOxPLaMESLH/9h00Av6wzcourxOr1Rrmfu/ytNtM/A
         k2prQD+nn4GZBvtYR7RuEonbuBMveL24ubJA4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835622; x=1797440422;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
        b=QVLce9v4oNa9nncAbT0EC2LiNnKLVsly5zzGiR3FUgMHF9pudufpYen9kWD6kNICge
         D8hP5OBJYDc6QXxophALFwJM6SuS3qH+0QKw/K14xZHVH3xrWFuFUS7XvuRVLHBTy4db
         OvyKOLofMDBbzuqRoYTX6zsEgmZORdGdbuSEAGjZhFGOxUN59NFi21rk++g1vkKmPMS8
         vKAJ1O4Da62mdn2eSth2IzxSRmYlRFNDxR7SmMqlXiRgKfpYx57raEg6CXycHDQhiLQN
         Afo5Nb5uPWpoVhffBjOLMN/XhnJ0u62cZ/NnicZB5K7qqnBhMDq0qxY+yo+xw27vnimw
         C7ew==
X-Forwarded-Encrypted: i=1; AL+hErHPSSBOujITpsvhGTBCl9mIrSj+b6tFXZFD3S1KB4ddkIXjwC/2yF0pf3slzUh8KHsmcZZeKraBOJ1lc/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuVjN19VMjiuQmqem+gKs9/2PqqdyOHJbjBe8DiUyWKUAkgsD0
	7odZ/wURo6mDG928wGDcdmzD/wrMtUjyid4JxvNY7ar5ekL/izsrbBBG5jRn/TdLqby0EI6nmfW
	twq+Gah0=
X-Gm-Gg: AZFdTZf0bkhwdgAPT2iHA+JGurOVn5phE8XXw90N2QxQ3JIrksyYYYcR5msXcNGUmot
	syGe1E9zJon9t4ZC7JkhQw+VauKfsUASwOHfs/Gz4FLO4ZQ+EcuBpH6R/Gj7fSE65EANs5xkHwz
	06RBqmqop/OFbsorUwEYoBcdieymn49F97MT3JJ8f1k0rDLW9XdWXLY7OtpMuOqcAcJhr1J/gjK
	6vOZ+PB1mZtSFcWIIScbcBKBhBga4qKv+0/Cw45MBWXKHrruo0ZOogEibdNW9vlkVWGV/dK4obz
	Ikm6ZNL3d2ym1cvYrJgJBBlB4Vj8uHeNLQlkBc9CaQipi0YmBXYilvbzzLNXrH9UVZd+qYh30U4
	NzTITKOvjlIdDJ9KN6S36BY6pe2/8iaBZW4DxmGQ2MPYhZCfcfr6TxYqDF1rTOgQjx7BH8+/Ber
	tVgdW9FyAzv4yulMHZTs3V345f9C+gQkAy2LpLiSB4v6lEQ2NIz26Sj0gZ8W3ljnLoq5BJhGFNv
	r2UacGWa4VLFHErAyjXCu2yzQPFvZoXcdQ5A76pMBtMSCQdPrkv7cVU5sWMi6V/Ak2ws5ULanmj
	TzhRiAbsdo/3g2Y5894U8Z5+BI+NEsnfRFx31BP2BtWO0iYUEj/QzFOfaho5+KU0wIrptD+Yys7
	u2g==
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c5596609b62mr264865466b.43.1796835621963;
        Wed, 09 Dec 2026 09:00:21 -0800 (PST)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com. [209.85.218.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9863bsm94458066b.82.2026.12.09.09.00.21
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:00:21 -0800 (PST)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55abbe80d3so6597866b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEP23LuT4hKo/0SasWrGstNOmE2tlxp0oRwmQuDJqhll2I8g9k5NtShp5uqJxToj0zaoNv97KkL+oJmSsA=@vger.kernel.org
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr264859566b.43.1796835620974; Wed, 09 Dec 2026
 09:00:20 -0800 (PST)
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
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 09:00:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
X-Gm-Features: Aa3M54rIHWaaVfqSu4C1Ts1uoHOT70aH7ooEd1zQXHAwJD_5-ELoge1EBx7v2BU
Message-ID: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 01:27, Fuad Tabba <fuad.tabba@linux.dev> wrote:
>
> Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> that take operands with the "rZ" constraint. The compat vDSO includes
> that header and is built as AArch32 code, for which clang rejects the
> constraint:

Oh, interesting. I just copied the array_index_mask_nospec() case, but
obviously with the zero register case.

It built fine for me, but I guess I don't do the compat-vdso. Neither
of my builds do (I have both a 'allmodconfig' build and my actual
config that I boot).

However, I do dislike your patch - because if we need to add guards
for arm32 code generation, I think those guards should be around *all*
the arm64-specific stuff.

Yeah, the compiler obviously didn't look insitr the strings, but that
preexisting array_index_mask_nospec() doesn't work on arm32 either -
that

   sbc     %0, xzr, xzr

is afaik very arm64-specific too. It's just that the compiler didn't
look inside *that* string the way it looked into the constraint
string.

So I get the feeling that pretty much *everything* in that header
should be protected by that

  #ifdef __aarch64__

Or maybe this should all be written as macros? I do note that almost
everything else in that file is macros, but the new __ternary_nospec
stuff copied the array_index_mask_nospec() case which isn't...

IOW, I'd like this to be a bit more consistent and logical - because
the bug happened simply due to copying existing practice.

          Linus
