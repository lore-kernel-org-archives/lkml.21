Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218995;
	b=UTcHzE3pKQwavo9HUwaBKJ8EV1O9i1BluYCksYfIitM+LqITZMVm3XO09eiJnPEpIqBO
	 19+Af2OCwXxsbXkwYaLZX45807EumwZHpGe26JOl6yD/BtY+ba1dlRUiTHm44UGJYGkCD
	 ATtECAOUiZ6FzT0IumtJMPqoS9H4ysNpAF722tLeb3UGE6tEYKuf4gIr9tnwiBPDTZyNk
	 UVUxJLP2Lu9nXbIlRSK0jJKmQYU89NZq0PbNcTQ0J8XH0lXp6w46uuXYVVshSgFJoh9wK
	 rZImwkGFblvGfEUz4x0K+0HEevcqGBJG3aR5vzYrEYGa+tr2pVz20jTzFMHf4i0a/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218995;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=eDJ/m5KnL9m1rTXm2KoJQZzdbxJ8piT+0I4NyRQFch4=;
	b=qC1vhfC10jLWeVEHjfXh9nzmIybtFmWp8MQ+Y/0wPRBX70Gx6fpV1Abz/VQrPdgHKg99
	 Xc4Gty0Ev90el8mtcv3Yq7LuzjCrHR3InfeOnAgy/yl0KzWMU5777Sa5pwffie4fc+Y9H
	 jSpUda9TodFC3Cde8kfIBkN7nnFxZSNbbmbX+p8ue42XFB2LD4laM7DpV1WlHeG/hk6st
	 7gyTPU/OuLIF7QytqeLr5v2krxKUtYITw6EhYOwePkFsi4aWgPXiwm9A8sJ+7ilpEICJq
	 VzDeQ5Rz27zKXaZZTJwgmPcmmg5tvzBxyeX/ASMi/yCgWr/uVWza23BZ4PXoPwMq0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcSWbXan;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF43606A31A;
	Wed,  2 Dec 2026 13:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcSWbXan
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92D241F000C1;
	Wed,  2 Dec 2026 13:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218995;
	bh=eDJ/m5KnL9m1rTXm2KoJQZzdbxJ8piT+0I4NyRQFch4=;
	h=Date:From:To:Cc:Subject;
	b=kcSWbXanntD1WJtptjrFqJspVTkpg0Z/zd1Reie7lioPAFnpNWhkxMYZy0NhT6PNE
	 INQrxQgDuOGkQAz99Df7HIibhfs3lK8i9L8505JT7578TNEZCdrtJlCrh1N49P5wiU
	 kk8M9UZrhPN3sn672/aHCX1+L+lVwZlGWSz6n2JNW7KC5qlnnhgzLuqat7aFI9PiGx
	 2db3wGs37FCmcX9k451r+yu/7wmhFG+2qc1ldBxVZ3zMtm5blq5FZ3V+ccBBeP/isb
	 Hdg4+Fw6k+eyDPCjyptXA5CPwUHIZO8RSrGV11qwtbqaYPnuKzu7IvqpZePo9TA5al
	 4VhcnswaqoyMA==
Date: Wed, 2 Dec 2026 13:43:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>, Danilo Krummrich <dakr@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	=?iso-8859-1?Q?Nicol=E1s?= Antinori <nico.antinori.7@gmail.com>
Subject: linux-next: manual merge of the driver-core tree with the drm-rust
 tree
Message-ID: <axAgbzgHzvHhNAUr@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="3srLULaQIdhYPzWZ"
Content-Disposition: inline


--3srLULaQIdhYPzWZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the driver-core tree got a conflict in:

  rust/kernel/pci.rs

between commit:

  76f1a24fac864 ("rust: pci: return a bitfield type for dev_id")

=66rom the drm-rust tree and commit:

  a01257ded6b91 ("rust: pci: remove TryFrom<&Device> implementation for &pc=
i::Device")

=66rom the driver-core tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc rust/kernel/pci.rs
index 078da469d98a8,3fa6831fe34d8..0000000000000
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@@ -6,8 -6,6 +6,7 @@@
 =20
  use crate::{
      bindings,
 +    bitfield,
-     container_of,
      device,
      device_id::{
          RawDeviceId,

--3srLULaQIdhYPzWZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQIG4ACgkQJNaLcl1U
h9BrOQf/aUu19RdmJNlr581fTGHPeWl8+mTnvDBC2hB+5nPDBt4Kj7Yf6FZsbjNb
0FNwvvQNhKAhhPwDK6+BGkzoqL8rF1wESI3uQ3mSxyq2grzKCR7weBDTaE20FC7O
XMA8q8PvAJnyIoUcSQILvk3ba8deslODRhSSPj5qsstFPfEbwhwmPSwjRTtVSoR5
nlcAL60ubZ4/wmeWAw4hXWSIXAbufxzbxHIVSWqB/IsSqHTzlBzRjbLrbglleEC/
oZSF7nTJR0GKE8tHguuAN38Viy7JTLC1VPwZ6M92Rp3NxnsHribTZqPMK9SsTavl
PBpeKCVZG5n6qF/1T6F+3Do0d2yqNg==
=42p0
-----END PGP SIGNATURE-----

--3srLULaQIdhYPzWZ--
