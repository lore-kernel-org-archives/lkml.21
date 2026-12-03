Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301456;
	b=PAjZmrE1L3HBDCPPPZx3AQzpPvZMESWDTJpv6uXKA8Aunro0GGYOSB3S9Qf7RHej/j6c
	 5ycUUR/OBgV0G4RDPY+cEpphzIbTYBeW4IXBgneHPOwsHHvhDmkoIskQ7JKIBKvJo3fpk
	 1dxAS0g+j37SIV97cJqISVJAnZOvvd13X73wjXwr+fNc6Q9hffasH7UiuE0oPeEBM243v
	 7Am2dbLsvF9g15FdLC1oDdQZr4hWa3cfxV8DB09/CwfmgugqHKl4jAESrn/bmA25BlbV+
	 OogPT/n1a5GmZQ6Z4Z75MXKUm62dTj+wyIFE/dClUsEZZmaSxSu+1my2Te7fEyUA1+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
	b=RnRK1ZB8FZwFYLYy6uFM6FvNf7HvWOzTFeBjTINK0b99wa53oOvkqyhibG5r4rk5L5CC
	 yZAROix8neEyZFdCu8UCxZU/wuQhUhi9tCzJNSN2rmArn/ktw8gEeJYupgWaQzXffCF+W
	 YJjgl71zayqM9sc4ufYWcsp6cC+1czBz2yPCN6GKkcofaWKmgZlTXG2cnU9ZHMlxCzwh6
	 nnNo+ClmNqKahdrPK3efmvwn2VpGbp8HPR+uPfK404gAzTRXKInZkF17gV3WksLGmVju5
	 wSBcZ0j2VtcAqP6812eR2KcMf4OZQINYsHlWp7ONeO7R3wEW+oFAs+s9KDLa1ucp2Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Erudtu1E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245AC606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245AC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Erudtu1E
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ac798b8bbso8429019eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:37:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301455; cv=none;
        d=google.com; s=arc-20260327;
        b=fNNhaZm2FK7Gl6TfBUgu9qpZOMyZ/eqECbEqd2ebvX6xsyBd8pjYzYMF4jLCy7oBJJ
         v4dIk2shxA2P0em3+ec3jcU7uh3DSao7ooukT5rNEFY70rcjegPWPKSWyc4Q+gmdxgNe
         d1wPK45j/jKA2va8HRoE8Vp4Ac+4rUAKEz12Tw4qdgZZOrZ0JUcSwOAZ4DKp52J8uEMg
         WFhx6RFdol5so3XzvKoZN78rT0VIzMC1qjoIsnsiKtqIMBWFTKLD9EZu5yl3HRRJ4RBO
         HoNEnQd2XUQ1gA8A1IT4e675g8JYOac1uPh6FbTaahx/eu7IcqTRbJ5kFOF8dxx1mrE5
         m8iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        fh=8w/jRjOsa5xHs1/zfwni+JL7yRKS6eVkd9uejx9cdL4=;
        b=cCd2n3BuiAZt589PgR6dVj3pFGoGJNH3h1ux/9k4cFL9h1n2k9a2HU6rwCcp3iVQbC
         D9JiM/sAL6WQ0x6PjLSHgpQfRxoFIgHEsyyGpp7AO8njH9NZMJTcCTBVyWJv7c0BeBKh
         ntG5syz7CTq4b/rxymQnHyTRNp/50Zduc3qxhN11PPs6DGUopmGbrSKr5J/S4zW+c7An
         1zMEcGEBiNjQPmPPsgWywgu2+byN7WLRFO7R5omPeVvy2HHP5k8xMqhdLdBkpOvKzqZX
         rRnIvBu5Zt/gCPhlM7VotcRTSqy9D5iil0YHFQ6+g/MuiRvSwRDcEIJHW7XrhC6XS3Hr
         SAag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301455; x=1796906255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=Erudtu1EMx6ehAaAi3Mst2vww2YSBfl9DOiG8E0a6YQMMXsQ/kiq25MhzJqijvzc6/
         iiYe8gkVf1enN7N5yazdRuEZAsM+9xsACb3Cs8qcnLohEF4qdIXwBEDaD0A2xhGsfxnD
         Xjym2PrH+/cSpt+DPnOVhdxEX+ziQt50FUKAcwp/sCZgv5N2K98hTNMyu8m1LiHWs91L
         12nRyiZHbI9993+YeAuqiJef5kwJUsIlJ3jWcyQ/ivHEA49pmyZcnODQqnpdzhVVJlQU
         b8SMWyxBfGRnWNSesILlyIBaj4GbGAEBa56AVWII5GbIIuigVjfbH+kjfsVdBMQ6XJm4
         e2Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301455; x=1796906255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=ny9lEm5PwJsEV/S53rEvytZpf228HWutenQz0R/mJCOu9I/C+j7DmLTBdcqFx0hGjC
         7rkfVrrvUf1TmEZ5+3pwFz8irN5poK3AJlJEmP6FQyX35HAQFVczfQoZ7uhJJP+6Sf+I
         2AexxDfF18xYJkcDbWi3BFVvIZ5EV4pdD7recgQXOphhBeS+ktV+VCt8QZraxX7NoFhn
         wlF8EA3i5h1mYmWt8cEUN/HiESSK105t4AU0EJv3bBimhE/Er4sJQjnlI8u+hKobUVRP
         5hUgNikVlUVzFEg1cIvn7B2Zxvofpk4Y6MTrjpzpxFRcgOF8w0BP5zxJeU2+eStYXMYh
         jzXg==
