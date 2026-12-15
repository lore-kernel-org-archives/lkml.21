Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370600;
	b=mgcrb14iz3eV6YMcVWw3xdOXB/aH3GeOp393xoeFT9KoQvg0t1PRaF6FM7yAYPRuU6xV
	 wguhJJL+CW9NIHO17CFh2KjdW5IowUMPDfPVOR7kmiHy82VgLzB/iymRv/N5wC+hJ0YNe
	 FTqiI489sdzTiKDkk/DfktvPFEkezSPQCl6t9XbQ+2pzIHlm0Wgp2haY+Nx4fqdiDVyjv
	 Saz4pYoaIbO01GT8iJGN7Nbc2QVDsO6JflAXURG016F/1XzRjeal70x2WPC00xmKdC+nd
	 E1tbLJgeKkkGe+S0RZ5IYd1Xpu6hTcQ9HIP8pvm1eXOgXEMHTQwXbsp3tIVfFM4EfgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fcrhQjg5C+TCeSuanQdyjrYJGf8GomylpPGkuuiw1xU=;
	b=5D5ewQtRbtNoyarSaTMT1Z1wM2p0NJp16iBiwPZpuEJgM1a5y+aFGPDjwp47imTl47QX
	 SvDgNTZIyMWl0wne01YTMkHUgiB5Iauvx0X1oF2PnAAgcLqtiemNNXdEXkkMa4fx5F89t
	 7XP77EYcLlP9LglqYpKNrMLs0lSn8VkTqwOxRChxCOFFqBt8PKPZBXRtlX6/xMy1YEnWy
	 SOTQ27p6UlE67qRUl1P1q+Bzl3M1Qd66/G41Bt2mVFvzBPhyVvrK9xPUojatVYuXHqmCE
	 zxB4klOxz+45klQnHVSRV0z583XTtyyBa7Yy4QIT9yjjXHKlXTQf9J+g+oIIxCpYwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWSHgo39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559EC606A31D;
	Tue, 15 Dec 2026 21:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWSHgo39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620661F00936;
	Tue, 15 Dec 2026 21:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370599;
	bh=fcrhQjg5C+TCeSuanQdyjrYJGf8GomylpPGkuuiw1xU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWSHgo39AZTe65SOa7BQa2QGM5FpKvfbjAtbF7y73XbrMVPzHw8HBitxUF5LNTUEK
	 06aJLLYNQZvwzMQK+FS8Uz610tbnMaFkpcNPfxb6uqxA/Vyc3AP8COibJz51KV9nVv
	 uhq1WF5z7/BWteABc5hZMwHdS4QueiUahz90x9T9+N/Ejuuwr/kLmLodFlNs3Rrrmz
	 S9yZRrnIoqPiT5ewGm5ekJ7RtVD2EzPBTUYYYHuaywbgXywFVQR5/npjyMnBTActgw
	 z/Ax+kwLNl44+d4YruXAf8V8RxTxJujQGwJpXVYj6WMHZ883ZhlbTdfJewtpxI6qzh
	 it+OAVCG9iosQ==
Date: Tue, 15 Dec 2026 13:36:38 -0800
From: Drew Fustini <fustini@kernel.org>
To: Conor Dooley <conor@kernel.org>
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
Message-ID: <ayGy5sTHQ79Zw/6l@x1>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
 <20261215-retention-facedown-b0aad6edddcb@spud>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="jAKVZMZLk9+myYTL"
Content-Disposition: inline
In-Reply-To: <20261215-retention-facedown-b0aad6edddcb@spud>


--jAKVZMZLk9+myYTL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 05:44:56PM +0000, Conor Dooley wrote:
> On Fri, Dec 11, 2026 at 07:13:19PM -0800, Drew Fustini (Tenstorrent) wrot=
e:
> > Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> > harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> > capacity controller, so the cache node carries the registers and lists
> > riscv,cbqri-capacity-controller after its own compatible.
> >=20
> > Describe the properties that CBQRI controllers have in common in
> > riscv,cbqri.yaml for device bindings to reference. These are the reg
> > entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
> >=20
> > Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> > ---
> > Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> > since the binding was reworked.
> > ---
>=20
> >  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++=
++++++++
>=20
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
>=20
> > +additionalProperties: true
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 1ba75a57c77b..f1f65bf15f57 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -24137,6 +24137,8 @@ M:	Drew Fustini <fustini@kernel.org>
> >  R:	yunhui cui <cuiyunhui@bytedance.com>
> >  L:	linux-riscv@lists.infradead.org
> >  S:	Supported
> > +F:	Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-=
cache.yaml
>=20
> Putting this in here seems a bit odd, probably should go with ascalon
> support rather than what I assume is the cqbri entry, but I can see a
> world where this makes sense too.

I see your point. I'll change it if I send another rev.

Thanks,
Drew

--jAKVZMZLk9+myYTL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSy8G7QpEpV9aCf6Lbb7CzD2SixDAUCayGy4gAKCRDb7CzD2Six
DIi5AQC9tSwg5SyzOSAf2QQvkTo+X74Al/PX8dDNt0bTAWgbQAEA4e2/hXWkc40L
n7FhJnSmqIB7JbPVGGX1PNBhb7FJ8w4=
=+Rg2
-----END PGP SIGNATURE-----

--jAKVZMZLk9+myYTL--
