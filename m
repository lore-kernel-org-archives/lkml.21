Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262196;
	b=wLS199wH80g3q96G07D45q0nxPN7wqOHKqS3RNhHXw3qnhwLOk38gL96SL986xBmdVZe
	 XCzVPaJVxp3wz0ywiJ2Xr7CH8k6oy3we5PXBgGT/+sfjDgYlokAocjn5nSxR6DBrmZo/Q
	 90e98QwfJopoS7ow8iLlBguGO80gs+okHa/+76C3XGIAFx4KQbPs3+A43G1dGidRmfSfP
	 ErdXOtsBgZdl60F26r3nURLxLw2GY8VR4GkSlsk1GuKeDyZBfBNL+rVEDmF2v2cKmrBsv
	 lsaInkVqdUdH7vdIkHdh2tOBsn8unYSQ+zxAJg/mu2NiePligsrQ28Nedjl1TSscYzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
	b=D6E4sJh3b+N7rcfhuUcPuu3h5uo83DEDvEFnwEi40CrmE4gtCnizogfLwNgqrh6/bG7s
	 +oYlEaBDkR6ys4Fg4LcO1qqtQAjtXs8nBgvOE0O5UrdddQ5y/4oAQPgGku0TSBSC8bwu4
	 Ld7klyerPN8/ecd6+k9R8gBlkJZUycuhi598jSit4sAgdC583mVL+jg6nVwYxZ4Icec1m
	 PlkTUl0eOGPFLTDJsBni1DlN24faijcbFIrmzqFylMDbZKCIeOxzeeXDd9DYh13cd1cwP
	 /XIvm9m/G2xeA5eNH3hn3QdPZkcYFd2b/SXfnO63R6HX0Ebf1Ep7zoo87UJIn+P07Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxg+XqIO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7329606A698
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7329606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxg+XqIO
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4a7d3b51156so203873fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262195; cv=none;
        d=google.com; s=arc-20260327;
        b=A2+yfUvzrQbDL/J8CLuiyARmv6i1MGYN3IpDLQIpjT9D8btVsv738/0iSXbxcqCvXz
         GFmQ7Yqovfq50RF40wWGgwNqx33tr91gJWavtq5Chm+/sOamJuzi7afnG0FDcuBAw4rx
         hmtC3k4tsCEk3wrGLXKgwpH4ixozCPlJtUtNXNRDCScg3Ysya+qbGmJyNE4MmhmGOUZb
         hcQwrgvHFleOSfF6U+IH3sXJxqr8v0wUgoUGFAKtFUZJa1iwrsOeF63iUAKNCO2e34aD
         Om3SgWiHQkd4bYcPBIU8VohiR0whZleCHNuDSYlAXfu6DQtH49UqC64qTEW5HGY7zLLY
         FWIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
        fh=k61TG7t2TM6sd8HsSGOmAMp0zeSR1h1uRkvsHcpwYHk=;
        b=EYo3Uis4xBxztifHw028VLMMe1RNw4gkShXi5dcCXqbGegaIBgmbbd9ikBabh2Bk4A
         rotgaCMtfAPC7jE4WdqIZnAFrQP3bdCAWvcGtwjr8eLXO/PSijhCgc6XXUxPiIWxMUUt
         eP2lSoX4w/awR9wvlifPlUg4lekkW5ygxEtoXmU1ti5t4Opuefa2tQQa+lEyV4scG0tU
         9e40EyfQzWBAhCYlvW9o7zmFwWlCWCozIVFNrMojZgJ4ROTGxLN5fbfciFELoRQh6B6f
         S89To0PbU8lFaSUcWoW845Dez9DuLcgaVQjdI7Sfs9rWDmnpavNJw+8F7g3EnPv8Ow7V
         A8uQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262195; x=1797866995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
        b=kxg+XqIOzMpn0GiJ4CVil5JkiHApPqIhX4iKTn/DIK41xfVRdTr1j05NpnCjIFu6it
         hjtkKwLWE5PfSWeprPtuxoRUhxLTl/Rgc3Fh9ltXOm/ByKtCyLAvlKzLeBcijJLAvXTM
         Uo06FmaMjlSYs1T4jK7t1qzxMOmNM3roHUxPBy4BiOlyvpgKJDl/nKCoCUoioHM2wzDO
         VnLZ3Q4d90Abs5Q2OrbEoY1O4sWeY4A9B0ccAmzJ5oeppJknVQ+2Y/bxkeyckB4EBu8H
         pPRPGxfLo4Cq1Mbu8qGbOIfzhbNRfoBn0Bi5CrRKlXM0CBUZkM71jAuzxzsQCjNKmDaY
         WTdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262195; x=1797866995;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
        b=uMliaUl7bIF4GqV3g03+UvakwweRHEG0E9RJYtf8Q5usAp4jbLWj534w95uWON4dib
         zjd+qfytAMrYxDt8iATEvXkuY7pQKMwEEvJi/zYpEwYPS3Q6Rd2UarmBxknR+jvDEqfk
         Y6TTXRT+41MovDMvwfYJirXIZugNHWdss1RssPYVGrzjhDJ+F1pgeJtFknJ2mKtbc/by
         NUwYm3EijKKsQEBpPwtGBG010BQIlk8SBOz5mLrSGh5u9RmAjnCbK3OA2sdIE/vigQ1n
         kIgP0SyWE57jP53p416hemxrmOojaKI1qNS0XBRpvi9V5ABTt55GJvni5nu4pMJzxnId
         kzaw==
