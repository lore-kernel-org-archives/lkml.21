Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796784568;
	b=F0PQ2o/g2PBPKHbZo+jBEFE5vs5aEpZYkeU7K5wE7AWTuda3qstqs19cNlTnq34uQmB4
	 5memcAXikr9pVnd8ewII5bZOuiE8etRZ7xiX9GmVjd+N6Vv4s/wkd+O/xp4DEJAJquq5i
	 ACCkH0Y0Lo7lSXmEm1ug1/ccwV+LMt2VK/So0we5JAa+KK/Tc+ZxoZmxHDEH00kRTRs1X
	 7d1zDZK4PBcnnCWI0IqCqYFViKRtWrNRpy9DMScdvSBT05e1P2W0I7CB32rB1ntnBx3ES
	 dAVwGMNP8BgA9LKaaxcq82j0i/LZQAoAOoLsrMgGBGe41l+yTkXGoiuozWp9uMuYy3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
	b=L7uBQ2cdrgJZUzcnov/igO3JO6HeUnci9KkJhGgIdGOoRXpGK9L7EOd0wE01DUELMxMs
	 AZIvsuLMDGHNR6w25AQGs/rlmMlHa2dkU9F+8u6bTBrnUOCKx4wzS1J3BT9HszucvVkva
	 YtN5iyCHKfZ9znu/AVot6r1hXgyX5ymIJfgQNHm69Nra79RuR90ZylMqm7Mz+HpSGLLkZ
	 QXSgG3wpsD76FCwnoNAw7p34+znqZu+Q8GtwismeSVahx9yS/SM1UNZt7OmnLJZqwcujq
	 Q+xS86iQJCwVYD26Cax1xZBnNHXuxElmcEXPNG5FZOZ19FBKm4mG63F7UVeu7No/r5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oc/xxhpw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DEE606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oc/xxhpw
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so708706eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:49:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796784567; cv=none;
        d=google.com; s=arc-20260327;
        b=VAqVivtE1GG/yOfVXKsvSclF8NIjOOPAXR0n0nV2uwgSldyxzJiTUeWfJv5A62QRwh
         p+4HHGEhH/h1Z8ddFiLD+aB9sEwWGL9Bj62YoW8y2Vah2IE0D4lgvoIGRVuXTLdrIKvA
         gllHkj7YmyzLB+zGzgWS0LBNVQzuTdnYl8HAzy4Fft/+6vBD4uNtlGrfO/P+9N7cGA4c
         ocHok4o28sdFg5F2W2UsIKQPzb01MRLVvWo9ZxcKD8DlKH1SjLNafgA5VhuWpaZqO8I9
         7J3bCkkGsmkFBR8eHa6ehMTq6fteoJJvuSFJvhKfLe7CzNf9q4Zuf3U57Vi4wJfRhs89
         /zPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
        fh=edBCTLsR/N8+tEDPh+vwSM3h2pysCKVEnBxgelpBPOg=;
        b=g9HvMBjbHjZvwFr/sQhlUrMATUDUon2s9Ijp1CSMybr7hq2lafmjtzpdu+rQX8XLu+
         htOTTwBK/2LFzwzmki4EznNzcuzP40dN0d8hB02sA1dj31Xs9oZBnFMzjYVSClQiFiIQ
         LUbXQMzfDdsXcm08YtpuFXGpARdO1KLFmKqeGB2SmqeUmTXLr+kRs5qzCCI7PWNL21+A
         ZaZNjQkKsZUyFvi98X5DeIGRyxZAZdSqK7b94Bh9Zj0SYxML3JWi/rcCCK7lZCUu4mJv
         dYMGSBFX9KC1300cD+AOsO4DT9wS74KMwUMJMuv2oXO7julaAH3DPxaEn+/pyaEWaoYk
         Mc6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784567; x=1797389367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
        b=oc/xxhpwOhc4y7ueO35fAzybL85yb7RYUGcw/TFmTGge8mO/62iKC0KPNypAQcxMRJ
         PKnEw7MKPc/TwOGBnr0aTnatSE1oN/738uXrEujTWbHjYM2hSTN4eVDbjx8if/wA/wtB
         nCrjbJe+gCjKC405KW1pnXkNrdS2gc409W5Rsz7DhG1LQwGFRLJ8sCMyLYTo2FyCpjSp
         d6TU9FrKWUOAvpGrx1sjaeMhrooOC/NlMDmhULT0owJvxF83O29AF6q32cqK//y1iPes
         GJnfEu5miBRrA+t/18eSF1Rn5Oze7Feimb4YCndC4noqCgImgN5JZI5CnLB5iHdWGXGJ
         PBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784567; x=1797389367;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
        b=AmTHsO5thptDd8Yxj+JXSeR1hhF2JtGmbSQyjvndXlcLma4uyaDPrOXBInMrrQPjX0
         J7BRGcFW0m/e/V2joy98KAxKAYJq3MoPLWl8boDND1lyij6CWrx12VebTW6SZuUfSNm5
         IZfEJsI/zU0PO83T2c2VSMhymDX/PoD5zBMFYTDwHhTcySFWn3dh0JeoHSjbzATi87P3
         C2Rs/8I0K8RaBTC8pF718RstvBxpkKnrfbzeRaiQTtLT09aqx1xscMOOpFqtSG+VxjTX
         e1ioiCcVeSw75qAIMZAhhcXbbR5MZXi7dKGikD8ZJ1bpOdc/GodRMRyX6mf+d2luLyZl
         PwBA==
