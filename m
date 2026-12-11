Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001237;
	b=5mSoWxfjlaSRo2hjAfJbidBLK6RxVMTAOeo3fAvpFhNLjqUpgudRwMP9DJiJZTxssyn9
	 7FErEJjSKQ813MVoGpLUq06WeopBBt43wNNL7HUuP/z7B31gDPKXpeGGERC49HziiPWSX
	 roLrI3kdjlcsEij5WUClvSk3+ltRQrtPFcUsrJV308Ewhxl/FKkh+leXplWjYefkhCgOe
	 kco+VLiI1p8b5KKDfyBfuRHFkXUfyua6tENbyQ1suQZlLh1YntlB81jP9B+cv4Sm2jl+T
	 pqi8Jfa7+kSLXbOpcSAkOuPtJ5CQQrW2C3qZZB19yfof+raLL/8KSZVh4NnbswRbFxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
	b=hcGZ016tuoGBOzZYU/YkWRlFx6ZeIA4+OX/gCup6ESLfVuPRPps98CX3yJgJOyw6/8Lm
	 nV2XnDGMAqLiMsgceUkNmACpK2xVLhNuF9J0XVC26r20pdLCMeBl1dgLzAFFtCgetngsU
	 emF/x6wWkRLx43yAIwDWD3Swgn6YfDKpYhsIOLmj2I0n/iRwg6khDbmGRRKO/eS2tzY1r
	 yth8Vs1elWlbQKwOppAL9UJmNEyWGDTSmMkOdjNHshyHo1Qs7rkUJ4/JJjwjoZiijfkXJ
	 4qvnr4govkaXVkPCIZViPbk+W69ZmCkS9Qia+TBD6wHdDET3dCHkNuYn4Yi762n3D3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RphYzLny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43930606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43930606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RphYzLny
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47a86637fso5647245ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001237; cv=none;
        d=google.com; s=arc-20260327;
        b=LM1BqkC7OxWEPrzb8Kx0GMJ0+3Tkanl1EGYhX0L7m2eVQLbK38/SakmgNpLKZLoGis
         +9orkMax8pHDWEWqsrYdAaKBNHJROg2YjAnj8hKF6d6P7QUQniHkCMulvfZD5wna1ttu
         xpDK9sdvR9oRgmg22YdaN7JaQeRDt6MaZ28f5Kwi4+X+u8BN4bhTRwKLferUL96QiKUj
         NStAsJBYrSRaKj0gKa2+5zq5MAXyNH1lepFVssQ5y4dyb+qogoAFn+2UXphIU47TgDmt
         YMnSfaL/3ghiJzmpvGSe7Ep6zyGnUv3xztMAAusJGJKFftmBZxDEFRiWRua2WHDGEATj
         IHVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        fh=j9HxCg8ZJT13tjiHF33lAfSbO3tXOs9dByt0zNdVVr8=;
        b=jMojZy9PBFIWT+1so01wEgeYwRIFdtPPRcCfUp3KX/WtpDCNu45bVZReWDHHG4Um1I
         1tdHUsNrHB+72yyQyFa3Yp6C8cHrKdIrGcjb9UaZ7oaAhZ7FjjvGK0JWPQkTUZCrRe7M
         ldbJlhJZtUyVmv0phybZCA+dj1FAoT8DtlbbW5/MOGdyeYP1Gd8XV2TyzACysH59j2MS
         fBGywI9A0NauVvAHZE6mKCOKzWw5ZABlUzawsNAPFZul98Uu7+ReLVk7eHhS5Wm0LlLQ
         fB7eHq+bRGX+FurMJP90qlEHMJB1InP+QGBispBpPOKiSWaFIljzcAchY9RC4pyWj+wI
         Xz9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001237; x=1797606037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=RphYzLnyPnH9gN1oHnxcpFDuhYm4mqqg1+WAkid+LA/7ANNG+TSGopqU96MqIjg9HB
         2cYS5245tJ0VZ1u2TkT/r0mkhReOSEpE5MPZQ1gULYlQ6k082EN7gAGXaFMJe6jlkxuJ
         GwEp4+mrQ3l8SUCRlJG657iRtbgxGefWVmgcwnFB9k7SpqIfdkt0blwLGyQQz5JxNEtp
         MYbiV/Cpnf1WiaMfCe3LOEC4NuqYoIIg/yQvo/eloviqHR6+AwDS5TWRGBDDYDb0VNP1
         ROotaA+pIXJ96wQFAWVz/lps4YiJCcElnwjssvPbhNJ9ziAxhCkDxIMm05td/Jzo2lAn
         Z2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001237; x=1797606037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=ORGyCNT3DnGg+NZMyAa8bCeN2OCyLBMD8NMKTf9HPq1SbzxVT87sH3CnI3dt48+CUO
         qCbSBgOZpY6Ja8FdBHgAvsmzKiQ9C4uGBeVrtE1GiWmbA+gJVwwb0tXpEHAkA1an6bx5
         IHxwUa8XtMAX/0ziKpP+bTObKuAozyDB9ovFROMugrZAChv1GhExqid3T4ONiT2/Ga39
         DYJnopalPGsoKrqK6sO6gVWFNTUyORdTsryXCxwDRna9+sLIt6uxfUKZyu+zypAZNral
         upVA7cUMpxj/v0/ISqNsWXow41cz8AioOH33KleFTPytlImoMeMT1Hkb9f3Q8eEKL9TK
         J/xw==
