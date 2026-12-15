Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334973;
	b=PmMmYzlOgmOM0pUh4q9K1848vygFY7p8MIlHIjYTbWzxyPq6NpOXKdPcCttDeVUwD2Qc
	 IxT417TY9i5XMMu0At2T54EsRSXaw4OUQTpdYafS/IcUhzWkI6Q24qFANog6XX90a62Mq
	 J6uCDkw5z4z24mYzpu+gF7ojrA+EXE+RgEKfe8aG8Lxtf63oPsQoN6dLDKHe6xLi8ZrMe
	 xCl6EjRZSr2JJTUSaJugv1IhloHNLQqlMhmZyJc1cR8DeNDgClI8v2byJO2K5EIg1hmCn
	 E9/pGXCO1ck00xwtxZFfBPdIYIx/SoDwHpwTno767OdkHfaoTKB0InWQMcvleVpLaZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
	b=ymi1IiNY4MLZhqpOkur9SuKbdx2iIb4Ej8w9VTHY3hl3YzU54wCaCyz273Ge/oPB++ul
	 aYXuMcjN4lZVSGCAXl7duPWN8E5lsA/i74A2Qq5ZQyN2YhQi3G+fss2qy8Msn4GtdyrLA
	 0T9i2nOzdI2UmIQv+HcVmTP77c7vdKeV4CA5iMBZV60/z68uRbWRzlZQa/IzZOYDnLDXR
	 nj+zRCHe+UKnFfCVzfFOtvUQi870a3qtge6W3xhTDIB4MWddCg2IoKVfj4VyUJh0XhcFs
	 4Ka24Q1BnHCZslKJpdgnlNtcXLeu3TLvN5WmP3f6lO7CNeckkBVE8yI/Kx6yT3Mf5zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ODpfkNL3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39679606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39679606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ODpfkNL3
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so862407eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797334972; cv=none;
        d=google.com; s=arc-20260327;
        b=ep4JiVxG56aZGSdWC/dD2LmnKUON3IiwYEyQRcOer3LmzCPDa5euJtqocH2D6L2w0D
         1vSxQt3kKqEtTbt4HF23XkKF7oPsBTk8YoBOQsMN/fi2KSRN/d7KtXxQV6lK5gzpEHcW
         1GFBxfXqaNVGBMNf3j6sCEkO0h2m1MtcSUnv9JBEnlAjfcq/bs+yCv7X3wJD/uoUvoZe
         YaqfzpSOXvslFR6CaLztBdYTCahmUdGFkZguk6HI8/Ou3Aew7WQ/FlJcSIS0txvEXAsb
         JL63uS45Wr7ORIrElMn0jbvUUsnBHNFOaiaT2L+I0l6jJOKssf7waYwz0TpesQTJFFtY
         GKqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        fh=JS0V/M5PKwlVO3ffs+ukl0noVzr1m2CGHNWFFQsYLcM=;
        b=ezFpDgKuLXK0dXHvDO1eL64DenrTTJuv6JKJ61RP8lSXInCW1SXCxwDqiuBXV/m5Hh
         z3V2OPjMkr5tDj9P3ecqUlxMv8lIVTleqvdU5n6wsev6jQUaJRUs5W5M7jkcoiU0jhL7
         GR+4/eSXXBCrqfdcTMvIjinMODw3laeByEHea1rs/p+k2BDeJA8NbfnYYNec/81v8leS
         MINegSAsehFbV1hkHv7clg5Dv7+bRy7s66rYKbEH+RztGou+WFm1O45FUnadYXRizpeC
         5pBI2qgEltAkuTiCxglUsAKkE3i6tkRmDSgnSEscu0JqRXDbOm96jMZ8yJ9r5f+oeXfX
         MKzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797334972; x=1797939772; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        b=ODpfkNL3J6rlN1mKSaLvQKh0XGOBmgyrYtOmEzQJ79oILuKybFL1yBl/jS/TGWhAH4
         EMmJ6OjHTaUZN6ct1o5jjPVdKyjQ7pKO7BNlSJZrMNlsklbSvNcy4j4apLFcWYhFEX+F
         tlUdatSDXP+EjpIe0sz3QtjvkKPokBhIVunW0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334972; x=1797939772;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HpS3LTUaoISiK6sjSlGJNf5Q719W0CK795s5VhxEDn0=;
        b=Igi6gjVNQw7/Q7qJtSaFlMDev+ZYYFfxxY8FkcZUvMjCL7NAPc+RoMt8UXfizro+nJ
         fkXuqCEmPaz36bDgJPKUFIxSwuiWfZ6LKrr2jBVN5L+l70ckV0QM5lpi6cs679j2JuiF
         7Sm6L7l8Kd+bRTrkd9d0xcvMW6BliEqASkqnPP/iCR1hyO/qnnBEJJiw7qApXRhmV7/r
         0Y6Q/g9iRpOwWqvrZMGnokdImtC7noG7qWnyezoYB781jv7H/czHwN6zopK7aTqL31rh
         jgkcrE71w7pFDJFJ2YkWRdvA0/yArEgf4QmbkgGHdUCD6BQOX9h2B0N219It35a2sVku
         9t9g==
