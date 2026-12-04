Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796365763;
	b=TnLaeQVjwM8waBFOHMudehj0mFJNPEVQVsW/407YLp4MoyFdYHsn/Tx6/H/djp4UeUtn
	 qnC0GSNvvUuzHqHGOdgnXLXpvwrdxw5BoUgagemcLzQmnOWOqnQgn++emGX9GDjBcYeJ0
	 u5abE+5DF/lMVW2wWRFFbyQUYeZXgDw8TpgLTdLL8MM/ibXKVQrUZ6t+drqppiUQHT1uw
	 04FWsTZyTcDcBkvUqoay8xHaVxrzohlfv9BFf8ij1W4klk1PeHRq1T1zzK23DLDdFOZCg
	 5JXM6H/bVy7VrhGqpoWDIOWtvmCNIEj7dvL8wABgAbBW5x/Z0VvRhiF6SXqZHtQscjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
	b=an+/D1yR5Tfm9ubZnolgMMeTS6qEYkK+EVpUrrWKG7JxEKGLKTTVCAxMGY5b41l7E2Dc
	 o6Az6cEWGOYat0JdKtQNFZ4MPjrNXe2cBdOspwnwjkMpIvkABJc0T1pRNNjr7DbZN0pJR
	 quNRW1ICIZAWcn+/MIyDLTmyTN56b21RhG95480yqU4Il8LrT9pt/N6LI6PVcJv4wL9gA
	 lnrOZLhgyJWARoF7BuGQeZT2HZZPy3w8trRecwxPQnN1pTtDrBcg47ilRuTN1s0knB3LS
	 H0lXUtwHxrRZWsQvdA/b1iY/aYGN8i2pFMNG73Zcdi62j6dFBPHF7g9ygV5vtuA4fzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZC5kiFiY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579D6606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZC5kiFiY
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67dabd38cdfso546333d50.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:29:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796365762; cv=none;
        d=google.com; s=arc-20260327;
        b=Fp2pGSNVkifwleCVu4McYKs94hM8fsokUMWivQqIPW4mUF6s9WfVoLBf2RksjEeIBg
         iBabvmXsQTr3yxHyTosB+jmQzU/92la0dg+MofEKjxR4UG42C+N9Ono26ITHek7Lbu9/
         KGdUntQVdwkYclcX5Sx0V62XDaW9tzO79o+fFZNBPhJ9JR8dMDceuvPNNlBOMFc7s5pa
         7HVY5vIQMYCVUPx5uDzIo2YVg8+QPtbZG6cCQPD2I8JKJt292+3W/Zzwz+uYJC9YemTA
         LTcmk+5SEZXawgzF7ovMT4b18TizNdTJaE+8O8+Epp/yITxxLizM+ewITukoc/Ow1RnQ
         UUlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        fh=uRvOyfEUgIcSx5BKEn9Qf8m1ZdEWBv3aO/4UTe8Xj5Y=;
        b=PBoCXAaFcuY0FJ4NKIbAVdsklIZvx4MdKS9dVPGhKhbfcCvuITW4dAh7RwxFM5PtT7
         56Gw/j+WH3aJEuZeMguYOMwMB/WtK82gXOMizBGcz/3wyq5bUXZU3na1x+vNvJvj/Mxk
         Wmw4B5DIezOSgyhhXFekthuEnRzRxoBSS812xsaZ4satJf+3SnfEBeQFZI9tfm/nQMNQ
         92FiNnmzTcAzWcevjf/njI3GrFt2I9X8cCsnMbWXdiCAyRL4g8HkvtZOF0L19ViuZ493
         M80fYBMoYuSUMaVwZZVIgn1iw8jvt2TQexWAy3CdhYWUnXQp6gDe8G4hkWYuWGsM2VW7
         qqhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796365762; x=1796970562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        b=ZC5kiFiYTuYdxFShr2/NnEo0DSKVNsrtbTgVVjabtWuZLjPR3guHIC1UNq5iuTzYzK
         KduE/XbQExrJ238K6DUINXsmgyUZGXPPjaNOdO9InbipC/M1Z4JEd7oXdYqfa/9/oNFr
         0Z7zxvC4P9hEtGpIHtSp0A1cHUJwwdqFvmM5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365762; x=1796970562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        b=SLPnsbv4r6DtFSSPFjYlA65CFPMy6PPfAr/AHZxTa4QoCGmKlFtQqRjRdT2sU4Vne0
         dqCYeYUGAQyxyDaq9rXkOtYvyCHju1cXeC560f04urAqYWTLaj9/MmLMJeUnzKICr1Nz
         YcZypJFeLvjF8uY6LYNmkq5rbCd0npZVR6qaU6Pq05s2fP37KcgyMX0XjbK5ns21iqUw
         JugMvEDyLTngRchyCcy8wIlQIAES2BVRBav9pvMIlQpNrfEg7JDaj1WrtacUj9g/4HvA
         Aph1gLWpQ6PI8gS57grPs3w+BTUZoGUgG966/JihvVwsYTOmc+iIastXu439ijCFe7tF
         RIDw==
