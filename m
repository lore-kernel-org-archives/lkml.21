Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027586;
	b=1xQRFmcxeml1fO5hXsI2c7CixXV56ar2bCIoouDtkVvOGj7fauJaDxt1K27a9xawUR90
	 xeHOXMMezxNrDLqmBgBtSA1Pa3OjoB9ZDZiADuvAm1S/x3R3H5Dj3zU9b6MNDWh7Vl/05
	 M/W3XxfsNJt89Os6hsu9++otWBirVnVRja290s9HNh6QymPFMPoymJAb0iGOUQZ8kVMPY
	 uF+ngRAU8yE7Z+sgkh/x7Zg/43/tDl/W9SBhSLJ423EdwiP9fHNLLyKVVDhbLue+hJInn
	 RoTD30YhRoPxPgZf/pV82SXV8UMeTPEabl2KNfdrGvDRva1EZS3QzK8GFIGpuaJNWXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027586;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=n8Q2k6+sUJRVXTB8E/101NIbyQxKs20Lax+trB7f2AU=;
	b=HfxJMcn1P6Fhru8zo38LKR1ogddP/zMCyPueJJM1t+iRLU71PNQ1VqnyBScp8iX7slPq
	 BEdiMM+xPjmXUCIdjZ7nN5XSXynpOOLHowS4DYs33GG/5zXn+zMpVUsssU6gK0jYVM4MN
	 uvFy/GdOLSUe8CKL2VpaSJ4KZnJHVjsfytRiQx1to4ywJA4Mr4Sacqqh+nSs6hN1Anb3Q
	 6NqQFdSX5ceMOUQH9QGmedL3DqP0xtjBBkiXcYsRRXiVcTgI/4THBGg1iIQqjjPTgpysi
	 cZXXo3vslMX77+gH9sZhLUGTjbKlHpYxLXTUOpUl71ioFDtSggFopIf+GVYCIF3DMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b="eA/D7s+6";
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B93606A329;
	Mon, 30 Nov 2026 08:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B93606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=eA/D7s+6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796027539;
	bh=n8Q2k6+sUJRVXTB8E/101NIbyQxKs20Lax+trB7f2AU=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=eA/D7s+60v7it4m9I2S6CXHwUP25aMQwso2LvQV+KvpeAVuG9PoljbgQbfnwydOTW
	 hkpNVchz6auwvu82QsCMUuLEZGmnZZVxFoc02rd45PvV2f+Bx5HSUnNFbcBCZUNteZ
	 TutWyUULoUiWMYqJLEhPf7oMESa61V7eNoQ5G7tE=
X-QQ-mid: esmtpsz18t1796027533t21bb1fc5
X-QQ-Originating-IP: xnjZiofelt77CHbWlUsZLH5cxetF7kItdqixiBJASwA=
Received: from = ( [183.48.246.22])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 16:32:11 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3211602318136116084
EX-QQ-RecipientCnt: 19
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
 boundary=d3ea959d2ebcded7367027ff603b9912fc1f09fc0de0439337f1cf70c2a4;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 08:32:09 +0000
