Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398897;
	b=WzlylZ/pHh8q0TFtHCyZPnyWhuUuvfpD73/c5b5ND+5Sz7XBxxnLFFWkXIShWNxwO/YD
	 LRwFDTzZ5oF4zAtD36YIi4kwYZz1D+gdea3wukzOPDoSJmj+MA+pLgFM1TB6HA1zpR7tQ
	 BQv4r8JMNTPJKUkJgosf252T1c6H8vuqZLci2yZu4Ujst5EMxxUelP7BJtE1xlnnkxNCX
	 8Qxc9dsvHn240XQWP91jEeQP/jPYB8YtgxXcOnC5FFPEtLr8c4dKIcfY/7h+0cGLD/vGU
	 lUCcnbpMLYrVPAArGrLFY6eenn9bWuLUWWr9F+9mLjsbMyMXeG7jVheefV0IQCOvaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ZRjykDAJyGUzGAgki00sZAvB7n5ePK0Lb25Gi+c3/9E=;
	b=294HiVlZi1CzjQGZb70UpLKFq25jIjX5kIxgyOXlwB90PPMli83vy0+N1lWu69R3G3Un
	 B4V97SECenjET7HGE90UGUX7Yb5VynxtOk3Z/m7QrzK4uocgg928VpdvPenqAPEn6cfMH
	 xlMumKjPk+resA1VQBf0B7AZ4uwz0AScnh7+VzvVGgdQkp27HU5+j+SpOMw1iU/XBkm3c
	 TmAOrekAdjpRKeqSwLRzBOYcIUtJ1Nsfvx3NoiGO9qMY1IpduwaDkEsKsHjNEzc0p4Gkk
	 xctJF6W/Jvbub/psaRzxTWZkUlEsUaWmS3RyNU6812KfSyI+efrtUFEXfDM7MdZlnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FA51bNtx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC18E606A32C;
	Fri,  4 Dec 2026 15:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FA51bNtx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 325091F000C2;
	Fri,  4 Dec 2026 15:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398896;
	bh=ZRjykDAJyGUzGAgki00sZAvB7n5ePK0Lb25Gi+c3/9E=;
	h=Date:From:To:Cc:Subject;
	b=FA51bNtxpkuTO91UuLmslmNmCq2dNiOOGalfK6wlCeiBP9aPAmwqeAsUG3Eu+dSwj
	 q+W7twzxH4o0zUDQo7C/jCLsFDLqlxUkCZGQ8UP6fl0pc8hdMpLDyS9ZASTfaM5b2e
	 sRQJFwN4xaNVNugrAZ/w1eFbfdPyDUI0tGgTBS88909M5RQok7MGsjLT0ocQm7skhb
	 JLcxOvnHPBAypx/CklyjdSgn/TYWsyKfz1Ro02N/ps7ifBtcz6nVirRrznWyl/OOH5
	 61OsOsARouBLnjNsFZcfFZvAm09sOk0kLafvU1FS22QVpM22tolrA61pgUui4uY8Sl
	 x1WSqomHFeH/Q==
Date: Fri, 4 Dec 2026 15:41:32 +0000
From: Mark Brown <broonie@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Anubhav Shelat <ashelat@redhat.com>, David Carlier <devnexen@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the ftrace tree with the trace-fixes tree
Message-ID: <axLfLNcKYfGt9Vwg@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="UTUCO7zgKlgnJkAO"
Content-Disposition: inline


--UTUCO7zgKlgnJkAO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the ftrace tree got a conflict in:

  kernel/trace/trace_events.c

between commit:

  e78d3e4a9d72d ("tracing: Fix trace_event_file leak on read-only instances=
")

=66rom the trace-fixes tree and commit:

  42ecc8eec3388 ("tracefs: Add read-only eventfs filesystem at /sys/kernel/=
events")

=66rom the ftrace tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc kernel/trace/trace_events.c
index 60720d9236a16,0d4195b43208e..0000000000000
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@@ -3298,7 -3393,7 +3393,8 @@@ event_create_dir(struct eventfs_inode *
  		{
  			.name		=3D "format",
  			.callback	=3D event_callback,
 +			.release	=3D event_release,
+ 			.read_only	=3D true,
  		},
  #ifdef CONFIG_PERF_EVENTS
  		{

--UTUCO7zgKlgnJkAO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS3ywACgkQJNaLcl1U
h9CfXQf/ViSS147rsnk6JjV/9gl8yfi0cBATynkqnL9P48FAgbRC0WSD4jc7MgPK
FJ11LBKtRZZTerX3ZPQdxoGH7kmpXR32pr6yru3qs859ktswjQCuPjIMRzkS2pUe
D2+UelS5YxFr1Jsvo4gtUityu1BnF32HhGfkUt6tNdgpL/v4w2ixE6UDuicTIeQP
beADFGVoJtLlJEKDpEBARlCACadyat5qrEb4kGCoAWyTkAFs2udkmmK8zgoZCafA
H0lcFFNb8ye20xfGHKvLhJwY/g9+oUQWPPMUiAi5ASclNHJrnY/FN+JBrxrpsnLo
NPuhTMc4V9L4NEB6T2Q1pkCtFHV7Kw==
=6lNd
-----END PGP SIGNATURE-----

--UTUCO7zgKlgnJkAO--
