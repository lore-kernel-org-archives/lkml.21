Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929435;
	b=s1duYI10UWyO8A2x5L2a80hLEIEEpg3NZYMVzXmKl5COBwS0lgYGeW/YxLyN+d0STOuN
	 /rMhrrdZWvB18XQJmmaQsRcBWJpyMjHA44g3yZHumxS2jyiCIkQ3Kou790yzDO/Jgg1ii
	 ogM8L2HRdJe88mAAirQGJsHJq7qEvPCSWtrqfxCsMfqyFgSTjQCUhyYmHNhFvdNCzit6Q
	 s2K43LBJTDMe0LC1Fq10lEMNenoeSGNmL3Kv/pOCCdZPVebjB7044Kc5lAEeY/YIYyZIh
	 N2yJ97hzl5jf5rDLLabROYQ5ZTtaPdQjs2FrcqvYAEDqR0HaC7epJ9D2gJdXFSlKqYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
	b=4LfJFGKH8GTaIQodS1y8iszPFnOStHgG1Nfa9cOF1ff2i4IxoGxhwc3XtN6X0O1xN+aT
	 wQujahVtU/9qHKW+zKC6mu9d9gTGTeJzo3h6WW3XQxMQ9UEntwboEkW0TC0peJbLQaBqR
	 TWP37/0FndCqP2LpBq67rrCmr9wbSWp4QBHYWpjrG4GAb/TecU2b/jaKlKToPWt3h/+UF
	 l+/pnNb+x1V1ED7IWmSz8dgtzzBwRfJveRGWk04nCdXg8f1AF2TP/P2UO9AAH2VQypMNm
	 hkKy9TP9cmgNL6afqFxg2UXvpcWz0rA9mjRfyGjrOkayTU9SFV85TNxRzccNhyKehrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuNA5COE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7E5606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuNA5COE
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50aaad19fbso62586366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:50:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797929434; cv=none;
        d=google.com; s=arc-20260327;
        b=PizkSU9dpSDFYdvitvUnTeqmyLVTv1446Gk3XVr0UK2HygxH3QCnMjCwfP1tTNqfDc
         MB5ve7PTeZGLYRx616uMbOa4aChxya5/XqCl610TJ39mXHcwi/xh+YrdevmO6LnBQvdJ
         PtuCjFRZU/9JXONZctuyvrSwWWdepsTgIo4qXaGztG2My76qb2oergYqCcwg+g6RXau+
         rs28G+zEppupvmcECzQxAyZw5ohtMlxsQkfkF33PuIcrByenlYgVMokHr7WedPJkSmCR
         LPWmhN320VA4/7OZQlTwY01kc9KgxIvBNHeWqgNXAKn2Z2w7S54jncC3papdKpHMjQIV
         pl/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
        fh=VDIua90kOCN4hni1cVRoAG4k3+/PnWr/4kLyh5KAFOw=;
        b=YI2u8fDL518uONZy+hScUhMlVBWa/JINlaZdfPHcl5dCrGiCicL9u8P46UCjU/lwIN
         GCG6BsWlSjp0pTCegQwlsJRPFAeMb86pQfzHY48iV0JjYLsAdubzYvf0oP2G0Psmw1CB
         zyNmlY57/mcLlgiIDU9Wid8V6+D8L3EW8jVkbVCO6BKzdOXKSfU/FbjM/0FoyarZNrop
         AgImGfsZT1yGIgetso49rUD4iDBxrEiSwZW275WsFoRBBzyDQ/2JZSOcvkluIJMGUoTn
         JgplhRp9YX7AqmYZJfbuWh70oZuLRa0SSXaz6lkbiLvDfO4X1jhPIQovVDc8NTtAzhnz
         hLgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929434; x=1798534234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
        b=OuNA5COEm0h6zVA/fXzoitcWlSatsWu3yekMKYD4tyB60zgJSmdB/hhRptpiBS3Wrr
         cwHei2XIifxGXkCNOUnYq3zOT5S3eiU/3/fIomBYEia9PYNtutd3OgLisCLONT61L3Pz
         2tdwGrQrjVaywgE5d7NuqJ8Yc+6fng6pTAadPF7hMiG7uh4bL4eb1GBN8ZET2T7P+DaY
         T1s2La3OC0FE5YOEfuxNL8Au3NxtK4Lrs+1ACTSEb392TWr3rlNULBHNsITxJpLYnbwY
         XW/II1ut6uKIsEuUosZlxsNtxHkhKVjtTyEgeqwiei9FEvdfxMGe3nkwpeTpqOgpdHZ1
         Fo6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929434; x=1798534234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
        b=h3CVBdlNxU26H3DZMDP7o5h1/YQfhFTfOxRgg7LRaXr3GwWmamuQ1YfauRPDtVNNcQ
         XhNn12GAxrta2XlLF2RWhuDHx3gZe4VSxpbOLV5JA9w00wbSi6SvAzkw7S+tk7SMUMr4
         ZQktB2qqbZ5o1OSxJUr2z7cjKLGr8TIK+MLrWP1jDhF9LjQg7k9hupipqBuATnpkPIyZ
         zJyv2lIHAzjClT+sETMKraS2+EMZE4E6hICdqR/+qmvBa30w3rbH+iDqyDZ99KQuuq97
         P1VjwqILXqRt6tVVo+vqJBJ611ijOzJWnVVruu2UWSFbAvlKAimK8ESU2YcrPmEFPisN
         OV0Q==