X-Forwarded-Encrypted: i=1; AL+hErEd31k3p4rmYa1Aast+5SeJifFrdWFtMluucK2wBn+ASH7a5mfVSuRxjyOE2ZXTmAmvAWwBruuFoos75gw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEheG4W3IlmV9evtKU2eHdRZGr8hEEoZ6rVn9xyx0S0yh1LpLj2
	5aF5XPjohYEVylBS6jc3P8saVGV3R2CgWYUU6MI1VRQ8zWcQFIkmNeNe/HElhCkZOTbVZnUSpvQ
	sj2Hftn3hUK6biYHQkhlaObp4RXyZmcIOBt9ovOGa
X-Gm-Gg: AZFdTZe+sW/J5bdlKEv1XuMSD5rRoctg99tlwtQUYEdjLUUFvMDmRdLj0NvgTEHZbtx
	my4LULqtiuNbvvE5rDVE7ckV+0nqeF0V3uYZCbpgLfoceG7NOHQPfDj0xGOeWMk0EilaAkw/tPs
	dmX7QqLK8YCgqfCYf8f0AAfG+a5po/4bcj16hhpTMxzlV+sZ+cyVaQOdiPUY4vpQ6RbZR+U5B2P
	g9yvaFGtqFFJxP4qIxMGzfqNpPUUf4EjhDxBGbNzQHClmFWJyapM2qEDIQ2x0Yumo8cLm5OSskK
	kOkj6ga6GazXGqYAY72954Nxdm2B3sYjxgE1Rjj9frzJEZ8ko7mWBKu9qb/u8SusQP0wfcalWGM
	UnXGFByuralO2WSUYGHI6VScvPmFb7wRseSFufW3eS6PpKxpYiJXvCPSHYx60ycJV/n9FPd8=
X-Received: by 2002:a05:690e:169e:b0:675:617e:6c2d with SMTP id
 956f58d0204a3-67f6ec4b405mr729255d50.25.1796365762542; Thu, 03 Dec 2026
 22:29:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org> <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Fri, 4 Dec 2026 11:59:10 +0530
X-Gm-Features: Aa3M54oYR0zDJqS4qimbFB64crWtIsabFY4gWJf0zUth8WVrL2j10A3xMUwmbow
Message-ID: <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending in plain text for the mailing lists.)

Hi Ben,

Thank you for reviewing v2 and confirming the LPM ordering on both the
runtime and system suspend/resume paths, as well as sharing the earlier
thread context.

On Thu, Dec 3, 2026 at 7:22 AM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> In gl9763e_runtime_suspend()/resume(), this appears consistent with the
> intended LPM ordering.
>
> The only difference I see is that runtime resume now restores the HW sett=
ings
> as well. This may slightly increase the D3hot resume time.

The reason for calling gl9763e_hw_setting() in gl9763e_runtime_resume()
as well is that PCI runtime PM can also transition the device into D3cold
(not only D3hot) on platforms where runtime D3cold is enabled. When
waking from runtime D3cold, pci_restore_state() restores standard PCI
config space but not the GL9763E vendor registers (AXI_REQ, L1DLY,
HS400_RXDLY) or the AER replay-timer-timeout mask, and gl9763e_resume()
is not called on the runtime-PM path.

Since gl9763e_hw_setting() only performs a small number of PCI config
accesses with no delays or sleeps, the added overhead on D3hot runtime
resume should be minimal (microseconds compared to D3hot -> D0 and SDHCI
clock/PLL stabilization).

If you or Adrian would prefer avoiding those config writes on D3hot
resumes (for example, checking whether the settings are already intact
before reprogramming), I'm happy to adjust that; otherwise keeping it
unconditional is simpler and ensures runtime D3cold is always covered.

Best regards,
Athira
