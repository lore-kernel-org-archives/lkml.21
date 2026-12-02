Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239152;
	b=DybrK0jr0I4+bB3KrYW2ZEc67tXw0DAWGQ2nS/NjLs6gqLWZ2Lqq8YO/zt6FGYBXTRdh
	 DRzz88KKaytSrfMGSHkCyGqa7PemWc/GyJ7Cx7vAXyWTgRgfmkhMdpcvqmNdXazWVu7eM
	 Kv/FkVmzLTV7tLbJKbuvR2ca2u42vqnqTsGhJE25wyPazOOOrqaEZhBqaXuuJS9PvqqOl
	 TGKRXtUcIBGbSY77t7GpVvaoM1o2egWcIqDKxwT4I6hzauQhCwoJNQsRRjcmhRInEgZ2v
	 F5zJnLDyOWqoVRSWOKLrKpFfuxJTUNbTpBZS2Y0ikpjXS3SGlDy5J9k+S+j1qCJe8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239152;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kdnJM4VV9PveEnSvSQ8CrsK/3dUPOb+KKuG/jh2DKa4=;
	b=jhZFcf3LZKPPQO5oNnM0DpFFQ/SURvW0gIQ0qxL+/KDkr67s6kGdA1A8UFASV6ai3Drp
	 A1ig6U2jQMPGcS8ZsI+n6yJiZV7v1oZxaYfUE6JfxhBH1mzDbYZxDrpChi+VMeMFNGr9x
	 2V6S61j0XMcENhrHgtBe7xdI/OPrltQe0MxNyS2LThYK8vwIKYAJHr/CWVYvMSRXDOyr7
	 WNzbmEe8OBF2Y9fFoybLjLVaGikh14L+jNvR6SUur0FP4i7s9Yh2RESQB9S4ENrQlhO7Y
	 30GG5zV7VnYzcnHEHqpkM+IYHaUmLpD8WkTQY40p/xXzyJ/I7tKgwDQsDVOZftUNL2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtd9uchU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59809606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtd9uchU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319D91F00896
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239152;
	bh=kdnJM4VV9PveEnSvSQ8CrsK/3dUPOb+KKuG/jh2DKa4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dtd9uchUPDW3CREce1h2lnF6zhM6kCUFNGJ9+rrz7yLlWYfDQS3iNuUqsDAF5v5g9
	 56MGj9dqXLDCL7iZ24WcPRrG+5lWwXsHsR0dxfKoIun6zFu4j27fBkUUXJv3WrdrZQ
	 sUzU59G6FWrKw5DQ7ejYvylGb9vuUnpPIB9RkA+3dYV+dv0QMVNg8dwSEGSGgA3b4r
	 8kU0E92u/vZruWEz1g+FXwvxAnPEa3ZGWW5Z8B3aKwewGF5/dvR5GCkknw+erTPXwa
	 VFuPdA3ifX1Ag1LP31I462cf4hCtqDYn17QLyV8k8pEWHs31LMIx3s7CA+sK215wMW
	 v/yH3kKH2gXMA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso12323070e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:19:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5NsARGLdVcPtsmI9yEBvLvA+0qg+Qo8P4bgS4eKtCeI5SAEc5Nukx+jJtOS6EvSrAPZM/IAXeXs0eumc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DHth+jUk1Tek4zjsCLuiAw1sCg3REnx6+n4OXlOBfdXOJeQ+I
	BrzksaZTCPQoI1iIOgS5pRJWBBM15+3xdg6tAl00Un6UWX+MQ+p9Sw6IgAO3g44oxwGAWi2sZ8m
	fK/eniQJKty/RFAjgdpcJbVdgLgBqf/8=
X-Received: by 2002:a05:6512:32c7:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c35fb08739mr2565313e87.27.1796239150576; Wed, 02 Dec 2026
 11:19:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123120920.2569882-2-u.kleine-koenig@baylibre.com>
