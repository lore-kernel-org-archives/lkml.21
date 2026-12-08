Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764488;
	b=GCAzNXu/YSmHfFkrnY65Bw7r6YEOBlonNXBK7YSvsdsk5+oSmuOZxZD/JGiz4BA5Q+Lb
	 yd9G9ijn9uOvelS/bZTJoT/diIKa9N8beDG5sQwXqvQvHe1zIGkG5ekKIVMuV2hcLzfsS
	 lTUHYCbN1nD1GZ9vB2/v+mQWC+1gvrTH6SjgWndbPizhSEighjCbl4+B7+4SEZr4MBqiK
	 6cOwNWmwjXi/5jprs0YTV1ADlq4JL87qZQdBMHAcpQ5NKrHBx7qsSTHgeJ4PmYt5EQVf+
	 qu3jMCPD7ozm5djEgvO6/gjY+yFOEBJVPXvAqg0mBZWauOWV0YYkfZofyZP8FDfABkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764488;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=+d77q7Q9LO0eeUtnc1mlTA1OQa1OC2fH72Gh2r4IfJE=;
	b=DtVzMq4ZqJr0VsGmAzvDHhQG9p+/MIXzCwOD3NpnjBsvJxd8j9maRxZ71GL6kt8Z4j2D
	 ct5TZjy2WW/2mCiLkI+zUfQr+JxeAXBhOe9YjNKu4+vDMKJ36Zt4i5DsEsRjK2c8DlHBc
	 Yr4GRNkmvSv9lYPlwl7wFdia0lsg4lvyeeQgIuUqQCnrfzLeYNmGa8Fe7o1BMVrlRa3Jv
	 n/Ko8ff97tDvBA5CC+dsW4xDYi4cgE5jZSx4MYsZzWe0q290PdfQX19HL2Cib6rPYdTe3
	 hT7FDbugUiYFdBXf2tX60CcIVq6ZhkJCMw3IE8jJja2UJ0+7TduGW7I6GuzCFP4v7Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=BLDzrzaj;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F159B606A31D;
	Tue,  8 Dec 2026 21:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F159B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=BLDzrzaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=+d77q7Q9LO0eeUtnc1mlTA1OQa1OC2fH72Gh2r4IfJE=; b=BLDzrzajK6SzbJ4E+6XBU4fzFc
	xHvIdKNsmexS6UNGUGTQdWO6h9XDml61mC8IAZlP15wXyWcXRhfPL2LgC/c3sDINAtHRhNRJT08SZ
	9ls8UzbgAEquOwSNI03mH1LcUyDVWHYfKMi/OrqACb2DNzB+hO4WW2jrWvvS9ooFllupUIArpu0Vq
	ALl9Z58S8hGW47Pyb0CW+mgSt3/MqycE4dX9PbzfypwAL49W0PbNt3eHe+NFxb8FpblklclzCmlF1
	noRz3+/Pe7+CO2h2lljL8QCPi5JwN5Libp30BpK9c8X5d3FzRWusCf0LPqn5ebMN3AiAngNaJxTJl
	cNdESEYw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] arm64: dts: rockchip: Mark the Orange Pi 5/5B Type-C port
 self-powered
Date: Tue, 08 Dec 2026 22:14:29 +0100
Message-ID: <yzPOIsQWQ6itBhxOQ6fCWA@sntech.de>
In-Reply-To:
 <CAEy9hNXiBRaj-JtjOAy4de_BQV1jAKUjUCkYzSpksu605HTNZw@mail.gmail.com>
References:
 <20261112-opi5-typec-self-powered-v2-1-751906d65b70@gmail.com>
 <lAAxUnzGTXWSlQTm8PmFcg@sntech.de>
 <CAEy9hNXiBRaj-JtjOAy4de_BQV1jAKUjUCkYzSpksu605HTNZw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi,

Am Freitag, 13. November 2026, 08:44:56 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Arun Iyengar:
> > As you describe this as fixing a stale state accross reboots, does
> > applying this before the tcpm patch degrade current functionality of
> > the device?
>=20
> I don't expect it to, but I have not run this patch on its own, only
> together with the tcpm series.
>=20
> Without the tcpm patch the tErrorRecovery wait at boot ends after a few
> microseconds, so CC is only open for a moment and boot should behave as
> it does today. A later error recovery opens CC for tErrorRecovery,
> which is what a self-powered port is supposed to do. The warm reboot
> with a DP cable attached often fails today, and I expect that to stay
> so until the tcpm series is in.
>=20
> If you prefer, hold this one until the tcpm patch is applied.

yes, that is preferrable,


Heiko


