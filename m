Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897468;
	b=nwdrcBeHf/K7BS4vGahys9khLXshFc5fk4x3IZGjc3222VYSpu7Zi3LuHe6Xg5CWCsam
	 Q4+WXJZ1BdYvOS0o7Oju6cqzovZC05LoY4Y+6gJIl6HSTJ0PicKaOlpyn74XayybTSdsM
	 BGIQJiJT0Q0yAx2gSGCHhYT+3QMtgnDBohHGoVkBxhI2gYvYixqvM8zS5EEMYhrvq4jVy
	 S6Y3TH9vHJkih9jQXLC0OKgCIUL4cgBuAT4WyabYctq1SEHU6r4tYo/IdLnN2OcQhVTYc
	 hbkjTwUbtgf+wxFV4anwNkJfEEWqYL+4B6iCKzhm66jaxKY1d4zfQ/OXMb8O0Bdpu1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
	b=o2rgAQ5CTQBQu1Aj7hr1kQNZWUlzBDSnqfIXylO5vFK/R0VfwGzR9joGNQ+j3oX0/Rve
	 93W3NixGFF0LhEupUN5nyqA9xDH93E5Zwt0MiHFmxwNN0PXIEnEYJJEIPuqGyzufUgAQj
	 7UM2HpY+dSPkU9JTLykaUk8AzzOD07up4FdKp64SQYQMLCEpZUXAy/T0nZAaiGuUxCZdW
	 AAGScntHuG2pRnvH8Z4uPtb96hmsKr6v1NKlTODpl6xHA0PDdm4HgvyA5H/rVL61dsto8
	 p/1ozlW6k20U3JJo9TejFNrmO4bPSd+fiM7tn/U3SzKLM5zJOgdJkOEoOOkXk/kbivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR+e9uAk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874C3606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874C3606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR+e9uAk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so14490785e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897464; x=1797502264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=DR+e9uAkM3jV9AiS7s8lIfog+BkpD3s5RI718Yzibd2qgxLwUquNfmVm5y8NgszXkc
         ejMb0ChNiwYXkXBkPe4EU4c+qGZguQT3W3T6ouGgS0Xs/ToC5Q0aalEfeVhDhabFGChh
         AUexVzaqw4mraIm4bp5Ej+HC87tyQwIlYe1NPPT8K37cIoTS9JJp9OwV5cqZlNiSRWzU
         TQyNEu9zoLlEAbeOfbvEEz/gTGVUpVnVJGmebUtg3R++zxXGbKOtYpz5HJIDHxxSXxiY
         D+pgMkbeGZRZHbutyaVM+wtrEkHIaWby1e49OKyOkn2i1Xkzsh9eSFjLVK+VJRWpzl4f
         iMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897464; x=1797502264;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=bOhYBrKvJr8tjSrWGwIEj9mDmI7/QfUi6kvO7o9F9BCrv1CKgLdN7mf/mf8OMguD6+
         lZuvgMj1HTxqAdUxJcxCSOtmUSzKB937MXCacYP3QXZS+IYAmw9Ny3UukvOZsBHBcqMS
         O6WwlrKriGqva21SAT2Nodp6BlvX5LxmB7D9ITQblv1rlV1WPWuaAsR2Sd+JpDJlvYSA
         J11YqUaGNqFaBFfrupJHv5HN8cY1Xh1FRBnPtjLCm63X/gpgXkJ0Ct+5kOico7a1mFfT
         R1nKR3W7OBwszSo1gHi9mNsHaCvgbEMQu5zX6rqU/XqgelShR6WmjRuKAIF8Yaeps2G6
         BSYg==
X-Forwarded-Encrypted: i=1; AL+hErH2Vt3m8NEpZYJjmC6Gu7izgJa7sCBMSI4o3JhpnyocaqgXyv/B2Wq1DVEnCOBuVAY06igg5PJ58YFigxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wp9uTK+W08/o87c0f7/FZBsOr+l7htpe4GkzEmeUQk7z/fdOJ
	8ntG1k5g3jyuv948EiZTAchxlm/MpFxRIVxDIVFWKkeaBvH/abRjUUHb
