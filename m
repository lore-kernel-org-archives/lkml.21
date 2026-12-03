Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300444;
	b=g0jsjWUgcP7WERd98JdgeJz80dMtFOcma8q5UaQKbn5dIyVLEebVTn/5gSoNaQTD7QrV
	 AhPVuXnFZl1WtlmoePFrjjJ+TNeE17Mi1ZaU+NcTX8n7G5VnRP8gAhKi8bpgqw4Zg+hsJ
	 i94sQ5oB4l04krUWkygatS2nA/+ugWuxiobf72lAgzjup5kYknRm48okRTpfk0trSzE0H
	 LOF/aokWe1eGLSfMpQUC5B1/xF6SVIQ5I99VIKM+PCly73PSXao42CYOMn0b49iGKPy6Q
	 8dqJLFeSqNEZqkzGRb6X9JogOvcPBF+GHfJ7T81m2oP47A5Rw0XBGjLZQ06KzZ6jMEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300444;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D1KliTchzeXM0DxL+4mCKTecYlOzJvuc/mgXwQPGRh0=;
	b=UzU9bh6e+5Lky8axbk+Pi40V76MA0Mqflkb6qwSKTxGE+lVbvWJmzZXTM/A+PzPEt74d
	 CVmXMpgF+VdlxBE+wp211/R8S3/9a1skPZe+HKOZjwHBnub6+/WyEc26aD8LJy/k+/Ewg
	 tjUgNqRr+6pIEPUVkiec22DIOOM7aVri6pYAT79N0MdvB8KCjNjynE4I5wV5PsRrTvSEH
	 jix6b+G+n16MN6qe06d1dF0+NgG2rGlp4UMyQPzScO1lPAhHziE3VZrlJEALaeWZIC8VL
	 Ke9Ssc6iooazzHVA86KRuGTZ0c9Mj3PYCX7kE7ZIpBHUwFQyMrPhAlV32rY+TMD+mxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MesbGAB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF995606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MesbGAB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9671F0089B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300444;
	bh=D1KliTchzeXM0DxL+4mCKTecYlOzJvuc/mgXwQPGRh0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MesbGAB2rcCmmbXqNb3uHtiF/QLCufKGC2xMX9D/WBWLdTpvsWEBLjTeDB0cLuFRG
	 FQvVw78YEF8uLWYP6O2btXPy+Eid125guiWZRxCR/okZg62QxIuB4X4UAYctCMpWy4
	 1l8T18r//A6UJldYgJ8lQFkc8wVXIyeLz/xG23EY9Ihq+/Nvf6qfPeDM5C73qqn7DJ
	 mz/kMvjITaBg+tJNwfgEwAAnra5U1jgrqbRDfBbmZSpJSZtWGikwUHU1M9VaV8RINV
	 xQB5PnhUDLhdG0e3fIMDAA19dWJCJusekv507S5gLSMaEvl5LJqhiONTI2pD9t+NmN
	 iSVIpcVv9HBZQ==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso5498797a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:20:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEJWzREodJRDxewu/buOdbe0s/OFO+b1xTyFF0ShXSoEFe592QZkeQ7ldiD84ZcNRkyVaLL5mF7rzPu12U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+20xrgiu5M8OmFRAWMHTi66lVmS7ILiL8ky9DGxSXMO/+v0QJ9
	Csr88kVwl6O89LKHpK4ep61ozhXogwwlhlyiF3Pw4glzuRkf6kOLTAK+lGLu+Z9rSQ7meCfKgS3
	cm7UWpu9peNLAQFVb5N+VYUrYKK4x0aQ=
X-Received: by 2002:a05:6402:400d:b0:6b5:9849:e328 with SMTP id
 4fb4d7f45d1cf-6ba37ebdda1mr30161094a12.39.1796300443377; Thu, 03 Dec 2026
 04:20:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <C95EAA0918240E5D+20261123131944.77149-1-luoqiu@kylinsec.com.cn>
In-Reply-To: <C95EAA0918240E5D+20261123131944.77149-1-luoqiu@kylinsec.com.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 20:20:29 +0800
X-Gmail-Original-Message-ID: <CAAhV-H73=c1++n_XxzAFhdFk0A2XZuQJxFcZoXw8=JtMMfrszQ@mail.gmail.com>
X-Gm-Features: Aa3M54qo3302gUAJyWXPgJJDqX56zPo_fwkKnyTeZy_D54MY5_JSc69raArOaOE
Message-ID: <CAAhV-H73=c1++n_XxzAFhdFk0A2XZuQJxFcZoXw8=JtMMfrszQ@mail.gmail.com>
Subject: Re: [PATCH v3] platform/loongarch: laptop: Fix backlight device
 lifetime on unload
