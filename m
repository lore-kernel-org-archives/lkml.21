Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795929727;
	b=Ql1wbfeEjbN51ZmDfKD0ig2OFCNFsXcsA31tTtf9OHlK8rEUbpbLX6XbUICaBb/ALI5D
	 V3Zfb3YMlYTnN1Wl2Kl1r2w00cENaJwy1qFFlCVG1wxqlt5GqPqYiqSl5ZYXUCbD8oDf4
	 ty1dIX33Gxt2NQN3gN3w9oZbtduq2nX09Udo4LTkpoOgDbZq/JKMjvwXuGnEyek00iz75
	 MBlRNsGG5GUnjFxr3s6vfCbyikX+Y2bbOOKea7vx81LsY2tHhZDYXdi/Xphl3h84JbwSY
	 /jUdz/D+hLEVUdQRFmb5KJuQkGZdpA2JmpcTt1Clz1l5MAD9ednBbisi+rLg/FmjFHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
	b=TbiyZJLT/JKPBn0v5e3jwe1iT8Qv1caUBkeT1QZUwmwD9VIXX6lMaGdX8etejBc/KwjW
	 g1+6yXGFmDfZmskzJ5yFQZLMxrOFy3wONiMvh0J4hu0K4scuDDzDszSD6bp30o34z25xs
	 RDpFI/Mvrj0caeH4C2Gdnlvy+zZhauwoxby976BFKuynThx/hXrEv0ELTp0ThMxMoWu6h
	 P1DbhGjUpsEuKy2AgoKkebX/nE+vNXY9jerxMUxopCS24wzVw7dy7ah2KVxhzlTwp0B6Q
	 eGVtXeBdWRtMNvDm5ca7ktN+DL78DiTwK3DzLhtd/FDucQKBi9ktkI6p0wJ4+nhcb4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bnyprvEy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA0C606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA0C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bnyprvEy
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so64998435e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:22:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795929725; cv=none;
        d=google.com; s=arc-20260327;
        b=szVdaxge1X6i5BeHIkOW6gvcxiS8J6NkpYR0j6AEtj4b+jE/+IFULlfKYIV4nzUhXM
         eYihw0lm7JVyoC8FP0a0Z7A4cXCs1aePt/OwNCf9jtga2t1MGAbinG0B8ZMl1LKKw1P1
         cACTPNcksN7SQF9HSFf4sEvEcLiL6pAd9zagb2o0cAeY88QnpKF03OlEgu5ooX+jP36E
         P4sgX/XIRp3lLt0OoJfoYAh04OjhtT4hT0nM5wWOCfs4f0+cbaTIs2X0jhiH/jfVfMM4
         vgVzYwgLlP/7vLbtox4BmMXeqrhcoa8f+DpYROrb5OsOmceu7uCbADj0I2qeycrPDGxS
         pCFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        fh=qWUrx7DP23o/uv+4TtsnwE/9RjHDU7Fp06CRjq8jVeE=;
        b=do2HYeTO25G/9Oz8cBsrEFgyiRSuYJp5OS4fWQmIiyj/HwGGgrsHlpMAB6B7LCakrS
         meZ9lb831g+T1voYBf5f2K5URjhorhf/JecYC5zDgguuXghU4c9sgbWom+2OJe5Mzrsk
         YDdCAUKqMRSps8fmwxCqmPBwCMVSZ+q8mVs07XJ9Bn1rIKOo6b8/x81M3Gi2EPNYBe2n
         YNPgz0OCD3Ui8Nf6WKFqWXx8IB/m8H3CbdmEuJRnxtCoefKqTVJr68/jwIwwrwCxIsPE
         KYL3+Xhqg0S9KO9ZT9mx7bGqB6vos+lM2UlKORvZDu/crr9iMe6BS4fIsYm+2QinTj9J
         5Sxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795929725; x=1796534525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        b=bnyprvEy0uBR3c7dic4uOd6w04og6ObQdD860A8+7MdLjEi7dVrl0aha71TqGjhKvc
         1FMWSVldZ7t2uXCokuDX2obzchaatGGMWU09MbBJwnxfbbxFCHUZJlWzM06+5Tx9Blj7
         XlUM1mKdDWMKvhu74b6kj+S9MOeH+ifMfVE6XmHr88b+Ze07/30UgnowaH7kWN0kdynd
         tQTU6wz011InlFBj+WAJY8XJJ8e/bOXjttp7FbTE44zYe9ctzZ1zA9ijBeuSdTa0WsLT
         KGD42r823c+Q/7nUZSwLgv/BLOZT9DJg1jekm35nMTEsQLhxTpoWRiSxu6sWDVqNmalH
         6B1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929725; x=1796534525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        b=hbKEJiM0ehUSkgqT/m5Z7oip12SQttwqAMqrCZbKiBF2Nys98I2hew9Q0Nvdfvab+8
         /QdlI4HVH6bN7glHxHPr4Poz42+oy16/SUykeHxRob63L2rGtALBIKHOsuNw0bCwDsUx
         KFro9LLa6ErWjb7H5vrhsk+w6oROeg8eMxTwFCZnRUala7wDo7SnAd4EE1N7d3KgJKy7
         3zfh0CQsVefAMOyviKWpq6BhECc9SG6UEImyfxyFkUCg4yM8GaXouGFAzp0OW1S1ccWD
         FXak/BETim1IoKz6hfV3K62D7/Qtbw3y/GPIFPPgM9jDXNW58cqwaC0UUcibg0HM4ZUB
         rNZw==
