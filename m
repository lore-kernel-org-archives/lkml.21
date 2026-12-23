Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999061;
	b=U6o913aViuIx8VB/i1U98qryU1S8TsnMcD63InaTl/EgmRLIhXuQ3wypY3t86akKlKdv
	 HTMV4nKKyzOsJ4nHvsjQ817RRtC8+5gxFvd30lwsTSIS/p562Zx5u4r5vv85Ba4uhnvZr
	 SzdayeoxLxtgtj1bm9CbqNHYcWw8VHVk4DvmWm+2eth7kxVnEJ+mPg54mY6EWDrUQ4D/Y
	 aSvUfayEMj5opHiKNNEPIoC2wNjHq6iBauEi/br/+p8192ZrfmE2CzX4Q568dD7RSENNU
	 dvWp2Bu/dv5E0YJ2jalh+4LMYdGgpYbhw1k+6CfjEmdQ19ZDHiiq2s8InzTZqetccxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999061;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=R2j5PFMLg2dlSPAswWKczpvO/yIBBT9QaHAXK4bBkrY=;
	b=rjhSYthLRKg+VYQd+zq90FyyJFNB4fhySTvI2vlzxSRU6X5R7pEG8ZYWz6e4ZDt55GDZ
	 yp3MTem8m6wAWy2SoM7NgOauyntztDTrEa+HhUA12/hgShtVdwoAWbtxwsTVCLcEoD/KG
	 hQP0Ea8Rb7X1NZu36yiQEFg8mMZLtVEdx1zmJ7Xvq4Ayu+O1B1ql54xpf14Vpi32RoNyz
	 srjEZHVzLPBLob0r1lVdN7LHnJPZyr5SUmwZ5nyDzrL4t/Pg0YefJ4TrR2JoyzHH3At3i
	 mA/e9yf4PT+8Dnx5t4AAjgwsJ8a2ptj8erWfkX6KZlD7kYiH5Fhd5Ow5+kb4f+T06iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqyUPM7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4F7606A33A;
	Wed, 23 Dec 2026 04:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqyUPM7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828A81F000DB;
	Wed, 23 Dec 2026 04:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999061;
	bh=R2j5PFMLg2dlSPAswWKczpvO/yIBBT9QaHAXK4bBkrY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NqyUPM7xzxFyYEm0yZVVl31oSgmOrhmSNYp5X6wj/M9PDviNeceAUdRDGLmao6aQT
	 zdX3OpO66NfZ6nxVv5oBnOS8dnM39X1C+IEA+1vJGrlDZxp/DhZC+iSpjcsZ7OYoHF
	 34h2eWF/HnM4cwB14HqUgHrBCHCgOu7qENds6gEu+RBl/TwMg065c3ONb6SlqwfPAd
	 6iMIillB5QKHYuigijwEs6a94+q5PiZzfI9lnO3HuW/si1kG5Yisx3vMyGoGLVWoei
	 P4SRi5dgVk0EB6F34PYdyc3kBD7n1bhemdVt63e4uXAzTuXrsPWWQAOfXt7Q7faxrm
	 j2yFkqRomQaWA==
Subject: Re: [PATCH net-next v19 05/13] dpll: sit9531x: read DPLL types and
 pin properties from system firmware
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 willemb@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 donald.hunter@gmail.com, lgirdwood@gmail.com, broonie@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 04:10:59 +0000
Message-ID: <179799905907.179043.13154317972336347016@kernel.org>
In-Reply-To: <20261218225925.63198-6-arouhi@sitime.com>
References: <20261218225925.63198-6-arouhi@sitime.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The binding and the driver disagree on 0 Hz input rates.

--

dpll: sit9531x: read DPLL types and pin properties from system firmware

The patch adds prop.c, which reads the DPLL type of each PLL and, for each
pin, the label, connection type and supported frequencies from the
firmware node. Pins that the firmware node does not describe get default
values. An output with no supported-frequencies-hz is given the output
rates from the datasheet.

> diff --git a/drivers/dpll/sit9531x/prop.c b/drivers/dpll/sit9531x/prop.c
> new file mode 100644
> index 0000000000000..95919fce5b66a
> --- /dev/null
> +++ b/drivers/dpll/sit9531x/prop.c
> @@ -0,0 +1,354 @@

[ ... ]

> +	/* The binding gives an input one rate; it seeds the input's rate */
> +	if (num_freqs > 0 && dir == DPLL_PIN_DIRECTION_INPUT && !xo)
> +		curr_freq = freqs[0];
> +
> +skip_fwnode_props:
> +	if (sync_in || sync_out)
> +		return props;
> +
> +	/* A rate written as a 64-bit cell reads as 0, then the rate */
> +	for (i = 0; i < num_freqs; i++) {
> +		if (!freqs[i]) {
> +			rc = -EINVAL;
> +			dev_err(sitdev->dev,
> +				"malformed supported-frequencies-hz for %s: 0 Hz\n",
> +				props->package_label);
> +			goto err_alloc_ranges;
> +		}
> +	}

[Severity: Low]
Do the binding and the driver agree on a 0 Hz input rate?

In sit9531x_pin_props_get(), this loop rejects a 0 entry for input pins as
well as output pins, and returns ERR_PTR(-EINVAL).

In sitime,sit95316.yaml, the input-pins schema only limits the item count:

          supported-frequencies-hz:
            maxItems: 1

The output-pins schema also sets a minimum:

          supported-frequencies-hz:
            items:
              minimum: 1

dpll-pin.yaml adds no constraint of its own. So an input node with
supported-frequencies-hz = <0> passes dt_binding_check and dtbs_check.

Later in the series, that input makes sit9531x_dpll_pin_register() return
PTR_ERR(props), and sit9531x_dpll_pins_register() then takes its error
path. A device tree the schema accepts would therefore fail pin
registration.

I checked the end of the series: the input-pins schema still has only
maxItems: 1, and the driver still rejects 0. Would it make sense to add
items: minimum: 1 under input-pins as well? The other option is for the
driver to treat a 0 on an input the same as a missing property.

> +
> +	/*
> +	 * An output with no listed rates gets the output rates of the
> +	 * datasheet; the XO gets its one rate.
> +	 */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
