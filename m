Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415750;
	b=gq2lvS3VV9uVE/uIVO2uAYVOs/3Wk9tm9wbkVJ9FfHsaOJ1auXOgEskpyqqAqYIMJGv9
	 y9OO/T/FEZ8M3BKB6fKgkzXO3CggRx1bOJhxUQ3ciceaZUb5NV6RADOGrlmyOCDkjcYWe
	 EBiqbClMmTj+DFRRPDMKzDIZPJe80Gdv2p3nswK7LsIm/5iCFFe/CKXdN5Tm1eLsCDfza
	 EAb/tBN3W4b+xfSoLmtOQ8N5OmMoetpuoBhyzviDcgU0I1S54qm/OZ7iaXbl3jfs5Fwue
	 H6rdgj/0htj4cZHX0TsO+4H5l+qBgkEbSWxTXQLjKX4+PhZdsEiRH8mhl8RqAc+dm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415750;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lzlSduvHovPEwDCDevmjD+qMJTNI1rumXwp2Q2iZI3g=;
	b=nwHttQDbGXUT0WdAuaVxLSudi8GaKaaH4o7Yc3z8QrS+NgJ3TgISBkq6jJ+ttEdZmKyo
	 FNp8tOr2VwJSIzd0pTV3eOig679FUJgMR3dh4gHklAgfwzxRg92nciec2iT4fiJv0tmEz
	 ynahLsTkgztBmzGFXLtn/jrdq29eCZ+mJ6SHhUI+9Gl79aOTNUdeWdvyHNOTEzKprpW9v
	 mH+AzGelrhn/o846akH2GqL7gvytANaSKmFYGEbn0HnWDhfX38CJPGEjKPvOsC86DICTl
	 rvO349IcR8UnA3Cvf4PMp1pSQLAqvh0ZTqAcBo4Z2WpBfjvoi7lqAmo7lkVeMXGD66A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkVHiw8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDDA606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkVHiw8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EAC1F00A15
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415749;
	bh=lzlSduvHovPEwDCDevmjD+qMJTNI1rumXwp2Q2iZI3g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JkVHiw8lOWM8CclCwNNAsFxHGqv5mRB4ZXAjR4nRaG9Z38TJRgrx6DuNXAjfLWQQg
	 74MJktUZUmQHnchQT2i/n1X/DWCwGdr8QwGgpX3YLknXdXQI2OSCMyi2uqbM41SUyf
	 iHOFYqHuZAILbMJshyTtlXebEjNEst+wpMvu3xmRawwL2onDSn71KPDkihcxwj7Slk
	 yT4qS104ao4JLEuNjw97wEPrU5WgMM3eE8zrDS3o/Y6wkBBXDlg0DAsPWP/dv/Ss74
	 a+PTEMRSBS9UcPa6wvhvy/20JprXOVHkJ9tSkWpo7NmCZ2QnEBNxANecete/Rzsdde
	 MCBYhCtUaLEiw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c344258d79so2177936e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:22:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETM+OjqZUSXJfLKBgElIwtaqcW8T0cEfbW5f+ffA3TRrIHOGqHILRTUs/ot4Q4zbbuDrDZwCEtKEZozTs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YOMvA55pJ0o+/8iNhNMz7hehj1uPCXoi1dVaf43FmogJBNRBx
	LNN+BFjoMpmxTlKk+5zZ8hqom2VsloiM+OEXL5Pbi6YqJ6B5QLryMiy7Z0ypy3rBo94mTCmimMD
	nND4phoxjDd24UBeaDYdNA4vsyv0Bl4U=
X-Received: by 2002:a05:6512:128b:b0:5bf:f6c1:430c with SMTP id
 2adb3069b0e04-5c3799a3030mr1559959e87.8.1796415748119; Fri, 04 Dec 2026
 12:22:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-2-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-2-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:22:16 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gg5PiSxAS_BGGCy3t2KXeP+g3isSJwi-iVr6i7sGmPvg@mail.gmail.com>
X-Gm-Features: Aa3M54qKXvfkpazketqMs5xf3Ih2jWxcS0_gz0skYwhzLvr0_8u7LwOVRogAKaU
Message-ID: <CAJZ5v0gg5PiSxAS_BGGCy3t2KXeP+g3isSJwi-iVr6i7sGmPvg@mail.gmail.com>
Subject: Re: [PATCH 01/10] thermal: intel: hfi: Pass byte size to
 alloc_pages_exact() and free_pages_exact()
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Jez Ng <jez@sfcompute.com>, 
	Aubrey Li <aubrey.li@linux.intel.com>, 
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>, Len Brown <len.brown@intel.com>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:55=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> intel_hfi_online() passes hfi_features.nr_table_pages (a page count) to
> alloc_pages_exact() and free_pages_exact() instead of the table size in
> bytes.  When CPUID leaf 6 enumerates more than one HFI table page, only
> a single page is allocated, allowing hardware writes via
> MSR_IA32_HW_FEEDBACK_PTR to corrupt adjacent physical memory and
> intel_hfi_process_event() to read out of bounds.
>
> Convert the page count to bytes using hfi_features.nr_table_pages <<
> PAGE_SHIFT, matching the local_table allocation.
>
> Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
> Closes: https://sashiko.dev/#/bug/linux-213cb649-d604-43fc-b43b-8cb453a25=
2d6
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/intel/intel_hfi.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/in=
tel_hfi.c
> index 8ff094eccbaf..19355679c1df 100644
> --- a/drivers/thermal/intel/intel_hfi.c
> +++ b/drivers/thermal/intel/intel_hfi.c
> @@ -470,7 +470,7 @@ void intel_hfi_online(unsigned int cpu)
>          * even after having been reprogrammed. Keep using the same pages=
. Do
>          * not free them.
>          */
> -       hfi_instance->hw_table =3D alloc_pages_exact(hfi_features.nr_tabl=
e_pages,
> +       hfi_instance->hw_table =3D alloc_pages_exact(hfi_features.nr_tabl=
e_pages << PAGE_SHIFT,
>                                                    GFP_KERNEL | __GFP_ZER=
O);
>         if (!hfi_instance->hw_table)
>                 goto unlock;
> @@ -508,7 +508,8 @@ void intel_hfi_online(unsigned int cpu)
>         return;
>
>  free_hw_table:
> -       free_pages_exact(hfi_instance->hw_table, hfi_features.nr_table_pa=
ges);
> +       free_pages_exact(hfi_instance->hw_table,
> +                        hfi_features.nr_table_pages << PAGE_SHIFT);
>         goto unlock;
>  }
>
> --

Applied as 7.4-rc material, thanks!