In-Reply-To: <20261123120920.2569882-2-u.kleine-koenig@baylibre.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:18:57 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hPjUO90jZhXeHN1t2U_-RFY0394tZL8QSjcuEohyQEbA@mail.gmail.com>
X-Gm-Features: Aa3M54qQSlz-ukvqletp9MvcBrcxf1M6WoTccbkJ8XMWEnBghTklyAzhYcZKQ-s
Message-ID: <CAJZ5v0hPjUO90jZhXeHN1t2U_-RFY0394tZL8QSjcuEohyQEbA@mail.gmail.com>
Subject: Re: [PATCH v1 RESEND] pnp: Documentation improvements
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 1:09=E2=80=AFPM Uwe Kleine-K=C3=B6nig (The Capable =
Hub)
<u.kleine-koenig@baylibre.com> wrote:
>
>  - Consistently use named initializers and simplify sentinel
>  - Skip assignment to .driver_data if all are 0
>  - Use consistent spacing to match Linux coding style
>  - Fix prototype of probe function
>  - s/pnp_id/pnp_device_id/
>  - Drop non-existing .card_id_table
>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Uwe Kleine-K=C3=B6nig (The Capable Hub) <u.kleine-koenig@b=
aylibre.com>
> ---
> Hello,
>
> this patch was already send before[1], Rafael replied "I'll pick it up,
> but please send it to linux-acpi@vger.kernel.org for easier processing."
> which I failed to do until now.
>
> This is a clean rebase to next-20261120, the file didn't change in 2026
> yet, so it's essentially the same patch.

But have you looked at Sashiko's feedback?

https://sashiko.dev/#/patchset/20261123120920.2569882-2-u.kleine-koenig%40b=
aylibre.com

> [1] https://lore.kernel.org/20260609145117.1355753-2-u.kleine-koenig@bayl=
ibre.com
>
>  Documentation/admin-guide/pnp.rst | 22 ++++++++++------------
>  1 file changed, 10 insertions(+), 12 deletions(-)
>
> diff --git a/Documentation/admin-guide/pnp.rst b/Documentation/admin-guid=
e/pnp.rst
> index 24d80e3eb309..14a0bf400d2d 100644
> --- a/Documentation/admin-guide/pnp.rst
> +++ b/Documentation/admin-guide/pnp.rst
> @@ -203,12 +203,12 @@ The New Way
>
>     ex::
>
> -       static const struct pnp_id pnp_dev_table[] =3D {
> +       static const struct pnp_device_id pnp_dev_table[] =3D {
>                 /* Standard LPT Printer Port */
> -               {.id =3D "PNP0400", .driver_data =3D 0},
> +               { .id =3D "PNP0400" },
>                 /* ECP Printer Port */
> -               {.id =3D "PNP0401", .driver_data =3D 0},
> -               {.id =3D ""}
> +               { .id =3D "PNP0401" },
> +               { }
>         };
>
>     Please note that the character 'X' can be used as a wild card in the =
function
> @@ -217,14 +217,14 @@ The New Way
>     ex::
>
>         /* Unknown PnP modems */
> -       {       "PNPCXXX",              UNKNOWN_DEV     },
> +       { .id =3D "PNPCXXX", .driver_data =3D UNKNOWN_DEV },
>
>     Supported PnP card IDs can optionally be defined.
>     ex::
>
> -       static const struct pnp_id pnp_card_table[] =3D {
> -               {       "ANYDEVS",              0       },
> -               {       "",                     0       }
> +       static const struct pnp_device_id pnp_card_table[] =3D {
> +               { .id =3D "ANYDEVS" },
> +               { }
>         };
>
>  2. Optionally define probe and remove functions.  It may make sense not =
to
> @@ -234,14 +234,13 @@ The New Way
>     ex::
>
>         static int
> -       serial_pnp_probe(struct pnp_dev * dev, const struct pnp_id *card_=
id, const
> -                       struct pnp_id *dev_id)
> +       serial_pnp_probe(struct pnp_dev *dev, const struct pnp_device_id =
*dev_id)
>         {
>         . . .
>
>     ex::
>
> -       static void serial_pnp_remove(struct pnp_dev * dev)
> +       static void serial_pnp_remove(struct pnp_dev *dev)
>         {
>         . . .
>
> @@ -253,7 +252,6 @@ The New Way
>
>         static struct pnp_driver serial_pnp_driver =3D {
>                 .name           =3D "serial",
> -               .card_id_table  =3D pnp_card_table,
>                 .id_table       =3D pnp_dev_table,
>                 .probe          =3D serial_pnp_probe,
>                 .remove         =3D serial_pnp_remove,
>
> base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
> --
> 2.56.0.rc1
>
>