X-Forwarded-Encrypted: i=1; AL+hErEpumaLmBULW2reXzygn96f+uRheTmxr0YleV6bMrKhlru2YUSkauYXIbc8eyakCqc5yKV8iPHGcUTwOPo=@vger.kernel.org
X-Gm-Message-State: APuU4Z816Nm0R203HBPeAIgB5AhLWO4nUn6d8caRajNfNKVN/KwMiR4F
	J3QGj8gQ8e2ykqI89ADGGO/7ogQVkHpYR/8iCN51oBbg5FIXSBy8fyGovMVPwu93JwLmL57+gkn
	n7J63A68cVt8vLgvgMXPnoYJ9f+Qwih4=
X-Gm-Gg: AZFdTZd4ADp66fLMAvEu/QFijn+2LGjGUeSZDNcltwsORMNngjmX5TE/McYGpUtCVim
	jMleeAlVcQJtfDgyU3a8kWusJV8U8O+gV22XoJGw8VLudrW82DPaTd8UVF7Au3AFfuHEfpC9FbH
	RAksHP4Kk6HXakuAECkAGELefPRZBm1d22L/jph6BRNjcRXxhtEaCnclJl4fyTT3qI56bNXnuPS
	/JUGnvlE5ZlHW9xH0VJ7Fs7ddswyfUJZsvEi9LdXd7kv1tXpHqg+RoCryvWEEgcq1eJdNE9Qzqy
	kG2q20sDjIZZIQT6e0S7Bk8rMAO1+HzsTWY0p8Xk8USsNKkw9dEBfzVh/P79ObQd9ffpI7K2fbR
	PTaT4VjpR9C6jSwL+czf4pAFSRFWlOeZb/jqwtMBEsPnV3NrEFhwOQtHKfC10HzulVCEBnv+dRR
	opMCnvZ2kRPhl41ePNPv9ta9ncYda4f6XA9fbsyRoENGS9r7Kgre+AvsLolycSbUIgSKgrOqKjb
	gn5//tt
X-Received: by 2002:a05:6820:339a:20b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71c52a935a1mr11541652eaf.2.1797262194788; Mon, 14 Dec 2026
 07:29:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261024162109.307247-1-dev@deq.rocks>
In-Reply-To: <20261024162109.307247-1-dev@deq.rocks>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 14 Dec 2026 10:29:43 -0500
X-Gm-Features: Aa3M54o9xIS2dxlG-EWF3LcQt2XmkbUO-hedgZP8jeGntLYms_Ci2foNFlW81sI
Message-ID: <CADnq5_OYBi0=9oFG2Z8Sgrw8Q6FDtvTmAYEbckKANNZdqgBGsA@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/pm: use the VBIOS trained UCLK levels on the
 MacBookPro16, 1
To: Andre Eikmeyer <dev@deq.rocks>
Cc: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
	Kenneth Feng <kenneth.feng@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jesse Zhang <Jesse.Zhang@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Acked and applied.  Thanks.

Alex

