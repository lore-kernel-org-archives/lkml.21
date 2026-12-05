Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506929;
	b=uVeQ7/lUty4+3Wnlu99nQhz4RX+kIutjp0PgXKz4du8443/qRFZxdyvI7keYETwjvjiM
	 AsQYDJIFoPumVFbuCNNuBlmsyChPNbvKTPxOZE3K3ns4CjA5V+rfP6jwGBQtklE326orM
	 Dh4ciRNIwDyGneYuet8gPByE4W/5Xe4v0cHKXKy7XZTdwIIfmU7xtDbHnnyvpihT79pvQ
	 RAGYLpA4MGMSnnLxRUnvJpIhBhgwzCVMi8u+6gjIDqxucTwRTXanGoZJhTm9wovSdcDns
	 tJZmNtwgPxl609vPMPZ9tVnlJdte1kTMf/1dPKUW5KXMXRjw7y9MkVjYUEB8AnUBJdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZW0nVnV0fS7owyEMASUX/j2JK/Kgepuw+vkBvY6zOmU=;
	b=cHv/tasxE4TItKdHf96ZErHMDrEiV/N/tcU3wIvlCbYDa9smbeIX4MUI6ol+q4w1ZrKG
	 zDXhF73MlbMfaMDSajfrbfoVPzkBO8WWEIDAij16RWJzkFcT1kxNmTdUfCMXBuTKtKlfk
	 1Tlmf9UGllbyM+rrDFCqcGBXN3txAhtkjD7uLc7O5omt37vkU0ZzePEmGMFmhyeIFL4ol
	 f+YqUn4PyD0lMiy+i11PyEGBFNaFiV51zKoygBz7ik0XFAzXJ4guz6Yx8ruPLT1jc1slG
	 TSGEQzIsTn7zNIViTf+MPwIIS3mS18no0Dpp6WM/ZAfbAaEQUWC9ZdK4lNlr3kMZz5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hh6v2/Vs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58352606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58352606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh6v2/Vs
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso2583973a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:42:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506928; cv=none;
        d=google.com; s=arc-20260327;
        b=W4rU1tRNaqLiAfnblD14D+PnFuVOjM1gCho9BpPgzWzvfD3UuTE5q85kSPWCooeiCk
         oqIcUp9dNsqj9Y5Xwu/o50P2dsyyrW0y4SAhyV+qv0rFShlu0unflH7o15yYti0g59CG
         oJCIiq2Stb/EMACxEu7Ff7lNpueFi8iIFNIQ8HivQzrkUNppyyNHdDH0G4f8u8NrB1+q
         JdcL5tb0k65EjZ/ci9ugpR8V06trbXA5EtSk/jNhEkExmWc8m+1/hQSnwK5+t9hHnvaL
         RplGi5wcZBEgxyQLKmlmlGkFXWx4G+o+xyA+Xb/nIE21utuczE3CBkHl2ogYSlK5at6m
         O4tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZW0nVnV0fS7owyEMASUX/j2JK/Kgepuw+vkBvY6zOmU=;
        fh=vFGKX0jtMzBlgpkt0p7jQ7L1R5HwEjxe/yphB0iu10k=;
        b=RJ8RjFyGgGF0MHE0ys+n07KFN4qqi9hQaZn+Uj91dln40yhKK3A/WIutvhhWw3YMUZ
         qCC44KqQLUodzC25gwK24MZSUPEcB4J64ZB821s2IaqnGEr/5t/4RC3YxYvHX5aC7XGa
         TWHbFCzY2QmtHB4UvQ2mq4wB3xPsssOl0ntmbx+PBv7m3xgc7HD+urUXj7I9xs+cUlRK
         9A+sWaP2qIDDO8F9T53Qmo7q+l2azgEGD6MEqtDgb1xWsB7Kx8SRYEcgoKS+MK2norAX
         ygDAx4+qTb8mZke/L4cserYCTqVraKNzDCwkgg7xuQM0euLSEAKNRBaaiQddHsU5K+mc
         5n3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506928; x=1797111728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZW0nVnV0fS7owyEMASUX/j2JK/Kgepuw+vkBvY6zOmU=;
        b=hh6v2/Vs4PNz+qCx3a7b8djMpsFtRVFJjScVvNdMCoBVO8CfReFgoVTuFiqOq53a04
         /Iujzo2APx3dzHnMgiUeYf+tuFxbUewcnlkEiqopD1JBxKJwHo/2GL2ONpZ7TqZZVAan
         Mn+pQS+ZBZRGAZgW8jABH1Vo/WMFucNS2ewi2JdrAkNPXUgr9XbvxFTTICMwFm+PKZ7J
         tH1w1wyJk8RYiYrArqbG1lqa3aeWBSnErOAty3xrOi1wOSz4nX8yFBfw41XfytQzlZpF
         PLEYfxJKhG/URq5PV+fkXctFTb3GJt7+a0ckogZjNklw6madi1hOP0fbQZ3F1AVIgLH7
         PaJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506928; x=1797111728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZW0nVnV0fS7owyEMASUX/j2JK/Kgepuw+vkBvY6zOmU=;
        b=te7e7R/rB20SQdbwVJo/u82nP9yEfTqYWlBVKa7NtkrnPwuJPJkpzVsaGI7TFnzsHO
         uQUwow4a236g1w+M52TftL1ssZDO79KdaPXugaN3UwNVzwxzlPQAgrq7DNEEFKM/q6mm
         M+BbYfYeMdS8XxYi5aC5KScadC2tbU8SI4vE/0TY0HN/MMQXp+vypuQT3+ruN97d6vZX
         qbo6349vA7eqK29uYZRMjU2nKslyjdpmrI40IjUrnQCeIB8nIEy2QhO/PZT7jQceiK0d
         fGAxW1lr0p9zchK3QO3j/bEK+bYKJEZydy0xkiPJgxmEKApEU1S5xqzM1zgq+z8aYqBE
         A+UA==
