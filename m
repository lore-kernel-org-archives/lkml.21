Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399426;
	b=Epabh/1JvrhRDBaTCtStRbuwY47AWoNVGVYeE/uf7kTKMXV7ahB1f91tOQ0I2EI9FK58
	 mftqep4vI7pWsCOpaa0yaPHFZIcT96DDzpJimIp8jTqXTtm1rm9JKtvCTU4nR/N2Oe6Db
	 BVfI1dNKDOj6nX/OGzUC8Y220ZVP4mwD1f4nKVTBBmvrmVAlLazAFBrM4Ex1dJgyV6TBB
	 GlzebKqCPH3BqeBqXVOcEbo4HGcGAGMJ61CDJ/ejqs1UGZe142+OREAvPcBa3OnnYZK9E
	 k+KqJxSUELHc6TTJx+dF7yvKYMi0JhaxHBPmRs3+eb8AgRHM7CS8HLn6D5A/MmuxV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399426;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FX/MTYVK7ougViLmVux2Huihh/My46QPTMv9qGkwILU=;
	b=bJXgM6vTPiZjILtnfzMXQMIxhqTnoyQ/5wIMmCdAhMQJBToTwXnTIUjNCHbHJpR2A3du
	 SYe7yeufkmTOhfbx0e+GALOkW6HaPk3t4wgMg866QMSK5QDeLeUgWXUz30BDYYhVz7J/P
	 er6AJ/t6mVV7jI0rzCrwdrh2aJaIOLbYKbl4CxOj+lqhmRluKeudGWaC274yZjYse1Vai
	 2qMORMYrQhrpcwVZaxk0O0HLaIv3oswOZi8C82ZyzzXHQ4Ly+vI2qOtkFv9SsGmqn/9sD
	 k4NyOr0qLam02U66RFhqcgFannU56Sng9eZFHwoKrsnIm1EKJNfDTs4/FznFUqDjyTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5v8ZiRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9926A606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5v8ZiRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5D11F000C2
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399426;
	bh=FX/MTYVK7ougViLmVux2Huihh/My46QPTMv9qGkwILU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=i5v8ZiRb3U5qrqU9w6R1RxMqkA/iBluTrP7wxvDmREUBHBJCSRPSYLh6p9e4beKco
	 O2PGN1OJTvUA8O8HdKXVTGB/XxIZ+utUJVQF8g8LcphYauJZ0Ss9vHotEsxEH3WDcy
	 0/JaxzlmZ2w2OhReGAeICLIFMqIS7v0CLnHP9sWtjNtnZpgIuDSc0Bwdncz0HzXND3
	 7jvZidg9N/R8yXj4J0zNfI3S4d+nIM6Nha+atW9UUENvi6uNZhuXMKAOj7XNvc2w5L
	 z8kSYMPFIzXq9hBT7XUI9tt+3V+MMeoSvhMlY7nJYhLEB/jRbUwYr+3QdgG0tUSvG2
	 u+q0bnWbd+suQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3369bdbd4so593331e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:50:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEMHiSIrd23wCpsgZgLPR2bP5cf68v4nTE4vnH/ipl13mqNj0tyL+JvVu/gULh2QG8wLvY+c7w1XtsnczU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wIIr1kHc4ojhikczH2mnB9ZKUOESjyePL6+DeLNmhkNKNzgCX
	6UE2ZG7qGeZfLup/DQGj8lKt99DFqxqdioORHTNRUUNAPfzHe4mtv4PnHTtNhhgULkPigj5f+kT
	rq0a2wMxlnBBhlSgPYBwToStAkm2Pfn0=
X-Received: by 2002:a05:6512:114a:b0:5bf:a34d:5961 with SMTP id
 2adb3069b0e04-5c385f30ff8mr652540e87.1.1796399424727; Fri, 04 Dec 2026
 07:50:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axLgHiAOH-r9fH39@sirena.org.uk>
In-Reply-To: <axLgHiAOH-r9fH39@sirena.org.uk>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 16:50:11 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ja63SWfLB1zTS0RT4zKiBecJXkmwd37zRjF=n7y2HgYg@mail.gmail.com>
X-Gm-Features: Aa3M54qHenR1sdk_g8YKIVwofF67pP7vFpoNDhpnX4yrCIf0AodVunFA6Z6bkCA
Message-ID: <CAJZ5v0ja63SWfLB1zTS0RT4zKiBecJXkmwd37zRjF=n7y2HgYg@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drivers-x86 tree with the pm tree
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Mark Gross <markgross@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	Jordan Brough <jordan@brough.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, "Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Hi all,
>
> Today's linux-next merge of the drivers-x86 tree got a conflict in:
>
>   drivers/platform/x86/uniwill/uniwill-acpi.c
>
> between commit:
>
>   e8303c339ce44 ("ACPI: battery: add acpi_ prefix to the battery hook API=
")
>
> from the pm tree and commit:
>
>   006fc2bb612d6 ("platform/x86: uniwill-laptop: Expose raw battery capaci=
ty to userspace")
>
> from the drivers-x86 tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
> diff --cc drivers/platform/x86/uniwill/uniwill-acpi.c
> index 0aee0219cf0e1,e2a6a704e942e..0000000000000
> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> @@@ -2224,7 -2269,12 +2269,12 @@@ static int uniwill_battery_init(struct
>         data->hook.add_battery =3D uniwill_add_battery;
>         data->hook.remove_battery =3D uniwill_remove_battery;
>
> +       sysfs_attr_init(&data->charge_full_raw_attr.attr);
> +       data->charge_full_raw_attr.attr.name =3D "charge_full_raw";
> +       data->charge_full_raw_attr.attr.mode =3D 0444;
> +       data->charge_full_raw_attr.show_const =3D charge_full_raw_show;
> +
>  -      return devm_battery_hook_register(data->dev, &data->hook);
>  +      return devm_acpi_battery_hook_register(data->dev, &data->hook);
>   }
>
>   static int uniwill_notifier_call(struct notifier_block *nb, unsigned lo=
ng action, void *dummy)

Thanks for taking care of this, the conflict resolution looks good to me.
