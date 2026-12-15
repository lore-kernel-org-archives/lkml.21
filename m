Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356706;
	b=0hYsbvo9JgQ/hJZyEs7rz5JbltmdoUfT0Ckf70mGqoR0zka6yaMlWs+oGT/vuL1E5hMc
	 SKNl5m66NTHoJol9s7oqrj0wccZgyvs8TZxLlg0ZgGS/eJMBZ7QtZoAYjhiOk+pTzp9J+
	 J2rAhpSyUHJJYXBm+hLUw9Pd4LHaLd9Zb+Z3UF4z65dcOtl7BKSLiw6nxoGG/ws8niAMQ
	 nrQNY7yy2iYpgJFByy5pAlKhr49zyR5j95qITcs2yw+hniWkbluzoXY9VG1I9VZ1XrRuR
	 s145OTrDE+XjcrOna0w1PeeZOofHDUh17bqroJvlHVuxW+ax5QRyUwr/AIOO9Z/NDew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356706;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7CsXq29WranA6HTKqPggckjaVP/JDNqFw+E56oaNNoQ=;
	b=ygu04VXGgkauzMzeZw0AsJArFWFdc2Rrjv39058hQQg6rHDj78m4ZYJbKN7n06hEtAnM
	 NwHn/glMISNbVaXOCXkrC++r6tHyJMRmd80KiVA6uOHzGMjlLGViHO9YqsWn+fL29zZjV
	 regkbE3qY1UPL7v8g6Yo76h1km//THOCCtYM1IvlLA6fWK4elhqjqbAEdZTqhH8juFIKo
	 xhFdHNYgzxAx8/GbsKOJzbgyxoZq6D5+AjLe45DKaNKGLHRbXQ7OphQF/vWhsBfxacn2o
	 hTc9JORIxeHANvBuL8IWw3KbH0b7aj+XHGfmWmuk1LCDRbingfzBDfMlDXC6SxSVDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWcEmo5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8646F606A31D;
	Tue, 15 Dec 2026 17:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWcEmo5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838ED1F00936;
	Tue, 15 Dec 2026 17:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356706;
	bh=7CsXq29WranA6HTKqPggckjaVP/JDNqFw+E56oaNNoQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iWcEmo5DL09qlOLZYMX8aefK3ofQou9LVWsvKCpyEiM0LbFydbD67r1FZG19duIZ3
	 RSN2a7/CxqF9z42UYa/U2Zmep44PidAudoszp6M2xHzqvaYsfsRaomNHRnFjXK1OR3
	 hF0VbZov9vLa5st0TaS35QcC5jYqKGYz1YaozzVvYP146hDPgsvnVpbmvwtFVnYute
	 1xktMbClizznkTV0u1YKXv7sIeUfNb5i6S8x4KnExbc9C4GyXj7znRb615wCOCV6Q6
	 09wF1yRDxYk3GpYSc/92XwZzvg/3tKyuvmuh02QtOQUbe7hpQdX/sXls6ibSeMK9fM
	 9RVWXbXEe98xQ==
Date: Tue, 15 Dec 2026 17:44:56 +0000
From: Conor Dooley <conor@kernel.org>
To: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
Cc: Adrien Ricciardi <aricciardi@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Atish Patra <atish.patra@linux.dev>,
	Babu Moger <babu.moger@amd.com>, Ben Horgan <ben.horgan@arm.com>,
	Borislav Petkov <bp@alien8.de>, Chen Pei <cp0613@linux.alibaba.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	Gong Shuai <gsh517@gmail.com>, guo.wenjia23@zte.com.cn,
	James Morse <james.morse@arm.com>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn,
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Peter Newman <peternewman@google.com>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Rob Herring <robh@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	Sunil V L <sunilvl@oss.qualcomm.com>,
	Tony Luck <tony.luck@intel.com>, Weiwei Li <liwei1518@gmail.com>,
	yunhui cui <cuiyunhui@bytedance.com>,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	Zeng Heng <zengheng@picoheart.com>, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, x86@kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v14 4/5] dt-bindings: cache: Add Tenstorrent Ascalon
 Shared Cache
Message-ID: <20261215-retention-facedown-b0aad6edddcb@spud>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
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
	protocol="application/pgp-signature"; boundary="inCup7wzTF8BmfDy"
Content-Disposition: inline
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>

--inCup7wzTF8BmfDy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 07:13:19PM -0800, Drew Fustini (Tenstorrent) wrote:
> Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> capacity controller, so the cache node carries the registers and lists
> riscv,cbqri-capacity-controller after its own compatible.
>=20
> Describe the properties that CBQRI controllers have in common in
> riscv,cbqri.yaml for device bindings to reference. These are the reg
> entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
>=20
> Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> ---
> Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> since the binding was reworked.
> ---

>  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++++=
++++++

Acked-by: Conor Dooley <conor.dooley@microchip.com>

> +additionalProperties: true
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 1ba75a57c77b..f1f65bf15f57 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24137,6 +24137,8 @@ M:	Drew Fustini <fustini@kernel.org>
>  R:	yunhui cui <cuiyunhui@bytedance.com>
>  L:	linux-riscv@lists.infradead.org
>  S:	Supported
> +F:	Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-ca=
che.yaml

Putting this in here seems a bit odd, probably should go with ascalon
support rather than what I assume is the cqbri entry, but I can see a
world where this makes sense too.

> +F:	Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
>  F:	arch/riscv/include/asm/qos.h
>  F:	arch/riscv/include/asm/resctrl.h
>  F:	arch/riscv/kernel/qos.c
>=20
> --=20
> 2.43.0
>=20

--inCup7wzTF8BmfDy
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayF8mAAKCRB4tDGHoIJi
0tBAAP45deZm9kddqTNl8aLZrBYR6axJRr+A/aB5f/wpbsQhagD8DyVnIvq9BARE
+pz/42JMAnnehRb0sJhDgz88s9fEcwg=
=JvOx
-----END PGP SIGNATURE-----

--inCup7wzTF8BmfDy--