X-Forwarded-Encrypted: i=1; AL+hErGHotYvR/33x864URGXxahnU035CdrzVyAM/s53ymn43zl5laagjvkMgyPS0NLIcHA5caCh4ClvrHef/bA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAStuHeS/srVoCQuLxKB0j+MeGiaabkJyeY6+V2XdUDnSl1F6i
	+AtqnX3/NkFCVITc1azcTo9cKph7om0m7m4oJ1/t04U2CcsJ+5jNjukFEWxwE4UrwRb/cO5E5pz
	gMe9FVt1hSJAk/+HDpTx2Rgv303kQ2YREP/xVhGE=
X-Gm-Gg: AZFdTZeCy1tp4AM3nm3zNXPmfi9vgS+Ux85tG9aINc1Q+ve2mknfLTBX8XV6MWlo8oR
	U8mFhpZTQg3KWvp5pFbZdaLCtsgxlH3eIqQAwjlroRbJSpLRseB9q6MFYP2XgyoXcbnrpGPQ5Bn
	FWqBcAKoVVStBm0cczOdEbx3Me0XT229kUN4CRFrCJG2jL7bAb+X3s1MF1bEA84T/HyFYARdIsZ
	WmavHDXCi6vY9Yty/bpOtNBPLxscKEgmA6rztsDt1I82jkF07D4aJCbKI1J1LPQPrBNHJc6EwHb
	XCweL1Z7RPP2A6i46Vr9toLcG+lvTJfqG8D40arXyAyE3h/TDThZOpuO1xfgv93YaFWFMG0XXbP
	ZRSgBcKsLlQhZOhRNWJoZGUY5dVS0cJUNY39vEkj9t40IvUf1YPwNlE1rn0fiyKVjQ893nGADN4
	rhzRs5xEHvBgso8bJh5FZm
X-Received: by 2002:a05:7300:8cac:b0:386:aff0:6109 with SMTP id
 5a478bee46e88-389bc42a672mr1950777eec.2.1796784566894; Tue, 08 Dec 2026
 18:49:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208213810.562280-1-dnlbtz@gmail.com>
In-Reply-To: <20261208213810.562280-1-dnlbtz@gmail.com>
From: Angel <angellindo@gmail.com>
Date: Tue, 8 Dec 2026 21:48:49 -0500
X-Gm-Features: Aa3M54r3VwODEcUvmxqw8yj4kJn06jGhHQm_I7DKGXQtXTa9b577E7u_kAssEhw
Message-ID: <CACiNov7VQb2XxEgX9U1XLcKtRvqs4-59XJn992LA=SP0U6evLA@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86/intel/pmc: Add Sunrise Point-H support
To: Daniel Betz <dnlbtz@gmail.com>
Cc: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, Xi Pardee <xi.pardee@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel, Xi,

Thanks for picking this up, applying Xi's comments and adding the tests
on a second MacBookPro14,3. Sorry for not sending the v2 myself after
the November review.

I re-tested the v2 on my MacBookPro14,3 with kernel 7.3.6: ltr_show and
pch_ip_power_gating_status now use the Sunrise Point map, and all 19 LTR
registers, PPFEAR and SLP_S0 match a direct read of PWRMBASE through
/dev/mem (59/59). No warnings on load.

The v2 looks good to me as is, and I'm fine with the commit message
changes under my Signed-off-by. Please go ahead with it; no need to
withdraw.

Angel


