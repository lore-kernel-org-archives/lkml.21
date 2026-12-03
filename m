Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299239;
	b=OMyFywBxMBeDQO+clwqq6h6pEYVC4gC6mHz1gjOlxdWg47f9QFRk6AtkBV7O30AJ/gUT
	 C1xIH2Z50ESf/IRLsNc08Y+chsOKXzd/Rk7PJ4yHHQy3rXN7GlylfFXixL+NcnKz25wj2
	 /hUJyNF/7tHqWe/E+VexvxQiSd57CKlrjVhxIMXaFV8Bhfb8X2B1RTBKofXav58mJPlwg
	 DwfG9o617fGHglat0nIHxMXggv65vbmUpX52sXZQt5Y4063S0/Cac3EPq+WFafYwaHp8s
	 j2B3OCs5y7lBwG1jTHuXlpOlKH9x6aWP/Y7hLHoykOoUh9zr12qEJk8O4bdWt+9bz6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
	b=w/aQZuLo8N9ND7wHscsUQ+2el0gbeq3tlOkaBVgb6hXrywrZ3WMChtoIx7aFrpPV7+WA
	 gzwKlPOOZit4IF/YPmnVc3CswEUNXC/MWdH8OLEFvg3LJlP1fr5SDYJiFNGwKI8PjOYoI
	 pQDaIWPHQhpVu9PPvPHw5VtP8usBnt6iUCThwu02JC4oTCT0DmP8zgrMShyZ/jvoD0UPa
	 G04MuPo52J6pv1cvT9+OjiyVlW7BluK4h4dBoZ7/2KPJoOZHaQMIb6peQ4oXDFG4GNxkb
	 9iwKdkocmA2y4MNqbZaAcoUTIBegC30hnQEqCTc9I95J3+dOlWgaMuCHBgVafJGZjnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRGmr9hB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142DD606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 142DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRGmr9hB
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d2b4a99d4so136302821cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:00:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299238; cv=none;
        d=google.com; s=arc-20260327;
        b=FXgFstYL0UuPmioFMx/ZzELm0OV59optv7s+xFrOyNYz9aFGOJLWMfLykoSyE8yk9Q
         W52xbhwpvg/upgMHauTAswaRbriAhyZ2lawEZtTdvjJNYv/udUmWlknZ3qhJRq7Kdl7W
         iDSA8eyONxiKu3G/tfd24zZItHQfH0nec59eZHciQQNECG2WTWaGXojJtg3R6f+WV3rb
         89Mspi2OxYrFOHt3DqhvTq8SfvUmV6KlLlOGQhkpxZZ2qSijEQUbAFPILrNryILACYon
         sguwcsPKsIOpMHKhl+/s2HmuVh10Ts7t4yP+V3S6PesuPAkjkoIZnIcJTb2BORnMe6K/
         xahg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        fh=Wkn5cVWIRofGhkJetZ2NkwEnmx9oYzZVgAdGqHeg4V8=;
        b=FCU6FA7n6jPu0wAFL36NEXBX7uM3+EAFqMOi+z3dJiaR8qOv9VnjfFqe2xEtGCH2WC
         lHAVwhC8Qs+VOrjEMvUMje+JIydxPdeh5CQ3bwMV6Ekz9VVdV009iZRcEnFJc/iyUoPV
         oNGInVrKWnQh/fsOiFeT1oxfdg0L6HlgiBqLB1WWqNHKKbZSoqvC/CLFZfOcWKM1B7+L
         PgiB8rkCgd6LZtenxbt/B0BTVi6ldD7hSTM6lvGltqf+JovPvEDf+71CadQ72tncvoPo
         ZwPdXoNvy2kTIL9bXSHdpI/5kt0Lk37oAZj1cTsR97GkAKAjDS2uS8Mt8pFroomSDjQG
         jdYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299238; x=1796904038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        b=cRGmr9hBZTu/7ebOrQpBSE1NUjOedEpUAnA0AYCu5PftM08Nn08F6MG2OUMCiExfjo
         XEnQIzAMPdvfq1I4EQnXRKkwNUsnuoyrpnjZyjKzsq/6bK813YERvngdeuwvitz+pES2
         pVMwaNGBhofHBK3so/T7mjVANJ0J6KZjlBh3G57f66CaYIFlvo95kfTxKc+6M7pjxgT3
         UPm2ZjpSplCl0xTuXQPNmTJlbawCWSiKuhH13EQ9lSmQueyesUjuYrZssKDhIAp8c5vT
         P03YBH2TuTcQy+zH5gWEFUUAMALe18aVn+AogYVTUm4wjV9FDyURbgtZdH1DSmBi2gCc
         PEFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299238; x=1796904038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bp30JWWf/7BTTqAuTVOvTg1Opg/+Lo+jTsO1HSrICcs=;
        b=u00kXw+6uQ0EkwctGPPWBsG0vNgmAVBbL8aveL9XrhULpAjQVbAIxOSFSMVTPcoMGI
         ss7Wzk8n9ZExqmMhhjHw+QeWVUVv6s72BXynuqv1XLkal8lj36ik7OdInIiYF1+2u2HP
         X8ORGmh7T9giA2s9VArKuFPGOAvYwg6Jyb9+XEAmqXENM5ORc4WneHcELGwE8v2V5DnN
         SN5bDnlIfTTXmSep7wrUbSTuK6KeLyarYYf8mLWs68DHbLBNQztWzkHU/WKzmVIeQ61j
         wKzAMiEYZCDGb7ZROc1lI58tERSgoyKlPMsz27cmHsH2lJ9ys3upDWljof0YiG8GijFz
         13SQ==
