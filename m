Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797178355;
	b=NPiDgnYU5+HrvIuBv4aCvbqHwPqqyIGnqVdZ1eS79E6OcbeeK2igQVeyF5cHE0IJlB0m
	 qhggst1GbbSyFwriucshHBZCU0AylqoE8s42u6R0Y89QmLHo1HLrZ8445je+ooU87tOLw
	 Atku+VcRjsROL/QcMEX1ZykUYX0blU5DQWseL7X0GRjiwmkx+HeVT/qBYEjDALrC5aQ8h
	 WXgjFUQ827oYp3u/rkBC7BclBqtcPO6fs8ZuJPEg54HM1lh7kNazyB+e9A7u1ZuHWkd0l
	 WgNJ0cMtjtWSik8D+UW+TjJj4Uoutd11I1D5PsUvHmA5LjbJpjp38WeBSoRk4zUp0dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
	b=oXRft+4fvoQ9ae9aqnEi0OEwgh2M6HF83wb6TaUQPyj0Ncopu4f3UJEarh1TcbVnWDFC
	 0WDKZoAd1I+hYUlF/JsLHSrKWDCcLGapYU9Mnpe4klwewOI5hZI6xrZTih7vwU/X4XRg7
	 uScb2/x2iEqJqA0kRJ2QfNwDReI3JPH7MdrtKLXtxFK4EZ5kFO4b7UT6If+ZYja6XmogE
	 QoKPPk928oK8F1NQLZI/RmAo4nlRsKKAK2GJmkerCxkP1Vd6ek/ToiBK0JlHAt+NpuOsW
	 7qLZDbStXSJxYr0j4PAIzqbjOzlWqpdfF0fPE7ubCXo1SUxruSSDPPJNInowKLOXjDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knYe+WG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A631606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A631606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knYe+WG6
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0d126f631so21216777b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:12:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797178354; cv=none;
        d=google.com; s=arc-20260327;
        b=QM70q92brqJ04sOInZh1stG7QarVdG6Fd0NRVfkYrz3CyypINo778hKoVnNdtT3Uu2
         dtzM4YqXumHBqrl6niLUWX0J71oFdz10pDJ50k+HjeI8tPwplBh5DnqnV7DrtbFgfz+o
         m/zMEnhpyBPVXw1OvyXDAEd15h3liNqpdQvkAXiVUA+6jnCk8WSJ2Qxr6DOcJJyPlNMz
         H0IaQtsvafAZkjpY4fRdiSWp/yK1q6ttcnH6AlbBh3oSfXmHkaY77xFw5Id2En/AxRZm
         vzoKO1LUxHEfpImdlI3zgxhdUmK7RwI6NlhoDHJ3QLwioM5XtT0AXvRS3NThfFcfVb5h
         qUyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        fh=F4T2yM1Xt244WkTe9PvjQLBUjab3HxnBZKfHKRyjgww=;
        b=WdBDPt+9FXC1UIzCbCY4sb7N73XgnjFL0pldgtH5U0kRDEhtfS0XzcwgcQN4w21xqr
         IqY5W012LoDe1ZNCDELCLAHp+/gmMPFt2e61jlgZvaXHOXXZoZxEhDAl9Xtz5+q22Vh/
         CWpHEdRsCR1Ja70flttGGPLI970vPgNZQA3VPL8+Fk+WczoG6F7DhcHdksJnwWBlKNl4
         pk5thlr94zHFMTSMabLyubiV7zNHoAG8o0MapfXvrFFv+27pUlC1dJbDwc0uprEw4xAf
         H0WF61Osayb9w3DOke08PrFH1HY+KDw8i3VodJMndS1b+LFBAU8jq73PWmpDb9FaSyGH
         PiQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178354; x=1797783154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        b=knYe+WG6zWi6SiU4bTgGIaCctE5D50FWcqY0YnBaVAabuHc2LzMni3PIGVTjeVah+h
         DGua6H8TAbhzA0gUrePMvTdAciUXYNikDuQCpciX8Pp+UDyvFI/G5GNzrisOSzpW35HM
         Zsm7L8IaOefGw/OmtgIHTNrXfiQyrAg0nTr0akoluSUoni7baV7O7eUJKRotDceLwQ3o
         GDSkj/HWdfr5i+ZoJaqKkRvUemLWIm34mtdWPTuMOKwTvEeNMPpKHcO6NUGOk53eH7tL
         dwlA6fnb9G5MmLLEhdKJKW6/QZkypxDC43jns1+2N2geITXDe3oRurVaHW7cN8o+e6xB
         VrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178354; x=1797783154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs5nSeJOKcy1rRYfxhL+opKuRmavnNFVyFwJJ14ozx8=;
        b=ks//BIKzWdyd9ErXPffMEut6huCxUGMZ9ruCEoN37OOzBGM+G8oxrl9pMEfPCWWGd+
         MYmlNrGyo/Lgi46Cea40j3hUM/0dQDGPsejIteEQHCMyloUtu1cAMA67cyZwOtWW8tee
         87GiRdFcIspv8ke0KPNC8dKMbNkPv93eyrLJ6NoNAINgchI3lvmuIaAwyljwfckPPL7H
         2Q/Ux5b1AVBhttPqFDYD6KWSPyixsgRxcgQiKhkdiQwezoXq2ZZkicuNt9oszfxnK/5U
         LsfttN8TrX8Dh0eSPaKlUBCvr6FeBCJX/Ar9sYY28zqPXtYU74/Sm8VoCBsL/XPjjhiw
         uJJw==
