Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938155;
	b=uVRy1PhzNWIi33MTxSndAhJZeUG8OpzBCSEhiTDqV6TgtUwsoUxICtK7F/1l1atldSa3
	 p1aOtvCYn5oSHsdnOzEHPiQpKLUn/wY1F/0txdJvutR4TZf38iZewS6hCxdJIYxbexxy0
	 /hoBHPKlXRyeAtqE5juo3fsimRtTrIejLskqBvza20Kbb65tOhbGPzRx8kPy6314LVvqP
	 FMlhwRvEzB11+QzZJyCjAOw8b31znEm/juxD17AkzdQ2hu4+6g3FTmckKSnGiYOL3fIaQ
	 3J1QjOZoW2H0ne10OypGVs3pwOl2jcUb+dE24qLr8B1qsX8Dzj1HLll3YWcIYkBlyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=P07G1z1tkFzhDR5L4pxDm6jcpa8LGpXX11IYq03AOcs=;
	b=3Nt3IquqV0hlW9stEAq7+hI+gspfyX8Y5wEvCANxK+ctuc9qwoQSxIvpsvDkuZRb5y92
	 UKAH3gRW1kF27vuvCMImUqNcDAX4bUTE8/91CnYF1eHIsLW4cKB321y3H7y+JQxrPjrMP
	 vqavZjvlNzhweI8oUS7Usg3ty1IuOQGdUFn5iEVTR2RNxN4s1dDQZ5/MzyUwTRJwo/90H
	 9DQpSGpO/KZelwwjpdGgw6OZVBgnfaWlu0ftuJ3EyORPdcoZkZrBsINCdbxcOl+hoAuZn
	 RUvuRRDF6aDg2CQtNxoznX8iGM2EVwyoMDIuWVbCAxwF4tBW1Fid9EfrY88ScLMya8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI0YNnio;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5757E606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5757E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI0YNnio
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so119790305e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795938154; x=1796542954; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P07G1z1tkFzhDR5L4pxDm6jcpa8LGpXX11IYq03AOcs=;
        b=YI0YNnioJQBrQw5IMZMrQYbMPy19SU8LGELePx06iNtCBMD10+v/9OOaFLOo9hhgYf
         85qYzYGBe1zxI8ewgoT2C2fEgGMfWDY5WP8IoK3RixKSkGZHWe0nwYz9rFl0H9CJSkEQ
         Z+CteZBNrz8Dq7WwK4nJxlfWnBbQOh3N8mEXv92hLoIOrfjJbVC3igJQgE2nsxT+UFcG
         z2WQcRe9eThkeXVCR/KEfutQ9ZIQAua9EVu3HWWidmROsnwj9w+zjr7CUT5ojPKYyjDd
         fCzOgRnNl/1G18KvNFokbZPVWbDLowo2nKXaJ2FQvVs++Tgikgh2Q0tW9cjAVA8cBtBN
         YE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795938154; x=1796542954;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P07G1z1tkFzhDR5L4pxDm6jcpa8LGpXX11IYq03AOcs=;
        b=XIdF+wOmn9ZY3FmOEFdr0kvk/ko8Cao/Te/BsrMpG/iBN55/VDCnUK20v7kdBZ1dbO
         zcbj2t+66dSdqe020755cK8NJjyHoCvXIFUkUKfBgQjG7wzGDyYnV0Q5EXLiJMG+2BQ1
         ZNF2lOBeAhEQieMgZtDUP9eOEkTvPMxQjCd+qMafsxALa/CWFlOBdbpF9HRx5SymAT0c
         MVlZImJA8HcnHyZCgU8kG5bon53XDaw/MXillCFli3eEAHpkYqVV1D3jsDO2Wx/j6Cdv
         Rm+Drwep88bcXd06b5EWyMOVgZtR9NrKEOatBuzGPeqJFU8buVF+HHkGFR934XNqSBpp
         hmNA==
