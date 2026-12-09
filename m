Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856336;
	b=zosybBuQzoPXGrxHErB0zs8rnv9Tghe2mVLA0FWEOMUD/HJ7zgU+ClKDVBvUuUyS21UL
	 8pDnhOFhg8vAS59jWVd8AByuivt0gYz6KTtS9vxjD9KbJltBfFBM7TUR5IiSpYe50HFlr
	 6+CHG0V1lz+jfEZ7mX/WgJmuOut1fPLJ6bPkJGBmTyEWtPBe2K3Jxmd3eXK4CtQJEnvRv
	 ZaizSMqmS8bz0u64Tt6D1QQLfqH9BXhU3BEmU3TiRm1j1Qg+2Q8nPEmg44DpGonZ9EEaS
	 82fuAqlNTc8CXWhBVOrI0qSBq+w2GMcUPVVoiB6dbAXlfgWgLFj1FMk/iTYRNxbq2eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
	b=IDBrQzI6DE0ZD82ayD49GC08G6t/+/Hy0lEee9Mk4TG8pra8zAWYexlrS+zXBsr8sreu
	 EB4rroS+DqSD+xe1bMGMi7pcJUnHKCxaa6IynQyzl0EMDqrk9qQZZbYnwsI3wB4K9f5ZA
	 JtTsFbY5P1D+71D4wMjZo1Fsq9lCtRBWapgpvZbrRAth891WrelHA0BpuxHxr7YWBV0Qk
	 duZJLTV9ezcb3juvzUIWuGX+xEpktZxYLprikDGbPk1CyU9SsNzOf1kkGP1ziXNYLsJu3
	 VncKQqSkcRuDXhy8BkJ2NcfEjuNSunFjVi3ecc2lsqjiEq2W/4e9pp2AUnBQ99W2kgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4S3qmhj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C680A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C680A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4S3qmhj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso509495e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:45:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856334; cv=none;
        d=google.com; s=arc-20260327;
        b=k1CkXhYgDyeRSNeCshq+BBTDR2WgrOad7R9awf4PgeHVz2BdTE0ppwzH8skND3gL2Y
         Ny9HCzdLTgAGdkn2ZgKu+/vxYiVULxRH0xwe8WNTHdshb90IClJ3YOUWxn3XARrY8RA6
         CLEItwb6jvGmuGlxHi1eO0q/CO0XXAIirclLi/aVzI5yI6dr7rqByBVX+LDLGqgQwv7i
         F2aok1HKM/V9KAkThW2/ezueT0jopiHNAwF66x8inx+jWj27KRJh2mVWGqY2hwmihyex
         040FA5AIpYwLSCCv/OEF3knJm5VqNESXUWCFApJlYzMIoKWNmbzy/liCA+AA4OGn6vOl
         ZWQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        fh=G0yvwbQKesZ6FdNMA4zGxpuY1+fG7IJZhG7VtpvSswU=;
        b=qfsR4pIK5XPRS76YTdvclqVx1dUjsRT++sIeegCwILBU5Q+k79MJFpWra1AGettjYb
         89jAnZjS4lkAHm6rsCrQ3qdnxBYzC3XJgcrpwxGUyc45AQwekG8QB9EbYpgLL4sNm2Tz
         pr0se3QhTL4V0CksL0dlqyyTJsti8kR8+SQNNs4/TnzEkKjhEArGGkiclT55xwSjCsfF
         9hrJXpUc5lGdyLIn3+QwZ5MkssTy5QXDltyG4geEPv2PwD2eEveUNOQiPlXPkG8JRXcV
         7bO44p3yK+M6GervsPsqPxxD3/+xfAeme2hf1iLxGP+QQ/xbR7AxV3ArQFi/zOXy94iW
         JpcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856334; x=1797461134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        b=p4S3qmhj6OsRJ3bZGht5RFHJhkmV3By+fm0DfAMxl/y6dh5skPbWXsEZJ667GU/Ium
         xFgBfsg0z/5P0dKSAchbnNQ8KTGhbwNKmVgoWbvJOmxRjXJNUjaUwYJxqe76eT4dpxR7
         wJmacVgdf9HbGiKGaB9x3sd7jl70hUIh+VBV985LrfYGLYawrCaV9slenqwAWslDE1IN
         xo+Dj3tFGOmJQ3TJYB2W2Xbsp6UdwzC1jK55Ric/7idvJjIvIlk2v+qHHWgWTiTJ+DzC
         H6si1HFKsAfpXFqLDMuZwThQqgWb9h+NS1m/anCW6IlzEiw9mCVUY2KLpdhTX2IvIJEZ
         Q1Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856334; x=1797461134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        b=rc2T+S68roP9YEV1oTgUKHYm0XjOoQhnehOytuBhA/b88qtmIj5NV71QFfbich2AYY
         8gO8AMwDtUw0lVshyhlWQdJQ4HwHBc4axTESWAZSxUpWZRHi6KW9WYpXZe/GA8lEWtuR
         yyqpWv1UxIPQGJ2eg/AiANA7oyFYXhyl4P57bmEPEkn4RdSKWbR+/adiIOEEBT+xdsjz
         YuXGd8cEu2eIuzbaNV+3ukfMqlUwmm0wMbpFU3Z9OGhEFCGIh6VJhL47mXbcUdExFibE
         yyNIXD1aBsT/0JQ2X4aPvZFpDDMBVLnqrzkjtN0sJW77SPdZr3QTCC4MZ/fGu/AFaEhN
         dq5Q==
