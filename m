Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540833;
	b=iawzOZn1f9aAI23SdvqZ7rWuNz3vWi+p4J+U8aBYW4x2cDYmEwKEfmjCRie9v/+lcEN0
	 zUo82LqgZWNGeB2/msPzhpcDfqoLa7E5pQ34N54o9OUeD1wStmQieAfbesIq/w0EgdbxX
	 8vSto5uX38Sg9tb/fgTVDdKhiQ1SW7v4biP4RewouUpw+cE2QW5/RBnkgUQrt8U4s4uaR
	 sBsW4F63APp4l94BAqcUgaQrq5cLmVY1mprTu2IvRCPLIn2N7RhXNhP+3plYGPvMh7CYM
	 ZkRUP3BMO1rxFTNde9NPeXdZRDeXsiQjsdlWL+rV7UgRUggbh23MrxFQivtACl7c/Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:User-Agent:MIME-Version;
	bh=mExA4/2rzNIBfK8DjNSZU2COS8sJTj6GHJBOYZ7tGb0=;
	b=xc2wkS99GVh0qVOymnDC/IBluBO7a2NNmGrzJSltCLN4UL7G7L4RRCp3UUgwZY5D1bsy
	 liG/Agm2ii2KrPgkCPRbOessq1lezdYSFIGlbWCKH2paUJjOmLa0JsY8L6M82ERoifTnb
	 i7LAI7ybtpNyB6Z6vnI7nLrGIilN4FTL1dJAXHRL65Htf2n9qJVMzK8zMBprPUsoavBgK
	 wwQ7TOeLMoGtNtxHDE2M+BL8Z6X34bTmtfp/s+EAH/y0+D2pbk3eJfaAUgJqAzvJJSZJl
	 2sTed2gj8Oz7vqE4ErLrtk5qBTgugB/9RLQEsisLAFe/iPJVTBl45aPzmqGje3NMOWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ndufresne.ca;
	spf=pass smtp.mailfrom=ndufresne.ca;
	dkim=pass header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8AvzerQ;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C5B606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C5B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8AvzerQ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5365d26ccbdso14421311cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1797540831; x=1798145631; darn=vger.kernel.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mExA4/2rzNIBfK8DjNSZU2COS8sJTj6GHJBOYZ7tGb0=;
        b=k8AvzerQbvaYKkZjMeVUjPRQf8+W02sRbF1mq70NNP2nbur236wXfImUTIr3APqv6H
         O6IQxNKOWeXS+lj4IdEF92sslo/sx5QHLPdIl3Zim2e+MCmZho0pAz2dwNnXq0pA+/Gl
         CmkbWB3X3F2HtVKLOCt1W0ycMVXip3tKQ5P0B1TcdCchZOft1wbQDuAAl1+km5sME/ts
         bPkKhbDui++kEl3GTDerNtb4w2Niq0JS/M8FpITHfBBp1o7xJZcp/WssesdSehtb88bW
         VAWrK+1ZUkdRWLUbhNw7GnNSj2WmU3M8iy+wWE6y1vR+Q8+TdGobGcm6TCh4VzBy55Xg
         kSpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540831; x=1798145631;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mExA4/2rzNIBfK8DjNSZU2COS8sJTj6GHJBOYZ7tGb0=;
        b=lA+Ora4DSxFZJecfgoLDoQxCdKvi/2meOvhh1Ci4mOGQaksXEzHPrWVXKkjy89CGrs
         pVktswP17HWjX6GEAMEXgDeJNFTyNvIe/hcgdBjVzUXAGRCHue2rLz/ehMRfRjmP9k8y
         DfHvrQZPVY6/FPZ8scxuJ39/TkWbM2P6YmLd+zzCr3n4KoP2qIwJTQrfOrSz+2S2mkQl
         lO1oI+qyP/Vdy+0sgXIwc1mOgCFpATT+R1j58Gn+aKaiCyoA/ewWjNVVGaekD5/e0DDC
         LfxOCiX/6Ft/gz8JKeuG1i+LQuDomZtGuNCqLUWcR7cHkmuTQMlsHehZN1XC2eB33uaV
         QRGg==
