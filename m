Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411695;
	b=wJVQJHw9juN7OGCzuf0pikpL23nqUgK/mNs4WOCkixK0OSTudSm6RHg79fSQX5EsTsVy
	 wAxcfZ7K+e5fP17BLroJly3Fy1OqG1ypCODyXpJPdu63sDLqyTFydYOXNNuOzVm2QyfxU
	 aQ3PtuV4vdcguDMbgAapI9h1VH/6Vu4piFFoetlPMt0kD0g3YXYDuAmlQkrh1GX2x8iyn
	 O8TyNbFdlmIDkcoqmymKZa7OPs3MZmrqgspbQ2ZNIdpgDf+UwrUaGzgtLDMDkMTeaToK1
	 YCiydfFG40BrVVmpm7G03kujasJfVIQ/IokG/3AMReuQWnnG7af48iiU5XT9EJCBbBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411695;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kT0t3IWbhXQrNUx83c+x/6/8jFZuKYAapu2Exocp96w=;
	b=jeR7TCvR0PUm/Kd1lZtkzsVd6+IqqJdZDA3wj9RdSn0y/iOedgyaHt6pJpVVuM+x6zsL
	 9tZODgN7HiA32cXw6J6UZbEsZw+AuQ22n2MRHp9rXVAOmn2jM1qt+nIucqiFIU5QH+fyD
	 Sbd4Uxk1xjYKrD4kJQnmJpCEmkUvnffNvjHHyZG/MEbyHG17oU4Q9XznwMOS7vtpWa6zZ
	 ilz1XWo4v2q289XcX++ve/+6nLohvP9bo0VIHzO4Ed/JILMiVeetDV9VHCyfGQE8fhpz7
	 f1RGPXF5YV/1X2uw5qQ5BBqpjSTUlG2DbxzFa7a3nSIaKebS9w9IJhys/l7YC9ILwOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCLj8YIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C36A606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCLj8YIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C381F00A10
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411694;
	bh=kT0t3IWbhXQrNUx83c+x/6/8jFZuKYAapu2Exocp96w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FCLj8YItyDOOGQaue3wAnc6aIySxpHgxSpruLz26Q5kd4sAgyUZaQvZv7jroYPfim
	 C2ipA75EO3fFfHEhS545yuKa5UpWjwTNFT4jVdMtvRowWcEOzDUvXOQ/qEyb7Mr87z
	 wKaSwfVOvMcptP1OPwgTiOgaM/BpwSAPlK4u0ZN3QgnR0AjZDVwO7YX+vxXu5+vJnE
	 +qQMNy8NMLztACr593BKy4UUy+KfndmwpRJpWtQICeuiWtT3E4dXR+x2ErZrKLiO7g
	 PFdJR6tAE5zl//RJSfklEf+4lGimOguS29oh3UxHfDhMpgHHOUmdv0nJqrugZcArEM
	 5Ght/7GIb/4jw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so11826151fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:14:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErECpm+17Qa8COtmZVdBrsws4DAwGaRuk1E/9GqyEM06kasnoQ2yEd8EL3J3ghI+YkUy37qPo4FRy1JI2cg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UZk1/NsnfnLfxmUiZgOs6ZATyOqugCyFxrsca7RbBGRj3IGB1
	O5hc1ZTp6FxEMbjtk4mznRBuMEy4slcnShagvBFzREiIVSAdlHV9cnpYExnT6i8nzs3ARzxrtH1
	71aXb2RLNdt6+lxtDrquKAj7h+zYKExY=
X-Received: by 2002:a05:6512:3b29:b0:5bf:d9bf:6605 with SMTP id
 2adb3069b0e04-5c3861e1925mr721227e87.61.1796411693273; Fri, 04 Dec 2026
 11:14:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203212737.1038294-1-sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <20261203212737.1038294-1-sathyanarayanan.kuppuswamy@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 20:14:39 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g0cTiieD6cWhaVnUCc8_cA=rripAcLCDjWt9XvdUS=gQ@mail.gmail.com>
X-Gm-Features: Aa3M54rAUX6ZH5g3hVikCxwPyVxNEChZbKGdgytc4hSVLLO9QbkKNYKzOf3qEq4
Message-ID: <CAJZ5v0g0cTiieD6cWhaVnUCc8_cA=rripAcLCDjWt9XvdUS=gQ@mail.gmail.com>
Subject: Re: [PATCH v1] cpufreq: intel_pstate: Add Coral Rapids OOB mode support
To: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Len Brown <lenb@kernel.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:27=E2=80=AFPM Kuppuswamy Sathyanarayanan
<sathyanarayanan.kuppuswamy@linux.intel.com> wrote:
>
> Prevent intel_pstate from loading when Out-of-Band (OOB) P-states mode
> is enabled.
>
> The OOB identification mechanism for Coral Rapids servers is the same
> as for prior generation CPUs such as Diamond Rapids. Add the Coral
> Rapids CPU model to intel_pstate_cpu_oob_ids[] to ensure correct OOB
> handling.
>
> Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@lin=
ux.intel.com>
> ---
>  drivers/cpufreq/intel_pstate.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/cpufreq/intel_pstate.c b/drivers/cpufreq/intel_pstat=
e.c
> index f07739d187ac..805d47f352fb 100644
> --- a/drivers/cpufreq/intel_pstate.c
> +++ b/drivers/cpufreq/intel_pstate.c
> @@ -2732,6 +2732,7 @@ static const struct x86_cpu_id intel_pstate_cpu_oob=
_ids[] __initconst =3D {
>         X86_MATCH(INTEL_ATOM_CRESTMONT_X,       core_funcs),
>         X86_MATCH(INTEL_ATOM_DARKMONT_X,        core_funcs),
>         X86_MATCH(INTEL_DIAMONDRAPIDS_X,        core_funcs),
> +       X86_MATCH(INTEL_CORALRAPIDS_X,          core_funcs),
>         {}
>  };
>  #endif
> --

Applied as 7.5 material, thanks!
