Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347410;
	b=P0YYifJfRx+0ZdmsEDMnZV+cgyXbdrmwKcptOanwW1LYzRhIna4dPXrdhgJChzRHRY3n
	 vrpTNhFUetmavIdkDUQ937ETVrLMgJwpKnwplXbJXhHSwYo9eM8d8mjJbteEqhTZSMe/V
	 fGlZhuwqNxe6XSNoNQ4wP8UfgNZn1sA+lr03Rz9ZVvT9VU0937U7hztu3V1JSZar4NIQm
	 T1uqy5jygAWNzSU6hJaa2T7oI73mbwDMo1d1aOFrm0An12clGIRT14nbKRxe10xlZXemi
	 x9ytM6gOuvLwOxNnGGZ/OBUT0jsd1nlDUc2sKIPP1UZm+l8bEopt7ENU7zZul7wGbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=PJWuqv7mPgBzGPWY2d0/ir4kc02J6qipcZtkOfZAGQc=;
	b=21oAaPsOhuqywsXBdt5m7qlaJ8MM1Xt9EWF+D6Y3nCJRF/siGwj21V+F/jMpHHZN+ZHN
	 UgEZmO654/mYTUjEnUySR3A0OsOmdSL1sXBLGS1wGPq4xJZqvJWrdsVaNXvCrG6y69Al2
	 eb2kSuZ/FtUs6cCbgvZbjzkBBLtilUvsDqzDDHDSRHpr/CLFhqfuO9KMqQQMirM9vDL36
	 4ems+nGBT1zEnVmtj6rKgKhMQR+bnmY1NprZ+jZOto8RCWy5TbbR5xA8VbsQDTDCsptzc
	 kdwggHLEmiSRLQnwglZUU3Zd73/vahCJxtroQlVxWQCop5vs9TLeEXMIV4zHCv+L26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8UCXC+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F62606A322;
	Tue, 15 Dec 2026 15:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8UCXC+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A24D91F01564;
	Tue, 15 Dec 2026 15:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347409;
	bh=PJWuqv7mPgBzGPWY2d0/ir4kc02J6qipcZtkOfZAGQc=;
	h=Date:From:To:Cc:Subject;
	b=d8UCXC+avkfX6GlyujI8siBahQibD2ypJLx72HE6728hi+AdjZTMwawhI97lVVNe5
	 JZspO4mLotYF/YD4RMp4NN4mWw6rrHIlklUcxtcLCYCvhPxscCfGQBqwaHxntLPBJV
	 AyH1/+uZh2HPZX4JAvkx1e4hWcQ5D57wjWJDzAjqFnAvmplYji+rb5kl8+vAVYtFvh
	 VYxmxq6Op9vvJ734vN/TimvP2uqyf+rlLzW0Au3A0ykn2BPOgnUq5HVqK3iX8s4iui
	 JidYRVIIBlGPtLl/NVNnkSJ1bIRkYJ3hWYmIUUE91aBiljeSx+9ezTR1eQrVFuhGnQ
	 5xFYIuzcw1UpA==
Date: Tue, 15 Dec 2026 15:10:06 +0000
From: Mark Brown <broonie@kernel.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Oleg Keri <okerixx@gmail.com>
Subject: linux-next: manual merge of the soundwire tree with the origin tree
Message-ID: <ayFYTkZDwdm-VQA6@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="/tJw1jqL2VKCTMF7"
Content-Disposition: inline


--/tJw1jqL2VKCTMF7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the soundwire tree got a conflict in:

  drivers/soundwire/qcom.c

between commit:

  6c067677192f0 ("soundwire: qcom: disable the interrupt before gating the =
clock")

=66rom the origin tree and commit:

  3a872d6a6e6c1 ("soundwire: qcom: Check clk_prepare_enable() return value")

=66rom the soundwire tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/soundwire/qcom.c
index a4cb62897192e,009857d61e3dc..0000000000000
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@@ -1800,9 -2207,6 +2207,8 @@@ static int __maybe_unused swrm_runtime_
  			disable_irq_nosync(ctrl->wake_irq);
  	}
 =20
- 	clk_prepare_enable(ctrl->hclk);
 +	enable_irq(ctrl->irq);
 +
  	if (ctrl->clock_stop_not_supported) {
  		reinit_completion(&ctrl->enumeration);
  		ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);

--/tJw1jqL2VKCTMF7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshWE0ACgkQJNaLcl1U
h9CxBAf/SIJQ7oG6T0B3XyMB5cDzFM6qh14rwKorpsVsqugw2gWZC4i3ME9iKRl6
sZtlmFWLsqexAxSNVZVkDxHuA8AM+iu3/GsEnymsyd4MWkxXS5D+sFdxA1AtyLuU
tMLs4J90YkwLp2UtPmCM8+YVw1Sz3pHukCfC77X7IlEtPdTKxrXp2BnQ6uCew6k0
rT+q+fg8akGUCsQvDSTa9Xl3taUUgWKeuYBA3RsuWUcI0IOA7ioVAT0dg1FCLgOJ
4KGA/g0e2kf9sxyWJfNb1F+T6IPusB5Krbzzk7sMBqYO2q1iW803RJiFuMBWF7Km
PkQ69GMIOqxBUqJks1QgOrIitVFvcw==
=0gWI
-----END PGP SIGNATURE-----

--/tJw1jqL2VKCTMF7--
