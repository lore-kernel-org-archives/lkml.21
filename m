Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881992;
	b=ZLgy5aYhRSJ8FWu9pXYwcwu4+FvZLRkdMAqDbVLQJAzIrQtVUni0JqMvx6TZJ7Cdh43b
	 d3ZrjLYDqECUuyAPjWLdg6jMVbIPQ78cH1fp3vpydahezySDiKWl29NP/iOw6qpn4Tx0Y
	 nrxU0Tz/aC20UPIqg6mxy5tcqEC7EKp7Bu4riMh3j4Cxp83gbOm+QbM+PTyTpUxbP/wHR
	 aLT7i6I1YjMuktqY3uIPkew9RmemY7RBGb/AIfx6UM1iupIjtWTDVUiPbIbWN+eFR3L/v
	 xRWV7YuucEVTlWmPquhSNcZY+1JdrMwLsxKcGeIWaa/UGJOPQlRcXYxFFwVT/B189Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881992;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4SjAiR53mQaBQ3nJEfLw3mJcE8Z8//rVOCeDAqPsoys=;
	b=fs9zstDuSJPZWyGbPB/8LTHmnksQFnDzMbGwaJmhhRBgWnO4vpIQg7+umXxyoBvp559r
	 6sv5F9VHtR9iyX3tf12hvcEeVaBNUPAU6ib9+F1PqdQ+g6/BjISkjpaaoCgp8FJR3ARhy
	 yLr7TPL3iBbqmRIiYEzloFgLif+gKc+Q/h7NrSssHx7Ov6FujUdh0KEVxYw7KgdM3lSh+
	 Tmf3CEc/aCd5hie4ILcgfCqtddd7ttangNw09+jxnwLKPz7UlBzl5qzpQ1iUYVxWRvj+c
	 W5IkkKyGJrFbbKuhdjIQBWn8j+ShKpxjCbRHggFegA+xAfC3sPLsN/+GKOLFerSUhvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="czf/xcUn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4897606A31A;
	Mon, 21 Dec 2026 19:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czf/xcUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D9E1F000D9;
	Mon, 21 Dec 2026 19:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881992;
	bh=4SjAiR53mQaBQ3nJEfLw3mJcE8Z8//rVOCeDAqPsoys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=czf/xcUnlb3o240pRhrARXRncN1MNNH01aMDJtCsYPJyYLS+QKdgyHALW+cYj23av
	 M0MAh0IqzzTe+x7shdta1PozAriueDF6t5gGvPlK+omrkyOpFP4d32EvzQ0G/w2Aj0
	 M6BOAhIqOc+0Ve9K1H/WunLUf3+qi1RppMZpz71z3QYuYOe+29XV3TBJ6uFFVpq0R7
	 fWN4ZbYuQCRmagt46B3zBaAFF/hxEQdu4cTfhrhlT2U5sQJngjmGSWCzlCKCmQSHs6
	 BWhCtpndXxPWcuH3yMTrxY5Z+P4mZz11mZrmudi8UGr0CcuN7UjMx+MAmIta3TQ2wW
	 BHeDKPxOfDh+w==
Date: Mon, 21 Dec 2026 19:39:48 +0000
From: Conor Dooley <conor@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH v11 04/05] dt-bindings: iommu: rockchip: Add the
 rockchip,rk3568-npu-iommu compatible
Message-ID: <20261221-channel-subway-90c4901a5767@spud>
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-5-midgy971@gmail.com>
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
	protocol="application/pgp-signature"; boundary="MWAVVGjLeaTrp27/"
Content-Disposition: inline
In-Reply-To: <20261221115714.99826-5-midgy971@gmail.com>

--MWAVVGjLeaTrp27/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:57:13PM +0100, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
>=20
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
> add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
> untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
> must keep the plain v2 behavior.  (The ISP MMU has the same limitation
> and can use the new compatible when its DT node is added.)
>=20
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml =
b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> index 6ce41d11f..2c275d59d 100644
> --- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> +++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
> @@ -23,6 +23,9 @@ properties:
>        - enum:
>            - rockchip,iommu
>            - rockchip,rk3568-iommu
> +          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
> +          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the dri=
ver)

Not really sure why this comment is required, but not askin for a
removal.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> +          - rockchip,rk3568-npu-iommu
>        - items:
>            - enum:
>                - rockchip,rk3576-iommu
> --=20
> 2.39.5
>=20

--MWAVVGjLeaTrp27/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymAhAAKCRB4tDGHoIJi
0sRdAQCUFJ8m/9YntkHuPAj+vDphej/7hiEnqgr0IUPLAR4hhgD/QIZQx77Vmp0m
8z8kpzHjZniX8O8OtMMAby6InXbszg4=
=m2hg
-----END PGP SIGNATURE-----

--MWAVVGjLeaTrp27/--
