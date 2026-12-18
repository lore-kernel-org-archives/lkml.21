Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623993;
	b=ZvTYFoZGKRN+T5deSHfwxayxYAft25aGkx3OdA9o8Vdya1vm5B/1dSGlS/AiwyoIHRCT
	 8BKWfPP1JL3ksfUQG+FJHvH5mfn1xNCC5GOpzl2FHSAKgUE5Szq2KBCyYAro5bDMlDz9Y
	 rEdjHazp44K/XmDRcEnEQhlUPROrQUSCDrEPKQfogH1/NUkHQTDTzj7MX28MYNo9kwB33
	 bYsLlHqXW3ago1wJN3zBjL4PmA/2DqjeJTC7fXHx17dfwP9/LE+C4EQ3g6viPWg7LTJj3
	 yylvuoSGM+b4XKsETdav4XDkag4/0+C861JlF6GpUVb6nxtMFwMIb7ghTJi94GyerkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
	b=0rDsmyD1aiuwAfkv7+8T6eCXhh6SLhjgpMYzEo8piVHt/fBaZ76C5eEXEs9JY0/8lUfC
	 4OQ9wLjyuHLVsSiKAyXE0lSw353JayKgeT7XnDqv3NwA6ap9bw35ekRe53oLkM1dTDjhb
	 bjUBkUH9GUMj3c7wlX9E0nxqlly4LoT7Z5OKaeEG//T+iU8grD1iYOHRbSRw8XPrkvSC7
	 n52g8zTzhyFEhbEGR005axB/0QVBuW0C9cvTSBCV5ZXTR5mNCGtFawaUYCkfDiE9rlpBv
	 vV3xC0PkPBxDokoJXASdDi2HT78ALyuVtrvg7AUcTPUzweLaldEZo0hEp9BHrzEDYIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="OIGr+/hu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7CB606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7CB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OIGr+/hu
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680b2ca9f8dso2199619d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:59:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623992; cv=none;
        d=google.com; s=arc-20260327;
        b=CBBzSfOLOo2i4/KxmASt3g5VGaWLvr7uOmx1KBnJbU95MpP/Cc2x1cK5fVyrH77LRO
         kLxjK2a3Y2Jjme/jpFskQg8QVJHXmiBDlQrXjnAh2JYIaFI3o8a6aO4SAi9jZLf/XiRu
         nQmCvb63GWhNxKUL37Q7s78dETmWGZ/UEA8gLUwg9FhszgZQsCYMvjJcYpfDuDGUC2gN
         IfXYEKVCEwAPI94GE79ne4XcstcEGfMPWqghK4YcozGu2XgMT8B8CXEdL3HfGXJ5NF2T
         XDL871G3/RtWj3avPIfSclxNTBS2d/didYNxd0epfRlOyOMG0eLAeV9evzSe73k3Bivb
         znYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        fh=3Yx0g5COIBvqJhe8itOTYvO5h1Qv+BtL0LbkMP2Hr9g=;
        b=ZLCdiaUJhv56YyFiKrG0ZtzcJAqNWkQd6GN/4YXMmk8odppP8KUY3IDFv6NGc1Oe09
         G7USxU2b9X0YdJnoU+spxsqBOY1L8XDt27GH7fLhGz3zYIWHahey1vlLEG4ACCRtedDP
         8xBly+jds5jJx7tkgITXqNynRrYNDZdnz5NCKpxL3lgvokiU2KMJ1f7ASrmkP0gzYBzn
         FTKF8qprvu7Ghd2UfTh+Ysk7hknJJLgwOrBEyu35aDoIDj+BBtifJ0M8m7B8kLjlh63u
         wMM+eq8vi0s4dH386DVjK776s5dSFM66UkUatHhRlGbr4RRKuwV0j0FqkigXSzERAEKh
         rGkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623992; x=1798228792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=OIGr+/hu1FFRkpIJeUlbqs1YTPimN6X5JyzL2VbLZLDUJk2ckeSVxDMW4P8KgDyt6C
         SXwNiCNCXXNrZ7JN/oJHTib9eGyL/E2zPbb3sMJxJqMWlnvN0FzZZAcfy48N5MoklHFz
         Rq7zCMvk1QmOA87mxl3P5PR5yL1UWIrZSMFhc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623992; x=1798228792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=yp2P2mbyADNuHeuEDKrbz5JoN1iiMGfx+aERZypNxD+wJboBMJ0/P0FLSb95KYvtbN
         V3vsJQFEHY8KsAszQ0ZaqEnMyZFDN9rN04394a0Xk6GYK/OEw5YElIsEUoLQOdXsOmrP
         icLl0z/bH8btAjC7FGKeaj3AfAkwZvUM7ITSysi28CgaxLXkD3RZnmP/b6cKyCa+lwOp
         gMr2qqDEd6ZE2jwCSRvOYCI0In3YW7I8Nt6VaO9mzE0JvTkZmdWyPFsbrc3N6tgbfZQm
         EJuBxuwUZJRQiHASNP59PiZgv61iCHfR/hgAFXGf9K9eG+0MvtZh47PyRkZD+P2Fz9DA
         SOTg==
