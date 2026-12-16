Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397709;
	b=Aj12lN2CWMiAdipr9g4n1bpHaHuYTsMEHO1NgRGFZVLq2GfzAo80pI18YoIu7Y1zfYLR
	 dsJ0XpnNrS3BCZOBwQbXfr8ab59mGVFT4NWoF0/AJpY7V96BNibAjDyJRYf7vXW48N+Fu
	 oug2kw19JMv4dEWQkNDnHG3WHRZqtzhBqTK6EvZ5T+OZDAN+vfR2AKokM96G4X1b0ESb4
	 SoC4Ym6EXenggE0QcjmW5JgXol06MH68uqxZr23WOEi1uUb7tvhjxvEf4AHTrEYJxPkLW
	 SdaMN0FzIvDRzFW0xvcOl/3JdJhNRY8OH5EjIo0JsZZXnQyS4/McijBe8pyavrcYDGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397709;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=rkLsJEiKz+F9VWoTk2aUyHUv3nt4U860gQCPWzV7zcM=;
	b=mX7+45u8Jro2XGgd4KRs6bv+6M3s2n9lM4YkJtfuO+8x/zN4jpUh9J6nAxwdXO2DSFK+
	 8d/wfBDCbCACZ/vzY0TYLS6UVRcGFt+oA9O77DnTC2FSO0W2iWSzTuc96ehOgsbRAbDUt
	 HQ4OR7bcggtnrzopAm8fgdbCq8GP1/uc4U3Rhq7mUck1zgbTO3RQGxuVHDK2AoZ7MCe5W
	 kesoYuSSzac5XcSMUQ4qWxWwCvG4htK9YYjtPFalNXDyQLM1tx3/66V+S0c6pPnnWKg4T
	 vHYYDUKb0rfye13TpGLLgBXYVIuhc/QcZOOraBjeU5dA3vSjcSve1V0NmvIjfUpdJ/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b="V0W/30NZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89C8606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=V0W/30NZ
ARC-Seal: i=1; a=rsa-sha256; t=1797397692; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=m3OUDB7/cSksbIkN5C0KHI35p/Rj8v38IOhqIRP5IEp7ec+LCD28mci00rIh69AGm53IXkEe8tb52Z7WRWlcgKv9YZwonw4pHz7GlALmmknowCKj7LLjs415MQXQIlBKOB9td5HLQtXcIihc0FkbldgG2kGe5jm+kV5ROnb0Npw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797397692; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rkLsJEiKz+F9VWoTk2aUyHUv3nt4U860gQCPWzV7zcM=; 
	b=AjnvIlljg8f61sVRzjQotwmJIStXCR/qYf2Ux3jj3bXG3PTQAGnvh0RrZE2PY2NlnDuncNRuE/sPYc7vcrdV7qKOULmssrnXYExxQZaH576v70C07rAPVU+JLIFa5tVwaGiDm95uEgNnKd1O2C9g42w8iBjOyFEuB5wkFN1T+4A=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=V0W/30NZF92ssFTl41mYu8nCINgdSB9zhqZfwOsbAh+XxXPBx26oBwAp9H0pA6tt43mTmTKB+l6gJkVH3klwOZir5dX7lWC3kiqMxgNG0O+jkX5KaUmNrCTD3eTSwg6s+MR7vSWSaOzibTvHzTRAITVTZ/4p3MgWEqOtqec9LXed5QmNJJlLXF7M2yBuIIATMTQYmnD9qqskz6kCkZgwLLUOWp3jT4qxbLoRYb8N35jV6P4G80+k8N2Mguh6yyDLOY07cvUV/tB+o1WBewrGebTBnxIOxA7fTds4+cSgAXDnuuSErva9z4010GwoDeMataQWdobmjcH6Wl7KRwfzQw==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=rkLsJEiKz+F9VWoTk2aUyHUv3nt4U860gQCPWzV7zcM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397690305426.25496686487213;
	Tue, 15 Dec 2026 21:08:10 -0800 (PST)
Message-ID: <dea1769a7a799dac227663d2e26d57fa073404f3.camel@icenowy.me>
Subject: Re: [PATCH] drm/imagination: Clarify expectations of experimental
 support
From: Icenowy Zheng <uwu@icenowy.me>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti	
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 13:07:57 +0800
In-Reply-To: <20261215-exp-hw-support-doc-update-v1-1-3a0543cad5f7@imgtec.com>
References: 
	<20261215-exp-hw-support-doc-update-v1-1-3a0543cad5f7@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

=E5=9C=A8 2026-12-15=E4=BA=8C=E7=9A=84 16:30 +0000=EF=BC=8CAlessio Belle=E5=
=86=99=E9=81=93=EF=BC=9A
> Cores marked as experimental are those known to be somewhat working
> beyond booting the firmware, but are missing the level of testing
> required to confirm that UAPI, driver and firmware won't need any
> further updates to fully support them.
>=20
> Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
> ---
>  drivers/gpu/drm/imagination/pvr_device.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index 992509d95d28..7a6cdad4ea6b 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c
> @@ -518,7 +518,9 @@ MODULE_PARM_DESC(exp_hw_support, "Bypass runtime chec=
ks for fully supported GPU
>   * version of the driver.
>   *
>   * @PVR_GPU_UNKNOWN: Cores that are unknown to the driver. These may not=
 even exist.
> - * @PVR_GPU_EXPERIMENTAL: Cores that have experimental support.
> + * @PVR_GPU_EXPERIMENTAL: Cores that have experimental support. This typ=
e of support
> + *                        comes with no guarantees: it may be broken, re=
quire UAPI,
> + *                        driver and/or firmware updates, and may be rem=
oved.

Well, I think that there's currently no BVNCs listed as
PVR_GPU_EXPERIMENTAL after 36.52.104.182 is promoted to PVR_GPU_SUPPORTED,
although things like 36.56.104.183 or BXE-* are tested by the community and
might satisfy this criteria here.

Thanks,
Icenowy

>   * @PVR_GPU_SUPPORTED: Cores that are supported and maintained.
>   */
>  enum pvr_gpu_support_level {
> @@ -560,7 +562,7 @@ pvr_check_gpu_supported(struct pvr_device *pvr_dev,
>  			return -ENODEV;
>  		}
> =20
> -		drm_warn(drm_dev, "Running on unsupported hardware; you may encounter =
bugs!");
> +		drm_warn(drm_dev, "Running on hardware with experimental support; you =
may encounter bugs!");
>  		break;
> =20
>  	/* NOTE: This code path may indicate misbehaving hardware. */
>=20
> ---
> base-commit: a7ab3246e5632c92a100e7582d08b1b86ba4205d
> change-id: 20261215-exp-hw-support-doc-update-8d6a465c7942
>=20
> Best regards,
> -- =20
> Alessio Belle <alessio.belle@imgtec.com>
