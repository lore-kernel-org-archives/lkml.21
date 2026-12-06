Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796576828;
	b=DdruauLG/8uyBdLIKZFSg0mC2OuEivswhwRsK9Vfljvw8dFP+I7xGjtjtbdq3RSnPa85
	 Uq/njSauNAzY1cEIOCoc8cwUI8JWLjyTbQbMG4xL8ovAH6sOxMcFtCid8AE1cx4uCz5m3
	 2cot2kvCNWpbXaRQAatH/zDY9fS08zW78aEqKvRLSwlGOIdWpiKz0k+zpqHZA5UwfzN0H
	 XDjPRcK0iUSPS3LTyOE2SqBhAUHO0X7VTblVD5Iky0qCjic8WKJkOSRdO/KXbgUmiTwcZ
	 +fwbdmd4smvLm6Z4DfnXDQUr6dLB4FMrmyZXkJTVP9/zD1z5WZiGImF/VnyD/OcVHlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7yMf6gX6IYPM5sFrbTizXMg1epVXknR4LI8eR50QqH4=;
	b=pmtfXpt2QJWjQmptP/5Gh2hCykRZ8ELKtOrA35NGrVq5f6CJmDn5XnLM8eyHBeFh4sbR
	 9JCbDLYefZHunmfBL/BRkYWiBD9TUH9prTyWDJjll3u6GYTIqPD3FFyQgMo3tOPX0Ame3
	 hNrjc2vAq13pRSgRL096Dn8poWJWeEkljxwvVE5lGohCA09beeahlBBTHdWJuQ4L3Blpo
	 OIet7FVgdvcTwrGKUiynPxW4W7JhIJyDlrwo8kyojDSWkroEe8pueu8rb9udEGrt1dokX
	 Fh91Sz0xtWxUHfxPLfq+lshO+TSH0SyoHXjxq+8+3EYq5KOwwFJRrJBD6uF2YID6WcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYAfevxI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6541E606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6541E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYAfevxI
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5782976a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:07:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796576827; cv=none;
        d=google.com; s=arc-20260327;
        b=d8YoyY1p+9SaJaoaCehceac5lA9inAMmKIvPpR81CieBN8P8zCcW+yAij/rqZkntJM
         cEcD8vPGm982UEryR0Zi3qoDC0qM9nUgR03vE7NzXPXHiqPrFS3mpqh5G7qk4+CIx6Si
         DzzcfhSLYjPj2uSQREZ/j/j7rVTmfkjmRJKDh8nHAiRM/E0ITLUhvg/LOeddwz/fCtAY
         aoYJBCDU2EcgXGJl4r7+IdGQ62shLx+xu+HxZiUsbqhHgIYHsvhT0txbqHUeJ9xQCt0i
         8qMRUII+9S/ge+1lOnlsBIOTjufsmbLwmUG0/vd8/r4aPMWwKWwWEwMXpqAioedZS/Iy
         M+6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7yMf6gX6IYPM5sFrbTizXMg1epVXknR4LI8eR50QqH4=;
        fh=2zB2pAG5WJxmPcqCDpf6tFUd+HIYgxC4udTRHLe6htk=;
        b=Fep0m+P07zOHDGq9duWG9KSbHdZzhuaGmeds7iI73xNF4KEDEMgffWQj7TS7dQRJJv
         EPaw+mHzu7K1bn/8Tn2cpHKznSZr8uxsKbQQQ7NcvtAfmNa7EUkcSzQeSxD41/Ns9wAM
         XtZbMGd3nkkSLAAzL4Yb8I1DjU8kAYbeZPYkTyBgk8vKJRBEkSe3zZ40Gt6sV1QbusI3
         C2sy/AsjBBYvUzVBO9wnbAnH2qntRzAVRJERDB4LAP3lzP2u8CjLHPelA0RbCDzGbvcn
         HuO78SalbBEf0yDQ+52SlXPvVXDdjKnGvGlRa+ZmteQ15lt54sOcNzVoVzA5OsDieSlL
         +cyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576827; x=1797181627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yMf6gX6IYPM5sFrbTizXMg1epVXknR4LI8eR50QqH4=;
        b=jYAfevxIJl1OKkOOHAKU1T39v+QBSJaaXqiIKs6Etivz0qEExL6ZX372PlCIFr9Mtv
         N0yk0LsePdBnjzVxOmAzkqk8/IbiPttO8iFrpfGcwEtGa9SpBCGClqTZPpaAj/ScRxUv
         tfarE2izfurhjfes0Tlm3wMR+rq8KrRT8+6V2BYHKjgcVbH+0CqGOMo6vH+V/liOB9py
         TC87LXb+RUM4jGPIHYHNyJqUCu61rfyww6hWl4wXnRhsyDYHDcAfl1AdHf2h0HTNmnUH
         z+NFOjGJGlWhZBjgP1PjjN6OGAoi3y2hFXayTNVPuYH8vsUB+IC3mSd9caugrMYSEYPT
         /1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576827; x=1797181627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yMf6gX6IYPM5sFrbTizXMg1epVXknR4LI8eR50QqH4=;
        b=sItGTLaDG8NSUUg4CZJG2VF4VphwELbeO7u56gRkLBJMknUsUA7HSdxzwDZMSv/w8b
         T+oHgn+AzMEwaG07zl7Audl+IP6mdIrsh6XlznYA6ZJL1x2Qr7S3cG0zF5enjx/aMCnT
         Ft65qbioyucj4rBhI8w/2vw1tN2Wr9BBONxn5VxnpKz/3eo1w/3gpTMCrGxNdSQY4jDe
         JF/RSvafArLn5wQMX8X3MiPsxutu3PJzvm6vbzaewWWO3T94NIZzxeYJTi1kSCdbrPz3
         fAZ20iitfAOkpsG7fM7Jaq3zwVxdbWa51JsC4d5AK2Ww7NWq5D32V1/s/HAnMQbwD6Tx
         5mRA==
