Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784805;
	b=ASfhr7R3MLfN3nA+dF3tkt+1BcNu79IlXZsjLcAPHRQW6sADXLE6JEN9QxvutUmPT+vA
	 M4672nvbwIBD8Rw/gvxP41zu1vA7V52O8VzuJjBib+MWm8Y30Ih8nu+nEyO0fHPqHMTqK
	 GeiZaTqoeOTMnkjeyFhvRB8UoQnvqABN5VuUcmtbEB8xF+uUFhkgLtUcQAUwhwiK+sZXa
	 CiGFn4Jybwv2yOM1KqKUDLFixdAPuREMebnKu0bujvKdk5CBhU6V1Gs6Bq/nj5N+L8rgY
	 duQx5H8R+I1K5lOvNtfadEontl575kxse5G2wWytzG3+Tm7+AxfZ7McpzUTLNRVvKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784805;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=UDjBvirW/sHQoNMBEMowT/5wMTJGaH1cCkWcABU/hKI=;
	b=yZDPz76H0Mtbwp0J0efzzw9w08f3tLcuX/Ypl4mL+qUCF7cOwcXcchN5/Lp/pshOA3G4
	 RnGjaY0GxKgrs5sO5tzQ4rgMR8tIpt4sMdtHo4093g6YcsIXLi7FNTNpY6UFDTgTXWS7o
	 E6eiJelp6Cu16/cgWNyZhklkkPvB9XGmlcbPcuZvNsY7jmxm2/t28vY7lfUdVPmJpNyx5
	 Kq0lnZVpK5JsoxaRESxIK5D4W35XPNo68++UdyWufAvyYoqqE+0/zzXpNdE7VUOqC4OSI
	 LURzYR+FaqVfd8qPqSrE59hrPbFA7bIll0kRIJGMT481QQgyoYA+ZvzmVXTWdZhK1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=QboPpMQv;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4F8606A31D;
	Wed,  9 Dec 2026 02:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=QboPpMQv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796784730;
	bh=UDjBvirW/sHQoNMBEMowT/5wMTJGaH1cCkWcABU/hKI=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=QboPpMQvgG/xOk7bSw3dECuIVSXrfLQHnb4aUHpT7KWb21PvHZrkTaISf2hfW4+So
	 RzYWeBFSKK+lhVH6zDC6Vb5zgEN+KSOqiffzXfevK6Yrb0U97qK42fnSIPoUF2y6mL
	 NLZmwDHJURG6DL91n/dKxFnpx2ToJbdYWE6dC50c=
X-QQ-mid: zesmtpgz9t1796784728t94cc52ed
X-QQ-Originating-IP: rjLGfma4UEwrlmn+f8ZvHtlE1X2iUr7RdtQoz48J77M=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 10:52:06 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10002822700425507066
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
 boundary=404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 09 Dec 2026 02:52:05 +0000
Message-Id: <DNFV0ZNRGNSQ.10IINVDW3KUW@linux.spacemit.com>
Cc: "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Thomas Gleixner"
 <tglx@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan"
 <dlan@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>, "Iker
 Pedrosa" <ikerpedrosam@gmail.com>, "Anand Moon" <linux.amoon@gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: timer: Add SpacemiT K1 timer
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>
X-Mailer: aerc 0.21.0-reader-ipc6
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com> <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com> <20261207-excellent-lovely-rook-dad16c@quoll>
In-Reply-To: <20261207-excellent-lovely-rook-dad16c@quoll>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MEYPBih2KuP9yx/E48b44ONKaMtSqN6Kym7ADHGGWHLgJlAcG0Xijxag
	x/odg8zOh5a+yqYw1aNV0GZ8iVLf56gkjkhpkqmgkEZieGT3K1vJ9aspVNWGMDunVEjHbfd
	bXS0C6N79JkLHU9mCRIctWSLuReyRalawhDMX8A8E58ZcZLdrqkU5iMq5QoMFmSKXWp+IoX
	AZkSSAfGy+NYYiZhxe30hpU35qX0Msh9ZSZNG2SYA6EH7h5YnRk+H+EN8vSB8y16dpNUQxi
	zsshd1hewzLmbE6SwQ7mdM+seH3dKJtqwALebKlbMJtzhv8UNP5qzTDX70f/K6uTFlCHIL/
	HgEGOXEMuqOlj2c8dzBEOrp7a9wmF1KvskzXvH8bP6OVBOc7goo5oS2Xow/UdLmhZzMufuc
	q+AlElmAt5CkWIxJ/qqjT0w1NuwUnH9kBCCc5diCoLimkk+YGYJ6zDso1D7ENdudYIO2XLE
	c9vdacJ78ZKfYgs7EZJK2jD9IdBzpUrMm03NBrkfTxe8fkUDKp3vcVasU337ddOy8V+Cbfl
	JNyGoXuoU0ONajDASB+Cl2SYxwPf2qvVc6EO4kmHI906WtVH56xGQkA0P2W5LOtY0uA+xl+
	8uUfwa4cE5XfDgOd4DXZXw0Lwp1rJm7R5/6Epz8BMt6lT1BtvMmS4O+qbCETz1K4z4XUeev
	MQ3MHgerdtKJe5iBrVrel4mivjZ6CIeeFsmddImgh8qSGlwkqmUrlf8c+0N6cwFCId4jsTC
	1PfsALUCqcpDp1KvxeFKoZESP8Lfh5aNe9G49G3UWujRsNhFjVgLxr7FJcBAGC4O+liGmLe
	k10ntcqsyoeucILAZZbJnNC0LYKVKb8RBiCq0H9YMcTKJa00Zg5Z+4YyKKbNhKugCH9Fml1
	EwdE+wjotTI24n9ECdP0D2CkBPHsZfl05Nmuz9aZ2CJIUTevtmKJiN0flFUorikm7/QjaOw
	xbOVld1DexG1OhgJ7fvatEezcvo/LlOH3kA4cY1o/oa9tcilfzs0c8SFkP5J2UCsDxslx57
	xvTVyxPcj3ctfnVcLYNjUdpQ6zIn25a0q4Uz3Q59n7SWSADEdtEFD6z2piO1eJOTjoi9waS
	1uGoY9cKpyM
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

--404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 4:12 AM GMT, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 06:01:31AM +0000, Troy Mitchell wrote:
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    items:
>> +      - description: Functional clock
>> +      - description: APB bus clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: func
>> +      - const: bus
>> +
>> +  interrupts:
>> +    minItems: 1
>
> Either your DTS is incomplete or commit msg misses explanation why this
> is flexible.

Thanks for you pointing it out. I'll use maxItems here in the next version.


--=20
Troy Mitchell


--404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxjCVSEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+l3wD+Od3FnbFa1eXv
tp5R7frTGruKTM9Zae0gTiF0rVINap4BAJw67V7TCDXkQSPdLzVQEOg5w2g9Rkhy
R0bIAtfI3TcE
=E1Vh
-----END PGP SIGNATURE-----

--404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9--