X-Forwarded-Encrypted: i=1; AL+hErGJ7w+8gBWUCZRIM/DJRAccsudxpBUf/8hO5KfAwftL7vHarMRqkceo5zcgr+1l0yu5FrDkiiGGpWGfqPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuD0ryRyR6YUgLs4ilm8yQ/3LaQ+UoNepNOqPJBPKdnJuO1qu/
	4LDyoZU5ZtZlvZ1J6iwjamBf6u3/8Abou9H4sbs5+LYDdlls/PMJnxHNaCMtSBQJNVdNEZzNoIC
	+vOT4zR5YyWKkq7i8h14wBZLptSdfcis=
X-Gm-Gg: AZFdTZcYkx1+/E3iTTk5BgWP7/MZotes8rb+hTSz+0MHXBnQgdDnRm6ZHZqxQOEQPUn
	2LaYN4uBVPICXl2b2vm/6SxIiTCZjBiY0cODQGkjhlZsKrFS66jzdyi1UUpTNg/AXQxrunjwYHB
	fUoeXxJcbi8c/TlL7T/R1OC1k7jtSaKl+IUe7nK56/r1tRBiUJ503H9vcDrhFXcNP4aZ+nYzXPk
	HIinwL4FibSH02HBn+sfPqq3/zmGMt1wxSaYel69RCYeJlL+wLB7hJ7EE+PtDoPw6Hbcv4gWw89
	J9/qZ3blLy+3aX81K9bw7wpRTnBDxw7PlNsQNFtPsgF7L0qOQAIzBmY6/iUlcMJMLXKnyc7tL0C
	WqcRZkRb+WNfTZo6DHxRCBPz8EOlnVqrNpdMsIG+UFjKhD6uqVUWTee0SWVxdC9Qv0hmO2ZeMhw
	BJMsvtVE2R7sPfUenMVo1eN1CKZkQjdPgyGaB2bdcBBqc=
X-Received: by 2002:a17:907:7294:b0:c57:d086:5360 with SMTP id
 a640c23a62f3a-c59ea829853mr71721266b.28.1797929433626; Tue, 22 Dec 2026
 00:50:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221200901.515739-1-stian@itx.no> <20261222083701-19c53b02-5010-4437-835f-1d43918c5856@linutronix.de>
 <f8233977e60fe2045cd4695d80a7cb01fdea9e07.camel@itx.no>
In-Reply-To: <f8233977e60fe2045cd4695d80a7cb01fdea9e07.camel@itx.no>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 22 Dec 2026 09:50:21 +0100
X-Gm-Features: Aa3M54qAI2W1nJNNpHfqAIuG_0AgaGy9a8RCLjyHgQqFCUXOL5_TUySvjXTPVpo
Message-ID: <CA+=Fv5QhvgtSYJQgnTY0u691kYAnVUL3UjthkPRVCrHyLD-O5Q@mail.gmail.com>
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
To: Stian Halseth <stian@itx.no>
Cc: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	"David S. Miller" <davem@davemloft.net>, Andreas Larsson <andreas@gaisler.com>, 
	Thomas Gleixner <tglx@kernel.org>, Imre Kaloz <kaloz@kernel.org>, sparclinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stian, Thomas,

On Tue, Dec 22, 2026 at 9:43=E2=80=AFAM Stian Halseth <stian@itx.no> wrote:
>
> Hi Thomas,
>
> Thank you for the review!
>
> On Tue, 2026-12-22 at 08:50 +0100, Thomas Wei=C3=9Fschuh wrote:
>
> > Sashiko has some complaints:
> > https://sashiko.dev/#/patchset/20261221200901.515739-1-stian%40itx.no
> >
> > The __flush_dcache_range() would be something for the SPARC maintainers=
.
> > The preemption issue is something for the vDSO core to fix.
>
> Yes, I've replied to the Sashiko complaints here:
> https://sashiko.dev/#/message/d30abd2bb3d572931de9e83b29a49df2db7b9f85.ca=
mel%40itx.no
>
> Suggesting to keep the patch as-is, unless vDSO core or SPARC
> maintainers would like changes. Those might be outside of this patch in
> any case.
>
> >
> > 7.4 is a bad base. The imminent v7.5 changes are not included.
> > It would be better to wait for v7.5-rc1. Or use torvalds/master which a=
t
> > least has the SPARC changes already merged. I looked at the vDSO change=
s
> > and there seems to be no conflict with your patch.
>
> You're absolutely right. I adapted the patch to 7.4 in order to install
> it on my SPARC boxes, but should have used torvalds/master.
> I can confirm that it applies and builds on master.
>
> /Stian

I tried Thomas's suggestion of using __flush_dcache_range() over
sizeof(*vdata) (2304 bytes here) on a Sun Ultra 45 with a 1.6 GHz
UltraSPARC IIIi, one CPU online and HZ=3D100.

I timed about 3000 tick updates per case with %tick on the same
instrumented v7.4 boot. Both timings below are means. The IRQ-off
interval covers the timekeeper lock and includes the flush.

                              Flush       IRQ-off interval
  v3, full 8 KiB page         3.442 us       4.866 us
  __flush_dcache_range()      0.984 us       2.362 us

That's a 71% reduction in flush time. At 100 updates per second,
the flush itself costs about 0.034% of one CPU with v3 and 0.010%
with the range helper.

Stian's reproducer passed on both uninstrumented kernels. I also
checked over 20 million direct vDSO CLOCK_MONOTONIC reads per kernel
against bracketing syscalls, with no errors on either cache colour.

Given the small absolute cost, I'd be happy to see v3 go in as-is.
I'd suggest the range flush as a separate follow-up for Cheetah and
Cheetah+, where the helper invalidates by physical address. On
Spitfire it uses virtual indices and could miss the other alias.

For v3 as posted, please feel free to add

Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus
