Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833994;
	b=NzrvGQ4hPdo12m1gn9LVVqjOrbIMZ+uMtt8Z80lNIs0V0DeIDXl+l4FIXP266gfFQ5Pc
	 R4Pe0r1aWnWMwedcsQqIeKYbtr38oXUQLL+9N0CGbrCx7zqjltkacSBH7e3opbW2Aqsyb
	 bdtskJEtn1V/BXUIspzlQqQF3ZldmO55Dn5HsrTF4ZTRIb/9gQnBcrNJEUrqyTbmfOPw0
	 eeuXiBVGAiyTSTqxWLyOKq3anP5R2wMFX3+6mq12JbNKk9B5qrzGHC86E+i8BpLj+la2a
	 dmJWB76uHfPm/Zv3omo1ZtxO8uh9GnyK4iaEst0h8MpYHb+mGifDZghEvhz0mt6x3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
	b=SeZmajWHCWkrJLbf+aSj8nOPcJB0CzshwclzUHd7mLWfmBRGUGPzxUdR3GXyEVVowKEL
	 iLp46wc+D2LC5kdqsx39WL7xcJ4wrK1MUbakwCgGUXgZTVWAhLECCNLlcYaXPWT6aCot4
	 CCirJ8CDZNrCUnZaTrKaEEO7QGV/G15lQNr2aM4KnjYU2gG3QCpP/+ujHJk/w9eE9g+fM
	 7uepKk46YUtlaSCsnIPDxzFHx1aEZFTCo+nN6cGNMsyvSIZusFoynhixWApLtAWmUgdfM
	 lKA616Oaygd8TwFEb+wJqhg0cAh0UwBCnQkmg0DxZ0TezhyYWHctJT8MSTML5QFzfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs5PiexJ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91861606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91861606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs5PiexJ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso6939000eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833993; x=1798438793; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
        b=bs5PiexJntE1H19GQ/dcU2EC1lBPbNIcHlgHoxla0Hg8/qJHUOWurFURrUBjR9SGmU
         b0cUeoozSv+xzezhLlM7eqAb2DsrXlOUiWeS1ibEhN8ZlI0fdtSVz+C5ZWZ6JkMW1dTv
         w8dhGJpTJrpRwJT2/bG5iPiMgR1Q+eSb1i58eqT25Ftg8iD4kAMvkQVPLldobeUFDDyC
         CR2I9Aw4weobPgzK4cpjjpiXmxFnWkbHw/lSxBtyBuuqMPPR2jHNUn+eqTxatyQAihW/
         ZqtULwyrygl2vwayi1GbAUNifJyJLtEL9ZqX3RvEaYk/NRtVmKHzgCKTqPQ3yB6t8Hzx
         YEZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833993; x=1798438793;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
        b=B32XDOv2OHHyO1te+lcnaH/CDvWFlpqlNZnsLCy7yfth8G074bTeBUsIoEGxSAfk61
         6ZNzvR7tjZw6x93RRUKIFdGlRM0owh7HGlv+4Rj9wHFNUH8NWtka8npcm3j0TAXUhzbk
         eNEprSnulMk77x3AfynY3JccEGZi1XbNZN1jgE1B3lMJ7OwLHnTSzSIJiqDjCGfrrZaX
         GIX17pygHGDRmWfcTfzkVilQyxivxsZWpu0oH7P74YJDMz2AW/gFICMA2cTr6coVuavG
         8XUDCrZXdGpNHwmiRwoIaAwdtKz9rqFn+XzURFhfH2sll2vT/Tg4ph/yP/Tr+FYbZOGM
         RWeA==
X-Forwarded-Encrypted: i=1; AL+hErHB/M6Zty5fvv0BSYDms0XJtpFS7a6QzccGbp3z37/lFDTzP/uieXARr8NuIWWxOlocFPJDBFY7Af/VPGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc8qvSo/cOcgfXEs+9dIWcv5IXxdVjjdIndlVUNs6Dnj7Cus9p
	yaSmfa8qt+qhAm1s+AxnT3Rr0e5sI2nDpmSHXmbDBj2/PalktOOxGH4o
X-Gm-Gg: AZFdTZfcXwNsGfAicSDn6VCPBSaJKERHhhIZuc2kYkiId94535vZb/9MloXXTxOz+0y
	3xvTneiSDS14CoWwWy3nBaQjoov9EO6E/TKDATEh0BUioLQo3QjNqgb3rj3j6vyX3HiF17Blh84
	E3XORUaMQ5HU8QHwQzJ4x1Eg2X92xrekkErNnpmiTnBYx0IrMJac+9MGlL+LZBcrMFP+Ym1oZaG
	gChsue2WoJjwYXt6rVtz34y23kXN+1o5xHXto92cagpSVXoby2Qpqo3XA9eiRP9bWw5bO7oZi7T
	RaoejwLf1LPaWVXxy2n5txT7NHgNiz5R1Il9wqlizX8+OzTHA2TD8OTFmO03b4ntqaoes2oL2ib
	v0voFPcj4ctBWAdFQxBSrkGjJB/xNRugxmz40LenygBEqp5MbEX3JLxAErH5vMqfTXK9tle6nIp
	u3YMlqKQxmh4dqhUAmfIZfDPd0n0qcallPhc9z50I8X1BRHxJGl4kiLnYqcxSf5FNONZ1B7+Ugh
	KJH5bIIK7LJHxMEf4IGF6FwfZtN2xCMWM+f1V17SI3EVQZDzZbPGCWjo7C++YT0J62wYeGxaSN3
	ABxegCkoC2j6cJ1/75Vq+yvblmDYnbEgdmssiFBD0lgc7oGw7+/NyKa71G9BU6xk9W4edG73Mp8
	JUPHkBqdslU22pms=
X-Received: by 2002:a05:7301:2f9b:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a9a4dbeaamr8647805eec.20.1797833992781;
        Sun, 20 Dec 2026 22:19:52 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm21865687eec.29.2026.12.20.22.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:19:52 -0800 (PST)
Date: Sun, 20 Dec 2026 22:19:51 -0800
Message-ID: <b17a6e1733d76f26e8e47b4ca2dc4704@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 8/9] reset: core: use gpio_device_find_by_reference() for reset-gpios
In-Reply-To: <20261220101410.70485-9-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-9-cyan2254650260@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 20, 2026 at 06:14:09PM +0800, Pufan Jin wrote:
> -	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
>  	parent = gpio_device_to_device(gdev);
> +	bank_id = gpio_device_get_bank_id(gdev);
> +	if (bank_id >= 0)
> +		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, bank_id,
> +						   offset, lflags);
> +	else
> +		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, offset,
> +						   lflags);
> +
>  	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
> -	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
> +	properties[prop++] = PROPERTY_ENTRY_REF("reset-gpios", &gpio_ref);

With a gpio_device_init_swnode_ref() helper as suggested on patch 2,
this collapses to a single call and reset/core.c does not need to know
about bank IDs or parent->fwnode.

Thanks.

-- 
Dmitry