X-Forwarded-Encrypted: i=1; AL+hErExqN+/0s0xgIEh/U4KKyqY2kjqg9sCHqfSdbJHIfwcwMBdDUI2VgY6pvI+OZHNRFAnUVCdmECxuKvB8ug=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hb4/vmFxboOaCkyVn9m7xPmkiB/MF5n5o9xbwtRXj6yWibd0f
	kd9rW93OKJ1jYkinhzgcEt3IpvHVqJAfV71jJYBsrDy3zeVPldB398ua0SyW9Pg25jdMEKF7206
	n/lPbO+V3ihmZCZD38C8saSjTYsx9Qzc=
X-Gm-Gg: AZFdTZfezQiNZHY4qR6U7qhGBe6V7nvWY/1WxDj/mo/0mOzR/tF4tLp2RX/BTYGPNOy
	zES8ZdEccn3PH7ZR8h+uuRsySrA4Um7XWTwKG3qeXWrNmFDi7dUxs3srLd4/khW5nUZTN9gn3UK
	NFTzZylkAdSZ1ZCNFKCnuy5Ak6HxgIZ1poWPv4Og6LeeDi+blMdV0dD7AEzKhQ5LUCbCylH3FUE
	PHga0XUd3HD8sbVnr4d8zwg+ELmzQ1/1jLvF3womqu2ZF2PLZz+eSgzqrRiu8VdCVKgRr8iWM5/
	rw5G5yCZ/YoiNvDOPZeTHdwVEyhM1lDgMKM2j4+8Ov7D4A0CQ9bp45kOWL8VF5vA3RQwDk6Oso0
	p3ajIa0jlXl1oUtp910Y7fFrt0dKM5Jqndy4SO2vry/ZtFDH7cnT1BiNm54E=
X-Received: by 2002:a17:906:4fcf:b0:c52:6be9:86fc with SMTP id
 a640c23a62f3a-c526be987efmr441829566b.32.1796576826727; Sun, 06 Dec 2026
 09:07:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206051225.298193-1-ebiggers@kernel.org> <20261206051225.298193-2-ebiggers@kernel.org>
