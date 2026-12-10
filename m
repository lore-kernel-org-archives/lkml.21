Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899181;
	b=lm0iGVLqg7d9mgnlS8pVdbTamk7+jtoFn1fd2p1RPlTDI+nx6XLXegR65vyjilZjBpqI
	 gW+L2F5vXZgyBP2u0NQcXPgALv6ERjVHN+kCYvGo9Quz98mMM0cFXZxmebn17bZUmedEB
	 By7pdwiH33rEbqdtfU5n81aLaXrxesE4avMwEG5en2KO9DW9TeJTLKG4MbK98AmHPCK2x
	 iH4WTg5ZmyeLy/Qc5iMF0ahrzXRWGo6jpjLOMizwi9zzCRPa9o5sS71eeLX5j0TesrF/y
	 C7qhIs5Ons3jiW3FNQPEtrHQJun9vLQMbhYHoTfYy1Ow2Zyod1wOGBXK7cUjbtyOJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5Puui+ORyQ1ie1mSYvASjIOaxgE7idvquWhYxND+gYg=;
	b=Ygi982QD0E14uPoGUiLWZz9iVXjxBAbb0Jx+Y8OrwT2GxYvWlDE45UT9UEulNdJXnoaQ
	 Rl9VRpJlTuwhIzJLR8gXlzzBEWstbp8lMst5DbKyPVAkS/HIOmwSUXDPzse84Ri0bw5TG
	 r9wrxJeiCDgxn9zv+Nq56UpFmqxo+CGehd1ALWzb7OvdeCXY4tE5UMQ1eUXoxrXQXBzNZ
	 h6W15amq8ojYTk/tUSaCICx42SDlnkMIR+0BYpJ8eRABZWzV+/gv6WD4GOn9cq3+wWdIS
	 kay+ID5JFLs5kn2R7J/to9alr1Sbpc14J5oWT9XySPJZlWC2mT5jPC7AC6o033oiDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3RHyci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC1B606A31A;
	Thu, 10 Dec 2026 10:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3RHyci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2C71F0092B;
	Thu, 10 Dec 2026 10:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899181;
	bh=5Puui+ORyQ1ie1mSYvASjIOaxgE7idvquWhYxND+gYg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Od3RHyciscIwN7BhuisgJlrU/rG+yzfTgrZcrbH1jBTtpZF2/CGt5csn4FsDS3yld
	 nphkjWx3SawJpxjE9JFGBusyM66DdoiKJ7058GsujU4YmrfQ+hRiatGUuvQxzonoy+
	 4HiMOCxqls3bYpcBqXMWJ3JL47hoKcmWufli0qJSaldkLj9gqZxfhFNNUnR1yfS7Dg
	 kWEO3tfPce3mN+9Sd3ps7vt1fUF9VouV8Sy2K4wJO5DQalnBUyB8NJg43EZ+ouFqlo
	 zOjD64YNfDxkjb54LpCn1ubYCx8jXVXzLk1bDMdPzb2xK7AFhuSn9vXavdUPxsdmm/
	 T8RFQV397WlnQ==
Date: Thu, 10 Dec 2026 10:39:36 +0000
From: Lee Jones <lee@kernel.org>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, Frank.Li@nxp.com, lgirdwood@gmail.com,
	vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v23 2/5] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c hub
 and on-die regulator
Message-ID: <20261210103936.GC49569@kernel.org>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-3-lakshay.piplani@nxp.com>
 <20261210103828.GB49569@kernel.org>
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
In-Reply-To: <20261210103828.GB49569@kernel.org>

On Thu, 10 Dec 2026, Lee Jones wrote:

> On Sun, 29 Nov 2026, Lakshay Piplani wrote:
> 
> > From: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> > 
> > Add core MFD support for the NXP P3H2x4x (P3H2440/P3H2441/P3H2840/P3H2841)
> > family of multiport I3C hub devices. These devices connect to a host via
> > I3C/I2C/SMBus and expose multiple downstream target ports.
> > 
> > All variants share the same register interface. Read the implemented
> > target-port count from DEV_CAPAB, so no per-compatible driver data is
> > required.
> > 
> > Signed-off-by: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> > Signed-off-by: Vikash Bansal <vikash.bansal@nxp.com>
> > Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> > Reviewed-by: Frank Li <Frank.Li@nxp.com>
> > 
> > ---
> > Changes in v23:
> >  - Rebase onto v7.4-rc4.
> 
> This has probably gone on long enough, so I'm going to apply this.
> 
> However, I would like you to follow-up with the following changes please:

Sorry, I missed that Frank had comments.

Please fix this up in the next version instead.

-- 
Lee Jones
