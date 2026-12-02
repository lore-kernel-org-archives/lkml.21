Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191726;
	b=REEf2jFZY2YtdGVWvv5mXd543a3LjBStiuXw4wC9ARaWKQn4y3uJPXSYPS7uYzC2VUuh
	 sWirmpe5xoWm8f4GyY6Tc1Lp/S/ZXfaIyxBPS71OVgGs0V4wnbzf1mkAeTbyi0QNG123U
	 ixaljUFSEeoFdrRuygvlylcAK2xV4I9pOf9T2b8zIg0XI3CNNJY0Bjs1oe0NchDgBJqaZ
	 P5D05dpaCigSLpdP8sX70sCWFvKRFQDFk8Q1Vpo/h6Hg+xMQM64JTGXEVRSqLBge/Bclz
	 DiZv+7fWHGb5bpwkPxR4qs/K0a7zT60TXZyY3nkn7zqms6r4BD982HImTs03Fm+r+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191726;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=dx+Kjzl3QP+zYJmMEJlOK50wJLINeDSgFYLxR2o5jC0=;
	b=JYli7chfMvN/r5j2FJEX/qIJWQH9LxnC7PPxmGgKYfbzQOzwFYZL2HfYhP90Yz5hqHI2
	 GiNrV9R2myo7AZtSpKW+SoIMBgNETud5LnkFIcHIia5NjIOAWQncM7+kAaQl7IW7ixZWS
	 fO9DHIGMjpMAW7KuElPYQyaDPbHGFm6O3wvUxGWpLpoDxKL4R78poppuxhkWj9mO8e3vD
	 rvhzUII+NI5ukrt3y6OboAL7mL7HKyl1b0/Wd0WC/8ecvGDSUWnBZp1gjfpAIfTNqja+N
	 9vU2nzituOQdvy8DqNxqeMX5tkWk6hbl9NSIpgUzu9tL7tpY6U0aGXYATP2S+c+uUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=CICMuuNW;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180CE606A31A;
	Wed,  2 Dec 2026 06:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=CICMuuNW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796191663;
	bh=dx+Kjzl3QP+zYJmMEJlOK50wJLINeDSgFYLxR2o5jC0=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=CICMuuNWtwLB02ttqpinZUzbjdSXhH+iVLR/uZNFoZFcmgRc76J+4JsPUYibSglF1
	 bQxaRJ15RQKG8v5iljGWo2nFWk65BIyvTsH3OEqxqQdSdaUWxJhRAw29TcSvFBi4Iw
	 t4qBoHeftKpRMdkjLuhZGLDnWCY3WaLdHZs8nIks=
X-QQ-mid: zesmtpgz8t1796191656t0eb13863
X-QQ-Originating-IP: HtAwoOWvnzjv1OAr+8Oc1pl7AO2pMceaBoe9qkCLSzA=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 14:07:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18404907456986530157
EX-QQ-RecipientCnt: 20
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 02 Dec 2026 06:07:31 +0000
Message-Id: <DNA0STECN4Y5.333G3CELZSPL2@linux.spacemit.com>
Subject: Re: [PATCH v4 1/5] dt-bindings: timer: Add SpacemiT K1 timer
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>
Cc: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>, "Daniel Lezcano"
 <daniel.lezcano@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>,
 "Philipp Zabel" <p.zabel@pengutronix.de>, "Paul Walmsley" <pjw@kernel.org>,
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?=
 <frederic.mahe@cirad.fr>, "Iker Pedrosa" <ikerpedrosam@gmail.com>, "Anand
 Moon" <linux.amoon@gmail.com>
In-Reply-To: <54842438-6569-4144-a63a-ba6ee04d3dfd@kernel.org>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
 <20261201-spacemit-soc-timer-v4-1-738bd5a1f8ec@linux.spacemit.com>
 <54842438-6569-4144-a63a-ba6ee04d3dfd@kernel.org>
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: N4ZILu3POr3OQZKky/sjN/sYbqHOL3PwpfmdzYAKeIqOMhI5lWf/0U79
	3ma1OBziMOkMvFjmnWDPVhNYYTk0DKHrbKoapXMhZF81XPxJ0cZPOJFpOTkzvNwu5VerHXS
	8sYTo1YtVhVF0GqaKQ8hdBR3g0FyC5dyKwrApx0C5DpfIL4NW2Ng9U60FLTRia5T3dwPWMq
	cObPBvJ/WGBwEflpC/0fUpitSQ7DUHf66oc2UZzX++gHC34t8iniXaP7wFXj//ROoUEp7F6
	vywmROY4wDMgHKwkoBmXVsfJoxsKVss+jTqjjeTK+cXwLdKBUT7xaB4rKR5C9Hbe3vODoxR
	a7TzKHwgcoIwyPwHphYPKiT8ncTs9/leyti+WDz8MMMQnmWmVmtFHxcx/GqXLPcjcMElZkc
	aq3hkMHBi5UpdyMdIP9XpsSZ9awWAHw1fCEvcVXSQSgrsPUn4WV7Lar9pDx1F4sA4s4onIW
	Ez38++3fYbyFPxc+C8bwnmzKX0d4xDG9R+BGHd+oXA/UYSHlU2LD3vuhyGyqA2pDZ6Du1rz
	AmQiuoxQEbMYKC3kuooSKJl4LbiKQL5bFq6ElrnE0QH/7v9KwNoDB5rc9YmBbBjhbNGBCnx
	oKxjZGQBJXizQenXENYAta9+ussQNaezy5YEuAWDRTBFPOWEbwWQE8o/OnoscCJYVKSWk1x
	CXIasCP/Itpnb7RLLGJp9iBkxqRmiQWqlR7YNixQKLHbBJ8GThSEdpZzbKPfH9X93gwKoZu
	ksg9GihXcxnLMpuFGek5M8Y+K0j1r9b78xHb7Bd+24+xtM0cLKUMOgStH2M16PJNVRtdA0s
	r6UYzqmm1PkMl02iftahj4eDzYTflhAayIKRWpPCEX64Om6xb6kYiFGOR7LbduLAZBvIw+R
	IBS4nhaGCXfiZplLMiXSmbT1ZunHSaTw4NXLyXRbnN2O6rGF2jiqX/BooU+iwVpnA3aCCx1
	4Tqb1KOQmspBSL+hdh2N87zwFSollmp+hw9aI+Zkb+qysgCGPWu+c3jQaRVBdsRKZEHY731
	QfmYI3DGFm/bBQEcKUo/16lYEAeTxf4pmCfkrrw2cbTxutCqC3
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

--50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Tue, 1 Dec 2026 10:50:16 +0100, Krzysztof Kozlowski wrote:
> On 01/12/2026 07:01, Troy Mitchell wrote:
> > Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-=
F3
> > Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
> > Reviewed-by: Anand Moon <linux.amoon@gmail.com>
> > Tested-by: Anand Moon <linux.amoon@gmail.com>
>
> Drop Tested-by tags, not applicable.
>
> Please do not add them blindly, when they make no sense.

Sorry, will do. I'll drop them from the binding, the K3 DTS and the
MAINTAINERS patches, and keep them only on the driver and the K1 DTS,
which is what was tested on the BPI-F3.

--=20
Troy Mitchell

--50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw+1oyEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC8arAD9FyxZoBB5yuTO
JTZcDpNpxWs018/MXTmvinY419gbotQBAJpqN6svxtDqZUoCuuSBubSz6MDuNNuT
uBoc8/nNDDcO
=qmQf
-----END PGP SIGNATURE-----

--50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde--