X-Forwarded-Encrypted: i=1; AL+hErFGu0AcMSbUzOsxH81lkX6buZvHRG+f33Zw1cWUIRgscBLalsAdZofWVvK6gs15H1xfJbahIuCboaLJSf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGemCUdOq7QAgmaK52Sk795tR968MBl2086jCwWej6b+JnoGaUE
	nB7OfPiVqPizxYDrwUTzzYkgSmYDhxyZVZ6+104h83uHk1mcYdOG8KseRY3qblkIxeg=
X-Gm-Gg: AZFdTZcqcMH9DLlqH84ADTJucn3bC443WJ7ZVZpvqXTFF7PtGyx49CVD9DvnYc/odeT
	X+kXoXms6rl5vvyroTZLGey1l05++De/wQo2G/3KYiH6/lcUdq0DIlULnySTuGQbmFQQPxx+mSI
	blmtCN/UGbXlpTlPIkE7zFFlwAyRIek1ZyRBllDLMsvjldUjfOv8ecu1YBQrxpo1FDp3CufZAUT
	fXmQfe531zLBB5G/Dh2De63/WaavC3hTw+h1LCyFMnOV6qasqyg3JuknoS/735eOe2OHbHp+LBz
	PF+kkWs10eARvbGu+ndVm+KYMZ2zI2XXIYYgS3Od1J1jhhcuwBTsGBnmy576kuCPimP2n57yDN1
	5dTqPwgGsS1pEYoaPtFveV8xHRAZCoufWEvAagxftvSUelPRVMB5goyOdXVtK8gBrxbihfq8bzL
	gcB2iZdPL0qBuNi/Q+MxorD/0Fa4OfGVbJ/uZqHyBHaSaSsA+qT4bHxNf/dloBqfNZ23YfLb08F
	L6xFTTTNjRUVrDXRPTHxYzA+8K/1rbWIcLM1mXPINxH+O5mM/t3Jgp6GjlrwybVY44IeHAWU0nR
	is3lT6Bui2H7UGTTcttzorq/2zdi1qHaqIh21RzDUMTa5YZRyCWMZ+u08LQM0CQEUlhw8wHjGbd
	aHw==
X-Received: by 2002:ac8:5e10:0:b0:560:32a4:1c65 with SMTP id d75a77b69052e-56050a34fb9mr52695511cf.33.1797540831361;
        Thu, 17 Dec 2026 12:53:51 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:46a9::c07? ([2606:6d00:11:46a9::c07])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm53703821cf.2.2026.12.17.12.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:53:50 -0800 (PST)
Message-ID: <799392220c098f40d69b8a594ee1e3fa01b2737d.camel@ndufresne.ca>
Subject: Re: [PATCH 00/13] RK3568 NPU support for the rocket accelerator
 (RFC v6)
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: MidG971 <midgy971@gmail.com>, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, 	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 	chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com
Date: Thu, 17 Dec 2026 15:53:48 -0500
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
Autocrypt: addr=nicolas@ndufresne.ca; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-L470+pCzWX9NLDYI6fSu"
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

--=-L470+pCzWX9NLDYI6fSu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le mercredi 16 d=C3=A9cembre 2026 =C3=A0 09:11 +0100, MidG971 a =C3=A9crit=
=C2=A0:
> From: Midgy BALON <midgy971@gmail.com>
>=20
> RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
> addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
> onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).
>=20
> Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) =
so
> each maintainer can pick theirs; happy to split into separate series if
> preferred.
>=20
> Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

Versioning should go in the [], so [PATCH v5 00/13]. None of the tooling
will figure-out. Also, is this really an RFC at this point?

Nicolas