X-Forwarded-Encrypted: i=1; AL+hErEmlLqukwbB6v0NdKvHyYEXuaHy/JHh9D7GgUrZVwG5No1G0hPcfnvmMPrfPe6aUo1iOKixmUCbPFQaGt0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YvhEbySa/+sdFhB9KmmTevzbZmQt9k5czBPTLqo6O/+woEzRX
	NjGRwTj+wJyRYW+5/+gQbcTFhCvKc9MOR61CeZh6OWLYtQO8X6NalVN1cYX3G+Xi9PcgIL1UF9x
	QjqT+IglBSz81Ff9PfVrykw3PIKEUlxM=
X-Gm-Gg: AZFdTZdGINIohG5nCvqddJiXuQrCAE8AAnfBdzB2MnFHwISszipOUZfZQBNwOtpxlGd
	lxNpGZEVDd0qvffjH3Y7QloMdZdtIP6IB8HZxYuEUOyU/LPtnA7oH61EdZ0b4qZpVwe9+h79sFF
	T08UTVvEcx7SMKZI/5E2S6OR/39w63Wb5AiuZJn2l+veYY+BD8LyHvY4Xc28PulPlWWlGN43Dj0
	jYPdOlCB+T651tPwUxvd8Hx1i0JONnl8+73GaoQWSGeAZMfSOsBXpcYjQzKgwdfCNirokAAvl+2
	3P4IVjkD66KKiBm23l5SQOQPl20lutUM73pGL0Zl+gSdzCO7lzrsbMhJwIFzblPiBlpCykteJwQ
	HMXuP74MBR0bMVx4tFBrZJkYJ6Fh68Eq4JLiijzs0Z54w/pjyxRqtv9ka2CPLe7ySIFn/LAVinW
	hD3rvIuyGcELAXgfRWXGc64X6mOkVOBkxRxBQiFTI=
X-Received: by 2002:a05:600c:cf:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bc0ed3a190mr59093215e9.28.1796856333832; Wed, 09 Dec 2026
 14:45:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
 <20261124224811.16134-4-ihor.solodrai@linux.dev> <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev> <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
In-Reply-To: <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 14:45:21 -0800
X-Gm-Features: Aa3M54rlQiTG4ijw8EEQyVqUo3hLwlX6G2qi6SFwnNG3ZqAWYh8UE_8P7kOM7fM
Message-ID: <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by prototype
To: Eduard Zingerman <eddyz87@gmail.com>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <alan.maguire@oracle.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:53=E2=80=AFAM Eduard Zingerman <eddyz87@gmail.com>=
 wrote:
>
> On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:
>
> ...
>
> >                                           kfuncs  objects  kernels
> >    kernel types before v6.11                  15       43  v6.1-v6.10
> >      BPF selftests                            15       39
> >      bpfjailer, libbpf-rs, bpf-tutorial        5        4
> >    stacked ___v2___compat names                3       46  v7.2, bpf-ne=
xt
> >      tools/ and selftests/sched_ext            2       28
> >      scx repo                                  3       18
> >    bpf_cpumask_populate()                      1        3  v6.18, v7.2
> >      BPF selftests                             1        3
>
> Selftests are irrelevant in this context, the question is about
> programs in a wild. With selftests filtered out:
>
>                                            kfuncs  objects  kernels
>     kernel types before v6.11                   5        4  v6.1-v6.10
>       bpfjailer, libbpf-rs, bpf-tutorial        5        4
>     stacked ___v2___compat names                3       46  v7.2, bpf-nex=
t
>       tools/ and selftests/sched_ext            2       28
>       scx repo                                  3       18
>
> 6.11 was released two years ago. We can follow-up with bpfjailer
> internally, I don't think there are many external users.
> The scx breakage was agreed upon with scx folks.
>
> My preference would be to avoid accumulating name resolution rules if
> that can be avoided.
>
> Alexei, Andrii, what do you think about statistics above?

yep, scx change was expected and agreed upon with Tejun back when we
were discussing this feature, I don't think we should be working
around scx.

Generally speaking, we expect to have valid definitions of kfuncs
coming from recent enough vmlinux.h, so I think we should keep it
simple and not do any extra backwards-compat work arounds.

I'd go with the proposal as is, and fix bpfjailer and others with
pre-6.11 kfunc definitions
