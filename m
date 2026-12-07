Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669991;
	b=JPHbZZFiDG54qpsAQqDW/L+Nsdpgsxr6vKOQ6reHv8UCfH73nMbMzjFTqwSuaHv4AkMt
	 3PH5vWwSwHvDuGvU5JHOF5VDX8G3CuFNeLzPGIbcluiHjsXq6eyc24DmxSf9bv0EcRMhE
	 MmRpouMDBO7+JekDlRs67iZZFxJKCipdkFRpe3IkicOwk4RDNMqtAGXsFqowrZ0gtJYDc
	 1xShdnO1UvyNnaBP58MJeehPWwS1Gv8LcSlRBoRIn5WLZiYs3GE3VRCeMAJ65qgyQjDI0
	 tJopDKw3ujBVQmYh9A6vPPAgdXILO0MUduVc1YcOoQiUMfmW8BmEWr2K4Z+1hHY4etQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M6vfeAwrYevyaEQodMfvO6kxYocgsvgFlV7myaVP7wE=;
	b=SyP94JMQR9VV1RypGVx/DfVOqR2NHrUSM1y5+8WUTQsYfc39EtnJT7NQxZiPgLKqKWlA
	 7kmbBYNsbZTKT7PcIBTmuvQDzHuyF1xEvvUEV+PqPcx/AFX05SzqxcoAaNQ9wHDAzlBKv
	 bgyl/KFKEQ/R9xMwFThg23bBtbRXQzYcxoG++7JbF2pUNqx5/5/cNjzINk4/AqysJdc63
	 BaZc2u8IyicVrFGmJua8AafEOtPY1Xblb6raLTRoGaDCe3ViTOA2yGIwv+xtssgfhmhfa
	 F3O0eVozXHjtFa429RPcLU3+gKk+QRzud8mVZ+BlcCw67rLeyLpRz52mYj2Ox4O36ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFiblnh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66429606A32D;
	Mon,  7 Dec 2026 18:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFiblnh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF3E1F00936;
	Mon,  7 Dec 2026 18:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669991;
	bh=M6vfeAwrYevyaEQodMfvO6kxYocgsvgFlV7myaVP7wE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EpFiblnhjY/T7ZmHFGAxsB7GutGDeUeoxaXDLcpdvIH5c4p3RIrW77rKP6gMBPgJ4
	 2PjtjzUFz/9cygN6muSfK/J5UkEA2M0OZEstiQts6a6EgweTvOEoTeL7FNO6p/HGJj
	 rOTgtIZfg2lj++w/tqf2nKuQDlOGCJmUSGyXi0TIoYzkF5KRe5Mv+e+oHFYlF9Ef5H
	 pa6n0D/0SoLIz7OoqrTyBogfExF9E4TGavQKKqO1eEzRWiCsspdQwt6hQpgtA3Zh3F
	 iiSaum3Or4xZiIP185R2nzhNvCO5siaCALs9wqT+VWIJ2Q8f2sG8neyJ7336sFvTT7
	 3krVMlxA8FP/g==
Date: Mon, 7 Dec 2026 18:59:45 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-sswi: Add T-HEAD TH1520
Message-ID: <20261207-smirk-amigo-e06a4eaef447@spud>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
 <20261207-th1520-aclint-v1-2-44c738580a61@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="U0vUA6Wtd6FmwP/q"
Content-Disposition: inline
In-Reply-To: <20261207-th1520-aclint-v1-2-44c738580a61@iscas.ac.cn>

--U0vUA6Wtd6FmwP/q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:44:21AM +0800, Han Gao via B4 Relay wrote:
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its SSWI is at
> offset 0xc000. The SSWI raises supervisor software interrupts when
> firmware sets MXSTATUS.CLINTEE. Add a TH1520 compatible.

FWIW, most of this information is not helpful as it sounds like
differences. Only the first and last sentences really are needed.

> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Cheers,
Conor.

> ---
>  .../devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml=
 | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead=
,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-contro=
ller/thead,c900-aclint-sswi.yaml
> index 0b34ed5b4639..fab444437d6a 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-a=
clint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-a=
clint-sswi.yaml
> @@ -30,6 +30,7 @@ properties:
>        - items:
>            - enum:
>                - sophgo,sg2044-aclint-sswi
> +              - thead,th1520-aclint-sswi
>            - const: thead,c900-aclint-sswi
>        - items:
>            - enum:
>=20
> --=20
> 2.55.0
>=20
>=20

--U0vUA6Wtd6FmwP/q
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcCIQAKCRB4tDGHoIJi
0iLZAP9DFRkNDU3JtQ+DrfrckzQtJciY09uI+FKRPTEgJQx+XQD8Dt4uLiIqRRjj
k7t1f7e5hNq++SO0bf3/xJeThabMjwE=
=qeiO
-----END PGP SIGNATURE-----

--U0vUA6Wtd6FmwP/q--
