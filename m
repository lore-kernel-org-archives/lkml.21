Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719133;
	b=WF2cZSQWSo03p71hE0vYdpJJ6ZgB8+iSo6rPcRlnr6KZ3E37VyTEdk04U7525C9z8vfz
	 SiI8t41kzJY8K1HPXJyiMKBRNFtyiKCKAQs1smEKajIGQ433hRJq/fOWcfp9NPiJJsUNT
	 5OlqGQSgR4WX4i4UG4B6CFHcukO3ZKMiOIT2j52docTfxc7+JQz6lopEFveQ7X5dB1gn7
	 HvV3pYKvubm/b1IxTZlyq+12r27nVCXLB8dgkR4nNANSbJTmDlc40FrpSiu3/kYH8n9lV
	 A1p8r839jFz7R7XDuoVEPpZLtqCwnHO8JJx8RrDQ5lkN/RJD4gSTK5CJSKuIaRszoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719133;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=FuU9JyY7sWM7EA98xtkjgDipzx+EQW4voNLcjQ08HB8=;
	b=UTFFQ6P6rWMMAp4lY35jSpSC6sC4NAvbji/neGKEVsksSMtbfrV3RxAukPfNhasnVGXD
	 2jmM1T2y68LW/BvPGev2HrD74vRIqXjvRbkr8PgdAzSRvelK5bOvQBvX91k4FZ7Z4Og7S
	 deuIz6chDO8PQWhsPVvTyOo6wwxAPcp66uT1N+yymu3eEauWZvo2MY8BY8CSEqoYW1hJx
	 x1Y2auv6ZTqfbRV59sfgXxF2Qu8pQ2SeNNtWP8tAUkO8/k4wAjjQy0HXMidfB7yqyJMs0
	 wEMbnjEHh0rIOY9NA3MPxgcVkckAsH2oQJ53WJKhuYwPTrzEOodVYVviV1Hx0ECtvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KDWDNmvb;
	arc=none smtp.remote-ip=95.215.58.148
Received: from out-148.mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FCE606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KDWDNmvb
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S36vQ9R8gMMhp8DhrrCR1aITsOlDmWIXJCvY7KC9wto=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798719131; v=1; x=1799323931;
 b=KDWDNmvbxhznti2bKopU4y0puJe5XM04mNb/Kwsgj0ouXRTKXXuHx7EEodomfDpzjFVzIus+
 7+woxszObTqph8sDOYlrDgumUH5+LodD7MaEzD9q0SXrR1XotQFfzf5sea5bL/4J8K6a1Vt0Fql
 YpChidK4g6PtYow6OFliPuco=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cd5afcd3bfb078a9;
	Thu, 31 Dec 2026 12:12:10 +0000
X-Mizu-Trace-ID: cd5afcd3bfb078a9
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
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYWPT3VFLL2.1G0R82MILJ4OC@alps1.migadu.com>
References: <20261231-gay-responsible-gecko-1bf6ff@quoll>
In-Reply-To: <20261231-gay-responsible-gecko-1bf6ff@quoll>
Subject: Re: [PATCH 1/3] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Cc: <sboyd@kernel.org>, <abelvesa@kernel.org>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Trijal Saha"
 <trijalsaha2012@gmail.com>
From: "Luka Gejak" <luka.gejak@linux.dev>
Date: Thu, 31 Dec 2026 12:12:10 +0000

Hi Krzysztof,

On 12/31/2026 12:21 PM, Krzysztof Kozlowski wrote:
> On Wed, Dec 30, 2026 at 09:13:23PM -0500, Trijal Saha wrote:
> > On some Google Pixel phones, the host talks to the clock buffer of the
> > cellular modem over an SPMI bus that is wired to GPIOs. Add a binding
> > for such a bus.
> >=20
> > The host cannot detect other masters, so the bus must not be shared
> > during a transfer.
> >=20
> > Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
> > Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> > Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
> > ---
> >  .../devicetree/bindings/spmi/spmi-gpio.yaml   | 76 +++++++++++++++++++
> >  1 file changed, 76 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.ya=
ml
>=20
> Feedback from Sashiko looks reasonable, please address it.
>=20

I addressed all six comments in v2, which I just sent. The GPIO
binding now uses the common SPMI schema. I also adjusted the bus
timing and made the driver stop on the first GPIO error.

Best regards,
Luka Gejak
