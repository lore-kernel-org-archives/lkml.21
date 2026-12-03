Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279847;
	b=p/Vl0LrRxP7Nfa7SbhtFkAPrHT5J7QhgCh1pZvQp131MrKb5awS29tvdGd+lC6afXdd7
	 MMWRP/Hi7rFKUpDnYZndKXGV+06s/rldcDxfGsikYJFyjSme8/LFo7E1JNT/COaht3FIe
	 UzBdZQCWHNZ8O3pnD1ckuAfCODVHAQ6kmkEvtfGe1t3ivoVm4W+rt4nafjC3naIVp8Uyp
	 BU63Czq6z/UfoV1lgrnOPAVASf8GuDhr8jDn58hu07JtI8beBh5059hg4ZJKEOpyn7Vqs
	 QjeRFT5cuHfDZ/BVRZK7XjfVQKLlHd5kl97DIMzaOoy677KbuoJ5JOCNJdOX3cG+Jfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
	b=ccI56H5FlYLqlFgbCiwxA5MysHugwlDfEc3oMCTsw+mcNvk0/BCKZ2LSr6hStmT5lYqb
	 wEojSsmuj4sFQlbKN2s84MmZ/tquOB8b+AmTDQOLS5W3jjDnCiinpb0cVZ9YMeYreDHb2
	 no1637DD/+T6ID/Ip3ktJprWtKMpVlvsXxyAnziF60OTt7+usvn33S5JE5YzGjXpynHj7
	 mVdMwe8Kt5XClF/E4Ac27vGZ4nQ3xkiUcInqnb6LYTquuJWJljNrnYS+YjOKUvFiXT8B9
	 DK4JRJmSuWKGQgiYBbiNdIsrQeyhMtoC2qu38rD0xuF/ieb1V55cCSF3tDk+Ut6bK2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBvyjekj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D11606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D11606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBvyjekj
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c35262674so101533241cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:37:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796279846; cv=none;
        d=google.com; s=arc-20260327;
        b=MSh9rky0ukWJMxWjiHasr1x3jMPV/OGMlR5RG4gy5W7uTdoqwXE3FEIDam8zCiKDE6
         sD9d7OUphdYkJQnj/HKaY5E/sGIPJcJ/mXNeYnoJfnSpQzF/RDv6eFNB+SU8uBLMYjbX
         G7Fu777/mJXufa7/JkMpeQlA1QZQ6xfdmbFhLpRZm9aYQV38FGPxMnRZV0z5/lbteQRP
         ecOlH3LLjv4AnB+JKOEMg1hdk5FXU8KZRAeNFzFAgLGpAUw0vcYzHnCEA1OtqF7huKEG
         xGIXkKK5WwgbNRTYAinfqirx5VBkiIKcs+YEvfjLxckEzv31MrqxqLxktfxrPYp5aqe4
         f8wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
        fh=SkgLTKnyc8eINiruWuLOITY/JUw5hVT2BDhy/J4CziI=;
        b=H3qHXSJlm1M8JWGqqHj3dw6kMhLufANbUoPVBCuMMSWy340RVilr/ECADNR0kD2AJ0
         Pn8HrKn3cqqRpTCP3tfEFPln1Zth9jHnCBhiSqChcU7pgJLRZ6D3AElxJ/MMgF7JXODQ
         pMzPjFcFVTI0G7cyt6kC2rhCXZuQPCPiTH08lWaM9FXw1U9jssYTV4+kN1ClssZXx3q4
         XebIs1TCJ3yPKPYBJz/iZ6EL38eVEutX8Gfr1e6NN8xNRarICDDCMwpIoThtqxPt1vJb
         aCQ3A4VrbQacT3HGaf/PRp7lv6QmlZZruI5OOOXvcbPG1P+2yaglCNcHQdZmxAdKYBQ4
         Avow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279846; x=1796884646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
        b=eBvyjekjKLQpTOlZFR/6lsLzOzdgujc0MqgohP1eObTC8BEuTm5t3BRN0iE9xinU0S
         +IGK6SuDufvWStQOf6J3vdK8c8bB7oKdhyCWMc6BUksvtBY6brcNrM67JaRTiqZFiENh
         pCQxZXqETJvXinXO+uEKcRxxNu/fOScG9Hh7Vb2EtkxbZQq0/BN1ahjOuwZrNHRnhTov
         3QS9TMOfzKIkRDCfdWWuJllXK4bZCrA2Ver0edeei5Xrewcx+tYXuJ8l60T7FQoZWYU2
         9WoVyL5JIhapMP7+tJack4j5p28QOZzpaa84T7VhjXWnC4w2/gDSgMcAd46DN75OZTGm
         h+fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279846; x=1796884646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
        b=1bF7pfKBixdiJf1xYEePyCTz2Mk8OHc+aWoYYhB/siSRfIi+XduhrtJwZ9pBc1iglu
         3qhZ2g9hu073EyUCu7ghqOXf5JBSV4xiHmT1ae97KHzVaQNFUl01WZrusOtVlognUJiR
         8Bj49voi1rd19pp4I89vbWfh4Qvb/xQ+FcNyPS2dMjsd+F7XYx0xSw4jRnUzPWcMeHA4
         1viEaFvYvVjFZcUu5CAw8/L6mese9mfS0B4GV+6E1eefMF6aPsnYO2SEI1uo6oNiBXSR
         w1JIaHPVkv7aKkW3F/REeW/bkeW9LF0r6UdJwIRp53PYcorORImismq4PVD4+sAgOTIp
         XeDw==