X-Forwarded-Encrypted: i=1; AL+hErG+Nmfn67RDguCD07tsUZPqFDSGZ8LTUEpzoS27Il4HYmrR7UjcTqm0WPePsGRk/LRF+URb1QxxgzMOdSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r5HyMTjR5KcIycQ64byOZV+hHQE2xRqvjWepGxdbqY5KeaVnc
	XVNd2HMPVHt8BPcDgAFBVck2W8jQm9VzhAFYpDluTFFT6qwP/fvPX/TjTZwZjcoiTjIZ6T1U/dI
	QD9uu3zWuW7S6zE3dsRcwNo8Yi/hhIkwoik4yuFeSig==
X-Gm-Gg: AZFdTZe4t0cXcE1a9ivHAxf44FSZHiP/y23DSV8ArP+dyAgxn3EtTqtslThoDyL3x00
	k7hUx8iSoBdTgDFH/Hw9tgHJRyYGB3skMgPR1L3nydLb4wOf+H3iJwpBokoacjve7WAwyJvSP4Q
	ovWO85S8kt7Mu2sZIHxm8cxoxcEXo0pVHI4FG9nHgrM8KVH8lQDjrZNcwhJQqpbiV7WsYOFW+Hp
	vIdD7LIySNeMZ5kx0OyQbLmXh1xNCQ4NoH6hGyc28aY7LELXenxTAVSXMa1yQcPMbsx47u2rEBf
	bMQuwLK72AOTuLpexlpths4XPxpfAtYH4LZrRG/76wLL2wB2zwoUQmqzNyc5GFr70+YIbiAldwE
	Wt5OJiuqHBED0cMIDjQRhq4eVplgXN0PW/EtAuS/jlALv
X-Received: by 2002:a05:6820:a510:10b0:6f7:b0e0:63c3 with SMTP id
 006d021491bc7-71b3963c8fcmr25482186eaf.86.1796301454887; Thu, 03 Dec 2026
 04:37:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-3-cuiyunhui@bytedance.com> <20261112120248.5c8265e2@pumpkin>
In-Reply-To: <20261112120248.5c8265e2@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:37:19 +0800
X-Gm-Features: Aa3M54qbBZk71V83Jj3YVDOw8hblWK5Kf0VurdnZnLULpdPhuRXCkt7qI3V89hI
Message-ID: <CAEEQ3wkJijB8uV-i92ek6vaZZ4TTfpbUYJbSqx-=m-NPaNTeHg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 2/9] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Thu, Nov 12, 2026 at 8:03=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:42 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > +/*
> > + * Mark a region where the per-CPU offset and address registers may ne=
ed to
> > + * be rewritten by exception return after migration.  The three regist=
ers
> > + * must remain distinct for the whole region.
> > + */
> > +#define __PCPU_GPRS_BEGIN                                            \
> > +     __DEFINE_ASM_GPR_NUMS                                           \
> > +     __PCPU_GPRS_ASSERT_DISTINCT                                     \
> > +     "li %[off], " __PCPU_GPRS_VALUE "\n"                            \
> > +     "sh %[off], %[gprs]\n"                                          \
> > +     REG_L " %[off], %[pcpu_offset]\n"                               \
> > +     "add %[addr], %[pcp], %[off]\n"
> > +
> > +#define __PCPU_GPRS_END                                               =
       \
> > +     "sh zero, %[gprs]\n"
>
> Those are quite nasty with all the hidden variable names.
> It wouldn't do any harm to pass the names though.

Thanks for the suggestion, David. I'll update this in the next revision.

Thanks,
Yunhui

>
> David
