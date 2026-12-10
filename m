Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912087;
	b=p3pW3H+Qam7hx6oYlmKsCVy9QcxmUxmQpE7r2DlS6N+vfHBJYZIYnUHASedo8EH+L1r3
	 u6Okw9BLwjR6oACjzygtiH8y1qWYWw6It1Uc71TuHimL0gZNBw9jZV8+aC21mFWJPyevQ
	 8rDWs6V2nCtKdyd1I0brQHGZpPlb5zfv78+SM8BiDSSQCr0Iyyxdb3LHCQeQixE/rIh/O
	 O+XcOun7Ih1uCgX7pV4mmnqdEStWRFtsPjRO1GfYkvQrA5wBR1UTAiGZMoCUQ7BdZbE4U
	 t/P83pGpulI+GkM/JLwRgFcNCWOM/+iCfOPD5FSWDtes9mqzH05lMoVg0GwZWRH8ThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912087;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FbWW2KpXjvL+RF4tcIFLro24l0cj6NaqervsU5TcjdE=;
	b=TzIAdjX1hMYnZqtfqX1Hyipy6+kEAkbHRh4+gHVhne101kYoe7DjkTbxpIk8GpcB3NZJ
	 l9lYpHRPDO4f2gt7Lm4xQ3VvTXNwazeoehPyrmn5enmKxKhYT5knBF1AlFXMHJF8NZRf9
	 OQcOK4xclFVjhMov+YGrgoYclPwUoDt4fxnEgyXFTuNsfy8H0omfEADA0aQHBeT8VIDrM
	 7Z7ZmOcgJO8T4g6lmWcgfKDVRKWn1HqT6XU8Z2QTWHVY0RhwwkPpG0FJ/FHB5aXX7V8OZ
	 uaE4QtubCZaC3U33E8qFI+/igAbyf1ONpVpDjyK7vaKuvqQ4u6Q5vkTGjsPHk8kSYFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yWejSjfu;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D630606A32E;
	Thu, 10 Dec 2026 14:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D630606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yWejSjfu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5B5E41A1A13;
	Thu, 10 Dec 2026 14:14:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2CBCC604ED;
	Thu, 10 Dec 2026 14:14:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7780111ED125A;
	Thu, 10 Dec 2026 15:14:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796912083; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=FbWW2KpXjvL+RF4tcIFLro24l0cj6NaqervsU5TcjdE=;
	b=yWejSjfuSAbxTdeW/sLhEQ4bA7fiHUkdtV6L+gBZstUlB0gLsy5lnnH3Zr/opoRcG6xSZj
	BJXaqE3i7Jlbykeddulx/ncb2OneaO0WIxKXodBQ88HgoR7u8dwVv3q1FinF0GErM1dvzK
	HGwngXOBtm5c4uRNEmqpIVOY+5Lthk3akw2lENY0sSKrBdAVToO6rkbpHok3LEd00Klgtj
	QQiM2tWSI6GVcBaGiRXT9nUko5cTITThJDWlAnDmW+kGFzngp0SvLRIzVs3hae5mmt0xEC
	yx2RP1skDeLYZ0KlPCjG3f66Tf6Mwl1b/0oAPm0ryFSZtFDXQvVDaY9mfWfvNQ==
Message-ID: <11b112a8-eb8f-4e6e-a1c0-ca4cafc2297d@bootlin.com>
Date: Thu, 10 Dec 2026 15:14:36 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert
 between mW and uA
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261207-feat_tps23861-v2-2-56cd36af4767@bootlin.com>
 <179686506770.3148.2838849342671972061@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179686506770.3148.2838849342671972061@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/10/26 02:11, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The commit message names helpers that are not in the patch.
> - [Low] Baseline decision: false positive, resolved later in the series.
> 
> Pre-existing issues:
> - [Medium] Baseline decision: false (pre-existing, speculative, not
>    introduced by this patch).
> 
> --
> 
> net: pse-pd: Add helpers to convert between mW and uA
> 
> This commit adds two inline helpers to include/linux/pse-pd/pse.h:
> pse_uA_to_mW() and pse_mW_to_uA(). The open-coded mW/uA conversions in
> pse_pi_get_current_limit(), pse_pi_set_current_limit() and
> pse_ethtool_set_pw_limit() now use these helpers.
> 
>> The conversion between power in mW and current in uA for a given
>> voltage in uV is done several times in the PSE core and drivers.
> 
> [Severity: Low]
> This isn't a bug, but this patch only converts pse_core.c.
> 
> The driver sites in si3474_pi_get_actual_pw() and
> tps23881_pi_get_actual_pw() are converted by later patches in this
> series:
> 
>    net: pse-pd: si3474: Use new mW/uA conversion helpers
>    net: pse-pd: tps23881: Use new mW/uA conversion helpers
> 
> By the end of the series no open-coded conversion is left in
> drivers/net/pse-pd/. Would it help to say in the commit message that the
> drivers are converted in follow-up patches?
> 
>> Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
>> conversion code.
> 
> [Severity: Low]
> This isn't a bug, but the patch actually adds pse_uA_to_mW() and
> pse_mW_to_uA(), not pse_to_mW() and pse_to_uA(). The commit message seems
> to still use the names from before the v2 "Rename helpers" change. Could
> it be updated to match?

Yes will fix it.

>> -	tmp_64 = pw_limit;
>> -	tmp_64 *= 1000000000ull;
>> -	/* uA = mW * 1000000000 / uV */
>> -	uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
>> +	uA = pse_mW_to_uA(pw_limit, ret);
> 
> [Severity: Medium]
> This is a pre-existing issue, and this patch didn't introduce it. Can the
> result of pse_mW_to_uA() overflow the int uA here?
> 
> pw_limit can be as large as MAX_PI_PW (99900 mW). The only voltages
> rejected above are 0 and negative values. If the voltage is non-zero but
> below about 46.5 mV, pw_limit * 1000000000 / uV doesn't fit in an int,
> and the truncated value can be negative.
> 
> For example, tps23881_pi_get_voltage() reports voltage in steps of
> TPS23881_UV_STEP (3662 uV), so raw readings from 1 to 12 fall in that
> range.

The voltage can't be lower than 44V according to the standard. If it's 
lower than that it shouldn't be able to function properly.
I will add a check on the voltage read by the pi_get_voltage ops in the 
core to prevent such overflow case. I thinks this a theoretical bug.

Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