On Tue, Dec 8, 2026 at 4:38=E2=80=AFPM Daniel Betz <dnlbtz@gmail.com> wrote=
:
>
> From: Angel Lindo <angellindo@gmail.com>
>
> spt_core_init() decides between the Sunrise Point and Cannon Point
> register maps by looking for the Sunrise Point PMC PCI device, but only
> the SPT-LP ID (0x9d21) is listed. On Skylake-H/Kaby Lake-H systems with
> a Sunrise Point-H PCH (PMC 8086:a121), pci_dev_present() fails and the
> driver takes the Coffee Lake path, using cnp_pmc_dev. That map does not
> describe this PCH, so the debugfs output is wrong.
>
> Seen on a MacBookPro14,3 (i7-7820HQ, PCH-H, PMC 8086:a121). With the
> stock driver, ltr_show lists Cannon Point IP names (SOUTHPORT_A, CNV,
> EVA, ...) and every entry reads RAW 0xffffffff. I was debugging why
> the package never goes deeper than PC3 on this machine, and without a
> working PMC map there is no way to see which PCH IP blocks it.
>
> Add the SPT-H PMC ID to spt_pmc_pci_id[] so these systems use the
> Sunrise Point map.
>
> The PFEAR map is reused from SPT-LP as is. SPT-H has two more PCIe
> controllers (SPD and SPE) which spt_pfear_map does not cover, so
> pch_ip_power_gating_status is incomplete for them. Bits 13 and 21 are
> RSVD in the SPT map but SPD/SPE in the Cannon Point map; without
> documentation for PCH-H the map is left unchanged.
>
> Tested on MacBookPro14,3 (Apple firmware 529.140.2.0.0), kernel 7.2.5,
> with the module built with this ID:
> - ltr_show lists the Sunrise Point IP names, and the values match a
>   direct read of the PWRMBASE registers through /dev/mem bit for bit.
> - pch_ip_power_gating_status follows device state: LPSS reads On while
>   the Bluetooth UART (00:1e.0) is bound and turns Off once it is
>   unbound and the UART enters D3hot.
> - No warnings on load.
> - slp_s0_residency_usec reads 0 on this machine.
>
> Also tested on a second MacBookPro14,3, kernel 7.3.6: ltr_show,
> pch_ip_power_gating_status and slp_s0_residency_usec match the
> PWRMBASE registers read through /dev/mem; ltr_ignore and ltr_restore
> set and clear the IP's bit in LTR_IGNORE at 0x30c; after a hibernation
> the module is still loaded and LTR_IGNORE reads as before it.
>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Angel Lindo <angellindo@gmail.com>
> [Daniel: dropped the Fixes tag, stated that the PFEAR map does not
>  cover SPD and SPE, added the tests on a second machine]
> Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
> ---
> Changes in v2 (Daniel Betz):
> - Dropped the Fixes tag.
> - Stated that the PFEAR map does not cover SPD and SPE.
> - Added the tests on a second MacBookPro14,3.
>
> I sent a patch for the same bug on 2026-12-05 without having seen
> Angel's v1, and Xi asked us to coordinate. Since Angel's v1 got its
> review on 2026-11-16 and no v2 yet, this is his patch with Xi's
> comments applied, Angel kept as author. This replaces my patch. Its
> Union Point ID (0xa2a1) is left out until someone can test it on a
> 200 series system. Angel, if you would rather send v2 yourself, say
> so and I'll withdraw this one.
>
> v1 (Angel): https://lore.kernel.org/all/20261005-intel-pmc-spt-h-v1-1-78c=
98e4f4620@gmail.com/
> my patch: https://lore.kernel.org/all/CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=
=3DLuVfjWpVXK+Y_gV2Q@mail.gmail.com/
>
>  drivers/platform/x86/intel/pmc/core.h | 1 +
>  drivers/platform/x86/intel/pmc/spt.c  | 1 +
>  2 files changed, 2 insertions(+)
>
> diff --git a/drivers/platform/x86/intel/pmc/core.h b/drivers/platform/x86=
/intel/pmc/core.h
> index e55164e58..7d3c4318c 100644
> --- a/drivers/platform/x86/intel/pmc/core.h
> +++ b/drivers/platform/x86/intel/pmc/core.h
> @@ -36,6 +36,7 @@ DEFINE_FREE(pmc_acpi_free, void *, if (_T) ACPI_FREE(_T=
))
>
>  /* Sunrise Point Power Management Controller PCI Device ID */
>  #define SPT_PMC_PCI_DEVICE_ID                  0x9d21
> +#define SPT_H_PMC_PCI_DEVICE_ID                        0xa121
>  #define SPT_PMC_BASE_ADDR_OFFSET               0x48
>  #define SPT_PMC_SLP_S0_RES_COUNTER_OFFSET      0x13c
>  #define SPT_PMC_PM_CFG_OFFSET                  0x18
> diff --git a/drivers/platform/x86/intel/pmc/spt.c b/drivers/platform/x86/=
intel/pmc/spt.c
> index b50534aa2..5c4b8d536 100644
> --- a/drivers/platform/x86/intel/pmc/spt.c
> +++ b/drivers/platform/x86/intel/pmc/spt.c
> @@ -138,6 +138,7 @@ static const struct pmc_reg_map spt_reg_map =3D {
>
>  static const struct pci_device_id spt_pmc_pci_id[] =3D {
>         { PCI_VDEVICE(INTEL, SPT_PMC_PCI_DEVICE_ID) },
> +       { PCI_VDEVICE(INTEL, SPT_H_PMC_PCI_DEVICE_ID) },
>         { }
>  };
>
> --
> 2.43.0
>


--=20
Ing. Angel Lindo
Director de Operaciones @ Ultratech
+507 6326-1581
LinkedIn
