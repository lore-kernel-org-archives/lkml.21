Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914619;
	b=waRXLF17K5430nZwWqm1Wr/2TmGmT3x2BGcRvADy/c2bGHD/dYL6FhSXKorJ66pceqhm
	 1YjvWHmLCs41SFkiJh4pY8q+NVpKTIm9FyvwODuov+Uu54+DJEh6tSJAepYtGY/leAA7M
	 PSuPZhEDG5rjKajTDAejBq5Tyc3GUVHv9kvJdhKNnW2ep3AWYZ+Z+310yn5CfK6Trd+MY
	 iR2NuqWkpTZU7Z9c9+xv7ebry1XFnN7YqmJCrciGhxzoGzkng3gwEvoxrdRfXV8zxccWn
	 sKU2dihDjRCPNsGpMogv05jTORLsTmkVFczGBK76EgoOhoaPIf1S+56E5CVuULLKyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=aH9pJvPo5B8C6PHO0UoYbAbLppOiTdFkWQmjU1SNxvQ=;
	b=AvhRNKseO+LeaI5+0fP7IhcPkWteSK8jdtG89znIj4Qx0FX4UTe8oOu8KCma63bvDAvk
	 vHco5n3qJ1YLO2xRtC6kTsoCpEGtj21S/QF0sbwX+ec/DLALrOtb6C54qeEmQMyutpB9z
	 p14doKg8ZWMbpGiZH//N0VKRdq1x1n96ez3ru45hFYJsRAQ3CAg1qYbLdG5W7rifdp//4
	 I7mhmx93/Ciu6/nwFprcSSZYAbBJXCIErcAMKIarekItjofmY/RRdQ4/u87uMKutgos02
	 v0N7qMXBUal3MbAz6COx5K5e7zmiEmtKRSwfp/YIat2agB2o2rqiWoEUTfX5xeaiEwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXZtLZXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE214606A31D;
	Thu, 10 Dec 2026 14:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXZtLZXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0D21F0092B;
	Thu, 10 Dec 2026 14:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914619;
	bh=aH9pJvPo5B8C6PHO0UoYbAbLppOiTdFkWQmjU1SNxvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HXZtLZXM6Q99MXv07Ls0tUUx2/C96oco3dDbRgo3+qBXKJlDfriRTDEsbK4B/Ep4U
	 mx+tIHTWIfhjANohpcLaK3KCzbt3EzjzBidCume0ZhMuXIVTA7+uQPTb9dbTAuCckP
	 dBj7aDkq0nquw3SFxgOoNGYZYT5Cht9PBp5VtxmcLy8AUe+BYdr/UMQBAfypeH02B1
	 yhmGC/rlPG6HEcgnU1uIakMItJDn4FSJ4cVDgY5dU+M7nMZWVYyby9pLnrIaAh8sxw
	 ydzulDha6CWpVgsIp2QaokboSxXpo59s/C8J1JklOGg9tqBlr27N7pFDNsuuwLj15o
	 jPR6N+gc6P3tQ==
Date: Thu, 10 Dec 2026 14:56:55 +0000
From: Mark Brown <broonie@kernel.org>
To: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
	DRI <dri-devel@lists.freedesktop.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Pengpeng Hou <hppiscas@163.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
Message-ID: <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
References: <axq3MliwtNjjHPNt@sirena.org.uk>
 <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="T+6MKsn29KBJtQiW"
Content-Disposition: inline
In-Reply-To: <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
X-Cookie: You are as I am with You.


--T+6MKsn29KBJtQiW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
> On 12/10/26 15:29, Mark Brown wrote:

> > from the drm-tip tree.  This went wose than I'd hoped, I think I might
> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.

> I'm truly sorry for this trouble.
> I don't recall having merge conflict when I push onto drm-misc-fixes earlier
> this week, which is odd considering your conflict.

> If there anything that I can do to help ?

This should all be sorted out by the transition to the drm-tip tree once
that's completed I think, it just looks like a typical noisy DRM conflict.

--T+6MKsn29KBJtQiW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsavbYACgkQJNaLcl1U
h9B6hgf/ZuLSARgfldoIwOoLgNtwP6/JiWmFh6apEIiohhbyaDZAGFbw1CgRqiLc
ed1OQJ27o2lIbIQ4QhK8d/tmL59M7kizj6wgffW2pbrU2Nbv4O+wu4K2Crc5/cM0
9kTUlhAPdi+gND/fBj/zgHmVvUVMXycW3F+cpZ5heGK8JE+/w1StcUQKnKQurMtB
oHW22avgBqP/csi9mm28wQSCdPox34YqAv4Sy0tayYl1mZpenZo8ekvgm8sHXxWw
pjWmvCIbweQyA4e6XfeHHRc4k9s6OAcwemg+QRZlttGamu0NKPXvxewydqss+RjH
vOWtUUbEkwa2ieb2755V2AmA8iPkoA==
=MWUK
-----END PGP SIGNATURE-----

--T+6MKsn29KBJtQiW--
