Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290415;
	b=feGUqB75rPjgOEGEokno/ZFIAwJQ2KA1WL8V4j6I84QyQi24/hn+uIy41XeaVLxdxbj0
	 eh2vu/dTY2azlfrqNEIphIwXpkuul0IEnR+n8hpHFh2dyvrGUBBrm9EpdynZY8RsNwklB
	 WWyLjkK/9+FmNZX8SBfrJv9Skx9o35uLMEncVoubcAkZ7HHoidcbfmntknueS07S5SlEM
	 DNevYIJEwV9iDrhyGMWGSxXvJAECkwsAC+opnMEmNZ/Ym0z0aTEfvUbnlpPpMdSYTF0ZE
	 U64Gf5OG8oxLQtBy6sHTqz8TMabEyYS+YIArZSdqTtHlKPBEdJZFP4dgpMKYly6OMlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qhFERGbrtBDmmbU0nh+jNB0ZcyHOS1/KjOzbzrjFgB4=;
	b=qOUhX7VJ+WCk1IXs+UaHv6VKxH7OP8fXJPNaX4ZyxNmN/W1rk15AiLSB2SwQDQafCqqW
	 3jbFiRkqPkm5Uq2eDI2xoBzveJs3YEkyMKkiXEB8uRY0u5cz2gNQtUx4pr426gwv9B70U
	 0C2n9ZcxjKiamJ4x/CdYjoL9IIuNEeWv9+mHFp93DBDQFPuzmRBsaWZSaeE8n5Q5pZHOX
	 0kIbamJeXFnUB9NS7fIQVBTaI8JbszbhLrEIT701k4A68II4dUYf9csU9MEfaj2LV0rNd
	 giBaZghr3ap4wHlNJtX/E1BE2BFipZWaWZOJ6kEzpHa9mZ7Ci9rHbza4wi23srbPggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UQjjp2r7;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5439F606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5439F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UQjjp2r7
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413997581so28320a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797290414; x=1797895214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhFERGbrtBDmmbU0nh+jNB0ZcyHOS1/KjOzbzrjFgB4=;
        b=UQjjp2r7OXXSG2OQC0/MvLSNnLbLTIaG6vnFEg60yZyxfvEKg8Dr4GYFz0qT8PyhM0
         4cMd69Df/b5hKDQxX5YVgK7CX/3Ub24Ake2TsxK6tz9nr8U52fyarrdRcDe4zRNJxDK2
         tLgXFBsonyRHD5Mxe5PBF77918axkN/FTSmJC+R8bSnbf1PCP09rLk0K8YfCJ0ECboR7
         vd45k/laePZjqQZXDWh0DgQxjViJkuBffNNosPeBdxEEjW++OOXJMTa91fbYB+HuNPne
         qhdgEF92c+lxkgQssE+y4UH+4Z1FT4WzbG4U0px418E2OC9HUqvia/JAq387grwyMOtc
         N87w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290414; x=1797895214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhFERGbrtBDmmbU0nh+jNB0ZcyHOS1/KjOzbzrjFgB4=;
        b=VZHPalGbiPMBdNrnUnYpumfemJjuKgWF+xC6ZNayLkpeDOYmnC1Lv9fvqkHHrN5mdk
         TS8/pSM6NGRDzco50j4ybDtJ/Uv12SlQW82F7NEgh84WMqAv04b/y8Nxgg571q1FFEkc
         K3MRJ2JbsuF0ie+ePWewuufaebFFTTxg11bjtD0cUyLXuegJktPfaO2om1ARnXcRKUx3
         jdv00DfyqRjHo3TFElpDspLVXT66wOIHdB+h0sv6h5temZZjUIVlCy3+fncGHnHHqesJ
         YtFxPccPvJc1IK5PydqcA2njmPTIGRCY2Ur5B00thEM6sYehq3wGJEKj5Ls2aOP9WDvn
         XFfA==
X-Forwarded-Encrypted: i=1; AL+hErFwlNy8TdTA1ULjdaQf18XeUHQzsstsEcyaWbh8UyxlyQD5E0FC6zPhkQt8lZupIY58Jz0AzzEcUm3G+5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmcUIW91y0kACFJmMXVz+x/DcaQXojhn7nU7i6elbhFTebi0M5
	oNXNj6ZGhH4OP6c+F58zgZgrgJ4sFYq/B8ViqcZcVcKi+eDC9E45X8+UhaRpA5jXVQM=
X-Gm-Gg: AZFdTZekLHqQgtKAs3TzhQiqFpYLGyKle6tVpiSjvChBZjDNMYCTeg+5/qUB37Cww/Y
	/gr9+2uiznfps1klrgWo1Al8Zf62SujCLhH9teGNz99JwXja2rsaTwJIelsr4G7XdDuiO7qcdPS
	ElauKK530Av2K53iCrAIWgpPz9K7HMHXZ7CJ0QIntDaRsEHIOdtL8PWgVHahNDfqhvzAhw0/iSr
	DnXuettaAOCbcK05pUuhs0vsJYhbFiMG6IUCXwvXPq9mi/5lamHggiO/fY5HWoYH5vly3mbWptu
	v3+1k6G6++4Yz8dGmQ8P1n1PmEBRoBlTrbonyJpm6vWWDA+Ku22cIzMP+CM5204EhOGYmNkXy4O
	W9d8WUqY5yNGmw55mcDD3ZS1SQPbJvG559ZAIIwjLdL3TE50cY4we4PnPCh/BbYlk0//28Lw6iW
	J1rexdP+bdhCgefSkLF6CRhbfPK+1WE23kkk4smsXsgDbLZnitCWXSfrfQPIs2VyLUQF8mq7waa
	WA1EAel8PHYoq74aGsUZ4fA2sPLbZp3IUzq9sW3R10zFHrf0ByxDeq4CGblo8boW2h2LZUZH9nP
	UPJrF58Xs9cOJP58XBc7i7STJSHua5AnLIbV6A7bjgiF8j3UW0ZSrQ7qhE6J1MfKdSf6Z7zwZcK
	/eaZp0N0h1axU9J5DK3cxYLmeEdyTRnKSt/YD1bNMAemurNGJ
X-Received: by 2002:a17:90b:1fc8:b0:3b3:b632:7f2b with SMTP id 98e67ed59e1d1-3b931c38be3mr383645a91.51.1797290413624;
        Mon, 14 Dec 2026 15:20:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92d29ccb7sm1426174a91.17.2026.12.14.15.20.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:20:12 -0800 (PST)
Message-ID: <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
Date: Mon, 14 Dec 2026 16:20:12 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in readv()
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org,
 linux-input@vger.kernel.org
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 3:40 PM, Jiri Kosina wrote:
> Since cdda2ee22fa5 ("HID: hidraw: convert read to read_iter"),
> hidraw_read() loops over the iovec segments and calls hidraw_read_report()
> for each.
>
> After a segment has been filled, the next call could potentially sleep
> waiting for another report, so a blocking readv() with several segments
> does not return the data it has already consumed until either more input
> arrives, the device is removed or a signal is delivered, which breaks
> userspace expectation.

I don't think that's new. Before the conversion hidraw only had
->read(), so readv() went through do_loop_readv_writev(), which calls
->read() once per segment and only stops early on a short read. Each of
those calls is a blocking read that waits for a report, so a readv()
with several segments waited for one report per segment then too. The
loop in hidraw_read() was added to keep that, it does the same thing
do_loop_readv_writev() did.

Hence I think this is a change to how readv() on hidraw has always
behaved, and not really a fix. Whether you want that change is of course
up to you, just listing what I think it does!

-- 
Jens Axboe
