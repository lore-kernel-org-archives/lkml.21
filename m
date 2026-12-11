Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994395;
	b=FKXbEp+aOyAMRsObcrk1E+TbxEKY18sNHikZiwwZrNO6Go4eICmigbEeomSik3Gcfdv9
	 m7c0gPex6rtQDdWfnBKUf4RvuBZYJUJhjyQZiCc+NsbiTKg4XBAyzfpDmDtxPKEaHycml
	 R2nlglYMkh+/3LwXSz/iVTF4beFSBWhCFb1PdL9BkFTPkqU+85IVoar1TYX8E/QtfW635
	 QEtsg+ukhjWOkiZJ7R+1ywicNKKDN7HLpB0c2aX+9edcjbozsiQ5JtPM88dMm+ax3t+79
	 MMYaKYEDU1h1TAGyD1hr1JFsFsteUz2hTmhktp37rgOF496/g9iqB2SzkWuPA4G6D0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994395;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=8KGaZ2iZV+V5bI2+ozZ3/i1y0slC5W5q74HW5KePSt4=;
	b=vPyV0aPBx1abTlQm8pakSPUcfaHjSPMtU50wXV7srfrpkF3fbrQVTstFhjoYLbkqnABL
	 VGeYG9QybaVF/vUROHMHXdqvFFHn358wFpxgcaXGam89D6767/8M1zqYa5ygjn2cCR1nV
	 pB7rZ1XdtuRI/crXIo0sYRSoMCM4IVvJrLfK7Zv+hVu6Zzt0gGZNgrYMc/PBZycpVWGPj
	 zFOFlr7MSf2jgnmGi7pOSkcevdRlRfTpwLcVSoItFQD27hcJZu/jFnkjA9RCa8ZqvTaTA
	 bI2xUt1t9Rlew3tFi5uzLbKvVtaBqOXdwHryLo/UXqWSKCQao95LHphcra6/giujHqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhzJanXn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB899606A31A;
	Fri, 11 Dec 2026 13:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhzJanXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85CE31F00A04;
	Fri, 11 Dec 2026 13:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994395;
	bh=8KGaZ2iZV+V5bI2+ozZ3/i1y0slC5W5q74HW5KePSt4=;
	h=Date:From:To:Cc:Subject;
	b=mhzJanXnOVgWGw0ZH6xo7T9V+2ihzOkgzMFMGJ7P5E4NYtQWMCmw7BPDLPlU3ps66
	 4gIXelW75k/sv5n/VZpBD3k9s+V5kotD3+1sA9Q/VOWOPpy6GdxHwPvY5cnQPfmHVL
	 cKiW7NcsTpSOQlfhpFcAr++07bY2EhJTONAPSbOn1vpY61ajNEIjSvcVquD4dnkpZN
	 f3qBnfH03WxvTqsh1AhXeL9sv18yxSCbKZOvx/H/OVdUOCFLvcHvoKYd+Y8gJitD/K
	 Xc0PhC1edtsHu2EG33LFCU0wj9Et169ROtPbKZnCX2SrdjzM9JSCC2dqD/PGaLmAFu
	 KrBAnDIICGSdA==
Date: Fri, 11 Dec 2026 13:06:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the watchdog tree
Message-ID: <axv1V9t03NVxvFEg@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="aEA+GGg+Sr2BoOCx"
Content-Disposition: inline


--aEA+GGg+Sr2BoOCx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  3ecc88fe847a0 ("watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume")

is missing a Signed-off-by from its committer

--aEA+GGg+Sr2BoOCx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb9VcACgkQJNaLcl1U
h9APJgf/XI2EyyhkswlcLOlrJbUpQp7/QJnjFFFrbgH/0ILZ7mrpXd96f5wqrrSm
PCV2M39EtIRXukL9fdDbCc83TQwzLD68cZGUIhT10rh/ekbko9Tj3JOSgrYzyBQm
A4twqhT4FXlhkhpNX8h8VvCmCn7GVhAbq9ABNAsMp76GyMFSVqHW4u7aLz01lZYs
UJ36L/WU/vP85RexH2jy0ruh9DEZIYeA2MJsZWx+9NB1BqpE2wOoinItO+77T1bT
uW/8Yl+Tc8tlO//pN0gfwxiJhEiw6e1EV9Fg4R3YafXDcNrDg6DwlT+EkrzTwT2w
H18TS2nPr9rn952KkRUBefyMz5372w==
=wAB8
-----END PGP SIGNATURE-----

--aEA+GGg+Sr2BoOCx--