X-Forwarded-Encrypted: i=1; AL+hErEpdDYzLO2XPVKWifLHftCkN0JNNzl4bYiAoMF+VXYV/GpFgC1Com483wzoB1+S3Yl7o6b0AF9zzNo5a4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8snU4VApLQikj4h3prXeVxWhqYb5jmdz45dJCBf5baIc1SNKHB
	GI3zfG6XwuxUw+V2bD65TfZz4l9HCnG6mWdykmsIxEopiIXumc1RkVXlnmI7A1iycj2lEvzcvMF
	1lQEa7PcoKtj/ftWZFudUW/TXXvv9gQRvTteX+7wyZA==
X-Gm-Gg: AZFdTZdDke8kFwh6jaPC+u/D9vXpiFrucuFCMJIt9Swf57Y8tPxyS29XL73hSo1QlEw
	ntMzTkISGC8bzp3LmL9CBOj7fyGzgmR/QaFIq1EN/WCFrZvzLuIVuxIGvK6gHa7pij5xsIpfyXv
	6P32jzabMTqOmYoDyuvklbt8VH0l7+KHxWv3cBe1g4LYTI1Qw7I4zlo5ow0+GGdtn+HSAIfR5bk
	UMYPTc7V0MKnOEWm2bfGljjL9Dco1aUzWWhZH8vDPQR1lJpsgkuF3Gc4pBcUlg5XstcDAdtOMJ9
	jzr4FPQpAAOyX2pwGbTJkC1HRnKUq6QjULmCCOAdJ1uNyNG0wSV6YUJzoYiiv5Znt+lfBh9tktb
	58nH1Km2eALH2nS0wiC4UJg2PVcOhHpCtMUWnSl57R66CZ8lm7+/vr4y28ZWNcTvsgC2x1jJgFF
	aC8nGhdAz8igVW76v7L1ZXwARYEZcylcif2ITqqwYTT1TU3vQyEcUR4Mzj
X-Received: by 2002:a05:600c:4f50:b0:4a2:1612:637a with SMTP id
 5b1f17b1804b1-4bb888063f3mr737052625e9.16.1795929725074; Sat, 28 Nov 2026
 21:22:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1793223506.git.paul.white.kernel@gmail.com>
In-Reply-To: <cover.1793223506.git.paul.white.kernel@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:51:53 +0530
X-Gm-Features: Aa3M54rZmdp5O_393g5YQlFhDseiS4kUgOBO2uGcepqUIEob0SgM0e9kU_HRdfk
Message-ID: <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: riscv: Unify and optimize FP register loops
To: Paul White <paul.white.kernel@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 29, 2026 at 4:13=E2=80=AFAM Paul White <paul.white.kernel@gmail=
.com> wrote:
>
> The change to both patches in this series is a
> structural/architectural one. Both functions set_reg and get_reg use
> identical code to locate the register the application specified in the
> token even though they do different things with that location
> information: the set_reg function adds data the application requested
> to send to that identified location  (in the copy_from_user function)
> while the get_reg function retrieves what data is at that identified
> location and sends it to the application (using the copy_to_user
> function). Everything else is the same. That is the only difference
> between the code.
>
> Therefore I was able to apply the same solution to both of the
> function's finding-the-requested-register parts (which is everything
> up until the final if statement) which were filled with redundancy.
> The solution I came up with is to create local variables for the
> entire function for all the variables of the original code that would
> be different, depending on the floating point type. Then once I ask
> whether it is a double floating point or single floating point mode, I
> assign the aforementioned variables to the values they should have for
> that mode so that when I go through the if statements that ask whether
> the requested register number is a status control register or data
> register, I only have to go through it once because the respective
> floating point values/addresses would have been assigned to the
> aforementioned local variables, so the whole code kind of changes or
> is tailored to the floating point type.
>
> This architectural change/solution will make the cpu execute the code
> faster (as the cpu will have less decisions to make and the bare-metal
> math used to figure out the address of the register is executed faster
> by the cpu than looking up object properties and array indexes), is
> more maintainable, and is more readable.
>
> ---
> v2:
>   - Both patches had the same flawed line of code. The checking if the
>     token's size was 32 or 64 bits line allowed token's with mismatched
>     sizes & types to pass. I fixed this by checking it had the right
>     size for its type by replacing the u32/u64 parts with a
>     mode-dependent local variable, byte_offset.
>
> Paul White (2):
>   KVM: riscv: Eliminate redundancy in get_reg function via pointers
>   KVM: riscv: Eliminate redundancy in set_reg function via pointers

No need to have separate patch for get_reg and set_reg function
because the overall idea and approach is same which is also reflected
in the commit description.

Create a single patch with the following subject:
"KVM: riscv: Eliminate redundancy in get/set_reg_fp functions"

Please also address issue pointed by sashiko-bot in PATCH2

Regards,
Anup
