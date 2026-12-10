Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865069;
	b=xaxbA+BB4BQMpAIrEsJenregMyUFNWX8GFbh73NpGjJRsRrFvdBC3wxhF+UpaNxmQajR
	 jK8d7FfHlsgTZKq4tqrjmV6OjVrxE1OB12OK8OsMhx+wnd1wlYu7HL1K3SfppZU6DSg2e
	 qaGupIqXnSXRxlJRWpL8ybsP3TLLkA+yEJUmQBM259AJ2v/Uulzs2mgqV/SI7kpK43KSz
	 1uO71D7DFqk6kO1H0zkprkOxrgixYSZVAHMor6MGDtbRoaXmAqqwUAQh7W8EXrzHgDlos
	 KVVnhGs1CAvpT69zATEjQUgZiaB7HI9/KI5DJg4ABWK9uC6XIY6hOPyeXOoriaccYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865069;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TElV4yvK5DP54p8pTJbqMyDPSzOomHL652K7RzY5OKg=;
	b=1NiTE89m3SaThK+YYoxtiqGOsfhCC2ZyP2bbFsB8h0dlBI0eZBZiXpqb7lT+nwdDwjxO
	 G4OWlj8zfhCaWXA9Qv71aQ+FhqTPdcrdqvDyVaVR5ySjJcD3aSFgx9l8aXs94wVYheP9L
	 Of7AjW47WqMg4As/qpXrHUwYaSALe2DSgBqYm01MGu2w04IFTGHmN+PyK+zfwRiAqb/ZK
	 IvifwMKkxx39neSEAuIACmgcPzFIxtJHWFrf9tst3LiCUVLjGVE6qQxzsLun7O7uQYhU8
	 P8OPAra7qD2WyceYiaOyWlgbchRmMj/VLchBWVzVYC/q5cao59PJCZpNcOVZPCmbhNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEPiWwn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C0A606A31A;
	Thu, 10 Dec 2026 01:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEPiWwn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336471F0092B;
	Thu, 10 Dec 2026 01:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796865069;
	bh=TElV4yvK5DP54p8pTJbqMyDPSzOomHL652K7RzY5OKg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UEPiWwn9prpJ93qEyy6qnQTnOjd7vz9zML3TKnWfW7m/EwQGTbY57lcHwdsJr5f/t
	 jes5GcNGNGaVe7KjXZE3569nVBKAf+mPS93iYeb2JSBoI//ve+KcUEj1TT1B6I0iKH
	 XSz3bBzFwGEdhgdPwjr1E4VlD4ZJxHPTedS/JQUZO2HNqXv2dXLbryRDGtk+G8Cpy2
	 Mu0Whp4Rd4SeM9c3HnMaysUQO/O/HDNRwNW70gfPX0sG8binuQAC/RTjm+wgOtTVKU
	 IN1F7FDYy6yBBa5WJEK7OzR/GgDMnXEUi0poPjy8+w5ahGtGbLCVY6qTYrH5YDnx0E
	 ixL6890kVjFDg==
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert
 between mW and uA
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Thu, 10 Dec 2026 01:11:07 +0000
Message-ID: <179686506770.3148.2838849342671972061@kernel.org>
In-Reply-To: <20261207-feat_tps23861-v2-2-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-2-56cd36af4767@bootlin.com>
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

- [Low] The commit message names helpers that are not in the patch.
- [Low] Baseline decision: false positive, resolved later in the series.

Pre-existing issues:
- [Medium] Baseline decision: false (pre-existing, speculative, not
  introduced by this patch).

--

net: pse-pd: Add helpers to convert between mW and uA

This commit adds two inline helpers to include/linux/pse-pd/pse.h:
pse_uA_to_mW() and pse_mW_to_uA(). The open-coded mW/uA conversions in
pse_pi_get_current_limit(), pse_pi_set_current_limit() and
pse_ethtool_set_pw_limit() now use these helpers.

> The conversion between power in mW and current in uA for a given
> voltage in uV is done several times in the PSE core and drivers.

[Severity: Low]
This isn't a bug, but this patch only converts pse_core.c.

The driver sites in si3474_pi_get_actual_pw() and
tps23881_pi_get_actual_pw() are converted by later patches in this
series:

  net: pse-pd: si3474: Use new mW/uA conversion helpers
  net: pse-pd: tps23881: Use new mW/uA conversion helpers

By the end of the series no open-coded conversion is left in
drivers/net/pse-pd/. Would it help to say in the commit message that the
drivers are converted in follow-up patches?

> Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
> conversion code.

[Severity: Low]
This isn't a bug, but the patch actually adds pse_uA_to_mW() and
pse_mW_to_uA(), not pse_to_mW() and pse_to_uA(). The commit message seems
to still use the names from before the v2 "Rename helpers" change. Could
it be updated to match?

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..864a7fdc94b21 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c

[ ... ]

> @@ -1976,12 +1965,7 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>  			       "Error reading PSE voltage");
>  		return ret;
>  	}
> -	uV = ret;
> -
> -	tmp_64 = pw_limit;
> -	tmp_64 *= 1000000000ull;
> -	/* uA = mW * 1000000000 / uV */
> -	uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
> +	uA = pse_mW_to_uA(pw_limit, ret);

[Severity: Medium]
This is a pre-existing issue, and this patch didn't introduce it. Can the
result of pse_mW_to_uA() overflow the int uA here?

pw_limit can be as large as MAX_PI_PW (99900 mW). The only voltages
rejected above are 0 and negative values. If the voltage is non-zero but
below about 46.5 mV, pw_limit * 1000000000 / uV doesn't fit in an int,
and the truncated value can be negative.

For example, tps23881_pi_get_voltage() reports voltage in steps of
TPS23881_UV_STEP (3662 uV), so raw readings from 1 to 12 fall in that
range.

The truncated uA is then passed as max_uA with min_uA = 0:

pse_ethtool_set_pw_limit()
    regulator_set_current_limit(psec->ps, 0, uA)
        regulator_check_current_limit()
            BUG_ON(*min_uA > *max_uA);

The open-coded version this replaces behaved the same way.
pse_mW_to_uA() is now a shared helper in include/linux/pse-pd/pse.h.
Would it make sense to document its valid input range, or clamp the
result?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-feat_tps23861-v2-0-56cd36af4767%40bootlin.com