X-Forwarded-Encrypted: i=1; AL+hErGAeLustt6fUOL7TBLJ5fvdEg1BFVtrQK/a8xaeMTWhlktVaIHklQ3/gv0p8c7/YUhsS2e2fwxyUCy+nLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vAC+eBE3vsDvXJwbMVH8OdP8wvXY37Kn/oWiPwHDxm6zezkpq
	D27d5CBzBlMbjl60F+7XvB0pgkLMH/le4Ljvtl5C/YK0smQ1UlS9G87c
X-Gm-Gg: AZFdTZcoMzYSTFCkQFx17s8b6JwC7rdt5MATjOyhgcVKQOLI+VaRi1cc3VxO6yxlr8q
	dBXsBphdeibR02Yc9RRD9Pka0KSLt/v121+aRTMnO5eL3lQVPoxbGeokUZLS8fTT2DIdYpJhonr
	W62LMh2jfZSvxryVO/xzAN47jn6G4+WloNNjtxx5S9vhX3U1IomSK0VtkWzgu5OHKPb8/w2QQ5G
	ftp5dxu92pXodExPb9plWr7vDfRO/XvvGjqXnqZZ9YenUIXEAQgD9/m/+NMl+0qKGl7JAjsom0w
	kqtWuiQXiP+q+cKbjS2RFUf7zhTlyaUFfAv/4bC4V0HB6Y1wtyWo50VBKLeUyOpmWbukECLTZpN
	KEbokHOm4HiAIUX31ifc9JzpDP9u9yXdPBM7F+8rQNAlMztzBEpPDfuIXQuDO2ijzDCXvIHhUqf
	vKXz6kismUuzKwaP20pHVwJlzZwupLcnGlg16fzuxLJ1xvQcPRcJtHK5yYEZqRdilW6lDrWkOdX
	o6QWTbO3E86zI1vWLbpcr+5R9VyBMY96xly8xmi9EcY7Ouq6qkfJHh5R7k8/hhZ+jMFrU8Wzvrg
	HkocIY6Ow4jFRIHdJ/ev6+DK6DzYd9bot4EIcU7e5vZc59nN9SpZJOGKq3KQNau9w72LS4V1
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr632400085e9.15.1795938153546;
        Sat, 28 Nov 2026 23:42:33 -0800 (PST)
Received: from [192.168.0.220] ([84.117.81.82])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067846esm603097255e9.4.2026.11.28.23.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 23:42:33 -0800 (PST)
Message-ID: <3da13e9348af47870f86739ce97dcb13fc2334e4.camel@gmail.com>
Subject: Re: [PATCH 0/8] ALSA: hda: Add AW88399 HDA side codec driver for
 Lenovo Legion
From: "l4b.bogdan.barbu@gmail.com" <l4b.bogdan.barbu@gmail.com>
To: Thomas <cyberfix@gmx.net>, Takashi Iwai <tiwai@suse.de>, Mark Brown
	 <broonie@kernel.org>
Cc: Marco Giunta <marco_giunta@outlook.it>, tiwai@suse.com, perex@perex.cz, 
	lgirdwood@gmail.com, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, 	rafael@kernel.org, lenb@kernel.org,
 hansg@kernel.org, 	ilpo.jarvinen@linux.intel.com,
 linux-acpi@vger.kernel.org, 	platform-driver-x86@vger.kernel.org,
 wangweidong.a@awinic.com, 	nadim@symbolic.software, imitoy@imitoy.top,
 munzirtaha@gmail.com, 	yakov.till@gmail.com
Date: Sun, 29 Nov 2026 09:42:31 +0200
In-Reply-To: <204bfdd7-04c7-4fa7-8626-0fe5f5c0e757@gmx.net>
References: 
	<DS7PR19MB77247D9AD698CF0FF37DB58BFCC62@DS7PR19MB7724.namprd19.prod.outlook.com>
	 <06572961-d2c6-4de5-9102-2b5fc6d5ef5d@sirena.org.uk>
	 <87se548s81.wl-tiwai@suse.de>
	 <204bfdd7-04c7-4fa7-8626-0fe5f5c0e757@gmx.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

I have the same laptop model and experienced the same issue. I would
like to confirm that this fix works for me. It should be considered for
upstream.