X-Forwarded-Encrypted: i=1; AL+hErHHRW+03sv3RDB0cSL08aiKNI9fXW7vJ1KI6YKZDaurd87MiWTMqnBjRdzxveYefIKgGdbgSpRdTXgH/Xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEm8IhSLXE4Jtt09WLAeSeimBS8RCuQycgvweReje8aS1jgxECT
	wXpyRqPS9j3WOTyTvs9LaBtgzpuXQiy9gKIRoqk8YETc5wTMcoMaRNxpAyPZcNJJDvmsHop1Vom
	NF8WPU0mZOUHp1HkB2+lsltOMrpe85KA=
X-Gm-Gg: AZFdTZc2EtCj6x1vKvwnqewfDqJNw7vrOYHMmS+rrOs0KsxIMjfpryqNTw0Uh7nNBeq
	GnHkgy0Rm2VJQHXSA2hyw28ntO/h4n+Le+JADDgknmwD/Pbf25M2v/pWgLP0nzUCFsFHNw+1SJJ
	iltsT4K5OrLMBH5K3wNGCDqQJlYtsoaO5lYfPQAsYVooO11NiuqKmoJbhsYA0kq4tyRfZqf2cdQ
	u2g/s6yy3ZZxvRApmA+ojLt7Wb6t/crkJ5Vib04IMHk1020zG/hmzQPYsJbfLb3lz0u/oK3ZAhV
	mS0qi2KDSUh12cTFrd7fQYzhaeS8KKvAsTVvJaWFWw4MHFhm8FkBGlvZwRwMNbLmzUKEDU1cpnI
	wXzR9mMleSbMTLhVEBs/JnpA8SKZFocaUakCO+INQZ7UbTl3nPoPWkfezpufNCccpf2TwAU2YOi
	2lZAhpkwfcKCOd
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr33430595ad.4.1797001236353; Fri, 11 Dec 2026
 07:00:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
In-Reply-To: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 15:00:26 +0000
X-Gm-Features: Aa3M54qDVwpvd2aI_FGf3sqMFvgVwRFqIFo64t6d5RKl9c2VUfEniEPkBsndBtY
Message-ID: <CAAxh=ju7vNgcDOCcNF6fr0bOUyy8TFfuEcH8-qKm3MBzJVerEg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:05 PM Linus Walleij <linusw@kernel.org> wrote:
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want

Yes, thanks.

Pablo

On Fri, Dec 11, 2026 at 1:05=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.c=
om> wrote:
> >
> > > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > > PortA. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks from the first one that has IRQs, map them to th=
e
> > > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB=
,
> > > PD, PF and PG) then needs no made-up interrupt.
> > >
> > > v5 RESEND:
> > > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no long=
er
> > >   carry the V861 context
> > > - add Chen-Yu's ack on 3/3
> >
> > This v5 version applied for fixes!
>
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want and means less trouble for anyone as well as long as there
> are no conflicts.
>
> Yours,
> Linus Walleij
