Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521079;
	b=QDY+GsFBa6rHUiFyd2MY+ExrPg6ZJojjWXLapt4OBdnNBqu5Hg1USgHT3wLhFLNzvthv
	 pj0IChkUB9XyvAMKnnL8KoLPYmtuEMJ/T19QLvrAb7xAfpwILyP9HN0FxTJsl9NRcruuj
	 GlWIIUs/EEQT5ckcKxQqa2tyzM2EDv8+Zz0KFo7fMnjv2iN/3y8y5hsQgrR+cyRvkFyDo
	 /w5WTRm8bayWx8Ivqc+SpJX/W34W/JmKZbXJ3rnR9K1kaKTTjWGXgWj/MBcHDlPk/TAdv
	 b8IAAWNXLrEpz5h6xNHtU8Y1+JnSnalwvJUKFvlF9tPfr5hNktJaP+FfNDwf5eaoK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=wSiuOGe1A6uKW2Z52fZPPTZAdOiNpoKgJvBRtMaN5CY=;
	b=c92c2z5gZ4n+7WSxpOkUhjZA6qpst/5t5Y3Ra9nQ8HPsWfqzSvYUgYaeTOjHFM3FBI8O
	 4AMMQgD2nMb4GR8bobRgN2+9w7mOxiSRSfNxlFW4GAtJYHFsoQFPkg6J3gJ6V+ZpQARNL
	 TLl/QpPPqEH4MpYJxbEi8xhN6JOt2CT7DvaB7fu6cjjmG9ljUS+OSDpL+EkuX8MZ2iJd6
	 jmmd1Whkt5oCNInkmGkM4DSSlLHos/WVR6JCGQz1zLw5elcgujv8JEVaexPROUvhOL2l5
	 HW9JUWtqbglE4kO/uOszuoTn1DB1X2j9+9ZFglIEDAasi4ZErVyKX/TCD+yukBcDr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED+gdMn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAC9606A31D;
	Thu, 17 Dec 2026 15:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED+gdMn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54841F000DC;
	Thu, 17 Dec 2026 15:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521079;
	bh=wSiuOGe1A6uKW2Z52fZPPTZAdOiNpoKgJvBRtMaN5CY=;
	h=Date:From:To:Cc:Subject;
	b=ED+gdMn8uxfAR5ued1texSqhhTD8SA6A2JCTCB1I7Z0qkyBFjQO+C0ODVUOe+9dZ+
	 7S4559SSrIHCb+xqpmOmIzezc8nyeQwzg/y4hA1jmug/BvxyQIiTIcRSASuPXb8FHT
	 hL5oO1RR8u6SxU1Dwke+GW5SC/MN1ho5wbcBpX7TG2PP3qf48j99LSsr1kddZWFRKx
	 pHmg0RlhJQibCB0m+50qrk5+dYJSp6MNw6WbUUjKVtKsBdr0n9uuLXgB3YSUHhlCpb
	 6WzHsg7vH7CTBThnWqlK1ELlrOiFTirWTgwks4uKGcqFFIF6qKDvzO+GaHcisD6S1Z
	 5Hmstn4qGP0Ag==
Date: Thu, 17 Dec 2026 15:24:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>,
	sathyanarayanan.kuppuswamy@linux.intel.com, yilun.xu@intel.com,
	sameo@rivosinc.com, aik@amd.com, suzuki.poulose@arm.com,
	steven.price@arm.com, lukas@wunner.de
Cc: Arnd Bergmann <arnd@arndb.de>, Jason Gunthorpe <jgg@ziepe.ca>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	soc@lists.linux.dev, Sudeep Holla <sudeep.holla@kernel.org>
Subject: linux-next: manual merge of the tsm tree with the arm-soc tree
Message-ID: <ayP-shFDNcbuanvZ@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="LJmvG7fbjCurgFTv"
Content-Disposition: inline


--LJmvG7fbjCurgFTv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tsm tree got a conflict in:

  MAINTAINERS

between commit:

  49c49ca0c4d02 ("firmware: arm: Group interface drivers under arm/")

=66rom the arm-soc tree and commit:

  140cd93e8f205 ("attestation: Move the ARM Realm Token tsm_report driver")

=66rom the tsm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 4e6eedbc63c2b,e1bffcecea65c..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -4132,8 -4040,7 +4132,7 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	Documentation/ABI/testing/sysfs-firmware-cca
  F:	Documentation/arch/arm64/
  F:	arch/arm64/
 -F:	drivers/firmware/arm_rmm/
 +F:	drivers/firmware/arm/rmm/
- F:	drivers/virt/coco/arm-cca-guest/
  F:	drivers/virt/coco/pkvm-guest/
  F:	include/linux/arm-rmi-cmds.h
  F:	include/linux/arm-rsi-cmds.h

--LJmvG7fbjCurgFTv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj/rEACgkQJNaLcl1U
h9DIkggAg4YD9mENxDliQIUD5GBRh0qVJanDSkLWAunzp4Gh6W1QChcl46W/1VqV
9S4NOpDfzgdX7YHUYlBMkecQH3hoBPmLO1GMCD1Wspj/WS8TXh9NGHFAWb+Snph6
FiAFgZb42M9VkUoczT21pIM71BHcC8IyrjI4MxJ+BAYZS3r6iweJ7w4VrW/8Gp/H
Lu/f6TBMlcDXNGuppPunw9pALQSloPjhlg0Zoe/J++CCAXHnvaaZUKRCWXXpsXNW
bWjCuF0HQm3o0/VzvHa1MOe/16NqVwM4sMN1QHUZb0wvkQf1Qu40z2fWWgr2KB4M
3qYtkFzIvHJWqVB7tNbaBZBFKzv1dA==
=nCuT
-----END PGP SIGNATURE-----

--LJmvG7fbjCurgFTv--
