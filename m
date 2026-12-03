Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301950;
	b=xUqahB4SX7nFLAtCY8YgLHMUsC0sF35NtLgO8ZoEmzoXc8sa2l1s1qs95vaXK9oSsPLj
	 hNJSr7glaSPYhESn7IHEy+Ha9nNa5WpYaC7C0hlL3rvrD82e/za5XRorflj3qGcck8icc
	 EA0IlfBwyCXzgyA7jTN/pu/CmzLR78CYBlIyt1mQTESt9EOkNn2Quqnyv7vgU3YMKPRq9
	 C9zY94HQi39FMn8p2npLsBaLcVa6bD9gOJuJPUGOleyK9SyHQsx4na6bLIhxl2xrsxVlk
	 SahZTTXiUGXA/VGwKRzjkdBvmkAMmwLwdXCEgfoDjmecvq+IH+RXcND9p8X/grpdOSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
	b=B7SP6U3ShRy04y2LSgsXBFTwYiFGJLnfUFPnRf5o4g/7hs3leU6Indt8SYz5O3icYA/f
	 8DaWqnhpTBGC+jCbzn+3FrG5q2GGpRw7JIMqkYLitmYvfIH/qdF4n1D1/SKalpSuFZ0hD
	 CdaIpKETu1VgRxC9b3bGDvTVMwaeTkLXzasxQBSaKzojfGLpRS4gMTposCASu36ddJeMv
	 9Oq8boodqo/BauMcysS5vvTCd5tsQr7R1aGGiuqAYQGCsi3E+ILzHABm6EPOZgaasU+Q2
	 kQOYw8YzKoTbMDXm0VyyRb1TjBTnsf116htlj1RIQfEo4KjWTPfYDy8aZ9ZieGYlsbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lLSGcWcu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6621F606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6621F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lLSGcWcu
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71bec1453ddso84047eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301948; cv=none;
        d=google.com; s=arc-20260327;
        b=ch8dOX2QG7hKkvtfLT+y18Xc7m7+0cW5pxIp/YhBxxqgulId1sRMm2vx1bcXlnYqhB
         uN77Z+mpSTum02NQKwRBkrsccAQEGGynQd+z5bifWDukAMW9xt39jROtY7ABqwkY3x9A
         mZmXNrgGwkgN6xTjwV4/HCk9Bh6RwUbAZNhPZqQZXl4wvyNxZlyGlZiN93BV7T2l0WXr
         wOp7NL3NxfeDnu64GOZNQVwWBx5fUdBA8//opGld6kb/VSwuOhVBKDJaF/B8WpsnEyhI
         TnU2bs0L5OePkHGVbESFWyHfxsrR9Z4Ns5iH0HYOJGE8Xe9qQNjrtWZwoKtCZMpzPz0S
         j0OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        fh=rI/Es5GHCk8roGDUurtGnGsV621ZBfyNGqJWuVKBhYc=;
        b=bP5ZEti4LkQu1QOGwGgcCWho6cvaPi+KgCyklPwaylhYgcFMG/PSOW8kIeWPPimKJu
         CHSwlcYHV9zVzYmcvb87141Uq6D13sKmm3ftnrOsKznUIq15rX4JY6E52RrlEL3xWEvF
         7rReXinohtURMM62asAROJTY0UgdYjTVkbjgRKzshyb31IgyiRWzVFOpcy/U7aquN4LU
         1kFtAF+vBUBQckHEmKPLWNB8a6glDj2VAShcmfNi0epnPjSutXHWVeRBac3yQhpfkD8m
         CogRjjgR/pJ0V4s71kAQgq/hTQOb+zrsUA636PP5yVGTCL74v8n0q3X+/nRgy9chkfY1
         QVVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301948; x=1796906748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=lLSGcWcun3B587t6S1Xl/w5A0rQyxd2uTu4dklnO7rqA89QlyoQp76dV5LrLPa0HTK
         42CsAU8SZ9hoDZQadrnLxAhmDGRt1xCuALM9xda4VBBhd8j/3OuR83OPzYY3onyak69V
         HvlwGlhzbnak6JW9++eMDJDkXbT41DXa8Ikh7v6XPHd/EqISPZaM8mVZ4Z5tmbdfCY36
         MoTNCUW4H0IMwxsTCfGGoOs/RGasw7g24FrQXkc3zJpsPGZVaAhuVBWNA+UkyxYq1CoH
         NYhWcKpqqSA0YJVE79bpzYUGi6ou22L7RsDyUKAH8pUsCdsEGP9kzw6cg9MeAdoszQF5
         IQLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301948; x=1796906748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=PKg3vele3htKHDe4CQ8JOm+ybc9MG+RhvCJ8/KuEkw9nCtttl7ePS+6uXN19/Eikva
         hn3ZTcqvoIopsUL6isH1DGDR0TcbwMsWZY2ASxGsat1u55MtOxQLVQfiqFVSCIfwsdgA
         oQseXposga4q4+ko8iksHmGtKyl5Fk0F6tYIdUA+7Jm9yt9rV4WtIorh1mbkTfrmgFsu
         ceQMe6dqwibh2zktDumcSNvO8u3zEZCZwKKZnMWrVu9/A3Tj29xrMid4Cta+OIBXUbx3
         CuQr5y6+kX9fTEwQgFHw5DIVtL52SsUI4wcNJTGOTXm6IUwyYApgO32zKjAuK7PDdnh8
         zP7g==