X-Forwarded-Encrypted: i=1; AL+hErErFVEz37ijI/FGhqvmpHiF5B7WboGO8mnA7YSdu+xJrwiMmImuxDybRGZlldtGh/CxWvBvL39E3l72aao=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJfvVJu6CZrC4DRKo431oqdCPH30Z+Wx1whk1ZvyYr94373L3m
	kNR9Rutd/tR82BIeRF+h5DaUSo3Lad6Rcp+hl2ac1c+4pBE4RYoi2I3iH6K+R5JtMs5VJXIuW0l
	Iv3g7yL9v6AQrqCS03t6yGfRVtNejlGS42BUKL3veM1jfbxsjYjUe2N8=
X-Gm-Gg: AZFdTZfvEl3FHvwWeJ4NZPGRTRbgNEjCslYUSsLlynvm8fK/jvRnSIc2QK0s+bsJYTH
	sAsFEttHJm/hAJM/XvN5ijAUZ4d4NnFk0Y4UdKhXnlkOrnq2BMZPHc0F8Z04bVgIdRhPQN2s4Qj
	A5JHm9s3r3xj+1IIskPi/0UxR6ppSUNOQfSaBz80IsYsLUVVrwxDoM6hBjPk5K7GIyzgMWPajmj
	S/q2z/29ge/9nEUS3Viwj1M5q2niNJED0w1RZie+KXnC7qzMCfvw66YbZnyzmUg7pmUxLQ87HZM
	xATVUsvXX/lHaqrijqV0RWB93fn144h4wJskRC9rLuvwBBvqJdBST/smDI4hIA61Z/a1gnraeU+
	xibpeTdtfPLazPjzrV7AgnDLRxIakcpp7Amrw2eOQqUg3V6G9Hi9b48z8GJWP
X-Received: by 2002:a05:7301:9c95:b0:387:13e7:d0bf with SMTP id
 5a478bee46e88-389fc9245eamr10255762eec.12.1797334972038; Tue, 15 Dec 2026
 03:42:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-kbug-l2821-v1-1-d860f6573661@gmail.com>
In-Reply-To: <20261215-kbug-l2821-v1-1-d860f6573661@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 15 Dec 2026 20:42:40 +0900
X-Gm-Features: Aa3M54qiR7FeTzae3oVYLBBgWtBWaRm1Jj5LJLyitpJcRhbT_6W-xfdc241PHeo
Message-ID: <CAFr9PXmJbtHC_q=-b8JGrJUh-8rZ9WW2fLT5TnVguWOQd5jU6Q@mail.gmail.com>
Subject: Re: [PATCH] m68k: Bound the frame format index in mangle_kernel_stack()
To: anhnh.4work@gmail.com
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

On Tue, 15 Dec 2026 at 16:51, Anh Nguyen Hoang via B4 Relay
<devnull+anhnh.4work.gmail.com@kernel.org> wrote:
>
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>
> rt_sigreturn passes the 32-bit uc_formatvec from the user's ucontext to
> mangle_kernel_stack(), which uses formatvec >> 12 unmasked as an index
> into the 16-entry frame_size_change[]. regs->format only keeps the low
> 4 bits, so a small positive value read from outside the table moves the
> kernel stack by an amount that does not match the frame format being
> returned through, corrupting the kernel stack, while a larger value
> triggers a usercopy buffer overflow warning.

I have a few patches like this in my pile of patches. There is a
really nice one where the LLM was able to work out how to write to
kernel memory from user space.
I'm working through the changes to make sure the fixes are correct and
don't cause regressions.
QEMU doesn't quite match the hardware in some parts so testing just on
QEMU isn't enough really.

Cheers,

Daniel