>=20
> - All split subject lines rejoined; checkpatch --strict clean.
> - 08 (was 04): reset-before-detach comment shortened; carries
>   Reviewed-by: Chaoyi Chen.
> - 09 (was 05): the attached IOMMU domain is tracked via a refcounted
>   struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
>   with the kref taken after a successful iommu_attach_group() and
>   dropped right after every iommu_detach_group() (domain switch, timeout
>   reset, core fini), clearing the pointer at the same time including the
>   error path.  This fixes a use-after-free when a client closes its DRM
>   fd while its domain is still attached to a core (sashiko Critical),
>   and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
> - 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
>   struct rocket_device (refcounted with the DRM device) instead of the
>   devm-allocated cores array, fixing a UAF on unbind while an fd is open.
> - 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
>   holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
> - 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
>   entirely; the compute clock rate is left to DT assigned-clocks and
>   later devfreq, and the NPU works correctly at the assigned 200 MHz.
> - 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
>   Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
>   assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
>   regulator-enable-ramp-delay; sram-supply and duplicate &power override
>   removed (RK3568 has no NPU SRAM rail).
> - 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
>   walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
>   PA, so only the page-table allocation is constrained: GFP_DMA32 with
>   the 40-bit DMA mask kept.  Matched on the IOMMU node's own
>   "rockchip,rk3568-iommu" compatible (covers RK3566 too).
> - 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
>   patches folded from his Armbian work (confirmed by him); 12 keeps
>   him as author.
> - 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
>   once in probe.
>=20
> Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=3D1,
> MobileNetV1 int8 top1 match class 550, maxdiff=3D1, exact=3D99.2%, ~129 m=
s NPU
> vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.
>=20
> Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
> reviewed, modified and verified by the author on a ROCK 3B board; the
> submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
> changes are Jiaxing Hu's own work (Armbian build PR #11860).
>=20
> Jiaxing Hu (1):
>       accel: rocket: Return the error when a job of a submit fails
>=20
> Midgy BALON (12):
>       the remaining 12 patches (see shortlog below)
>=20
>  .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
>  arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
>  arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
>  drivers/accel/rocket/rocket_core.c                 | 16 ++++-
>  drivers/accel/rocket/rocket_core.h                 | 22 +++++++
>  drivers/accel/rocket/rocket_device.c               | 17 ++---
>  drivers/accel/rocket/rocket_device.h               |  4 +-
>  drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
>  drivers/accel/rocket/rocket_drv.h                  |  6 ++
>  drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
>  drivers/accel/rocket/rocket_job.c                  | 72 ++++++++++++++++=
+-----
>  drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
>  12 files changed, 258 insertions(+), 34 deletions(-)
> Midgy BALON (ceab4147f):
>       iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
> Jiaxing Hu (dbb7275a7):
>       accel: rocket: Return the error when a job of a submit fails
> Midgy BALON (ed19f4456):
>       accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
> Midgy BALON (ff68c16cc):
>       accel: rocket: Count the RK3568 command stream in single entries
> Midgy BALON (c1ed03bd8):
>       accel: rocket: Keep the IOMMU domain attached across jobs
> Midgy BALON (3287c91aa):
>       accel: rocket: Reset the NPU before detaching the IOMMU on timeout
> Midgy BALON (097f1717d):
>       accel: rocket: Add RK3568 SoC support
> Midgy BALON (daacac5f6):
>       accel: rocket: Derive DMA width and core count from match data
> Midgy BALON (635fd3ada):
>       accel: rocket: Introduce per-SoC rocket_soc_data
> Midgy BALON (56a11a27f):
>       arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for t=
he NPU MMU
> Midgy BALON (90c7c7285):
>       arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
> Midgy BALON (4b1d74b49):
>       arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
> Midgy BALON (30ffe6f2d):
>       dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
>=20
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

--=-L470+pCzWX9NLDYI6fSu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCayRL3AAKCRDZQZRRKWBy
9JGIAQDSKNzEIUcCciks/VlXLAJmhQJWf8VCR5DFSr4Xb8noaAEAzZBwMwzCH0lW
/4kiGbjM+//bXAdD69YcHvNtpB3oowI=
=PXI1
-----END PGP SIGNATURE-----

--=-L470+pCzWX9NLDYI6fSu--
