Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861084;
	b=yfxy5ndpdEF8/Q++yHZrG5yTl6yQGx86xVXnHPDJ9G0SxIRiO8KIh4CigsZvvzQlGH1V
	 m61ZFCH6rqTW+VcNXoSU1jv9/10K0K1PiZv+wheXn9XjN0rPMyJQqLnwPPzHTh9YReV6x
	 XB1BaTqh26YGPmf++vfT8m4AFln+vJoNR02VU0Fha82zOmcn3Riwc28Erq83QsO4KmwSa
	 ByTGEvJF3RhUBlfD0PXG54mlwbzhCIera8jZgr8WRAiXkHURyntoNFIgILCdf+ynvagie
	 Z1u/z+tJ7OcMiGKhk6PuslcqiQ6sqajUZuJ7mT0/enxB/7KLyN56PtrR1IajrFRjIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861084;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=wdC6y4/G0UfrrQopXt1mvuGPys4pV72RS40Cn64b+gU=;
	b=O73HsuB1GgxATqBB7uTTuH7FbPadJ6Dw6z9i+wC281FhEQuMSac/asd80ZXoTfiAsnkH
	 98zw7tcRBbJQsbXrBzrizUX/q621DYyrsQEDRGulU1z/uYPc9pgJVD9hMwKZP5q+2IaeC
	 8N8FOD9vrdO8lg5ZqfdGKc7hyD9YS3UlhwQlDnfQHGDqx/PejeFftjelJ48Y0sSBxM6mK
	 UYs/RhOL36CqstoXO2RLNN1rIu6cb6hxPagJ4gkT58PHxKZLhVAxqURERGWUKLiVcOo/k
	 Uf3bY7ARX0+YHa7pxDCoWFgo4GQd2c7rIHI4vWXAyNG6tXcFAbU8vhRJ0x27qQP2Ayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+mL9DSO;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9CB606A31A;
	Thu, 10 Dec 2026 00:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+mL9DSO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796861080;
	bh=wdC6y4/G0UfrrQopXt1mvuGPys4pV72RS40Cn64b+gU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q+mL9DSO1EbNUDzhauP74UZKAV677mioqy8cjKuwH0qQbEA2zSZVDpr7m5/tWOiJR
	 gck3ZNpntgGa+LUP2U9papZ8R6gMx/kbF3Sv5JriOXH/vr37UkFumQ9H9qltpvHica
	 SJpbxT40LeimR/rpP7nZaowMldPfZDqy6IE5aey3t266s5R/qu426wdZiWb9cFluzn
	 H8D19KWHtq2XZwZ3PD2G54/WUhM14Sbf/wPpZBi4sc8llWTS/CCzsqCE5Y/QOhKj0y
	 XI4qckkzPyOODMIqHSP+8Gkyeg4Ikg52BvCi38qqsbNhrh24LKi8bSWEj0K/BmEVLR
	 IbT4y86hSxn3g==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E637D6017F;
	Thu, 10 Dec 2026 08:04:39 +0800 (AWST)
Message-ID: <9ba4a2dd1e070230927eab0b18b9361364fff02b.camel@codeconstruct.com.au>
Subject: Re: [PATCH] ARM: dts: aspeed: clemente: Remove nct3018y rtc node
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Mike Hsieh <mike.quanta.115@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Potin Lai <potin.lai@quantatw.com>, Mik Lin
	 <mik.lin@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>
Date: Thu, 10 Dec 2026 10:34:39 +1030
In-Reply-To: <20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com>
References: <20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Mike,

On Mon, 2026-08-31 at 21:47 +0800, Mike Hsieh wrote:
> The Clemente platform has a second source RTC chip (PCF85053A) that
> shares the same I2C address (0x6f) with the existing NCT3018Y.
>=20
> Remove the statically defined nct3018y RTC node from the device tree.
> The correct RTC driver will be dynamically detected and instantiated
> from userspace/early-init script at runtime.
>=20
> Signed-off-by: Mike Hsieh <mike_hsieh@quantatw.com>

Your S-o-B tag needs to match the address you sent the patch from.

Please fix.

Andrew