X-Forwarded-Encrypted: i=1; AL+hErEjnmnOUrWkpsZ+VcFDAsgb84ZAZDfgBP+1nhBRotgaCFJaEywq3exuj06NzEgzyPmSsZAfr8wN/fRtFF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CVJGhZqCv6N6T5mv43H4bo1EWX+cvmW/gI9avqxmLYPazMglx
	tNNmSZ1DvFHUAbCdO/yKpAR3qc62pAn36BpiYjZSJi6IQpsDvOFJeH74J1sNa6L4W4uCRS25f38
	hHOewFtUztXW3Udy8aJwun6bS77rzGQ6AjsNuoeM=
X-Gm-Gg: AZFdTZeEPGTXC8e5ieM5kJ2YwrK6LVRFl/JunGoz31n0gbwY9lD15OhBDzIfMCxfCOp
	OTlMEkZGiLHqtF5Qs9AuguX+ryWG7A0guMT32dGDXPdXSnvRl17wP/e+am1gY01JhcMp/GCNAgq
	E3Hje/qkJEmBAJEeCHDUo3gMjpf2ryGF6RAQKej86CBQbA4RPFl/Ruu3IlHZD/qsO8o1WMMHXjB
	DfY05kYy4OiKNrSLjVvhNHxT/3jmyx7xik/pVdT4+a/tzWfWh8NDBnvIVAWPRf/nZdLJxP3eJlr
	ABKO5RNvFrJUmBiMXexzvPDu+UzuAhWnMlq/6JSm4hx/vUizDG3+LaDyatKO5vh+6ptip0La33w
	ntltzAnhcDbmQUY/n/hrDIzHIV+d0o4v6NPeuNBmy5/6qKlxVIjXz0Hy4lQ==
X-Received: by 2002:ac8:59d4:0:b0:533:3af3:43b9 with SMTP id
 d75a77b69052e-55d76a1c9a7mr861084331cf.44.1796279845075; Wed, 02 Dec 2026
 22:37:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com> <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org>
In-Reply-To: <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org>
From: Artem Novak <artem122novak@gmail.com>
Date: Thu, 3 Dec 2026 00:37:14 -0600
X-Gm-Features: Aa3M54reuqYRDo849XFLwilL_3fBO2C8uqb6PukJ2FmfHAkLs5anDtPcN0sxb8w
Message-ID: <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Finn Thain <fthain@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Wed, Dec 2, 2026 at 5:38=E2=80=AFPM Finn Thain <fthain@linux-m68k.org> w=
rote:
> With which bootloader did you test your patch? How shall reviewers test
> it?

I tested the decompressed kernel under QEMU,
but I haven't tested a bootloader loading the Zstandard compressed
image directly.

Regarding the reviewers part, I will provide steps on how to verify
the target in the v2.
Also how am I going to reach out to them?

> A compression level of 19 would be infeasible on m68k hardware as it's to=
o
> expensive to uncompress it. Compared to level 1, level 19 costs about 30x
> the CPU time (measured on this IA32 laptop, with huge caches relative to
> 68040).
>
> Recall that any bootloader needs sufficient RAM for the dictionary, the
> uncomressed kernel image, plus an initrd, as well as whatever overhead is
> imposed by the loader operating system. So your code probably won't work
> on small systems (anything with less than about 32 MB of memory).
>
> $ f=3Dvmlinux ; zstd -1 -c < $f | ( time zstd -M1M -dc ) | cmp - $f
>
> real    0m0.089s
> user    0m0.037s
> sys     0m0.000s
> $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M8M -dc ) | cmp - $f
>
> real    0m2.835s
> user    0m0.049s
> sys     0m0.005s
> $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M7M -dc ) | cmp - $f
> /*stdin*\ : Decoding error (36) : Frame requires too much memory for deco=
ding
> /*stdin*\ : Window size larger than maximum : 8388608 > 7340032
> /*stdin*\ : Use --long=3D23 or --memory=3D8MB
>
> real    0m1.404s
> user    0m0.002s
> sys     0m0.000s
> cmp: EOF on '-' which is empty
> $

Oh I see. I'll revise the patch to v2 in a day or so.
Also one more thing: does your testing laptop have i386 instructions
or familiar?

Thanks
Artem.

>
>
> On Wed, 2 Dec 2026, Artem Novak wrote:
>
> > Add an optional vmlinux.zst target for building Zstandard-compressed
> > m68k kernel images.
> >
> > Follow the existing vmlinux.gz and vmlinux.bz2 targets, including
> > stripping vmlinux when CONFIG_KGDB is disabled, and add the
> > generated artifact to CLEAN_FILES.
> >
> > Signed-off-by: Artem Novak <artem122novak@gmail.com>
>
>
> > ---
> >  arch/m68k/Makefile | 13 ++++++++++++-
> >  1 file changed, 12 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/m68k/Makefile b/arch/m68k/Makefile
> > index 0abcf994ce55..27086950e7ae 100644
> > --- a/arch/m68k/Makefile
> > +++ b/arch/m68k/Makefile
> > @@ -124,7 +124,18 @@ else
> >       $(KBZIP2) -1c vmlinux >vmlinux.bz2
> >  endif
> >
> > -CLEAN_FILES +=3D vmlinux.gz vmlinux.bz2
> > +vmlinux.zst: vmlinux
> > +
> > +ifndef CONFIG_KGDB
> > +     cp vmlinux vmlinux.tmp
> > +     $(STRIP) vmlinux.tmp
> > +     $(ZSTD) -19 -c vmlinux.tmp >vmlinux.zst
> > +     rm vmlinux.tmp
> > +else
> > +     $(ZSTD) -19 -c vmlinux >vmlinux.zst
>
