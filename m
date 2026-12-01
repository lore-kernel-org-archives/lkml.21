Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138781;
	b=DbLdDpsTgY8mFloOF/xomYHj0JPR3DZNQy3PruNnx4BwcH3oED7jvB5V7Ox8wdHQfpax
	 O22EPR4kp+a1cyT3cKAgeRvUqObypDk5kWbDR0/Fp97U5xar8iXALgTeuzoja5Wp5G8xr
	 SFiI+BUtztWft+AGTe8+Y0XRitEI7JSdEBdSZQJiI7p77aVQJoGTd9PiQdb5HARUYempn
	 akn6VZMd6B6nSFqlpVJYFGTM23i3cNJE4Vwu68ylDN7PhAqnybJQKp/wKT/n7FYS6xhI4
	 MlVMbmUa/i2mM2jlgtiTZFFN5SW7SnXrolFgwp19ctqlgQn5VKkby4RZqfvSUZglhIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138781;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MCw+EZ6DxSTzyxXJoyyl4xslvXejYd9wao5fX60LImU=;
	b=WuCiiQaCdbc0ak7uJMyOtvFgx5PaSRa+ahip6haCc1EflizPoEyvBEmOXx5NXBcQLR9Y
	 zyGt6NfXlVwVMaz++4uLPeCMSLXlgVgztC9gd2BdyRsOxITak0iZqWz0kaJ9DELfCJ1Nj
	 CijvOho3TrKRHEUd56wBmNeglENMApZDzxrh5ExUl/pQocyn1+s9vU/EZSmBbsQLtiXdr
	 CqxOmiVqFVT+SNaCAE3zVz41Bz3kn4Yl7PPmR/1bX5Grd3GBJIevuWuLI4DDvTVOmVtQv
	 an7G3SZ94X93e7WqLFne5mG/rTohgD99WoP/cgbT4JCh71PsThTncblf/POpB/v+IJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I0dEH/E7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B163606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0dEH/E7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF59E1F0092A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138780;
	bh=MCw+EZ6DxSTzyxXJoyyl4xslvXejYd9wao5fX60LImU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=I0dEH/E7VX5IImIEZ/wpIhyAeBqqBROjVpH6RC8we4gOyy2/ZBy4sawjwkwVYVd+L
	 pmd3AaZlpgwwlwCpVEc8lmC8oulS6wKKrv33YFUt8cjRplH3ANuVBUka29oqkyvvkj
	 soXuoo1j+pPLR58pt/fPgQFfowBa5rNkqPCxVOJwnUCxRwv4k+bexQV6W7UkM/JBtQ
	 LqVNGEqpV4TDFr1h7N9+kGTCrwBHfQz943JdcoE2wrR6LcWbpOLKGH/yPXMiAUiil9
	 jiu9cYzMy8tMKZERP3/GRazC3O/9n+9d9fm7A0e3g+256QTIuL3jxzgnovUKqh/rUi
	 e7VgcqeJfcNgA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so95472531fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:26:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERWQDLhhhte3AUBuO5BYvv5OD/RAE/vXGPDEz05ePtDObq1WTwN5eyGg3cJ55D8+74OrDGjBVNNEdLhrU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lTPiEJ+yts5edPvM14QnoFnwFGfsm+FBXfZGZvqdxbkb9s90I
	+WCWQYUEr2IQZJgFXPo8fsvrxM6W7EZ/H2JtMOe761H9hfiMaxyccfnESNtW+e2Ml2MzkKvHREE
	SmPMflaYFcJY7luXIbL9rpRo14qzLuIw=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4bbc:45d2 with SMTP id
 2adb3069b0e04-5c1bc80745emr11717280e87.17.1796138779468; Tue, 01 Dec 2026
 07:26:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com>
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
 <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com> <CABOQOSVMBQHnZRzr38pe8we9QReYgPvx5v3=JgxGwy4LyeJAGA@mail.gmail.com>
In-Reply-To: <CABOQOSVMBQHnZRzr38pe8we9QReYgPvx5v3=JgxGwy4LyeJAGA@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 16:26:06 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Rf2jg85g75fbW-RC_=6JhPB3KaqWij436VwvkaWSX7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pw4CwdSaRYa7IwUvmLgve18CdlNMCXqfb1xLyc7uaiSJ0fCYcNMVuuU4I
Message-ID: <CAD++jL=Rf2jg85g75fbW-RC_=6JhPB3KaqWij436VwvkaWSX7Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: Jie Feng <hjf3108@gmail.com>, Marc Zyngier <maz@kernel.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:49=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wrote:

> > Yes? And it wakes up the secondary core targeted by that IPI,
> > right?

> And all the other secondary cores too. arch_send_wakeup_ipi_mask(CPU1)
> wakes up CPU2 and CPU3.

Aha OK that's unfortunate :(

> I tested what you had suggested, write
> secondary_startup_arm into the mailbox before the IPI and the router
> crashed on boot up.
> The reason is because irq-gic's gic_cpu_map is 0xff, so IPIs get sent
> to all CPUs. I am not sure how to solve this without a holding pen, or
> bypassing irq-gic directly writing to the GIC registers.

Actually I think it is 0xfe when we get here.
irq-gic.c initializes each gic_cpu_map[] entry to 0xff, but CPU0 then
discovers its own interface bit from the banked GICD_ITARGETSR0=E2=80=937
registers and clears it from every other entry.

But yes it has the same effect that IPIs from CPU0 will get broadcast
to CPU1, 2, 3. The idea is for CPU1 to mask itself from the mask
once it starts, and if the IPI has the effect of sending a broadcast
to all three secondary CPUs this causes problems of course :/

We ask Marc Zyngier what is going on here and how
to fix it.

Marc is there a good way to direct IPIs to a specific CPU for
secondary CPU startup in the arm,cortex-a7-gic? Or do we need
to use the "pen" method of putting the three CPUs to a spin wait?

Yours,
Linus Walleij