Cheers,
Bogdan

=C3=8En data de Jo, 30-07-2026 la 20:08 +0200, Thomas a scris:
>=20
> Hi,
>=20
> I found an additional Lenovo system that requires the existing
> > ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN|quirk.
>=20
> *System:*
>=20
> =C2=A0 * Product: Lenovo Legion 7 16AGP11
> =C2=A0 * Machine Type: 83Q8
> =C2=A0 * Codec: Realtek ALC287
> =C2=A0 * Codec Subsystem ID: 17aa:3956
>=20
> *Problem:*
>=20
> The internal tweeters follow the master volume correctly, but the
> bass
> speakers (woofers) remain almost at full volume even at very low
> volume
> settings (e.g. 5%).
>=20
> This matches the behavior that the
> > ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN|fixup was introduced to
> > correct
> on other Lenovo systems.
>=20
> Without the fixup:
>=20
> =C2=A0 * Tweeters are volume-controlled correctly.
> =C2=A0 * Woofers are already loud at very low volume settings.
>=20
> With
>=20
> > options snd-hda-intel model=3D,,alc287-yoga9-bass-spk-pin|
>=20
> the problem disappears completely:
>=20
> =C2=A0 * Tweeters and woofers track the volume control together.
> =C2=A0 * Bass volume scales correctly across the complete volume range.
>=20
> The system contains multiple HDA controllers, therefore the model
> parameter must be applied to the third controller (|,,|).
>=20
> It looks like adding the following quirk is sufficient:
>=20
> > diff --git a/sound/hda/codecs/realtek/alc269.c=20
> b/sound/hda/codecs/realtek/alc269.c @@ + HDA_CODEC_QUIRK(0x17aa,
> 0x3956,=20
> + "Lenovo Legion 7 16AGP11", +
> ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),|
>=20
> For reference:
>=20
> > Codec: Realtek ALC287 Subsystem Id: 0x17aa3956 DMI Product: Legion
> > 7=20
> 16AGP11 Machine Type: 83Q8 Kernel: 7.1.3 Distribution: Debian sid|
>=20
> I have verified that the existing fixup completely resolves the
> speaker
> volume issue on this machine.
>=20
> Tested-by: Tom cyberfix@gmx.net
>=20
> Thanks,
> Tom
>=20
>=20
> On 7/27/26 15:41, Takashi Iwai wrote:
> > On Mon, 27 Jul 2026 13:57:06 +0200,
> > Mark Brown wrote:
> > > On Fri, Jul 17, 2026 at 03:25:02PM +0200, Marco Giunta wrote:
> > > > Several Lenovo Legion laptops (Pro 7i 16IAX10H, Y9000P IAX10,
> > > > Pro 7 16AFR10H, R9000P ADR10) use AWINIC AW88399 smart
> > > > amplifiers
> > > > to drive their bass woofers, connected via I2C as side codecs
> > > > to a Realtek ALC287 HDA codec.
> > > The following changes since commit
> > > 1590cf0329716306e948a8fc29f1d3ee87d3989f:
> > >=20
> > > =C2=A0=C2=A0 Linux 7.2-rc4 (2026-07-19 13:54:41 -0700)
> > >=20
> > > are available in the Git repository at:
> > >=20
> > > =C2=A0=C2=A0
> > > https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git
> > > =C2=A0tags/asoc-aw88339-lib
> > >=20
> > > for you to fetch changes up to
> > > 15c9fdb3c39d5073463ffa746cc64ad9682c875f:
> > >=20
> > > =C2=A0=C2=A0 ASoC: aw88399: add channel setter for HDA side codec (20=
26-07-
> > > 21 19:16:08 +0100)
> > >=20
> > > ----------------------------------------------------------------
> > > ASoC: Add AW88399 HDA side codec driver for Lenovo Legion
> > >=20
> > > In order to support AW88399 HDA side codec used on the Lenovo
> > > Legion we
> > > need updates to it's ASoC driver.
> > Pulled to for-next branch now.=C2=A0 Thanks.
> >=20
> >=20
> > Takashi
>=20
>=20
>=20
