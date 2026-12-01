Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141588;
	b=vz4p/dHiz33B7gVyqxTdL0fvLLcLl2uyetijtj++eVRYL/9+JXKMCdXWNBH6sKn33DNN
	 UBmoPSRf8b/v7g2MVUhQgYWkYzZcb2QclUWcvGk8HBBvBQ/Nud6qKh2HJEhufKSPl9l/0
	 5Ei9WLw/yH6gE5NS5kJC64mZaiHpwseYf6ywRZcUVF9PompsC8U2BQKf10wkVTccv0KnY
	 W91MG5nh9oq50tDsFU6nizSN5eD6d6nocrTUCfpwNSMMXWz6THvEd50TO5J0Fx4DVK84j
	 vTSNWEtPE2Q1DVCye41gTD0gmdUDPP59oydfCABei+fRYXwypg41WF8NbzBHK+cERog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
	b=muMkMevAUlU2uIziAPgho6kwn8IrnH9wDb2mTFBSSh2ve1Xcs+HQM+AhKgc/v3DzF49O
	 +33CrB6G/PMLG/YznIKWaOgOyqKr12u761SRQjsVovzZpDuyCM01GLyYNPAy7At2Iqu73
	 Pf/7bR6JwdTWtZUQLvoBi2SfekmsKZoKvDFMVG5AFVIwxfr3UQKzTCasOKsbZT8aTRLRP
	 eoFPQV5PZ3UddtsyeJ2g3QwGCOrUoTd/sI2J2oMz88oplv9Wk/wgX3AiRw9ITRBuSDoum
	 UiW86TBu6l0o1cXxh6r9U7sPHtGq9RjUDYarNdPY1/dVw9JiNpG2/evsVKCgrRSbr7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEAcCEX7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F376C606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F376C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEAcCEX7
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso7342820a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:13:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141587; cv=none;
        d=google.com; s=arc-20260327;
        b=Y5pYer00P0Sj/8W8L/CUSy7HB2gd93YsWXMxSUj82Xjysuc5L5AcgL+1lFPjoYv4Ef
         C+q5tyNzkAhm4LqY6YkCrctvIdRJE0i6g4kqUuOH1jhJUS1+eo/y2co2YfDeMVCwWnqG
         3S5LoEZKl2KW3/J9BdU29tciW/1F9FcxqRIdgpATteh8udPARBiGAQ7BsQMcoEfvYJHb
         KwDsEAs5+povxWVkgw0ZMCReBkDap0EaCV8owsJISW4zf6I001qFTwFT6+bqk55yH36r
         I7k+RcNI5/OdLeaeRLZ/UFl/0PooC13O3Rp+vUeXo4N9jqoReTrd+qst2YGa7qXzllyq
         3pjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        fh=Tu4AMS2Ae49CO8He0Rast0lK1pujXGFEE9m0dOZ4bjU=;
        b=iEiNessjrqMDbsPDPYjjjm5td5BVpArinSGQWwVDoz8xt3XK/SCRhRVNkHp1apVc/G
         pMcN7r3YyCPLGZ8jtrNN3m7J8g/0aa7UemARhffIKMY/VMLCWdfqqbLWFhSF8B4M8Ona
         n013tDMVmZWljUIQqKT8vmtETsTThvtrPPyGUWdauOdNbx8gBVC661Y0yW0mpVQHXxXV
         2TcPzvg7cYKMA1p6N2DWLjdqNmYBMan+Oj0ue7EDJGDGrWY3rgW4Id3ApvdAtinzYB6u
         73tidnHR0vWlYT2EpU9IPVpj3qE7a0pO+Yml9+8evjycgaELOZ+9HzMUuvvEkPNn/WZZ
         W6ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141587; x=1796746387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=PEAcCEX7GJgKzkr8uYacW++u/pY5I+nlkzYZBQ3yd48jqWAtj6Vzo71BcGVgoALquh
         Y5hiydZE+yFd/Lu7WVHXuFLfNRVKTPDxWCZm+PIuaQMc9GJUQmz+hzCV1RqDmwGoEjvm
         eZWJntiXOObrcfM3VexGv6qqREslO2dL/LKWWA6uShVLrBy9dyjFPLdg2RiDixskACrB
         hqxveQEaeBqi8KTaAZTRW1jFIoDczWe+7HsiAcPc6KL2GE7YIabh3DpMB/9JnYAuG5zq
         HDhLXigpdnUjldRrX893BbXPv+PM79ow3q9/PtZBK4B7E9hf9wa37rHgqYg5rzr8+yUf
         NFww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141587; x=1796746387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=D7P4obuFlIVmfB9j2HCRpI3n0lLwByyLwlNEq0SpPeHhbfPeV9dcQ7P6iwoBaPpMhy
         pq9xDAZ5yMGBs6zYVvM+S3cD85/6e7VVHO345HI3zbtfBT+FwPbO3GTMtLH29dKZWj8u
         Eq0zpM27ZScLudZw5ohKUgqcgkZrueYo0iuvj50fnivl8nbnHGEzHTBu1t/4Zvqdn72l
         kegkqZFDhphF8NkgCUgew9o6x8s9+sVuUecJwcKNvzbVAt1uwV08CJ2En7q1bvAOCBCn
         Ts/r9lXPiAer1HQc49B3WUOdNyfAxjgL7lJB7TPo8LdD7owtTd1ITk8fAZs1PaFKY8r7
         Ma1w==
