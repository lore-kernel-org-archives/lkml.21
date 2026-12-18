Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613659;
	b=cll5WdJhWbussB8uMvonL/GITTkBv7Sh92vNYPzNocbKpW0hU2aYqngFFJQjESOMj7Tx
	 4CSAMjgii33F3VWXNtj3npiWKHwYvTpS48/lek7WQyhwuBckBmlEhNGEK2itHIAuLYw1u
	 WH6RJ/FHODSCTgvGHPPuQJPeNiOvDlXu7KYKdCpgdFzAkdnH5t/In8FcbOsowcSRJWfJ5
	 iQr0jOtA0bVUGTMqhd6u6IjWZLveVq++VozJov7HvjCcEbNqKbvI4OP7AH/5O5+xAUbc7
	 UeyrBlP7zEiht0IGzquRlZMImM6jWBPTOMMpPOwwOBZRhmbg6uoLkrQygNuCTk+iYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
	b=JniBewuqnP4bTHJAsESuAx7+UIL2roa1M+uv/fc6nU2nCx8HDQN7OVNpaTEx/Hymqv0a
	 8hd7E7/1mV8sysqVM/j9VFtbA8jseIZh08+1k0bv1p6Q+GQQOqDiVpmYlthZsrh5FO/+s
	 FOcUu0E7U35LD7whZvHYE5WF6wmst2TmtkRp/vY7RNhOQU0V3pzOxEXndI/9tQkQ/5Mom
	 rKyk7Rgveo+LDKuYtSLWE260LOjiTxZx3T1JQpq9miwow7FGbUScuJOc9WCCboN2Epp2r
	 FTcKEBQ/n7j6JepGzfjd3BJrrdteqVTDCNJP1RTvEa1u65k1wFsNr0ZF7NX2vCRGTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553EB606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56b64846dbso207712366b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613657; x=1798218457; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=RYkNLLj7/ewL6yu0wI0LYrUDjUBNVr6C/KHIWb7vfUa3yqlQeae20gMKiGF/aCRyQ/
         U+yuW4LS5kmtcMnbDtMhCLq454edSlDmXQcFtK7kxxGjPWHa35lt1ojDZNJrXhkxLxmN
         ew6J8JSp4VBCzpFWL5Q28f6XFv9/4msJjReBKThyfU3Ulktbl7HVsoXiFnAfC0N8PJcz
         0kUHAHP/ZASePHTw3x8rJWzeK0bgqMgNIJCjrz04BQyIKKNvbu6nxb3Z9qEuSDDGnV3Y
         VMWhOddFEMR/XJpyNGYcPKC+VBhQ02UHLtteCc+hGKIeIcMTigW0AFMishirt0j5uCyY
         57lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613657; x=1798218457;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=NTVfNtr9RuqmBQDqrpXpd3H6esHRfxNxSwbQ376QEhPLNzEyoUtNZzPbo4gzm8qWbm
         MvOH+XRhRhQ4chB7AcWJgf6MmwdQ5pfKejjevoTE7Kq4Vu6/9yJR7M/zevPNszCltG1Y
         mp7JC4C4RO3p3jzqsFkHKbVhID5en5Yz7N6TwShdTPUgsMjZfaTLmH/0SGrdY+YUFpSC
         9Y42gv0NJOqkF/heuhU7KSSICDVGZNvHFTXayU8CK6IR6IL3Fw/XUjbGXzJ7cMTOzbW1
         JQ12QE75eQksuXlis8Ckljj9H3zGH7LY0LKUk+bnHuS7YEeCFsAnXWFLguBQkPoXOrEQ
         n/Zw==
X-Forwarded-Encrypted: i=1; AL+hErECr3nxpqtwKUCRoJlEecfXcYbDDscDXGoe/xhB+lohC2HVqh2dcS6lnxIQ8VVk/uinjjq+TSnYUQ7jyp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl74jSb4KD+1jUYqW8KSx+nHj1vCAxWEtK7cgo6fs+EesFIbre
	lnm+mBTuSxmdxUG1RuAQ9qB6UhOalAAIIoo75fw+0wrg9Qjv/NMjHeNjydNcdWv8kgU=