X-Forwarded-Encrypted: i=1; AL+hErGysXEbWf/Ev3bZ3DRwnECb6QPhsn79ZFna1t4vPRd7Hi6mBEbHGAEqy7VTF/HMcFzIRVtRg6OWYekXi6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbI4z2ChcV81oibsJVkAwT47z1WufZOf0fUOG5Ia65IbcxHPg3
	OO8WBxa5ivkTWSEOHLPfnciio/xXSSedkps8+zAZ8fCj57lnHCNl8E22OB27eKhqNthru2cAw+z
	0CWDyGZX6+l2KS+rcl1y0kaFlp0Sk/DNLCvIc/ITpYA==
X-Gm-Gg: AZFdTZdw55qcA2UVf9HeRAlJicNuKueaOflagdNdb5iy3QsoA7PAboJGkfX5DiILS6g
	iuwV7kg1oDGjswzdsYcmt+UY1SEqEMpbaPEMvmtY2Y0oWhZH9GUtk8qwaQbKIY39cUSjUhCXLe/
	QLnwyhNyMotz1R60kljrvdjPmZOXRTGAPD0fqm3YqS2h27ism7ywrWF/xqwegJoXOS8LMzgr2nl
	r5V/yFQ5W3196zQespHdWLClr0w/UigqOT5pdrvb2NaoEcnzaZleISJDWOGPDjRvrjuybiQQWr4
	vB9tDFA4YXt1zJCqRTWNQzIAdU6Qyc3GiYiO4kRrYMLXEgwaV01fchM6GPK+pB8FaYOqx9lZt3r
	/QShuSyCmRTEZReKRxlgHK0QCEB7rWz/j6b5aSJQmrPlT7YLKwOeix6k/7/TNzMPwihwkoM9G2p
	aYbMzIEh5086o=
X-Received: by 2002:a05:690e:d53:b0:680:6002:1846 with SMTP id
 956f58d0204a3-680bd37aecdmr2060932d50.14.1797623992312; Fri, 18 Dec 2026
 11:59:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261030171910.2822677-1-dario.binacchi@amarulasolutions.com>
 <f5ddf27a-9771-4967-a9d0-13c09f588402@leemhuis.info> <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
In-Reply-To: <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 18 Dec 2026 20:59:40 +0100
X-Gm-Features: Aa3M54rPGcL9tYSf7UVDBvmTbEdk8WNVikvOyIehReqAFA3kz6PIkCCdhlo2_yI
Message-ID: <CABGWkvoLVbO=e=YAsaf9TO0pO7L7Wk09ZsTHySb6XuFJmRpcPg@mail.gmail.com>
Subject: Re: [REGRESSION] cpuidle: psci: boot stall/hang on i.MX8MP
To: Thorsten Leemhuis <regressions@leemhuis.info>, Ulf Hansson <ulfh@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Russell King <linux@armlinux.org.uk>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, 
	linux-amarula <linux-amarula@amarulasolutions.com>, 
	Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Ulf,

it showed up again and this time I found the cause. Commit
65705b18162b is not wrong, it only exposes the problem.

On the i.MX8MP a read of the peripheral ID registers of the ETMs
blocks while CPU0 is powered down. With that commit cpuidle starts
before the AMBA bus reads them, so the read may find CPU0 in cpu-pd-wait.

This device tree patch avoids the read at boot.

https://lore.kernel.org/all/20261218195611.3026387-1-dario.binacchi@amarula=
solutions.com/

Thanks and regards,
Dario

On Wed, Nov 11, 2026 at 8:15=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Thorsten,
>
> On Tue, Nov 10, 2026 at 10:12=E2=80=AFAM Thorsten Leemhuis
> <regressions@leemhuis.info> wrote:
> >
> > On 10/30/26 18:19, Dario Binacchi wrote:
> > > Hi Ulf,
> > >
> > > on an i.MX8M Plus Dual board (Engicam i.Core MX8M Plus), mainline
> > > c339f4010dea sometimes stalls for ~0.9 s at boot, or hangs until the
> > > watchdog resets the board, right after:
> > >
> > >   [    0.806123] ledtrig-cpu: registered to indicate activity on CPUs
> > >
> > > On a good boot the next message comes ~11 ms later.
> > >
> > > About 1 boot out of 3 stalls or hangs. With cpuidle.off=3D1, or
> > > with commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > > earlier in the boot sequence") reverted, 10 out of 10 boots are fine.
> >
> > Hmmm, nothing happened here. Might have fallen through the cracks, so
> > maybe this mail will get thing rolling. If not, I'd suggest you submit =
a
> > revert.
> >
> > Or was there progress or even a fix and I just missed it?
>
> Sorry for not following up. I can't reproduce it anymore with
> current mainline (b3dfbde62cf1, v7.4-rc2+) on my current setup, and
> I'm not sure what changed. I'll keep an eye on it in my next tests
> and report back if it shows up again.
>
> #regzbot inconclusive: can't reproduce anymore
>
> Grazie e ciao,
> Dario
>
> >
> > Ciao, Thorsten
> >
> > > I haven't dug into it much. The stall seems to be in
> > > pl330_driver_init(), so my guess is that it is related to the AMBA bu=
s
> > > reading the ID registers of the CoreSight ETMs while a CPU is already
> > > in cpu_pd_wait, but I may well be wrong.
> > >
> > > Any idea?
> > >
> > > #regzbot introduced: 65705b18162b
> > >
> > > Thanks,
> > > Dario
> >
>
>
> --
> Dario Binacchi
> Senior Embedded Software Engineer
> M. +39 328 0625246
> dario.binacchi@amarulasolutions.com
> =E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
> Amarula Solutions SRL
>  Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
> info@amarulasolutions.com
> www.amarulasolutions.com



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