On Sat, Oct 24, 2026 at 12:29=E2=80=AFPM Andre Eikmeyer <dev@deq.rocks> wro=
te:
>
> The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
> 1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
> as soon as UCLK switches into its third level. This happens at boot or
> at the latest under dGPU load and ends in a CPU CATERR that resets the
> machine.
>
> Apple's VBIOS trains the UMC p-state sets at 95, 496, 598 and 736 MHz
> (umc_info v3.3), but its pptable lists 95, 496, 736 and 750 MHz. Level 2
> then runs 736 MHz on a set trained at 598 MHz.
>
> Take the UCLK levels of these boards from umc_info.
>
> Tested on three MacBookPro16,1, two with the 5500M and one with the 5300M=
.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c   | 56 +++++++++++++++++++
>  1 file changed, 56 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c b/drivers/gp=
u/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> index 2d0508861..63b773252 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> @@ -470,6 +470,60 @@ static int navi10_store_powerplay_table(struct smu_c=
ontext *smu)
>         return 0;
>  }
>
> +static bool navi14_needs_trained_uclk(struct amdgpu_device *adev)
> +{
> +       struct pci_dev *pdev =3D adev->pdev;
> +
> +       return pdev->vendor =3D=3D PCI_VENDOR_ID_ATI &&
> +               pdev->device =3D=3D 0x7340 &&
> +               pdev->subsystem_vendor =3D=3D PCI_VENDOR_ID_APPLE &&
> +               (pdev->subsystem_device =3D=3D 0x020f ||
> +                pdev->subsystem_device =3D=3D 0x0210);
> +}
> +
> +/*
> + * The pptable of these boards lists other UCLK levels than the VBIOS tr=
ained
> + * the UMC p-state sets at, and the SMU hangs switching into such a leve=
l.
> + */
> +static void navi14_use_trained_uclk_levels(struct smu_context *smu)
> +{
> +       struct amdgpu_device *adev =3D smu->adev;
> +       PPTable_t *pptable =3D smu->smu_table.driver_pptable;
> +       struct atom_umc_info_v3_3 *umc_info;
> +       uint16_t trained[NUM_UCLK_DPM_LEVELS];
> +       uint16_t size;
> +       uint8_t frev, crev;
> +       int index, i;
> +
> +       if (!navi14_needs_trained_uclk(adev) ||
> +           pptable->DpmDescriptor[PPCLK_UCLK].NumDiscreteLevels !=3D NUM=
_UCLK_DPM_LEVELS)
> +               return;
> +
> +       index =3D get_index_into_master_table(atom_master_list_of_data_ta=
bles_v2_1,
> +                                           umc_info);
> +       if (amdgpu_atombios_get_data_table(adev, index, &size, &frev, &cr=
ev,
> +                                          (uint8_t **)&umc_info) ||
> +           frev !=3D 3 || crev !=3D 3 || size < sizeof(*umc_info))
> +               return;
> +
> +       for (i =3D 0; i < NUM_UCLK_DPM_LEVELS; i++) {
> +               trained[i] =3D le32_to_cpu(umc_info->pstate_uclk_10khz[MA=
X_UCLK_DPM_LEVEL - i]) / 100;
> +               if (!trained[i] || (i && trained[i] <=3D trained[i - 1]))
> +                       return;
> +       }
> +
> +       for (i =3D 0; i < NUM_UCLK_DPM_LEVELS; i++) {
> +               if (pptable->FreqTableUclk[i] =3D=3D trained[i])
> +                       continue;
> +               dev_info(adev->dev, "UCLK level %d: %u MHz -> %u MHz, as =
trained by the VBIOS\n",
> +                        i, pptable->FreqTableUclk[i], trained[i]);
> +               pptable->FreqTableUclk[i] =3D trained[i];
> +       }
> +
> +       pptable->DcModeMaxFreq[PPCLK_UCLK] =3D min(pptable->DcModeMaxFreq=
[PPCLK_UCLK],
> +                                                trained[MAX_UCLK_DPM_LEV=
EL]);
> +}
> +
>  static int navi10_setup_pptable(struct smu_context *smu)
>  {
>         int ret =3D 0;
> @@ -482,6 +536,8 @@ static int navi10_setup_pptable(struct smu_context *s=
mu)
>         if (ret)
>                 return ret;
>
> +       navi14_use_trained_uclk_levels(smu);
> +
>         ret =3D navi10_append_powerplay_table(smu);
>         if (ret)
>                 return ret;
>
> base-commit: 77f548b127c6de34ce271fa09ba270cb1ef9f2da
> --
> 2.56.0
>