X-Forwarded-Encrypted: i=1; AL+hErGYkN60aUrM4+W1Qcb0B3YmyZFCavt0atIh0lgl+Qr7FSnETXeQqNn+GT/k4zIrUSrzHCAplwRlMBJ/HHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIOxME+Fj7v+W62ZZSTjUtiVUoX/mj3TJZayfp/dmXCku3Q7Wq
	rq72FQP3HqWehKB5UraJaX+xfL7+6JMLeCBGfEn3+CJsbQpvybcAFkJVSX3npnaoXnwdPzdCoRm
	NQM2TjWv+2An2CFa6lpBPnqy/2sgN2FE=
X-Gm-Gg: AZFdTZfaqP6Eew0ILM4B76sOiSs/v3u9yzKyXmuWMUN716P/WOa/Vkird2dXhCHakgf
	/NHcdomSKQw7ll0K/Et0AnfC0MKgY3HKIJgfzIf6mKD2y7CrIafGtOOcDF+RC47p1w+9J7H9vx5
	eSEZ3byTFbksAm0xODZKcTiqHZvrd7gNSFqAM3FHpiyaV5rh6PPPOSJ+92S2xAKTjbDxPuFxHzM
	eZxw4hTmWx9jNUkUJmqK4VhdhDPK1lgdeHSyPRfC4IGaM1wue+LUpPZ9Bkl4Ds6GG6ZaTbogqac
	xU95IHF2lTNqjH6dg/5fv6u1UfldkQ0SoeXWcii5fpD/U94fv+M+hsEEfazN3rKWP4fq3rfTVnm
	FfcJVdhS1WCoFnp8cdmU7NGaONsqTXznRicWkeIPsEkk1RI2U63KNGTbI1WOgTvL51QDEoLMURd
	kVsV0EkREYifxKP6iq1XhzHOev5Lr2NXVzpaUi3/j4GKKTU07GKfuMCQRxByfTIxlPRGM1fdgad
	pJFimzkOPM8vie9lI0ywVeJ1G/gEXHgRN7RpVv5ZBU4kutWfWO3jOQ/jezily6IglVFMiLlPyZG
	vWMgWkWTMZum
X-Received: by 2002:a05:690c:f09:b0:8b5:2fa8:a678 with SMTP id
 00721157ae682-8b77779bcebmr15737337b3.14.1797178354223; Sun, 13 Dec 2026
 08:12:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com> <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
In-Reply-To: <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Date: Sun, 13 Dec 2026 08:12:23 -0800
X-Gm-Features: Aa3M54rdSObJoZ00t1SSIBhOHuLxAWoOe6SlOHEl21ye0QnOraS8TfA0wDYP6gw
Message-ID: <CAE5sdEgCBdX9xnYrfYBY90DZfYae46x4uEeuSJJ7p3_+4moiBA@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 13 Dec 2026 at 08:03, Svyatoslav Ryhel <clamor95@gmail.com> wrote:
>
> =D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17=
:48 Siddharth Chintamaneni
> <sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> > clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
> > if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> > property, so any Tegra114 board DT that enables the DFLL without
> > providing its own nvidia,sample-rate fails to probe it and gets no
> > DFLL-backed CPU DVFS.
> >
> > Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> > tegra124.dtsi. Existing boards that already specify a board-specific
> > value (such as tegra114-asus-tf701t.dts) continue to override it.
> >
> > Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
> > board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> > scale up to 1.9125 GHz.
> >
> > Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
> > Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> > ---
> >  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts=
/nvidia/tegra114.dtsi
> > index a5958f3a965b2..74c35fa3a4187 100644
> > --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> > @@ -987,6 +987,7 @@ dfll: clock@70110000 {
> >                 reset-names =3D "dvco";
> >                 #clock-cells =3D <0>;
> >                 clock-output-names =3D "dfllCPU_out";
> > +               nvidia,sample-rate =3D <12500>;
> >                 nvidia,droop-ctrl =3D <0x00000f00>;
> >                 nvidia,force-mode =3D <1>;
> >                 nvidia,cf =3D <10>;
> > --
> > 2.50.1 (Apple Git-155)
> >
>
> NAK, nvidia,sample-rate was now added deliberately since 12500 rate
> may damage other Tegra114 devices if they do not overwrite it. See
> here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/

Thanks for the pointer. I'll drop this patch and will it be ok if I
keep sample-rate
in the Surface 2 board DT instead when I submit it upstream.