X-Forwarded-Encrypted: i=1; AL+hErH07t1j7umyq/79yOmupy1B9wmbI6Izn/nV7ycCWdGEq0hnGoK7XwutYNZ8lOHnu8jm7JZwNg3h3guIBTY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xKoyAzIeLw6zWk2cTvxMFhoPnJujTRvAC7O0hXs+I3BYEQ5mn
	Weh1e5PQtdgNAVj+hwBGiNDfBOQhtmVwC5Y0MVYI6hBf2p5gR8lC/SZysWKKol7/oLH6h1QrLIS
	KHCaV8DYdGEF5TG2t9ocqa3VNmW2VBm4=
X-Gm-Gg: AZFdTZdSteQ4KmP8qSd+ctx14eIbm2h8A/jwZ7khb01Wv5+nnX7wm8bpyGIMrNu01OO
	5BVpqGOdgWDWrlJsUpn7BALGRMvxwIcYVvKZZWBJgn2VfdM+fFDg9Z+AuZAwT3zqW7n4hyR2LPH
	eYx2aJYT12p2GRER9HUTmKJFQ1FfATMdHjk1MuKTGv7o1Zgz0cSd7B00feS8yhn6YciKRs5z9qz
	xTUhTTaoS48CZujqnysXzBTpHxmQOw+R2m8ocws4h/3IH/kzFgWfusOsPXr2VgLB/mljqmIETh9
	ehXSXtaFqsa4tQarSNky4mf8QY83HTMqVVOBlKa00gDxh2NapOLa+FNe7y64t55MxoPrDZx5/dm
	vvVhuGdfg68EfCqXz9YzakmThFM8E8/5HGGifND/sNtevlKs=
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id
 d75a77b69052e-55d76ac6dc1mr845094321cf.67.1796299237809; Thu, 03 Dec 2026
 04:00:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ymc-82yl-v3-0-e30842671ec3@rong.moe> <179613667111.15932.13185881523363199742.b4-ty@b4>
In-Reply-To: <179613667111.15932.13185881523363199742.b4-ty@b4>
From: Mahir Faisal <mahirfaisalantiq33@gmail.com>
Date: Thu, 3 Dec 2026 18:00:26 +0600
X-Gm-Features: Aa3M54oIPjxTrl9wXix7JcdhueZRWhmzDJMJ1DZ65NDhJlcU5Idf8qrcs9kHZnU
Message-ID: <CAGAHqH7ZwT4ymjLnYFM+2YqXDVWbgDV_kSbWQFYL0wHMydTNbA@mail.gmail.com>
Subject: Re: [PATCH v3 0/8] platform/x86: ideapad-laptop: Trigger the EC on
 YMC events following Windows behavior
To: Rong Zhang <i@rong.moe>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Hans de Goede <hansg@kernel.org>, Gergo Koteles <soyer@irl.hu>, Ike Panhc <ikepanhc@gmail.com>, 
	Andrew Kallmeyer <kallmeyeras@gmail.com>, Eduard Aliman <edialiman20@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rong and Ilpo,
I tested the v3 series (patches 1-8/8) on my Lenovo Yoga 7 14IRL8
(82YL, BIOS LHCN30WW), built as modules on top of Fedora 45's 7.3.6
kernel, with my userspace workaround disabled and without
ymc_ec_trigger=3D1 (relying on the DMI quirk added in patch 7/8).

- Folding into tablet, tent and stand modes turns off the keyboard
backlight and disables the keyboard and touchpad; unfolding to laptop
mode restores all three.
- Changing the posture during suspend is picked up correctly on
resume, in both directions (folded during sleep, and unfolded during
sleep).

Thanks a lot for working on this!

Tested-by: Mahir Faisal <mahirfaisalantiq33@gmail.com>

Best regards,
Mahir

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Thu, 26 Nov 2026 02:08:18 +0800, Rong Zhang wrote:
>
> > Currently, the ideapad-laptop driver triggers the EC with YMC command
> > 0x01, which is necessary for existing devices in the DMI quirk table to
> > clear the pending event to allow further events to be emitted.
> >
> > Newer models do not require command 0x01 anymore (writing it is a
> > no-op), but some of them require other commands to properly synchronize
> > and set the hardware state.
> >
> > [...]
>
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
>
> The list of commits applied:
> [1/8] platform/x86: lenovo-ymc: Use enumeration to represent device postu=
re
>       commit: c1075fdb1fa1d78f7658f753cdcc168acfdd15b7
> [2/8] platform/x86: lenovo-ymc: Serialize WMI event handling
>       commit: 8a09da0490129ca685e2e6098d2c3372bae3bb8d
> [3/8] platform/x86: lenovo-wmi-events: Modernize WMI event handling
>       commit: 65ad5ca4fe497cab6768f2ae3f3b10b6820b1921
> [4/8] platform/x86: lenovo-ymc: Modernize WMI driver and factor out event=
s
>       commit: 421a6666611a4ec778585ec16bc2b00a0ea08acc
> [5/8] platform/x86: lenovo-ymc: Refresh posture on resume
>       commit: c4ae0f20a3f050d5599a5de5ec11ff4caab1b689
> [6/8] platform/x86: ideapad-laptop: Trigger the EC on YMC events followin=
g Windows behavior
>       commit: 538a23992110791865e060ba4dcfc515fc612797
> [7/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga=
 7 14IRL8
>       commit: c221c3b17288b96bed8bf04ddff753acf7d4094a
> [8/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga=
 7 14ARP8
>       commit: 802a116f3ff7ae26b4ce79758e15b9ee7322ddc5
>
> --
>  i.
>