X-Gm-Gg: AZFdTZfOp032i827wKhUPuU+Ul8gFBLSmD23QQ8X++frWVw9BCKKUde9Sn52ZmKUnxN
	SNygsdSvCRDhgOyNCSTLyVq9Ea77o06qhg6ks1YkkJB7wjasXqZk+Fw75H/9j0RefHocxHbXRch
	FSJBIN8LmdRsjpx9BOQCRcgeKjNS/BuQW36K60XUBtSuli8ajkZfmY3zNuBRwa53S0/N9S/ZB/H
	7AzCkVAQMKgZuY/0DF0al0SBr8RI/Zmh0dYXPBeEIwfSFqxUj3h1wlktQNwIOXsBeWN1kpq5gQx
	JrGDFBfvqj4V+l+QSXz0nRc28tgqDIMfCFZYv95ogORiTBsOlGiBN0/YBmvIC5ahDdAIbI0V7fk
	lxwlr/rrXHbxnVF83L7FZ8JwRtynfQtoccI1Txe10fWDub+lmjSW2F9+F8gy7iCHRD4bDIyr6Ll
	2xuYMJBM0IxiHYDNjUZTw7tImKvnVf4s6kqjbiv2QQFBn+ZJK9Sd2wQElQ4LYDLuK6lPKBuYO/9
	7fRfnwMW1N4QCUD4nYt6jxCkrhO6DzBIFlHQj7llL34bkYp86oYV6eWi7wR+Pq8xiKJjMqyrCsS
	9XORXf5BaWb5F4P3L1sedinPmRtlxjToASxFOR0DtPzvj5CwKJaYWV9s0171iY0I68zTjJ+0oW4
	6NfQw2EykSmKcFAfEtQ4p7eptUaZl0dfzZfG2hA==
X-Received: by 2002:a17:907:b411:b0:c57:4fd0:69d4 with SMTP id a640c23a62f3a-c5991481757mr37633366b.18.1797613656661;
        Fri, 18 Dec 2026 09:07:36 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm22683388f8f.4.2026.12.18.09.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:35 -0800 (PST)
Date: Fri, 18 Dec 2026 18:07:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Chao Wei <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Richard Cochran <richardcochran@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
	Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
Message-ID: <ayVnvmKMc9WG-sTw@monoceros>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="cfu7qlys4bwye75e"
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>


--cfu7qlys4bwye75e
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
MIME-Version: 1.0

Hello,

On Wed, Dec 16, 2026 at 08:45:36PM +0800, Han Gao wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> provides of_device_id.
<linux/mod_devicetable.h> provides many more *_device_id that you don't
need in this driver and thus introduces unneeded and unwanted build
dependencies. Please drop <linux/mod_devicetable.h>.

> [...]
> +static struct platform_driver sg2042_timer_driver = {
> +	.probe = sg2042_timer_probe,
> +	.driver = {
> +		.name = "sg2042-timer",
> +		.of_match_table = sg2042_timer_of_match,
> +		.suppress_bind_attrs = true,

Is it usual for timer drivers to have .suppress_bind_attrs = true? If
not, a comment why this is needed would be awesome.

> +	},
> +};
> +builtin_platform_driver(sg2042_timer_driver);

Best regards
Uwe

--cfu7qlys4bwye75e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaFEACgkQj4D7WH0S
/k7XGgf/dNfLN8YnRSmzFlm3nooyNkIa8qrieG4SmX+jpjl0Ho/Wkmc/eo9sF9BL
rM2bsdmUgU33fT0B976RLXq5nolDf3TNuUKQ5mnuzrN/KrUWe2rR6bG7K8yATFzq
nYfwmUCqpgnbrIrTFwbby8EaeNH2EcgWF4z1OZ4aYLCGkfds5UayVCLSdqvVV+Vs
81l8+Ub6iqVpcAiNQYzrWp/2HBdVaxIEcyxPEv1Q7Jl9oWFAE+OCL05rTWn7j+fF
dFY7QIvXGMJAjJCh9qO+fPftE3rs99xlTJkdLyfvlmdtuBtjX6r8aFPjLk/xsi4n
aZgXueXN0oN6r5X7qx7ijiPk5/iEtg==
=bQit
-----END PGP SIGNATURE-----

--cfu7qlys4bwye75e--
