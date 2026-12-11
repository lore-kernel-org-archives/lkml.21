Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017587;
	b=pFlLyNJh2NSfrFLbEzrbieo/UJpp3QSslcxy1C8+GqZEbv0zS0Rqbp71UhiqhpcYk+pA
	 UTwV32EbMBNb5Rj+myx1ivGwghnFEVz2QGmV6JCx7w8GP9mpgrW1HRULcT2xxu3dk3eo8
	 yFOh1Orvb7ul5r11JC2wwyNjTs4/vpS5S9eRxG7iySv28Oj0QCO/iR3skVS80+Focqvdx
	 iCdXBBruOqtqCrFQd7BKqsPKlkLZYtKZkpe1sboeTk4qKFO9GBlyB/SadabLzNl0CJyL4
	 7P2RAZ4x6kEhiyxu8FyllSCpXw9hIMgpgeooDLo7lx3flUquZaAk9p5qmYMv6DSMbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017587;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PVjJK1HSJse9VqoUDGwO0lpVJADI7qsXB1XyElWJsas=;
	b=NHRF2IHe/4iKhNps2Kh41vGce+zGz9ntA3JpIr6aaMMXVNy00h5Wh8wuKU2vkO/PXvtf
	 lyb/ckgxxp8xCHFAtwy1AOiIvtPox/Y0oLXlETvACFBY9dvF5TIbIhkREn8EEoG2HII8i
	 faNsuiWU0uZIqPIvGxGxk3A0mq3Y7cArdPwBqm2KSEFuKF+QFuV2ESDIBGs3Vf/vMIxkR
	 j4jvJpgPaogf4F+SwpKh/ozU1TztQmhbl8TwfegtaHVz8TDi8Q6DFht2kWZ2mek9ybqdp
	 Bcfc+de7WbOHyCwtDnjUFuYjxSKOgt0iWmAYSzvsdcuYs/lbJW0Jn36ZbehyC0yGs0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhG57ZVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E467B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhG57ZVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9CAD1F01565
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017586;
	bh=PVjJK1HSJse9VqoUDGwO0lpVJADI7qsXB1XyElWJsas=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LhG57ZVrUcOqFh1D2XwalVZ8+1fvSvDgWBTuLB/V2RqzTIsOCyO3ADgcRr2aJRbct
	 uruM8m0ujUDkidjl1K2Fp8Sp3Bo8ry8MOuZFVt1F83yWkCAH3pJBnJ+fVy8iKlLCaY
	 XrXHTpS/pRQRM6xe+e8gASNNo4xv9+8lj8NZw4Eh2UVCsmh2O3XAPISMYHKnQIhdKL
	 OwvBAB3Qu7bJyNP8CM6IEl4QUmHdrya2qS23LQdjwRX0NGecSYi8LZmvfi13HerQdZ
	 rEhNfbpbu4lPxXBZwrusz/40Oh1BeE5wwOiikcsArK53B3ryG1zXlZTG5MLPxjyNa+
	 9uDiXjCVsFhBg==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so856513e87.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:33:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFa+1yVUNVJ4Z1Inih3r1U7e14bnqzVRA6cnfpQ8sy7xOhHAxyjld40sLF/p71zzAKbeFgMj4CrocUxlzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoGiwVACoOViPOqohrjw7QH9xq5rUwLN7lQ4SAMJhsasxBU7DJ
	PNfpwvlX4z0zd+q5fGGw6oYywZ0fWw0PzbZPcCT6urL88cSUTxgBP02lnANjGndsXvZlWcZ9JRe
	sVoeYFa6d3CX5wxXW0XUuSKWQ7Ni4iFI=
X-Received: by 2002:a05:6512:3f10:b0:5c3:3a8b:9df with SMTP id
 2adb3069b0e04-5c50552c802mr824753e87.32.1797017585220; Fri, 11 Dec 2026
 11:33:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208213637.147503-1-dcemin@nvidia.com>
In-Reply-To: <20261208213637.147503-1-dcemin@nvidia.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:32:52 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jDbZK-Z9GNtMz3spJnHgk2fBfqsbDn+O6RwOgOcHYeng@mail.gmail.com>
X-Gm-Features: Aa3M54pncpK1crdYed75_Ri0wuKYa-Q_zEvD4IMdAUa_A8_9GeQ15ZOMxixQqRs
Message-ID: <CAJZ5v0jDbZK-Z9GNtMz3spJnHgk2fBfqsbDn+O6RwOgOcHYeng@mail.gmail.com>
Subject: Re: [PATCH v2] ACPI: TAD: Check for a missing _GRT return object
To: David Cemin <dcemin@nvidia.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:36=E2=80=AFPM David Cemin <dcemin@nvidia.com> wro=
te:
>
> acpi_evaluate_object() reports success for a method that completes
> without returning anything, and leaves the output pointer NULL. Firmware
> in the field has a _GRT implementation with one error path that falls
> off the end of the method without a Return, and acpi_tad_evaluate_grt()
> dereferences the NULL object:
>
>   ACPI Warning: \_SB.RTC._GRT: Missing expected return value
>   ACPI Warning: \_SB.RTC._GRT: Expected return object of type Buffer
>   Unable to handle kernel NULL pointer dereference at virtual address 000=
0000000000000
>   pc : acpi_tad_evaluate_grt+0x90/0x130 [acpi_tad]
>   Call trace:
>    acpi_tad_evaluate_grt
>    acpi_tad_get_real_time
>    acpi_tad_rtc_read_time
>    rtc_read_time
>    rtc_initialize_alarm
>    __devm_rtc_register_device
>    acpi_tad_probe
>
> Since the driver registers an RTC class device and the RTC core reads the
> time at registration, this crashes at probe on every boot on such
> firmware. Treat a missing return object like any other invalid result
> and return -EIO.
>
> Fixes: 3230b2b3c1ab ("ACPI: TAD: Add low-level support for real time capa=
bility")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Cemin <dcemin@nvidia.com>
> ---
> v2: correct the Fixes tag. _GRT evaluation was added by 3230b2b3c1ab, not
>     by the initial driver commit. No code change.
> v1: https://lore.kernel.org/r/20261208000205.1191421-1-dcemin@nvidia.com
>
>  drivers/acpi/acpi_tad.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
> index 5fcb0bee3710..981506df808c 100644
> --- a/drivers/acpi/acpi_tad.c
> +++ b/drivers/acpi/acpi_tad.c
> @@ -135,7 +135,7 @@ static int acpi_tad_evaluate_grt(struct device *dev, =
struct acpi_tad_rt *rt)
>         guard(mutex)(&acpi_tad_aml_lock);
>
>         status =3D acpi_evaluate_object(handle, "_GRT", NULL, &output);
> -       if (ACPI_SUCCESS(status)) {
> +       if (ACPI_SUCCESS(status) && output.pointer) {
>                 union acpi_object *out_obj;
>
>                 out_obj =3D output.pointer;
> --

Applied as 7.5 material, thanks!
