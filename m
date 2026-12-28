Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435070;
	b=C2MoqXKyx4HSGd831J3lFm95K8B4iUOIuXSi563xKpqingA2ycya5yx8MW7MB6IF/nVD
	 VQRdT9wlhITZrrbN0MHPous+sZvyRvkeqkNloIw2TfuC552EuuDfOMrXKAZ74cJ1UIFd9
	 cxlQs8B3V8wfGFB+WC3PzHK8jEhHnsBMMjQgYwpP3hkDGjfx7DBHX8Vgqwi+DmTxbEqrM
	 H+V6xgp8CZ8EQEBL/vLigWGuai+tQLoPi9YnwzzGH1YB5Srs9M7IWEERKuPaTLUoFWj2g
	 w7SBAknCLYInjGS/Tktd8v5sK/U8V6riSS8dZ5TC7jHk6mMxt4c8quTvWtQDZ6rQ6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435070;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9qZe1S37jHikT5DB5RJcbCPxsKwvgZYI9ZLc3HwFWwQ=;
	b=nyKek+VYe5iw03nlL8OGQi9wpYnBqJ+D+kvS+bP6pfE2PJXv4a7W1/AmEwibHgX+Ut9L
	 +Q3jpOlwfqBV8HA0MFZSOrIQo/7RHAASokPiCrwnVg7qvM9ZqPj6EJ/Vj43BbvJc0LLmT
	 ZWFZi0Gs9h6Gf1eQedhPSuBx1n1+5Hgc1tEoot0k2egO7ZrZJB4u+M7YbAhwnc/feKZBO
	 Ab0NQKYj/n+80B3y8sxxZgKwZjpPrhPTiBI7rrLdV5lVo3eQyDhzqd1G35f/MCd4QfEFK
	 O4V4mwXZztOTsa6uGyofwM8iPdF6whxUdzSEjcOrRJNCgN4dpDtFJtbgYZLMz0Nx9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Khn6Wp74;
	arc=none smtp.remote-ip=95.215.58.151
Received: from out-151.mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40E5606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Khn6Wp74
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vvCJi5vB7knFZjs5WFLqCosWP/lm2pnSCcaC9iIvlps=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798435066; v=1; x=1799039866;
 b=Khn6Wp74KOHONdsJUQhzULFCCMF+AQsP7eV7vjtESxMTA6AekLh0WCLU36zVbNolYpPqTkuA
 WNNc3QXBPROSNv21uAQOxoFKjqyfJFliQbJsoGQUWFXNDeq+9twrluIaFrQrXVyGsp5ZECRgO32
 T9mETASSWP3rVRzTakaBG8wc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b7484d1b3ad2f0ca;
	Mon, 28 Dec 2026 05:17:46 +0000
X-Mizu-Trace-ID: b7484d1b3ad2f0ca
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 05:17:37 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, u.kleine-koenig@baylibre.com,
	siratul.islam@linux.dev, maxwell@maxwelld.cc,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <20261228051737.GA1781199@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1797825470.git.akhilesh.patil@linux.dev>
 <7a740caba51bce5a6015d679829b993fe5ed047c.1797825470.git.akhilesh.patil@linux.dev>
 <20261223-supportive-kind-bull-d1b080@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-supportive-kind-bull-d1b080@quoll>

On Wed, Dec 23, 2026 at 09:22:39AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 21, 2026 at 04:47:17AM +0000, Akhilesh Patil wrote:
> >  
> > +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> > +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> > +S:	Maintained
> > +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> > +
> >  AOSONG AGS02MA TVOC SENSOR DRIVER
> 
> Fix this order while placing your new entry.

Sure. I will place new driver entry alphabetically in the MAINTAINERS 
file in v6.

> 
> >  M:	Anshul Dalal <anshulusr@gmail.com>
> 
> Best regards,
> Krzysztof
> 
