Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001133;
	b=t+QcZJJbpedZ6g90oS7vZIFcDAbTMuJcEUPfSxRuO8IW778ndAgEpUN+xm2bAaEwhkcQ
	 qtHntpKJDce1+a8U665HWxOiZr2MrOSqpc4gbYnfR4FxT8Xb9T6vV6S3a4V8X4jBbOR62
	 o+fxdCcLKO9MjWViqpYgiv9a1k74cGr7mZu5RhPAFBl1QNpxiK3cMNsEnuO3oeW+tzKNa
	 paCjAHUdDa1CVXXYyZcg6G7wD5jOBKwffUIMKeLTUfcEtE3wJ592RtsGB+fK9c8yL5yVJ
	 nBYTyuVgUeOxgQR8aGHxn07yveZtfOm0QSx9+LgGxRmAQX9JAWXQuzfsP5H1dlVovBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001133;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sGOHHZM7yD+ubeBcXN0dHVy86/BL6JRJQz4hpc15TS4=;
	b=ZkCXm3gc/u72RndDVEd4SIBWO5xbaKdh9tgwT59tyNJ2W/m5KwI3x1GThBvUMACEpRZu
	 Wb90wXMOcupIyatmQhfVhngRvshugl3B1H8W0RXrlE+AGDt/p0YYQ+43F6XlRj2pu/C8z
	 +8GTwcSxgAfy8kU8ffl93yLqQ6Cdpd2P8Nxuov0/KESSBRlU6gqeLlZTV2vOAMz7Q6xRo
	 zSOIh1DObvp3dpF2v9uglbq6DCn1IrndcIBv1RtMVxOP2OFHAKN7RUikasMEE08JC7GOE
	 W2aoCgKJpfrLL0W/MUZGRLj27MvLZlLpO5gsOoGaKfkn6Uf7ABdxi9DMEGe/O5AySWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=EDCpO1+K;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E4C606A33B;
	Fri, 11 Dec 2026 14:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E4C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=EDCpO1+K
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 69AEC40664
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797001126; bh=sGOHHZM7yD+ubeBcXN0dHVy86/BL6JRJQz4hpc15TS4=;
	h=From:To:Subject:In-Reply-To:References:Date:From;
	b=EDCpO1+KCp/ad74g36qUFZQmNyCS+DX2ik2QiQCVdwqN/cQ+htKhb0hQhnaXs5nQn
	 xz0E5lsjC+/wDwoSGW6yy1PVPP8mlmqyyAwYVQG5JnFdoFzETQOZia59WXVSPNVhom
	 ZwaeTwvf4V2X623jvgssCTSg2OrFq+W4NjIvvbwplCIyDJbK+sja1HyyNlVTNSaCOJ
	 fpJuMjgaXdNBeWrmCew4LFNOaegSdML2YLmaoYFgrh6vFk+KiJnFhASE/OnbEccetA
	 /1fNMkbn0yDk53vKsuDArUi0X7pxgi4MLC4zxQSy6U5fFkQbUaaK2It3ozKH9okoD2
	 vLgjz4nDKZ7Mg==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 69AEC40664;
	Fri, 11 Dec 2026 14:58:46 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: =?utf-8?B?TMOqIMSQw6xuaCBRdeG7kWMgSMawbmc=?=
 <bobitanoshi2014@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Mauro Carvalho
 Chehab <mchehab@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Randy
 Dunlap <rdunlap@infradead.org>, =?utf-8?B?TMOqIMSQw6xuaCBRdeG7kWMgSMaw?=
 =?utf-8?B?bmc=?=
 <akirasumeragi699@gmail.com>
Subject: Re: [PATCH v2 01/10] docs/translations: add vi_VN skeleton
In-Reply-To: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
References: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
Date: Fri, 11 Dec 2026 07:58:45 -0700
Message-ID: <871p7nx3ru.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

L=C3=AA =C4=90=C3=ACnh Qu=E1=BB=91c H=C6=B0ng <bobitanoshi2014@gmail.com> w=
rites:

> From: L=C3=AA =C4=90=C3=ACnh Qu=E1=BB=91c H=C6=B0ng <bobitanoshihung20140=
502@proton.me>
>
> Register Vietnamese as a new translation language: add the vi_VN
> index and disclaimer, link it from the translations index and add it
> to the language list used by the Sphinx translations extension.
>
> No documents are translated yet; the maintainer field is left empty
> until a maintainer volunteers.

Why would I accept a new translation that lacks a maintainer?  Even
*with* a maintainer I have some real concerns, mind you, but without
it's not even worth considering.

Thanks,

jon