Message-Id: <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>,
 "Troy Mitchell" <troy.mitchell@linux.spacemit.com>, "Tzung-Bi Shih"
 <tzungbi@kernel.org>, "Guenter Roeck" <groeck@chromium.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, "Sandie Cao"
 <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>,
 <chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/9] dt-bindings: embedded-controller: Add SpacemiT K3
 EC window
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Wang Yang" <yang.wang@deepcomputing.io>
In-Reply-To: <20261118085742.1817536-3-yang.wang@deepcomputing.io>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>
	<20261118085742.1817536-3-yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MLS+ZzjmY4bhWdjKJ4u65dCAEFOQcG87b7QEm9FpD4xFK+Aj+NwcAfU4
	or/ciXNj5KI9RM1hZSXytfhCLALHJgGd9Eb6nNvx+2nrrhJMI/QlozU73d0Hm/4FUfuVePX
	zXNxViKgiYbwmwdPEXJJyPEhfCagS83O2tM5Mp/mpMCyRLtRG2+s8pSoxBjWJEG1RGo0Y1o
	rwKLBtoxTLCJFCuWgUtJ/p0rCWQPm1ufTKXzfhLabH9+8hasdanw/AJl2p7mj2qDNnCvrXm
	+inJGBUIEsuPmYY/5pTCxRFKuw8yxpo4HcYua/uA2rzXmau7nw3caPLy5dOVAOEI/r/tn/h
	4Hp0mSK2PZHjHnuL76K8kOu1o2skAHlhf0wd2enso6zgCigh6opfqig4zysWkZH/QW5+uB/
	ulCI4H3cJRvurge2Yaj8ZB0QMl+AJFdmwutJ6WIjXbQ8eVoFK7XY78f/7+IJD/x0JhmlBmj
	go1V4x4Yl0o6S2R6/Fbdl8/SH6Hp+ty74jnW2sozFKzEWK3tf+oH2YZ463o0rtr7fWBcEJ8
	OgO6+Cdvvw0BWpmUdV9ntqzXMPINTzJzrL+XlVjyOOUkgum9gMYjXVe44ubSLiseQndcKZY
	P7s+yzkkQHsHcxt/qnBsIxKHD7KBFDO6HLEzbnMJnWU3cf3SdfcviE0zoIH9ll9Pxw0iAkC
	sPNn2oaeGBsPaEXXRH9xfEwLv83nuW88mz/Amatp3nywSQ9MMRh3KvQiCaoCFbBPLafKItV
	pN+jJ74iLqk/xwC9cohpTuVl3IzwoC2V3a4jXR0VeK0Bj2QaS8my2UV3ROYHEbM5IwX6G9D
	Ltxo5KCqrpmZI17vssKT0w94qUspgZ6C0Q47anqcm/FMu6lua9Hhnnxss3g29+u62Vy7bUo
	QPjpVyXDNVzmS5nCijm+3Qi808CdzWLl6C9/K6SHI90c6CnFD/B+kkIRlXG130UPNryheBK
	gKR6Pj/2dN1Tejx7t9ctWSAt1Cy+NytzPUpZ//KffuikZ6xWzF2soDG1OOBNTYueMl4t+PP
	RgWgbd1wFqXMEPMu77vvE9gg2+tkmn1fe+djAKBQh7uaPgaDUxHQdPpzogDoNT8yQzDb+Eu
	w==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

--d3ea959d2ebcded7367027ff603b9912fc1f09fc0de0439337f1cf70c2a4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed, 18 Nov 2026 16:57:35 +0800, Wang Yang wrote:
> Describe the K3-specific non-linear peripheral window in a vendor
> binding. Reuse the existing EC keyboard schema and keep the Google EC
> binding unchanged. Point the vendor controller child schema at this
> binding.
>
[...]
>  patternProperties:
>    '^ec@[0-9a-f]+$':
> -    $ref: /schemas/embedded-controller/google,cros-ec.yaml#
> +    $ref: /schemas/embedded-controller/spacemit,k3-cros-ec.yaml#

Patch 1 points the ec@ child at google,cros-ec.yaml, which does not
accept spacemit,k3-cros-ec, and this patch rewrites that line right
away. Please add the EC binding first and have the controller binding
reference it from the start, so no intermediate commit describes the
child wrongly.

--=20
Troy Mitchell

--d3ea959d2ebcded7367027ff603b9912fc1f09fc0de0439337f1cf70c2a4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw00iSEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+dlAEAu+SXX+lkUv3g
n6WTX44fk/BIAqrC0Fv9b25RS6QzIGEA/jg8kzBLZdSsqPT0VRqBBZA+/8V7XT/T
KP1bb0BNgQED
=gM7v
-----END PGP SIGNATURE-----

--d3ea959d2ebcded7367027ff603b9912fc1f09fc0de0439337f1cf70c2a4--
