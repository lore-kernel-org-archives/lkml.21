Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415906;
	b=JsZVMSc8T6/tfnGHws+vjY5da/7eq9Qe4hIkEbNjLFtDIKfl0IYZElFMTfIKBcq+GhfC
	 3oebKhGQfCneDvoIbsLELBtCwuTLyaleCs+thrFoz+9lwJ8+ENAZv5EYy4cP2NyblBYsH
	 2Zk6F9iPZf5XDIjw0ROTtrrGh1/rr2v0yZo4Vxyd6+qGXe3orveGfGwE3VF4EqyZPjixA
	 8uoZLpKrIzw7YWDZuFu9BZyjywb/3S+Culo9dS0Ja9mqJY532jKcuSSWOYeVgYR/9jBog
	 S8blUf8K/pnCa8hEuUcq1GjOGjuwj6HvKWtHVu/V/qFHHlzzxZsEVRqwo1+gMakZwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415906;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uU6ExYbaCrd4at2LQJnEAWJbBhIfb3UgGfd2zlxxZC4=;
	b=B00yEn0HSKvHcXj5mnu5DsY2o/mvtem0QaNycgEZdjBEjaY5mtz7nUct60eLfUkwNzvB
	 QmSSs+mFo5XVkejOqr3WyDqrenE9TX80NdpmH880G9DrBfh5EFzTiLt54og7X8wtGHr4j
	 29993Xcbni8J7zd7GQx9Gu+QhWmX0Hp7D6uNEDIjvYkqcYVkKUOfLY+E6x8sXSeK6Y2Mx
	 O+8Xu1n6FJUJ4wQ+xoVwl5LFUyIpsUsb4D+rpnJmG/uKTaAYJufiSJ1tah4FOBFkeI7lb
	 JPNjItytae6RM9RujWPzsg7hAi1vbX/HlOuyf3nO9zA8VCGL+GtrkNf+j0V/vsIRM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLnzXQNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA26606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLnzXQNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9CEA1F0093B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415906;
	bh=uU6ExYbaCrd4at2LQJnEAWJbBhIfb3UgGfd2zlxxZC4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PLnzXQNVIiwHbR0ST1qSP9dWHSWAs2NeaErBH9/wO/C2VikITbYRtPvFVlHsmP71T
	 tNffA/1bqGj6BULJ8sE0Z9koiEsGqrzWBlWkjnzSDdx2DD2DR56G4cE//Novs7Fkxn
	 clqZUo4vZeEtCrNxwWSy6iefimNQDClPeHDfCRK3m08i4j8o+r7sswW5QvhMJjDa9j
	 FyGllIIti9TfAiE7M+maXuX3DfABuLOqzpyXOKLMY+laJycxLh3AvB/V+fHM32mErj
	 yfHYBVzPnPOzxRtLs+XyshHcqKOCe/312sOuqhcyQkM3b6oOUxsSUKlIn0XCgMaQwy
	 9a74U9adkWcVg==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b00e7fa033so2020541fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:25:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1/chNROc1p2S/DscxDiVFY3BIjPMM0Z6aewxe1Nwkmv9crEExeaZi+g88speVynRh0WxfoGo4KyY9VfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8susxJhfDvoiRUjMcWwVGy4QA38mZ0on5yg/MlGV9T7ILqQI1x
	Tbj+MuHIQ4BPHmZIMrwftTFh3+d/0VBxu0i7Y60ccXyFkz+rEjQE/KOSCHPyAJdor9odgEUHpQR
	MQVviHvIDWpr+Wc8w4TWXke0bPBoWFoI=
X-Received: by 2002:a05:6512:2255:b0:5c1:4e4c:359c with SMTP id
 2adb3069b0e04-5c3861a027fmr815793e87.36.1796415905116; Fri, 04 Dec 2026
 12:25:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-4-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-4-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:24:53 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gqci3ap5aKY8fzX5CWy5M8613mwt8AQ1FzAwgQMa595w@mail.gmail.com>
X-Gm-Features: Aa3M54rnp7gK_8aujT_hud501lr3U3qRbUNwBI7DnNf77BgidvZAsifGzZVP8Y4
Message-ID: <CAJZ5v0gqci3ap5aKY8fzX5CWy5M8613mwt8AQ1FzAwgQMa595w@mail.gmail.com>
Subject: Re: [PATCH 03/10] thermal: int3400: Clean up ODVP attributes after
 unregistering thermal zone
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Matthew Garrett <mjg59@google.com>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:55=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> int3400_thermal_remove() calls cleanup_odvp() before
> thermal_zone_device_unregister().  A concurrent sysfs mode write can
> still invoke int3400_thermal_change_mode() -> evaluate_odvp(),
> recreating the odvpN sysfs attributes before priv is freed and leaving
> dangling attributes that trigger a use-after-free in odvp_show().
>
> Move cleanup_odvp() after thermal_zone_device_unregister(), matching
> the probe error path.
>
> Fixes: 006f006f1e5c ("thermal/int340x_thermal: Export OEM vendor variable=
s")
> Closes: https://sashiko.dev/#/bug/linux-fb387528-ad8f-418c-b2af-878f7ad81=
af1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/intel/int340x_thermal/int3400_thermal.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c b/dr=
ivers/thermal/intel/int340x_thermal/int3400_thermal.c
> index 5d70301d4a3d..7cd533414973 100644
> --- a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
> +++ b/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
> @@ -668,8 +668,6 @@ static void int3400_thermal_remove(struct platform_de=
vice *pdev)
>                         priv->adev->handle, ACPI_DEVICE_NOTIFY,
>                         int3400_notify);
>
> -       cleanup_odvp(priv);
> -
>         if (!priv->rel_misc_dev_res)
>                 acpi_thermal_rel_misc_device_remove(priv->adev->handle);
>
> @@ -678,6 +676,7 @@ static void int3400_thermal_remove(struct platform_de=
vice *pdev)
>         sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
>         sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
>         thermal_zone_device_unregister(priv->thermal);
> +       cleanup_odvp(priv);
>         kfree(priv->data_vault);
>         kfree(priv->trts);
>         kfree(priv->arts);
> --

Applied as 7.4-rc material, thanks!