To: Luo Qiu <luoqiu@kylinsec.com.cn>
Cc: Jianmin Lv <lvjianmin@loongson.cn>, Yao Zi <ziyao@disroot.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	"Rafael J . Wysocki" <rafael.j.wysocki@intel.com>, Zixing Liu <liushuyu@aosc.io>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.


Huacai

On Mon, Nov 23, 2026 at 9:20=E2=80=AFPM Luo Qiu <luoqiu@kylinsec.com.cn> wr=
ote:
>
> The driver registers a platform backlight device during module init but
> discards the returned pointer. Consequently, the device is never
> unregistered when the module is removed, leaving its ops callbacks
> pointing into freed module text. After module removal, reading the
> backlight's actual_brightness attribute can call the stale callback and
> crash the kernel. Registration failures are also silently ignored.
>
> Store the returned pointer, use it for resume, and unregister it on
> module exit. Check and report backlight registration failures.
>
> Fixes: 6246ed09111f ("LoongArch: Add ACPI-based generic laptop driver")
> Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
> ---
> Changes in v3:
> - Fix continuation line indentation and argument alignment.
>
> No functional changes.
>
>  drivers/platform/loongarch/loongson-laptop.c | 25 +++++++++++++-------
>  1 file changed, 17 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/platform/loongarch/loongson-laptop.c b/drivers/platf=
orm/loongarch/loongson-laptop.c
> index 4ec56621db24..c9170330e630 100644
> --- a/drivers/platform/loongarch/loongson-laptop.c
> +++ b/drivers/platform/loongarch/loongson-laptop.c
> @@ -56,6 +56,7 @@ static acpi_handle hotkey_handle;
>  static struct key_entry hotkey_keycode_map[GENERIC_HOTKEY_MAP_MAX];
>
>  static bool bl_powered;
> +static struct backlight_device *backlight_dev;
>  static int loongson_laptop_backlight_update(struct backlight_device *bd)=
;
>
>  /* 2. ACPI Helpers and device model */
> @@ -194,13 +195,12 @@ static int loongson_hotkey_resume(struct device *de=
v)
>  {
>         int status =3D 0;
>         struct key_entry ke;
> -       struct backlight_device *bd;
>
> -       bd =3D backlight_device_get_by_type(BACKLIGHT_PLATFORM);
> -       if (bd) {
> -               loongson_laptop_backlight_update(bd) ?
> -               pr_warn("Loongson_backlight: resume brightness failed") :
> -               pr_info("Loongson_backlight: resume brightness %d\n", bd-=
>props.brightness);
> +       if (backlight_dev) {
> +               loongson_laptop_backlight_update(backlight_dev) ?
> +                       pr_warn("Loongson_backlight: resume brightness fa=
iled") :
> +                       pr_info("Loongson_backlight: resume brightness %d=
\n",
> +                               backlight_dev->props.brightness);
>         }
>
>         /*
> @@ -409,6 +409,7 @@ static int laptop_backlight_register(void)
>  {
>         int status =3D 0, ret;
>         struct backlight_properties props;
> +       struct backlight_device *bd;
>
>         memset(&props, 0, sizeof(props));
>
> @@ -426,9 +427,12 @@ static int laptop_backlight_register(void)
>         props.power =3D BACKLIGHT_POWER_ON;
>         props.type =3D BACKLIGHT_PLATFORM;
>
> -       backlight_device_register("loongson_laptop",
> -                               NULL, NULL, &backlight_laptop_ops, &props=
);
> +       bd =3D backlight_device_register("loongson_laptop", NULL, NULL,
> +                                      &backlight_laptop_ops, &props);
> +       if (IS_ERR(bd))
> +               return PTR_ERR(bd);
>
> +       backlight_dev =3D bd;
>
>         return 0;
>  }
> @@ -622,6 +626,11 @@ static void __exit generic_acpi_laptop_exit(void)
>                                 generic_subdriver_exit(&generic_sub_drive=
rs[i]);
>                 }
>         }
> +
> +       if (backlight_dev) {
> +               backlight_device_unregister(backlight_dev);
> +               backlight_dev =3D NULL;
> +       }
>  }
>
>  module_init(generic_acpi_laptop_init);
> --
> 2.56.1
>
