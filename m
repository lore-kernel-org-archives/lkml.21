Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728194;
	b=gduJFyK+Ycm1nq1kRLvXpmY5/RPc0wUeA4+2a19xkERr+73h5olJG2Mu399hGCZhXiVz
	 BuZ90Cn0+SL5HSahJqsRqjcORQwEyBxdbSNbm8lCCUl3pTPXheUdp0+G8CWFCqgWpxGEy
	 PzvTR6qGatjXCkdQ9ovFGl7lSN0VwbMHs8J+vdFEdiPAJlQnmFpwk8sMn3EJ+Ey5WaPHr
	 eu5lXxFiWXWlMYliSjGoa3biDc8Z54DMRlkpCCSDPio2Y/2lwjRiqSQWWEqbYtlrkHsYg
	 ErCXTTW2VvJGbL2TJNeI63UWvhl1/mZ7HNwO09gtXs9yxTqQSiEDGVpojkajx8nZ1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728194;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ul7hnHOlv32GOBPYESmZdCN0jPTORDbwOuIo0HQA0QY=;
	b=cuAl/XGWyus28/JyIIExDKM9mAyY5P3XeT6sl50txWryX799ZB1tA8eSi0eULsCykFF3
	 BMFuzEXLC2b6+2Yy90CVtCHkGjaNthvdp7d3Gs9TYY07x/Ghfll6LN7ja2S5piXRQ+MiP
	 1Pspp3pqictELIY2+/r7xM0xtKqIITLw5zMrN1B+58azCHWQr+WecPHOA3Uh+oOTxjweT
	 6IDveRmVISGpoKh33UKPw/QYr8tmKcaJ1e8BMCfeZlQ1DNaGhh0qCK18hBKh4GAtM6x7+
	 a2qMOraOUelFjCyboUnYvBWfLAF1Cv8RauQOc3dVoHDdhjVvelFAk3zrvRuXAxFSdIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+ULD2cW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CADA606A332;
	Sun, 20 Dec 2026 00:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+ULD2cW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31511F000D9;
	Sun, 20 Dec 2026 00:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728193;
	bh=ul7hnHOlv32GOBPYESmZdCN0jPTORDbwOuIo0HQA0QY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C+ULD2cWBShTeE4lEWeCEKjHFaZy8I1enHE+2lDTZ6HbkjsdDl7w7Yvhl0snROipA
	 G7J1Iq3XIYUKbk+IFykj4PZxbtr6YhXTnibsxaRIwlRIUqEfIj/RNKIZk75RORzA4r
	 4NfvxQGZThDxIO5NtgEyG9eQBr3bfh8adbFKqGQ8O+bgIPXANpgIOt3otsGLSb9JfK
	 rUjG+CDQ+2J69rt0N4kAh2vQCnAdcnTOG9lhCn3msMduX9Vdw1X+Gon/2wD4mA5uKp
	 ywErXh6yyd+Bjdx/0aMdJHdSJIuHWZeAtwlQkugUtdf4uH/dJYL4S/15pLe1DskEc8
	 zk1tSV+wEzBhQ==
Subject: Re: [PATCH net-next v4 2/9] net: pse-pd: Add helpers to convert
 between mW and uA
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:32 +0000
Message-ID: <179772819257.3147.4132858982409178752@kernel.org>
In-Reply-To: <20261218-feat_tps23861-v4-2-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-2-932bd38b723d@bootlin.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit is described as a refactor.
- [Low] The kernel-doc for pse_mW_to_uA() in include/linux/pse-pd/pse.h
  says only "Return: the current in uA".

--

net: pse-pd: Add helpers to convert between mW and uA

This commit adds the pse_uA_to_mW() and pse_mW_to_uA() helpers. They
replace the open-coded power/current conversions in the PSE core. The
commit also saturates the result of pse_mW_to_uA() to INT_MAX, which
avoids an integer overflow when the voltage reading is very low.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..2987267f06bc8 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c

[ ... ]

