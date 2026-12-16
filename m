Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416769;
	b=aUf/0ouFRwFeFYDX8KSkv/bZf8QcJm4S2YGWmNI6S25BTS29qcv1VKWdUMONqL/MCwmy
	 kV7r69ti8b2EpwhOJ44opBV7BlnF95JDJdUc7pgFrkyW7+TCTlSnsenClTf+U+Ng7dNYN
	 GcT6Xtfe1FFbBUbwRTiOOR+78DbkDW3mFpZZE83f0ynFgjb/CIwtXAa7fOdNp9e+2z8jq
	 5RWZuQyW67VHZ371DNcToCtijq3hpj4ewlRvUNXMIbOSFVrIAVlYTS+xw8wDLZ2Zll6Oa
	 PQDi2elndSRlXAZwrwOlx18B/OinY0JxDC3uWZHLGeq8AOjucIEFXIyZdqT9sno2oHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416769;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dYferVTo+Jtc1xrFHkd87Mm97SxdzZXueSdrzPgTmQ4=;
	b=3avCQXyyQMYYcdkJ2LoYUAgpt1aqofptZK3UTyCggETQYBvU6xgw8uuWSg+yqJ6JCK6I
	 hoWled2b8HvTMd1XJDSAWGZeOX6MGMVV/j3La+mSMl39aKGDRVuXpZkhBXldG5ajsZBPn
	 YMdNLGHpsgrqpRR0g7F128p3rnth4jjkHC7yuET3VGy3LFC/fTuNrxWsM/uvF6awtmD0P
	 h8lYRsWcXdFs3lhlJEnBt6XE7ELv69qpycrYVYy9cLmVdRcBNitTx34j22FJEuOUbJAxM
	 jpNHF9KvCAnyGS9UZHNnJhWxjo1utBMpzXr814GN/QFNo3jymWw0gfda+znbQ2pj0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IQt2hJ7r;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6BA606B701
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6BA606B701
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IQt2hJ7r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=dYfe
	rVTo+Jtc1xrFHkd87Mm97SxdzZXueSdrzPgTmQ4=; b=IQt2hJ7rx6Xpyw8u1enA
	rvLtg/HD5V8ps17pzDt4NW/G/IgdBQ6n01EM0UdFsdJmbNV2hnucgScwvg3e4FDi
	xPxTVepYeEW1Y31tQgrCa7KKqubMCiF6ooHupF+IO+l2eIvfvq1PgGfEMhij0Gpd
	8+067uvqHHWBSmovnT5u9XMe0e1vx7zE0rEvkyOw2UekxUy9G1WEGSUJ3l900GDt
	MqFKloKc/gO5mHyZfvli+ydeylfbo0TBh95nfxkremNMFbs17iqTKfrLhqs4vrnt
	epu0bTCZD+WNPlQCEJhvNXpQYiiRmmo775bhQzcAv9bVZWCiD191PCryLtfkJ/FO
	gg==
Received: (qmail 1004775 invoked from network); 16 Dec 2026 11:26:03 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 11:26:03 +0100
X-UD-Smtp-Session: l3s3148p1@ot+us71i7J4ujnvj
Date: Wed, 16 Dec 2026 11:26:03 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayJnOxvoc3Jw1YXu@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
 <ayGx2ThOTEi75Ubq@shikoro>
 <ayJBCq0d8AGd9F_I@gmail.com>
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
In-Reply-To: <ayJBCq0d8AGd9F_I@gmail.com>


> The reason for this choice is to remain reasonably consistent with
> MUX_IDLE_* in include/dt-bindings/mux/mux.h.

I see, makes sense.  But then, the default value should be something
like -65535? Otherwise, a new addition to the DT binding header will
break the above assumption.

