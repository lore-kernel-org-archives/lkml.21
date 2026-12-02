Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190214;
	b=EwH//UTn4AIU3lSOGa+2fmp+Hu6d0Pj9Gan7t7AH1uToLV/LhEMl/FZ8rwQFBgy9V4Mp
	 1IyUsS53nMmnJHIk+ykkG8wNiZx/XlHH8HDSGOUn66zXLwOxhFLGu4668mqZE2HpyTXm1
	 OXZu8Mov26TJtbnHJXlR1C0F7m+xKYi5rOtoe41YKIE946OggbQcjUsDjIgsiu9ZaEqsP
	 XkUNpICBsCteplyStIMWhgd4y0fv+pvHaDbCcMS6DI+CqvwqiFR7YEcyGZj9VnxcGXlqK
	 A/kBxJT+2FD0MKnhFb1yfTyEa07WQT8KTNaMNwVngi3P0y7zcm8fUkpD3DYIbsQokrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Pyvqj4p25qBYURVkrsNR9Xw3ALDofAsmxx+2MBQO5H8=;
	b=04VO0vULVhgSofF4ePyGtACV5KRj25N1GSz3b5PH+04fq0w6RzETK+lAFM8/7HEg/sWA
	 sbp1oSXp0HxssPu2GgiXfqpMUTqy8QJwk2KtHicgRqkF25xA8ljrhUobg3+GdYN+sDH4v
	 GDsV9uiVxs2sjHbyw9svRN3KzKize2Eg4WRJUma4v0a82+Vi+DHGa4ueHQ1axVqeeShmO
	 OF0O3FyDcOqJcHMKYbIKo9vH9n0BtN6V9WSOzcqfuVdgr3B3jC/j8cY6ZpmbgeX/GLXQK
	 YPoN/o66XGlxjImPUzvdbPbbKkXtHiM/mCiMGug7jNZ3hJPMj45PRoXqtRnK9QP+NPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QRaaW3pt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853BD606A691
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853BD606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QRaaW3pt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10637091f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796190212; x=1796795012; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pyvqj4p25qBYURVkrsNR9Xw3ALDofAsmxx+2MBQO5H8=;
        b=QRaaW3ptPuUJ1gCp8AwLR2b6ETYr7sxbGpykCmzwypOJwtmAikmAMb0/UNHpZGNKIB
         1R9NE9GHU9JuF6LTKj4nWYaKIDGlk48cTDbTHcfwXNgAps9jIyBR3BoadwPtbM5IDE2c
         NJwRyRnhhx3rjkslmwxTfhEcfkP5o+9QYf0vrf7d3EigjphIhAysPFkya3416I14fOQ4
         awRyn2N0uotAPJQZoemWJbuBmPB33+uEav8KIu7C0ar6FFy5G6KBZD0bgcLEqVQH7pGa
         FwqbRZw315Hc0Y5WgEjBIfNDShblfHfH7cBPbhZZZPyd8VmqG3uFVHh1vRWn1f5UNX+w
         jINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190212; x=1796795012;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pyvqj4p25qBYURVkrsNR9Xw3ALDofAsmxx+2MBQO5H8=;
        b=fUsRJdt/LCIxy6mtICvFbI2fq/O8KJUt5rHNwI1LvOxYCfY2VGKHybG6WtzoyhuYZs
         yyQbwZgWcLVuFjNYyZdLv6JdpJ6tNu0uuUlDAVECmbG8q8n8AzaqEShwx5mbYebCS8DU
         7cZnTAYSM05Lwt7yakLVsOv+GFyxaMvz7e+l6XG3l9Ic151nJqSW9Hjw4HzH5brWC+LF
         Fd5UcwfzBsbMu5ThAgZtBHkWdgziJ+J+/QrjTPIfJPr1rrzFP72aupI/iezwwTUrLoRL
         2AzuDRP48KpZ8NYxlojf86001hl21RSWeYZgYb9nUmR41uAVDrvaFH6goMR36wtZbOzQ
         Qa8w==
X-Gm-Message-State: APuU4Z8+5d+u3ZHJIXmsRp298huVyNloDf4R/b7CoSnmdzXm57UtJlw6
	VUnQO8uV+uFpWZ8PfkHmR2iQfjpao0hpWjSvzm5CBSuP0OvkA2lfRm2HDOV3yanJaLA=
X-Gm-Gg: AZFdTZcaZSiFhipfIaq4oGHHhrcbUXmYG79lKugzrEW5c2awUbKs2ZTh064rWGaYRQh
	nxhIaN7CQSHnC1YUeRP6aM03L4i+/re2LfVrvyx++ClVYaCTwlIL5jqe/y4eObK15IlEcHsqrw8
	wJv0g+EiiidC7Zn5OwwIz8SyXppKO7Bge59EbV/QBfHxrSJiFl+jduVMvBV7mT/n5RBTAyZJtoK
	eivq+Eooy8DaebbXSYS1PaX2B27Su2PoAdwBZQ/bUwpohuyy4QU1fTCRS/r/tYSatm85KeQh/ez
	O4C5A4JO4lnVX+Ulnr+TAVA2Ftyche1zpod58dnxHhJE53/+AWpDOpjAtYB2zsSOGSE11iaxyqS
	RinaV2LH/hr0bLl6GJTsd4mJPkbskfa6PUZWZG2iVzXahJ5vhoxQPDarmt+qQ1lNWHKCzb0JIGG
	b2O1CrnO3vBqsW5V2kNeV3N7xAxjxP3nXtEGYQO8HSYqNEdQbyX0FRezbkdirRQEvZoaWwfhFBD
	YEB3AXf4i43R5mG7pFEKxKEJX9QAxozTp1WH/h0FmXfwGLq1557zBj8Jj9t4RDpDuGWil05yUk6
	SrM37vDgwBh/I4KR3apZcdrD+dm2MfV2
