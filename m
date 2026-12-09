Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838070;
	b=fiAUexnFe41XmUCom4q5XRZs8oq01+SROEAWKlfSU2qbLInNN5BbUdwNebtv6e7cDqfS
	 4ahbYARB/518Fl6u17P0p1clc8tzdi9OCMUvKtSH/JkDZxwckMVM6q2WGD4XpEY0LYAsQ
	 gwRm2a9t60fEbR69vELfnZ6d4PSS3DYPfYRGYpJ6ZZXnI/2JixJrMjqPDGFYheImKTyUu
	 716zyD/muc8BRW5PCUdBvRni07KqAYAWEPriNiLmVcRNVp5zC2mwzesERihEKjNlzLrHY
	 uYAVW4XP61rW3BFoubTxcNqP1sFUt6t+k9AKYZfj3GHzx3xEkBwVMWkH1QJfF+oUAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838070;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1z9FNKesH6Jo4jHsjj0Lg62xAiWVD16hEtnoXYN2n3E=;
	b=LZWvf4VrAJEdx5t+jHCiQcqof7SWysEYgcXyKlQA24UF4/Or1kJtG84gBiXeE71OJ3Dd
	 z+4j7ZNcVZPaRWxllHyUMGedSr9H012s5w0Vw1NQyd5diervmXzpw5+sRU/8qZ2jTtsnq
	 X3x1MvDr6GLOSnEeXhFCHGWAzVWrf3qtzOV9cf+PqUcf2Jb5SWqZyyIjDiBYLGYeqGX/7
	 OCOy19PHrLUNYSF5QyQdeAhWiwhhchWRDq1hcLQg/CasTBQXsvdioLfExXKNS+eJjZ3F4
	 a9kKLKnZBjuAY72fPsN3+65y2GIYFRaioNAwQUjzwJIYF8R5pJldLwTGx9w/7GbLrNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XcNrX/g7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBE9606A31D;
	Wed,  9 Dec 2026 17:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcNrX/g7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9CA1F0092B;
	Wed,  9 Dec 2026 17:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838070;
	bh=1z9FNKesH6Jo4jHsjj0Lg62xAiWVD16hEtnoXYN2n3E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XcNrX/g7LGxCwZ+i/bgwrRw+HJif8DLbGfJsNhY9dTokmhA2pQoOSuy0NW+f+aspG
	 z1vnuo3XV3glqStPHlKHSFgfcmjwfKXoree9aBT2YtDkPhAQ6L5Nsh2UaM211bx0r5
	 l//374LVQQds+co7bPZWM+Fg9Mat8KDAb6dLbFWLsFbwikLvlfLsG9zp+91Y3DBaKB
	 vSEL5IO9M5u/1etgccrhGs8TSiMVgk1kZun5xiAKmw0zeC0z+PAS8Hke3Kk3kNS02i
	 Jb/h8XgBekjs/igHvaoUxAaManC5Vjeazr9IGYTPXxXQ4qb5oYJKE2IA9/FK4/tHwy
	 wWGf61PXkZQ7w==
Date: Wed, 9 Dec 2026 17:41:04 +0000
From: Conor Dooley <conor@kernel.org>
To: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Cc: "devnull+aleksa.paunovic.htecgroup.com@kernel.org" <devnull+aleksa.paunovic.htecgroup.com@kernel.org>,
	"alex@ghiti.fr" <alex@ghiti.fr>,
	"anup@brainfault.org" <anup@brainfault.org>,
	"aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>,
	"chao-ying.fu@globalfoundries.com" <chao-ying.fu@globalfoundries.com>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>,
	"daniel.lezcano@kernel.org" <daniel.lezcano@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	Djordje Todorovic <Djordje.Todorovic@htecgroup.com>,
	"inochiama@outlook.com" <inochiama@outlook.com>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	"palmer@dabbelt.com" <palmer@dabbelt.com>,
	"palmer@sifive.com" <palmer@sifive.com>,
	"paul.walmsley@sifive.com" <paul.walmsley@sifive.com>,
	"pjw@kernel.org" <pjw@kernel.org>,
	"radu@rendec.net" <radu@rendec.net>,
	"robh@kernel.org" <robh@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"vladimir.kondratiev@mobileye.com" <vladimir.kondratiev@mobileye.com>
Subject: Re: [PATCH v5 0/8] Add support for MIPS P8700
Message-ID: <20261209-enchanted-divided-03d45fe30f09@spud>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
 <6e9699b5-d98f-485b-9f3f-4c18ae2da053@htecgroup.com>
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
	protocol="application/pgp-signature"; boundary="QKzCqCQrs5yQzB/Y"
Content-Disposition: inline
In-Reply-To: <6e9699b5-d98f-485b-9f3f-4c18ae2da053@htecgroup.com>

--QKzCqCQrs5yQzB/Y
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 03:07:04PM +0000, Aleksa Paunovic wrote:
> On 12/2/26 16:21, Aleksa Paunovic via B4 Relay wrote:
> > The MIPS P8700 is a multi-core RISC-V microprocessor system, supporting
> > both single-cluster and multi-cluster configurations. [1]
> > This series adds full description of the platform,
> > including the Boston FPGA board configured with a P8700 bitfile.
> >
> > The P8700 cores support the RV64GCZba_Zbb (G =3D IMAFD) Standard ISA,
> > with a caveat: the A extension is only partially supported, and all ZAA=
MO
> > extension instructions are emulated on the SBI level. The device tree
> > intentionally does not reflect this fact. Vladimir Kondratiev's series
> > improves performance by directly substituting AMO instructions with LR/=
SC. [4]
> > The two patchsets do not depend on one another.
> >
> > The board itself is the same board as 'img,boston', configured with a d=
ifferent
> > bitfile [3]. The Boston board has been supported since commit 6e62a8880=
29b
> > ("MIPS: generic: Support MIPS Boston development boards") (thanks to Ma=
ciej for finding the ref).
> >
> > I tested this series both on QEMU and a Boston board
> > configured with a single P8700 CPU,
> > after applying the necessary U-Boot changes.
> > We are planning on upstreaming these as well.
> >
> > Following the discussion in [2], I decided to drop the 'gf' prefix for =
all compatibles
> > and to rework the aclint-mtimer binding.
> >
> > I plan to apply the whole series to the tree in the MAINTAINERS entry.
> Hi,
>=20
> Are we expecting more reviews on the dts and MAINTAINERS patches (patch 6=
 and 7),=A0
> since those don't have any tags yet? Or should I go ahead and send a PR a=
s I mentioned above?

I would not expect to see anything more on those, send the PR ideally
this week to Arnd and the soc folks please.

Thanks,
Conor.

--QKzCqCQrs5yQzB/Y
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmSsAAKCRB4tDGHoIJi
0pqNAQCnQAuY50f1YR7VPADT/HRPaPRa8wCBu9BhDU4M20TKyQEAmRwOwtSYVSvx
AFL7HNP9FjsmoPZQFy20M0qLmfS0nQw=
=u6HN
-----END PGP SIGNATURE-----

--QKzCqCQrs5yQzB/Y--