> @@ -1976,12 +1965,8 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>  			       "Error reading PSE voltage");
>  		return ret;
>  	}
> -	uV = ret;
>  
> -	tmp_64 = pw_limit;
> -	tmp_64 *= 1000000000ull;
> -	/* uA = mW * 1000000000 / uV */
> -	uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
> +	uA = pse_mW_to_uA(pw_limit, ret);

[Severity: Medium]
Should the saturation part of this change be a separate fix with a Fixes:
tag?

The commit message only says the saturation is there "to avoid a possible
integer overflow when the voltage read is very low". The old code looks
like it could crash the kernel from an ethtool netlink request.

pw_limit can be as large as MAX_PI_PW (99900 mW), and the old code only
rejected uV == 0 and uV < 0. A positive voltage reading below about
46.5 mV pushes the result above INT_MAX. For example, pw_limit = 99900
and uV = 30000 gives about 3.33e9, which truncates to about -9.65e8 in
the int uA. A reading like that is possible with tps23881, where
tps23881_pi_get_voltage() returns (reg & 0x3fff) * TPS23881_UV_STEP.

If the PI is not under software power control, pse_pi_update_pw_budget()
does not fail, and the value reaches the regulator core:

ETHTOOL_MSG_PSE_SET
  pse_ethtool_set_pw_limit()
    regulator_set_current_limit(psec->ps, 0, uA)
      regulator_check_current_limit()

drivers/regulator/core.c:regulator_check_current_limit() {
	BUG_ON(*min_uA > *max_uA);
	...
}

With min_uA = 0 and a negative max_uA, wouldn't this hit the BUG_ON?

Other low voltages can wrap to a small positive value below
MAX_PI_CURRENT. A bogus limit is then programmed and the call reports
success.

The new pse_mW_to_uA() clamps to INT_MAX, and pse_pi_set_current_limit()
rejects that with -ERANGE, so this patch does close the path. But the
patch is presented as a refactor, so stable kernels won't pick up the
fix.

Would it make sense to split this out, mention the BUG_ON in the commit
message, and add:

Fixes: 4a83abcef5f4 ("net: pse-pd: Add new power limit get and set c33 features")

> diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
> index 17738ffcd224f..d2cac6dd0d04e 100644
> --- a/include/linux/pse-pd/pse.h
> +++ b/include/linux/pse-pd/pse.h

[ ... ]

> +/**
> + * pse_mW_to_uA - Convert power and voltage to current in microamps
> + * @mW: power in milliwatts
> + * @uV: voltage in microvolts
> + *
> + * Return: the current in uA
> + */
> +static inline int pse_mW_to_uA(int mW, int uV)
> +{
> +	s64 tmp_64;
> +
> +	if (uV <= 0)
> +		return INT_MAX;
> +
> +	tmp_64 = mW;
> +	tmp_64 *= 1000000000ull;
> +	/* uA = mW * 1000000000 / uV */
> +	return min_t(s64, DIV_ROUND_CLOSEST_ULL(tmp_64, uV), INT_MAX);
> +}

[Severity: Low]
The kernel-doc says only "Return: the current in uA". The helper also
returns INT_MAX for an invalid voltage (uV <= 0), and it silently clamps
any overflowing result to INT_MAX. Could the kernel-doc state the uV > 0
precondition and the INT_MAX saturation?

pse_pi_get_current_limit() returns this value unchanged as the regulator
get_current_limit result:

	ret = pse_mW_to_uA(mW, ret);

With a small positive voltage, the regulator core can then report a
limit of INT_MAX uA (about 2147 A). That is far above MAX_PI_CURRENT
(1920000 uA), which pse_pi_set_current_limit() enforces with -ERANGE. So
a get can report a value that a set would reject.

All current callers check for uV == 0 and uV < 0 before calling, so only
future callers can reach the uV <= 0 branch. Would it be better to
return an error here, or to clamp to MAX_PI_CURRENT?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-feat_tps23861-v4-0-932bd38b723d%40bootlin.com