X-Forwarded-Encrypted: i=1; AL+hErFT+Zazk8L+n1dWpY7tAnmoniWUiR9wo/+VkqOLGxO0M6X9UHDr8fSB7MVR/mVrZipPWdvmUX6tNE9oojA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tF7e6I9WAhY8lxUtMkeDGUyTcKKNkeNq0v4tqWx0E/7Zw0naK
	MVCJcil5w44HJHiOwJPGvTTJlp/IIyEht8NlqdbvhpOA/O4x76Eg3yGZh5/ZhiHt+qVdwuxwXlZ
	8TSvfvCYwN3ig1dw/cg9Kyu5GOi7TjIo=
X-Gm-Gg: AZFdTZdCMRc+7m+GR1gnTBPOG8sVHJLq4JVdjNNExuRpGC4VffnpQdKadP6Paioamwn
	EQKdjyqBzsP1grm9jywbQisRIasmPXjOdosmAN+iT3LfEcZJQMDyjX1O1NTRtVAwlKN2TyP/zyr
	r9RDA1tHi5c26Fk4f7dlp3wUuF3JtUjX1LDOc7NVtkSfAyvG7zrxxkDU+RsaVcip5WW2DfDQBLO
	twsqc0TWWvRYqpHwrJkSLREOCqZl3KDPKm8CkuNsJDQ8rpDRkY3Jz/wWaJUBsupdWDR1ExWZ7JF
	6UAX8XUzywmBF44jJ1KLbdKTFL3tPlIjzwpp9wHI436u4ZGRZR98GqXYGMrmt4xI+UpwYS8U7t1
	DW8IFbgEBRV4CvGc2RaE3vYkyd0O8R8iDM1MUJQpjECECR75PCmGq
X-Received: by 2002:a17:90b:2e49:b0:3a4:b0f3:6597 with SMTP id
 98e67ed59e1d1-3b41c58ae4dmr37000270a91.0.1796141586951; Tue, 01 Dec 2026
 08:13:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
 <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com> <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
In-Reply-To: <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Tue, 1 Dec 2026 16:12:04 +0000
X-Gm-Features: Aa3M54oT3EovQpZvmtdyZrPzQ1ALDQXXvkjnnND1_4RNDXRJm-z-ODW-nCpXl94
Message-ID: <CAAxh=jsuxaUG7yx2sk66Z5cr8D_Le862tSGJG=-BcEqrgU1iRA@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/1/26 14:42, Andre Przywara wrote:
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.

Sure, no problem. Let me know when I'm good to go, and I'll send a v4
on top of the fixes branch.

Thanks,
Pablo

On Tue, Dec 1, 2026 at 2:43=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> Hi,
>
> On 12/1/26 14:25, Linus Walleij wrote:
> > On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> >> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.o=
rg> wrote:
> >>> On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmai=
l.com> wrote:
> >>>
> >>>> The DT pinctrl helper numbers the IRQ banks from PA, even when PA ha=
s
> >>>> none. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> >>>> around that, the A733 would need the same, and on both PK is written
> >>>> past the end of irq_array.
> >>>>
> >>>> Number the IRQ banks like the static drivers do, with irq_bank_map f=
or
> >>>> the A523 and A733, and drop the PA interrupt from the binding and th=
e
> >>>> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> >>>> made-up interrupt.
> >>>
> >>> Patches 1+2 applied for pinctrl fixes.
> >>
> >> Uh rather this goes for-next because it doesn't apply for fixes.
> >> I guess depends on stuff merged for -next.
> >
> > Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a serie=
s
> > based on my "fixes" branch:
> > https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.gi=
t/log/?h=3Dfixes
>
> Ah yeah, that one irq_read_needs_mux patch trivially conflicts, I think.
>
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.
>
> Cheers,
> Andre
>
