Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416697;
	b=zt/5jUei6llO/E1oQmbVuM4mTAQp63Ln08Id/SWirMDGo+RdzOOwVcOdEDwC9YqaQ4jo
	 O+lP6/Ycgm6ekx3JA/3z6WqGtCFcBFpKN0Li7Xly3JCLZvnhxNWXnUGGHwo5sUHDK9Gk/
	 je6F1YBLBJ1xQYOlckL9V/uFXktJ/r1qeyl+XeAlj0V2z8qFUctEZ1qH+ocx4l6NAxtf0
	 m8EuS58qwnupuuVBmKX9bj/gUr+oNrCUiiuDrVXIEGqzqu3iESqPBzJbms8GIQ5T2l1sa
	 ddgDgVFQQglAoiWgpa9oS09bCQOGi2SpYIVbSUkK6b/wY/zkX1V3jTCY9aJ5ndFFbvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416697;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7jXzoLt7zxEdqvUBPpztxSiwG+xN4Dg53gS070g0Tkw=;
	b=W02V2h0tRScXwe6/mZ2Irunap4qDCc64oAYMxt/jyMiL+6YvyaUFTQW/DNkmxAPEFoSa
	 Us47mK155QaHEAMgYc6sj97MD++lh01EZe/IcAWBnf1NrEYL8A9eSMhLwLflLjZ0odxzR
	 NisHN2IfAasKOQjAIVidMSY++sEo1SPTd8Q0MTQCX2GfRcso6Q7/Or/LYHnTputu8UpcD
	 5nqP0HigtUma8hENMQFM0OnWCFXLXy8E2lpu/3OXQkn6cwSsx4BZ3TJfbHWSf/deDxxOA
	 bGkUqlJwrbicEyah1n8/n750mxnA3tXy5Eg0FUGnd9kgt9veB6Se3h5II2/KbS/8GAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVoMJLjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140A2606A31F;
	Wed, 16 Dec 2026 10:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVoMJLjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC18E1F01568;
	Wed, 16 Dec 2026 10:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416696;
	bh=7jXzoLt7zxEdqvUBPpztxSiwG+xN4Dg53gS070g0Tkw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OVoMJLjvRxRdjdmk27mh/73vXRnUHwMPSdPLC7dLhzOTlEyXe+BWAb7xrRdEPYsXo
	 szBaZCs94vjOdJh/IAXrnD0RC3b71Xu5EBhydUIqADmy3uxSrhgnhREV7Dia+dQKL8
	 rnIZqDX8fkWXiZ0gmUf5eFPuTIV7HGC9d8bD5ghpGIP3hRmOiWeWk3up5D2kGv64yV
	 2jkuSOc+K01KR0aXESrl6qvDBH8QgzcDS9szsBoY96IjrlEck2ljE0q/pCMTOjZ8uC
	 SisxCL+36WSb13HWv5C8BqMNg7BANMNV0Q+PnZCyW4jziDyt3kXgb8TUEkmzcxR/5B
	 I3naa11icZPxw==
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Wed, 16 Dec 2026 10:24:55 +0000
Message-ID: <179741669528.3136.458640254731130167@kernel.org>
In-Reply-To: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new 'ret < MIN_PI_UV' checks (MIN_PI_UV = 44000000 uV,
  include/linux/pse-pd/pse.h:20) are about 1000x stricter than the…
- [Medium] net: pse-pd: unratelimited dev_err() in
  pse_pi_get_current_limit()
- [Low] The commit message names the wrong overflow sites.

--

net: pse-pd: Add a voltage check to avoid integer overflow

This patch adds a MIN_PI_UV (44 V) lower bound on the PI voltage read in
pse_pi_get_current_limit(), pse_pi_set_current_limit() and
pse_ethtool_set_pw_limit(). Readings below the bound return -ERANGE. The
goal is to avoid an int overflow when mW is converted to uA at very low
voltages.

Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@kernel.org/

> The calculation of uA in pse_pi_get/set_current_limit() can overflow an
> int if the power is at its maximum of 99900 mW and the voltage is below
> 46.5 mV.

[Severity: Low]
Are these the right functions to name here?

pse_pi_set_current_limit() does not calculate uA. It calculates mW from
max_uA:

	tmp_64 = ret;
	tmp_64 *= max_uA;
	/* mW = uA * uV / 1000000000 */
	mW = DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);

Earlier in the same function, max_uA is capped at MAX_PI_CURRENT. A low
voltage only makes the result smaller, so this path cannot overflow.

