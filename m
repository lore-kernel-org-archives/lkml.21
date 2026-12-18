Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594244;
	b=W3ite9fJtCltdH4EvKspi1p9JBjodz8iWxx3Vsz5y3AwIUsAahWrgJQoLZlUjNDa/Da9
	 pCNuNJPs6LF0jHsmFQv8izgkrgqkYhUIa9jLDkwHprkZVmmiMhsbyKBxF6Cj5QyX6cr1y
	 bITinsLmlGXOftOdxEedliBNHdQE07saN2Z7S9jdff85uCAHhPk2q+oH5nEVdgntKNkOE
	 Y68NAx+BeOksjBB2Zi3Dgq/YWQ+I+0pAJGe5KmagHPrlfJD6oxCcYbPTvLEJ7uVxJKY9f
	 Sdl3r06qnPrXqP6RASnruif4Q+uzULDc4LLmKCRDy/hPofie3KmqFB1IQO5u1cn5pKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594244;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TclJGIXclGhCG05glQecD5jNbRBBqxpd/pbHif8K+Vo=;
	b=AZkXc4+7snW8QvaeP/NPi8Mu+xYPPbzAVs35uCltGvrqkq++kWYHoFVpWxlYn4/OFRM+
	 qnwmHfU5FXmulotQsvC4Vv2qjXJ24h1ZcprYoCTT2heudu0G76ipdX4Bl9o4ijetKVean
	 7OqAirsP2l7IroRbbytXXs7t5uhGnw6flNeQ0hHgjX4bTndi/+mM5/nOGEw8x4o2rnhIP
	 IZ/LIUC0g1kTD2YTZL1I+pzuLV0201byx1aStya1DdqXABpvW0QDx9+h7dWMxlwX/zlOi
	 E3fUt/oGfKUpDxLUujO8UeogZnux9KY1n20SRnQTOnS7bRG2ukpw0GteSb4OgyQ83rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=G4o6l9Sl;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3365606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3365606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=G4o6l9Sl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=TclJ
	GIXclGhCG05glQecD5jNbRBBqxpd/pbHif8K+Vo=; b=G4o6l9Sl9Hu5aybSwLH5
	m+Bl3nV2RfXd7Ph6HotredFqdYfORnN2k8eoX5lRr90zbUYISgatgyJ2ZKNxEwcX
	S4kYPe2IhplD0/vZtP7ZBPT6/qLos2VHp/QPVLMFdosl5TUBseSeyS96zsvy1/U4
	4uL9KHzjLEF/TPcWlLkNYIT4ZPzq68TuPieHVfOAmRiyRjcps9VEedhUBfl/hSQ4
	BArg5UAV7KCo9fpwRtp3LCf3yK8iIr2fvIk6iOxKBNiMQERP5dguVgrIi41n8CpY
	9No0IMLf7cz90B+yDMelkxDGStQcCS0zn3zesT+yr/GTNVkoagE6oatMBy9PS3og
	qQ==
Received: (qmail 286755 invoked from network); 18 Dec 2026 12:44:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 12:44:01 +0100
X-UD-Smtp-Session: l3s3148p1@bnYvBudimKUujnuQ
Date: Fri, 18 Dec 2026 12:44:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 3/8] i2c: mux: add support for per channel bus
 frequency
Message-ID: <ayUcgIlNx6OusNv3@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>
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
In-Reply-To: <20261015-i2c-mux-v13-3-778a12cfe93b@gmail.com>


> +static inline int
> +__i2c_adapter_set_clk_freq(struct i2c_adapter *adapter, u32 clock_Hz)
> +{
> +	int ret;
> +
> +	/* Nothing to do if the requested frequency is already set. */

Minor: I'd think this comment can go, the code is clear.

> +	if (adapter->clock_Hz == clock_Hz)
> +		return 0;
> +
> +	if (adapter->bus_ops && adapter->bus_ops->set_clk_freq) {
> +		ret = adapter->bus_ops->set_clk_freq(adapter, clock_Hz);
> +		if (ret < 0) {
> +			dev_err(&adapter->dev, "Could not set requested frequency (%uHz)\n",
> +				 clock_Hz);
> +			return ret;
> +		}
> +
> +		/* Everything is fine, update the clock_Hz to the new value. */
> +		clock_Hz = ret;

Changing function arguments is error prone. I'd suggest to avoid it.

> +	}
> +
> +	/*
> +	 * If the adapter is a root adapter without .set_clk_freq()
> +	 * implemented, this feature is not supported.
> +	 */
> +	if (!i2c_parent_is_i2c_adapter(adapter))
> +		return -EOPNOTSUPP;

This logic, I do not get. It looks to me that for every root adapter, we
bail out here? Even with -EOPNOTSUPP despite set_clk_freq() might have
been called before? Am I overlooking something?