In-Reply-To: <20261206051225.298193-2-ebiggers@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 01:06:29 +0800
X-Gm-Features: Aa3M54oXvF7EWRSz0XNwC86a5ZJ4xuq9pE_QJ9dpVw_9sXB75ySmP7bfQvkewyQ
Message-ID: <CANypQFbJ2B94B88hqgQ8EESfsesM8KSJgDFfpeAR855tq87C3Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] x86/fpu: Check for missing CET_USER xstate component
To: Eric Biggers <ebiggers@kernel.org>
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	Christoph Hellwig <hch@lst.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Kan Liang <kan.liang@linux.intel.com>, Peter Zijlstra <peterz@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Eric Biggers <ebiggers@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=
=A5=E5=91=A8=E6=97=A5 13:12=E5=86=99=E9=81=93=EF=BC=9A
>
> If the CPU enumerates shadow stack support, verify that the CET_USER
> xstate component is also enumerated.  If not, warn and clear
> X86_FEATURE_SHSTK.  Also make X86_FEATURE_USER_SHSTK depend on
> X86_FEATURE_SHSTK so that X86_FEATURE_USER_SHSTK gets cleared as well
> (both here and if XSAVE is later disabled).
>
> Previously, on a buggy CPU or hypervisor that enumerated SHSTK and
> XSAVES without enumerating the CET_USER xstate component,
> X86_FEATURE_USER_SHSTK remained enabled even though XFEATURE_CET_USER
> was absent from the kernel's xstate mask.  An unprivileged process could
> then enable shadow stacks via arch_prctl() and trigger a WARNING in
> get_xsave_addr() (e.g. via ssp_get() during a core dump or ptrace()).
>
> This fixes the warning and allows kernel code to assume that
> X86_FEATURE_USER_SHSTK (or X86_FEATURE_SHSTK) together with
> X86_FEATURE_XSAVES implies XFEATURE_MASK_CET_USER.
>
> Reported-by: Jiaming Zhang <r772577952@gmail.com>
> Closes: https://lore.kernel.org/r/CANypQFbh+s+dORvfGnJ=3DWp-2VDQPCJ7_wFWi=
VkVacdJA_U=3D6Ww@mail.gmail.com
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  arch/x86/kernel/cpu/cpuid-deps.c | 1 +
>  arch/x86/kernel/fpu/xstate.c     | 7 +++++++
>  2 files changed, 8 insertions(+)
>
> diff --git a/arch/x86/kernel/cpu/cpuid-deps.c b/arch/x86/kernel/cpu/cpuid=
-deps.c
> index acbcec394ef16..a1a7b2c1b2f07 100644
> --- a/arch/x86/kernel/cpu/cpuid-deps.c
> +++ b/arch/x86/kernel/cpu/cpuid-deps.c
> @@ -89,6 +89,7 @@ static const struct cpuid_dep cpuid_deps[] =3D {
>         { X86_FEATURE_AMX_BF16,                 X86_FEATURE_AMX_TILE  },
>         { X86_FEATURE_AMX_INT8,                 X86_FEATURE_AMX_TILE  },
>         { X86_FEATURE_SHSTK,                    X86_FEATURE_XSAVES    },
> +       { X86_FEATURE_USER_SHSTK,               X86_FEATURE_SHSTK     },
>         { X86_FEATURE_FRED,                     X86_FEATURE_LKGS      },
>         { X86_FEATURE_SPEC_CTRL_SSBD,           X86_FEATURE_SPEC_CTRL },
>         { X86_FEATURE_LASS,                     X86_FEATURE_SMAP      },
> diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
> index da303714379cd..346aa126e1730 100644
> --- a/arch/x86/kernel/fpu/xstate.c
> +++ b/arch/x86/kernel/fpu/xstate.c
> @@ -861,6 +861,13 @@ void __init fpu__init_system_xstate(unsigned int leg=
acy_size)
>                 }
>         }
>
> +       if (boot_cpu_has(X86_FEATURE_SHSTK) &&
> +           !(fpu_kernel_cfg.max_features & XFEATURE_MASK_CET_USER)) {
> +               pr_err(FW_BUG
> +                      "x86/fpu: Disabling SHSTK support due to missing x=
state feature\n");
> +               setup_clear_cpu_cap(X86_FEATURE_SHSTK);
> +       }
> +
>         if (fpu_kernel_cfg.max_features & XFEATURE_MASK_APX &&
>             fpu_kernel_cfg.max_features & (XFEATURE_MASK_BNDREGS | XFEATU=
RE_MASK_BNDCSR)) {
>                 /*
> --
> 2.56.1
>

After 10 minutes execution with the reproducer, the issue didn't trigger ag=
ain.

Tested-by: Jiaming Zhang <r772577952@gmail.com>