X-Gm-Gg: AZFdTZfvfTIoZBCeMb5Cy0k/giPsbxG3dFhgheXfVkCA0st7n7csky+boKwfPlxIsSc
	Vl6CEM61hEvNJnBZfpLedK10SbhwMnoL9PRsQ70clb+GZMrHaEguMgWMsxZJe/VhwP4YrT1M3ir
	JcuLgYRUGPXGH2J7YdDqpfpvvV8qbGqZukQp6IoT8jiFCHZdvRBc12XTs0e8l0HTu4+00aDB3Lw
	5lq33c1x+8lrgXsy0R/7DHBFT/5sIO6NNThGtELeazL/TvjH6RedHrae7A/stiTXZKI4adObsw6
	/oDbVWGzTK/gxpuQVAguPlks+lEYzS8ZzX6sqCWVRSfUDOmXJnkARZ3mGII+e8KbURdf3Yt3OjX
	2KuBA0ZKI/5IV26MDj1XjbPcBFl6tdMaEzKlDsIAcUmkLU/lWOHf0aoMl6nek7sTA6NqZp4k9Ng
	pTdVegg5tZevng+Nwh6jDhHnGGi0mkJYCWwdhIDPuVMQ1EcM1uv17mKKd/3qrbzqYjEusvXoVgK
	sLHoMweVU2KqyRWb9/N37DRWHWCd4e8Pov2jtYKgtZrAxlBMkRcXorwxO42Pd7joJWXPMkCqp2Z
	9+LZnxbscj6fSIMh2Z7moNjV1O6nB2hSk5VR3Ki4f0JF2/LyA1M3hQhu8G45BSQsEQ==
X-Received: by 2002:a05:600c:290b:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc0ed37829mr73997745e9.30.1796897463373;
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc24306bf5sm2024535e9.11.2026.12.10.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Date: Thu, 10 Dec 2026 10:11:00 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
Message-ID: <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261209163830.476066-10-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-10-jthoughton@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 16:38:29 +0000
James Houghton <jthoughton@google.com> wrote:

> uaccess_without_mm() is inlined into every user copy, including every
> copy_{to,from}_user() call site on architectures that inline user copies
> (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> adds either a __bug_table entry or an inline slowpath call.
> 
> Keep the NULL current->mm check inline, but move the warning into a
> single out-of-line, __cold function, uaccess_warn_without_mm().
> 
> The trade-off is that only the first offending access in the system
> warns, rather than the first one from each call site. The stack trace
> still identifies the caller, and the access is refused either way.

This also adds a function call to a code which might otherwise not
contain one - so reducing the number of registers available.

David

> 
> Compared to the base of this series (vmlinux total size):
> 
>                       inline WARN_ON_ONCE()    out-of-line warning
>   x86_64 (def+KVM)       +894 B (+0.002%)         +919 B (+0.002%)
>   arm64  (defconfig)  +40,948 B (+0.095%)      +24,601 B (+0.057%)
>   riscv  (defconfig)     +888 B (+0.004%)         +881 B (+0.004%)
>   ppc64  (defconfig)   +2,836 B (+0.007%)       +2,413 B (+0.006%)
>   arm    (multi_v7)   +62,832 B (+0.195%)      +18,521 B (+0.057%)
>   s390   (defconfig)  +67,899 B (+0.222%)      +48,896 B (+0.160%)
>   loongarch (defcfg)  +58,496 B (+0.122%)      +51,381 B (+0.107%)
> 
> This saves 44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on
> loongarch, while costing essentially nothing on x86_64 (+25 B), riscv
> (-7 B) and ppc64 (-423 B).
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  include/linux/uaccess.h | 8 +++++++-
>  lib/usercopy.c          | 6 ++++++
>  2 files changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 067f919e4732..bb8f5a111b3f 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -25,9 +25,15 @@
>   * that keeps user addresses belonging to a specific mm must check
>   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
>   */
> +void __cold uaccess_warn_without_mm(void);
> +
>  static __always_inline bool uaccess_without_mm(void)
>  {
> -	return WARN_ON_ONCE(!current->mm);
> +	if (likely(current->mm))
> +		return false;
> +	/* Warn out of line to keep inlined user copies small. */
> +	uaccess_warn_without_mm();
> +	return true;
>  }
>  
>  /*
> diff --git a/lib/usercopy.c b/lib/usercopy.c
> index 9146c729c47a..3d547ecb74df 100644
> --- a/lib/usercopy.c
> +++ b/lib/usercopy.c
> @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const void *from, unsigned long n)
>  EXPORT_SYMBOL(_copy_to_user);
>  #endif
>  
> +void __cold uaccess_warn_without_mm(void)
> +{
> +	WARN_ON_ONCE(1);
> +}
> +EXPORT_SYMBOL(uaccess_warn_without_mm);
> +
>  /**
>   * check_zeroed_user: check if a userspace buffer only contains zero bytes
>   * @from: Source address, in userspace.