X-Received: by 2002:a05:6000:61e:b0:4a4:7328:21f1 with SMTP id ffacd0b85a97d-4abb19c020emr68113639f8f.24.1796190211462;
        Tue, 01 Dec 2026 21:43:31 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab658e2d55sm74255437f8f.5.2026.12.01.21.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:43:30 -0800 (PST)
Date: Wed, 2 Dec 2026 06:43:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-kernel@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
	Lee Jones <lee@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] spmi: Drop <linux/mod_devicetable.h> from <linux/spmi.h>
Message-ID: <aw-vpS-G6hlV2GKA@monoceros>
References: <20261201120410.687584-2-u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vtp5wmksfoqzqwkl"
Content-Disposition: inline
In-Reply-To: <20261201120410.687584-2-u.kleine-koenig@baylibre.com>


--vtp5wmksfoqzqwkl
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] spmi: Drop <linux/mod_devicetable.h> from <linux/spmi.h>
MIME-Version: 1.0

Hello,

On Tue, Dec 01, 2026 at 01:04:10PM +0100, Uwe Kleine-K=F6nig wrote:
> <linux/mod_devicetable.h> provides many *_device_id structs, the
> consumers of <linux/spmi.h> and the header itself however only need
> of_device_id and platform_device_id (
>=20
> 	$ git grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|aux=
iliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device=
_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_m=
c_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3=
c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_devic=
e_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devi=
ce_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_e=
pf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_=
device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim=
_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_ser=
vice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|v=
chiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device=
)_id|zorro_device_id|cpu_feature)\>" $(git grep -l linux/spmi.h) include/li=
nux/spmi.h
> 	drivers/iio/adc/qcom-spmi-iadc.c:of_device_id
> 	drivers/iio/adc/qcom-spmi-rradc.c:of_device_id
> 	drivers/mfd/hi6421-spmi-pmic.c:of_device_id
> 	drivers/mfd/qcom-spmi-pmic.c:of_device_id
> 	drivers/misc/qcom-coincell.c:of_device_id
> 	drivers/nvmem/apple-spmi-nvmem.c:of_device_id
> 	drivers/nvmem/qcom-spmi-sdam.c:of_device_id
> 	drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c:of_device_id
> 	drivers/pinctrl/qcom/pinctrl-spmi-gpio.c:of_device_id
> 	drivers/power/reset/qcom-pon.c:of_device_id
> 	drivers/regulator/hi6421v600-regulator.c:platform_device_id
> 	drivers/regulator/mt6315-regulator.c:of_device_id
> 	drivers/regulator/mt6316-regulator.c:of_device_id
> 	drivers/regulator/mt6363-regulator.c:of_device_id
> 	drivers/soc/qcom/qcom-pbs.c:of_device_id
> 	drivers/spmi/hisi-spmi-controller.c:of_device_id
> 	drivers/spmi/spmi-apple-controller.c:of_device_id
> 	drivers/spmi/spmi-mtk-pmif.c:of_device_id
> 	drivers/spmi/spmi-pmic-arb.c:of_device_id
>=20
> ).
>=20
> struct of_device_id is already provided by <linux/device.h> and
> drivers/regulator/hi6421v600-regulator.c includes
> <linux/platform_device.h> itself to get struct platform_device_id.
>=20
> So the include of <linux/mod_devicetable.h> can just be dropped from
> <linux/spmi.h> bringing us one step closer to remove
> <linux/mod_devicetable.h>.

Sorry, confusion on my end, I passed the wrong file to git-send-email
and intended to send out another patch. Please drop this patch as
https://lore.kernel.org/all/cover.1795703292.git.u.kleine-koenig@baylibre.c=
om/
is the better change.

Best regards
Uwe

--vtp5wmksfoqzqwkl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsPr/0ACgkQj4D7WH0S
/k5I+AgAkuGM7UxwYqsKGn5M/HqtET4VL8o/hAFNY0P/duTU4gFiAl10k1PkI3X/
zSuTYgqBE8IG26jxed4eMTIf+ueI3KhB6lIPH0zgeubrmb4sVEURjqesoSCbGeTK
1FPOpU5AqZbml9mjSkvC/IibMkJt223qW1/TdhPnxmZf8U/fCVExrxhx8w281lDD
mwkUnWG5F5V2o1fcbQ986QR++63W7OUjesq9AM1hheKGubAKsfHa89qCYNj7T7P5
H6PW5COz3uuvYCePKjIJOqM6eNNf2eZnYqu1QEQ3ZTJA0LqnqInj02moz8lU7P9m
eRSmk0qDVqhOtBV/eVXZnb5nb9Qz0Q==
=bq6+
-----END PGP SIGNATURE-----

--vtp5wmksfoqzqwkl--