Two places calculate uA = mW * 1000000000 / uV:
pse_pi_get_current_limit() and pse_ethtool_set_pw_limit().

pse_ethtool_set_pw_limit() is reached from ethtool netlink with pw_limit
capped at MAX_PI_PW (99900 mW). That matches the numbers in the message,
but the function is not mentioned.

Could the commit message name pse_pi_get_current_limit() and
pse_ethtool_set_pw_limit() as the overflow sites? It could then describe
the new check in pse_pi_set_current_limit() as something other than an
overflow fix.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..515a0e0026cb9 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c

[ ... ]

> @@ -1976,6 +1986,10 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>  			       "Error reading PSE voltage");
>  		return ret;
>  	}
> +	if (ret < MIN_PI_UV) {
> +		NL_SET_ERR_MSG(extack, "Voltage too low");
> +		return -ERANGE;
> +	}
>  	uV = ret;
>  
>  	tmp_64 = pw_limit;

[Severity: Medium]
Can this message be triggered at will by an unprivileged user?

pse_pi_ops always sets .get_current_limit, so the regulator core
exposes the microamps attribute for every PI regulator. That attribute
is DEVICE_ATTR_RO(microamps), mode 0444. microamps_show() calls
_regulator_get_current_limit(), which ends up in
pse_pi_get_current_limit().

With this patch, every read with a non-zero voltage below MIN_PI_UV
logs "Voltage too low" through dev_err(). As noted above, pd692x0 and
si3474 report a per-port measurement. An idle, discharging or
classifying port can stay in that range for a long time. A loop
reading /sys/class/regulator/regulator.N/microamps would then flood
dmesg and the journal, limited only by the speed of the controller
bus.

The existing "Voltage null" dev_err() already behaves this way for
0 V readings. The new check widens that from a single value to almost
the whole range below 44 V.

-ERANGE is already returned to the caller. Would dev_err_ratelimited()
or dev_dbg() be enough here? The same question applies to the copy in
pse_pi_set_current_limit(), although that path cannot be reached from
the read-only sysfs attribute.

[Severity: Medium]
Is 44 V the right bound for this check? The uA overflow only happens
below about 46.5 mV. With MIN_PI_UV set to 44000000, every non-zero
reading below 44 V now gets -ERANGE. That applies here, in
pse_pi_get_current_limit() and in pse_pi_set_current_limit().

Several pi_get_voltage() implementations return a per-port measurement
rather than the supply rail.

pd692x0_pi_get_voltage() returns the PD692X0_MSG_GET_PORT_MEAS value in
0.1 V units. It has no fallback for idle ports.

rtpse_mcu_port_get_voltage() falls back to the 54 V nominal rail only
when the reading is exactly 0 V:

	 * Idle ports measure 0V, which the core rejects when turning a power
	 * limit into a current limit. Fall back to the nominal rail so a limit
	 * can be set before a PD is attached.
	 */
	if (!uV)
		return RTPSE_MCU_PSE_VOLTAGE_UV;

si3474_pi_get_voltage() returns the voltage of the first enabled
channel. Only tps23881 reads the VPWR input rail.

A port can read non-zero but below 44 V, for example during detection or
classification, during inrush, or while it is still discharging. In that
case, does the ethtool c33 power limit set now fail here, before
pse_pi_update_pw_budget() and regulator_set_current_limit() run? That
would leave the limit unprogrammed.

For realtek-pse-mcu, such a reading also skips the 0 V fallback above.
That seems to go against the driver's stated intent to allow setting a
limit before a PD is attached.

The regulator current limit get and set paths would also return -ERANGE
and log "Voltage too low" for readings that used to give a valid value.
The get path is reachable through the sysfs microamps attribute.

On the get path, the newly failing range is roughly 46.5 mV to 44 V. The
set path was already limited by the MAX_PI_CURRENT check. There the new
range is, for example, about 8 V to 44 V for a 15.4 W limit.

The set path reads the voltage twice, once here and again in
pse_pi_set_current_limit(). That may be a reason to require a sane
operating voltage. If that is the intent, could the commit message
describe this as a new minimum voltage policy? It could also mention the
effect on drivers that report per-port voltages.

Otherwise, could the bound be sized to the arithmetic limit, or could a
nominal rail fallback be used?

Later patches in this series move the conversions into pse_mW_to_uA()
and pse_uA_to_mW(), but they leave the three MIN_PI_UV checks unchanged.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-feat_tps23861-v3-0-a6c9edeaf9e8%40bootlin.com