X-Forwarded-Encrypted: i=1; AL+hErGWKVBQzE2HHL4PBqgOtErgyHD59C1X6jb6nSc8EOCQKwLu7zRTbg/nIsMJFvpO7qcngNpEweiTa07453I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a0ky6MSKT2gVnl9RnKfS0u0iQNxDAHyfObpA738Xh5+K9c64n
	MIqoedu2f3Sg1CyX3N0ujwef4GPomfTjdQHQQ+/JgcyQ03z2ckhbs4w/oZdnEnYuarkL8dmwAr4
	hCnDf6Z7TqOR+7Ogsc26l6Qkpsh9I3OGdY8P70RK7hw==
X-Gm-Gg: AZFdTZffK2HiXdLZLbx9kEds909Wbum+LDX/2hXmY1lDAaI/cpENidEgm2KBiOgllZv
	g+R88T2Oqqg94hn/J5oVzrTqSBBeLJ2oATrENYqN4peX8CBhigInpyK4pVNhZ4eEuSvlDAIoU0s
	yZLdTCrPAE+vNv/vNI+kROmlmB3spde4tPE8UL3o1SxJ3iFiWN0y5jy+HQnXNZTh36RwRhMePrm
	jc6vm0XbHCkx3g6NswzfvMUqey2pvmup0HfJ1GMMHtx/H+EesKx5LD9oBN+tJSki4i6J1HBBhP4
	GD3IKR6n6zO4ZSCk6Wm49s/A7yAoxfPBgeLganisMMF8WBvwMOYY+XG1IawE+01C0CBh39hbT4I
	xmKJXwKiftJYxn7cP7LARFtZeLQSHJC8rW3Rhj3hP5uB1
X-Received: by 2002:a05:6820:3284:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-71b39404b4dmr33133352eaf.14.1796301948128; Thu, 03 Dec 2026
 04:45:48 -0800 (PST)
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
 <20261112104149.38589-6-cuiyunhui@bytedance.com> <20261112120928.24145d44@pumpkin>
In-Reply-To: <20261112120928.24145d44@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:45:32 +0800
X-Gm-Features: Aa3M54plKhhYTVJv5jmYIaYHbKPbZrSy2_OlDe_1GLCODGHVOQ5_d20XSOtwK04
Message-ID: <CAEEQ3w=cKqHnV_dntSLMMBBhB-n88YwmybK-KMFx17JNbBhUrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 5/9] riscv: implement preemptible
 this_cpu add_return operations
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

On Thu, Nov 12, 2026 at 8:09=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:45 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > Apply the recoverable per-CPU address handling to add-return operations=
.
> >
> > Native-width AMOs return the old value, so derive the new value require=
d
> > by the percpu API from the operand. Use Zabha for subword operations wh=
en
> > available, or a masked LR/SC sequence that returns the updated field.
>
> I can't help feeling that some of this code is the same as that for
> normal atomic accesses.
> Can they me merged?

In next version, this_cpu_add() and this_cpu_add_return() share the same
implementation, and exchange reuses the common AMO helper where
available. The exchange LR/SC fallback and the compare-exchange
sequences stay separate.

Thanks,
Yunhui

>
> David
