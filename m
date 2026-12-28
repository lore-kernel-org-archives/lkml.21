Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501017;
	b=qJsNJeBwr5XVgThA7GP2+M/GKwfWbqdjSWH+4neyzja09RPvEyzViikiMTk96NjGz+rM
	 Jfa5ZcgYcldH5ZSsi2inHJqJYfKNUeQJ3ppnRyiIuMY+WOAF86778zyOA8LPKbNaslt8D
	 +T8KELG3Yj2AeZVLietSm5enLPcD2h5VJAQRqpt5ZTim9XTLseEU1YCKT4qS9wOuiCg4X
	 ilpaSoJmtrVZKy6kWxSAA4+jQA+4pMet9Z7yiPijhmyX2IapkF3HWXbzFnWNXwUPBYbNb
	 jv1Vgr5mlw2Jys1ywLdApFtxHjvGp5XCOPVUrEk5JDVqDWGczUTghPeLAlz2kXRoiDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501017;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Date:
	 Message-Id:Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=mtxMAyhrnETIdsiFFBkr3wPxV4kNb5gv2Kn8VZxriRk=;
	b=zxO/9uD/Tiu9LVhTiC9frONcyd53fcp6KYBqaZbeLSP/h9GN50WVKMalCdsr00YqB8nL
	 oH4WH8dqCpXGj0SVIyZDGTxUQLez6IaO0yDIKiifUAZVZgn4dh5QWstZLCe8eB4gVapmI
	 enhtMfPcleKFbcHYQ8QT2+8KjDUO4QmWuiQXp8jeJhGh1jRZkN9hhlGShzzUAQTMNv7WG
	 V+Ip/p2A4iCNOwjx1+l0brPjE7pYamEn6DXP5e3DahJG0c8BmhP6iVIeakvbWAB0HdHG2
	 NNkTUXkAAsXUCklm/ybvK7mcrILkLDQEn2ocXIGO+/IY+Rh0ycbZTw9hsO+fFTXEBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LGhqVK5G;
	arc=none smtp.remote-ip=91.218.175.149
Received: from out-149.mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5CD606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LGhqVK5G
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NTbHPHEKmpuRYfLLdx1Wkl6HlvO2zBP0GzsEVTlnegg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798501014; v=1; x=1799105814;
 b=LGhqVK5GhcVFI/WNpFwL5C1zwRdfC48MZBjL1FzyxsfPmY9eHaI91KEZnpBtTH6JQbqH2xyH
 6ws4qiWdzxXwhEsYONCOe01IFvar/WSYB3AfH9H4DGjNNbRTo5sHxZ8LqXsC0fRJ2WjUkBngZTp
 HqD8WVICJSGHqlDbmPt1A1p8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f4acb6188f733121;
	Mon, 28 Dec 2026 23:36:53 +0000
X-Mizu-Trace-ID: f4acb6188f733121
X-Migadu-Flow: FLOW_OUT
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
 boundary=7d1203b5f04037ad3ea2ee8dd99903c3dcb85fd6ee2079f83dc3f0803c37;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 28 Dec 2026 20:36:50 -0300
Message-Id: <DNWREE6BFWW6.17RCK2AA56UBV@linux.dev>
Subject: Re: [PATCH v3] docs: pt_BR: Translate admin-guide/cpu-load.rst
From: "Daniel Pereira" <daniel.pereira@linux.dev>
To: "Efraim E. Vander" <efraimvander64@gmail.com>, "Jonathan Corbet"
 <corbet@lwn.net>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261225175743.50073-1-efraimvander64@gmail.com>
In-Reply-To: <20261225175743.50073-1-efraimvander64@gmail.com>

--7d1203b5f04037ad3ea2ee8dd99903c3dcb85fd6ee2079f83dc3f0803c37
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 25, 2026 at 2:57 PM -03, Efraim E. Vander wrote:

Hi Efraim.

I had already reviewed the grammar, but could only reply now. Lucas
tested the build, so only one small fix is left for a v4:

> +     Linha do tempo entre duas interrup=C3=A7=C3=B5es do temporizador
> +    |--------------------------------------|
> +     ^                                    ^
> +     |_ algo come=C3=A7a a trabalhar          |
> +                                          |_ algo entra em suspens=C3=A3=
o
> +                                         (mas =C3=A9 despertado pouco de=
pois)

Please add one space before the right bar, it is misaligned.

Please keep Lucas' Tested-by.

Thanks,
Daniel

--7d1203b5f04037ad3ea2ee8dd99903c3dcb85fd6ee2079f83dc3f0803c37
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE0pV0SgpuaEtg7BiSbAWK7sy8enwFAmsy8pIACgkQbAWK7sy8
enxRfA/+N/5NtGx4SiI+jbkDVB9YVxYbG6G+vvBwM1F7hPI3WIB/nOzP87FiOe55
/YLzsQQG9kVoi5Hz9r+A+GYaJdJ+Vp6WsiVDb4leBwffRyOmownbG+bcwarZauWO
I+nmGQWdH0ka7YbIEMl/4odJJrxD4LSPZSsuX1rs8WSvcw1Yg/VLcsASW61shmAx
FprzMm7JPrGj/UAfVH5ItRp7nsVVexU9GjdHbrQqc3aE+r8iVaiSY9HsvCG2nWWI
D7msO0YmdLx0KG9PpqZd9EgVE0ZgFoK2LMVUrVcrlT2qrgj553bbds6ZLA09Gdr8
3/GnXf19g/xseTWSe3p5Vw5BbByvfgH+3s7YopwRFtPucbWGlFSXlItGMUyVEgkX
ngBqIGY5Y3wrhb8Dl+kzRUuVAN/ly8ydzRTHzejohI38KcAPhG8vOxf/HNjYDomm
onHTVUQqKxLYnjWGY28saj3Bhte3Or8i0S4F+6vMEfrZ3OI+0zbjq6D+Hnyh1RN2
bsLFKXLygolNGRRrajzzcGMHbX4/oLan+wAXAMCwdcn16TsyOCWF7EJ7mxpQXdH8
KqcmuYPPwCoYT44ozizTT1vjLsgFlovwkPLANvjgjY03Pb/6HEek2287u6ngBgKX
72X9c14JVdysaYVzcH/mKDQ15q2a/cFru16LocK6gQ5RfUgo6mk=
=lsFW
-----END PGP SIGNATURE-----

--7d1203b5f04037ad3ea2ee8dd99903c3dcb85fd6ee2079f83dc3f0803c37--