X-Forwarded-Encrypted: i=1; AL+hErEPY+UD0oK4Anbw9YT/WaAyY8xK0gEi1I/Uthgfw70Q4XV0ngsnyPvBkWKMQMaFY2VpW6lYa4yGJ2CzvSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHCKJ5HzKjqsH8ysAfPF3Uj9cWAyDg8+H4/+AuCOywrt4tK6Uf
	9LVUAOOa3yJ4gp4/YLVQ8BUQ42tWBubUeLes/3CN95pQ+PveQP1uwlzgEYSMcT5QsHhQeuG/38U
	rc5LgUvr8xGDU9AdsLjzUkB3iNmLwFac=
X-Gm-Gg: AZFdTZeT9XHHSFo1/NDlo1gBmJzP5/6Gs2lGRUj2KqtMVE1ndeKilL5YFyZSYYoFkL6
	wTL5f9nUEETBfJPSENOAViaVDrTba6/qMMcgcnZOp71uzQd7DMgDc2cqY5f6p6y+MMczj3exKux
	PrqwtxIJ/pZXKXGklgI9YPN8zZ5/qiSPa3JRCMGxWTrzJCmbm941yQG7ozWiwCywGn7znv1Ay8K
	j71FLItaGf63CB+0b/V4+mwGwWi9+YAp46GbELjcG1lyvqxM3LEVYUnOaF5DCuwoveaYr0McTFt
	i2evZoqc4jqmebupfbBdYbcdqqxu6HqzixC7KHWmHf4XZ3i7PIcMZW2R33mXGb751iTTTbxexs/
	hYjfJtQ7G8Uc5RJkzkOM1aFR21HdBs+NjAHnJKCHvcVJrzBDbZfCSR9Xb+9CzWvW1svzBJ92mUy
	QJ3q00iIOC3U+vtyzLbbs=
X-Received: by 2002:a05:6402:5486:b0:6b9:c43e:19df with SMTP id
 4fb4d7f45d1cf-6bcc1f46cd8mr3648319a12.41.1796506927586; Sat, 05 Dec 2026
 13:42:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260906202439.209462-1-suzu1dev@gmail.com> <87a4psqkbv.wl-tiwai@suse.de>
