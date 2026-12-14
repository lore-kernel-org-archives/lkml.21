Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.196.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278115;
	b=sdjW6pjrsjsQE95LVlCmkgI+VvbPQbiAH7u7vfFkutIFR3kdSIsI0ZjQiKfA1I6/R23f
	 bDOAntgYmKxVhj5UqfIVj0o474xNx5NBJodFHMlfGAjq1Znvb+JYvfHvAy6CkoWCz9u+8
	 /vPN8aH2VCgkMu7kvd+mvw2DBEPWlY9IJuf+cj7vVlq6/P6SSgeFMrgffeNx+1yf34L8I
	 KYmuW2FA/exb28/+DwXLPVm5eA55jsvj3POCwXV9LL35w2YdbSrxSez3sCEGhxysORipi
	 J+jwsKCE10q3k4N6lKfbLNt6LF33LG50gsqR+UwezroK7hLS/g/uf10ysZKlZWX0X6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278115;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RlJ1upYCzTxewFFz9UTBPqr+sy464oQHoFkSmQ6SzTQ=;
	b=r9QPPkSeacLq8ELcV79DqdTBEjvf00KrbsbKc0TSNy/FaQEDhy0apHJ+mDpXkt8db+qt
	 4k6OJYlUFrjepsdhzyWYXRJsvW7zbs95o1f7SjJicTTyYXMSkBs5BES/W6jjqxVxKjSGF
	 ZGc67X9oSs6sVvIxN0mljbqJy7ijHOWgPNgxALWu1kMew9a1eHJYZNCXczzn20tVJdFBB
	 ExUPNt61yQXtmrHmaj56gxYZLFURdVTLwUpD046KB64wTVjmkK21Nog4JEBh6scH0RxAL
	 drxkaj24Mw+/awi04jjyKpOw9m1NUPN65nB3QenQ8sVr41pakningfnfFD1yQkipGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nod.at;
	spf=fail smtp.mailfrom=nod.at;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=Zvusitta;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=Kk5FgJC1;
	arc=none smtp.remote-ip=188.245.196.96
Received: from calculus.sigma-star.at (calculus.sigma-star.at [188.245.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85251606A31D;
	Mon, 14 Dec 2026 19:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85251606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nod.at
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nod.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=Zvusitta;
	dkim=pass (2048-bit key, unprotected) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=Kk5FgJC1
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1797278099; bh=RlJ1upYCzTxewFFz9UTBPqr
	+sy464oQHoFkSmQ6SzTQ=; b=Zvusittan4ipWFDK8AKndNIdVlQVnX7XuXAXYUPtkHxAIlrlkD
	5ZXC1JMB3Te9h0p2NYAex/xkHjH4oyZ3J/Cw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1797278099; bh=RlJ1upYCzTxewFFz9UTBPqr
	+sy464oQHoFkSmQ6SzTQ=; b=Kk5FgJC1JJnlLKi5NXGGiXYjOS38yEJdUUe8jxXSRXju+qgPa6
	vG/CQ7GAqHS3DVRUayiyhrEhVJAK2/5xbDhYrzfWDfU1wFLDoLaSDSdwySd44Wb5FSprBWG1isd
	0Uw0HGZJ0Un0+eqGkZJBh9fGVCbNrOH3CcBxw3C/nyykihUqvcSkqefhIvURAOKHomDK3R6kNR9
	ndXlB5xlMeD00SIij38LhnxCU13XGWxBopDUjI3ZRxXipLkds3CODRv5HfkEAMHKLjqGmod+Bi6
	qdz826enUHhy63xU8Fb0QyQImnDy08oGzj64S0zluuPSY1z0JEZdrkVwtt3AQLJ52Lw==;
From: "Richard Weinberger" <richard@nod.at>
To: "Mark Brown" <broonie@kernel.org>, "Richard Weinberger"
 <richard.weinberger@gmail.com>, <miquel.raynal@bootlin.com>
Cc: <linux-kernel@vger.kernel.org>, <linux-next@vger.kernel.org>
Subject: AW: Missing signoff in the mtd tree
Message-ID: <mxnoz4nx.939ed6cc-e861-44bb-a29f-6e8246e1be7b@nod.at>
In-Reply-To: <8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
References: <axqsAycJnfFxLHqS@sirena.org.uk>
 <8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
Date: Mon, 14 Dec 2026 19:54:59 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Adding Miquel.

Am Mon, Dec 14, 2026, 20:26 schrieb Mark Brown <broonie@kernel.org>:

> On Thu, Dec 10, 2026 at 01:41:23PM +0000, Mark Brown wrote:
> > Commits
> >=20
> >   d80191f4b4f68 ("mtd: docg3: report the maximum bitflip count across r=
ead pages")
> >   f972a5c9e6e4b ("mtd: docg3: return the requested spare bytes in the s=
elected OOB mode")
> >   017b11217b58e ("mtd: docg3: correct BCH errors in the buffer holding =
the affected byte")
> >   f04ea8352684b ("mtd: docg3: invalidate staged OOB on page write and b=
lock erase")
> >   2136066eb6c26 ("mtd: docg3: check whole-page OOB writes in the select=
ed mode")
> >=20
> > are missing a Signed-off-by from their committers
>=20
> These are still present today.
>=20