In-Reply-To: <87a4psqkbv.wl-tiwai@suse.de>
From: Hsinyi Chien <suzu1dev@gmail.com>
Date: Sun, 6 Dec 2026 05:41:30 +0800
X-Gm-Features: Aa3M54rIjg8cN1SsQbCXSJ2sVxJKJMzJlOmleM3UUBYdUt-yglGHpsrUMxBSNSQ
Message-ID: <CAOK8ZzDzLv5c38sqMRiyKbwp5PeW=c_Qut3zCZqHFicStqC1-Q@mail.gmail.com>
Subject: Re: [RFC PATCH] ALSA: hda/intel: Disable power saving on ASUS GU605CX
To: Takashi Iwai <tiwai@suse.de>
Cc: tiwai@suse.com, perex@perex.cz, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> First of all, note that the power-save deny-list is a last resort.
> Often better to tweak the existing quirks than disabling the runtime
> PM.

Sorry for the late reply.

You were right. The pop comes from the headphone pin control write
in alc225_shutup(), not from D3, and a codec quirk fixes it. I sent
that as v2:

  [PATCH v2 0/2] ALSA: hda/realtek: Fix headphone jack pop on ASUS GU605C

Patch 1 also changes alc225_shutup() for other machines that already
set no_shutup_pins. Please tell me if you prefer a change that is
local to this model.

> And, even if we go for the pm deny-list, you can just add PCI SSID.
> Both models are very likely same configurations.

v2 drops the deny-list entry. The new fixup matches on the SSID only,
so it covers the GU605CW too.

> Last but not least, you must provide a full real name (or a known
> identity) in Signed-off-by tag. It's a legal requirement. The From
> tag should also be the same, too.

Sorry about that. v2 uses my real name in From and Signed-off-by.

Thanks for the review.

Hsinyi Chien


Takashi Iwai <tiwai@suse.de> =E6=96=BC 2026=E5=B9=B49=E6=9C=888=E6=97=A5=E9=
=80=B1=E4=BA=8C =E4=B8=8B=E5=8D=883:22=E5=AF=AB=E9=81=93=EF=BC=9A
>
> On Sun, 06 Sep 2026 22:24:39 +0200,
> Suzu wrote:
> >
> > On the ASUS ROG Zephyrus G16 GU605CX, the ALC285 analog headphone
> > output produces a loud pop about ten seconds after playback stops
> > with power_save=3D10. This was reproduced with iLoud Micro Monitor
> > powered speakers connected to the 3.5 mm jack. Setting power_save=3D0
> > eliminated the idle pops in repeated pause/resume tests on
> > 7.2.3-arch1-2, with power_save_controller left enabled.
> >
> > Extend the power-save denylist check to cover the tested Intel HDA
> > controller (8086:7728, subsystem 1043:1034) on this board. Check the
> > DMI board vendor and name as well, since GU605CW also uses subsystem
> > 1043:1034 and has not been tested for this issue. Keep the existing
> > pm_blacklist override behavior.
> >
> > Disabling idle power saving can increase idle power consumption on
> > the matched controller. A separate pop during shutdown was still
> > observed with power_save=3D0; this change does not address it.
> >
> > Link: https://github.com/omacom/omarchy/pull/10498
> > Assisted-by: LLM
> > Signed-off-by: Suzu <suzu1dev@gmail.com>
> > ---
> > Validation completed on the affected GU605CX:
> > - Built and booted the complete patched 7.3-rc1 kernel; the native
> >   kernel build log contains no warnings.
> > - Verified that the loaded HDA module's srcversion matches the built
> >   artifact for 7.3.0-rc1-audio-pop-test.
> > - Confirmed power_save=3D10, power_save_controller=3DY and pm_blacklist=
=3D-1,
> >   with the expected 1043:1034 power-save denylist message.
> > - In five samples spanning 40 seconds, the Intel analog PipeWire sink
> >   was SUSPENDED while the ALC285 remained runtime-active with
> >   power/control=3Don. This was sampled observation, not continuous trac=
ing.
> > - Intel and NVIDIA HDMI codecs were observed suspended with
> >   power/control=3Dauto; the NVIDIA HDA controller was also suspended.
> > - After booting this kernel and receiving the pause/resume test
> >   instructions, the user confirmed that the popping was no longer
> >   audible. The exact number of cycles and pause durations were not
> >   separately reported for this patched-kernel test.
> > - The earlier power_save=3D0 workaround also passed human pause/resume
> >   listening tests on 7.2.3-arch1-2, with controller power saving enable=
d.
> >
> > Headphone switching, internal speakers and suspend/resume checks have
> > not been reported for this patched kernel. Boot-time popping remains
> > unverified. A shutdown pop was previously observed with power_save=3D0;
> > this change does not address that shutdown path. No reliable measuremen=
t
> > of additional idle power consumption is available.
> >
> > Test-build context: an Arch-derived configuration with debug informatio=
n
> > and BTF disabled was used. NVIDIA 610.57.04 test modules required a
> > separate local adaptation for the 7.3 dmem cgroup registration API.
> > Those modules built and initialized; their objtool return warnings also
> > occurred in the production-driver build. The NVIDIA adaptation is not
> > part of this audio patch. Full graphics regression testing was not done=
.
> >
> > AI assistance: I asked OpenAI Codex to investigate the idle pops
> > and prepare a GU605CX-specific fix. It assisted with the patch,
> > changelog and build/runtime checks. I performed the listening
> > tests; results are described above. I booted the patched kernel
> > and confirmed that the idle pop was no longer audible.
> >
> > No introducing commit has been identified, so no Fixes tag is proposed.
> >
> >  sound/hda/controllers/intel.c | 22 +++++++++++++++++-----
> >  1 file changed, 17 insertions(+), 5 deletions(-)
> >
> > diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/inte=
l.c
> > index 24015c73a..6da1d7ee5 100644
> > --- a/sound/hda/controllers/intel.c
> > +++ b/sound/hda/controllers/intel.c
> > @@ -2328,18 +2328,30 @@ static const struct snd_pci_quirk power_save_de=
nylist[] =3D {
> >       {}
> >  };
> >
> > +static bool azx_is_power_save_denylisted(struct pci_dev *pci)
> > +{
> > +     if (snd_pci_quirk_lookup(pci, power_save_denylist))
> > +             return true;
> > +
> > +     /* GU605CW shares the subsystem ID; only GU605CX was tested. */
> > +     return pci->vendor =3D=3D PCI_VENDOR_ID_INTEL &&
> > +            pci->device =3D=3D PCI_DEVICE_ID_INTEL_HDA_ARL &&
> > +            pci->subsystem_vendor =3D=3D 0x1043 &&
> > +            pci->subsystem_device =3D=3D 0x1034 &&
> > +            dmi_match(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC.") &&
> > +            dmi_match(DMI_BOARD_NAME, "GU605CX");
> > +}
> > +
> >  static void set_default_power_save(struct azx *chip)
> >  {
> >       struct hda_intel *hda =3D container_of(chip, struct hda_intel, ch=
ip);
> >       int val =3D power_save;
> >
> >       if (pm_blacklist < 0) {
> > -             const struct snd_pci_quirk *q;
> > -
> > -             q =3D snd_pci_quirk_lookup(chip->pci, power_save_denylist=
);
> > -             if (q && val) {
> > +             if (val && azx_is_power_save_denylisted(chip->pci)) {
> >                       dev_info(chip->card->dev, "device %04x:%04x is on=
 the power_save denylist, forcing power_save to 0\n",
> > -                              q->subvendor, q->subdevice);
> > +                              chip->pci->subsystem_vendor,
> > +                              chip->pci->subsystem_device);
> >                       val =3D 0;
> >                       hda->runtime_pm_disabled =3D 1;
> >               }
> >
> > base-commit: 45b5beb60bf7bd41c55ef17f6f2d28b351fad6c0
>
> First of all, note that the power-save deny-list is a last resort.
> Often better to tweak the existing quirks than disabling the runtime
> PM.
>
> And, even if we go for the pm deny-list, you can just add PCI SSID.
> Both models are very likely same configurations.
>
> Last but not least, you must provide a full real name (or a known
> identity) in Signed-off-by tag.  It's a legal requirement.  The From
> tag should also be the same, too.
>
>
> thanks,
>
> Takashi
