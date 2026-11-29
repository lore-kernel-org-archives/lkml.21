Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795913004;
	b=D1e3yNISpEK3+xIHTlNdiaUGixlKcb5JKYVm60i2td7vAIL95wgLN5+JAhiWjY3RAKPv
	 LYirzPfzv+39FSuhxpxjTVG5pZMsFosOfY8AM7BYSomHiofGd30AV8Rb+PkSJtVnHTgzl
	 h3qgp56PNWD+QA1aEbxcrqCF7XO+oVKXVR5Xh2B+KsvM8uIAcRbK0iVLfXyuFLh5p6ZAv
	 E5maaXLKINGteuJbgKMlXFP4QxsMSjUcacESVhQZOqFZckgeWs5h4/5vq3NFbzYOaLc0Y
	 LCOB7tw4lZKepshf1mhc/aRGmCsvBBcVhJmz9s82QwxH699TPprehBEnerX2jULBKnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795913004;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Gz/WwJ7COwyssmZSD4DmbrX1s1L1lhqaF447oGt5WYc=;
	b=JKZd3VdUe3B0EUv66Z4RjSpbElyjYkZuNjwhVz2FrIFXC5bB47wIPtKGuEJ6UUI6sfY8
	 x/xWF99Yf/oAqLeJltVTVyq0bSYaq3d1ggOJhG+LJD//g0yhIgZ44ZR6cBBT1LO9zE/t4
	 Gjd6A9Wb8A8LyTZt/ZRkxxxVnMS1dS4NwrkTRVYfK1d8BlKXPajTjxUxGFbVOC8Waf8uC
	 oIiBm4x989hxJm4uGlR8jpxj9ussqaZpB4OT6OxUNq3DO6+UVaBkLcvBAVBXo4E341574
	 eTWUflhL0FmPnSu3pLoiJpCcX95jKoRW0lz54ssirKOWqQW9Z8qpLIMukvqJG1WqTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfOhMB9u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABFF606A31C;
	Sun, 29 Nov 2026 00:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfOhMB9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7551F00897;
	Sun, 29 Nov 2026 00:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795913004;
	bh=Gz/WwJ7COwyssmZSD4DmbrX1s1L1lhqaF447oGt5WYc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mfOhMB9uNq1tWS/x7aH89Z4BDUH2AoNzpQOaZDMJgVn4GHj9QE6f/0Gm5H4x8SVBg
	 Q6eYPBtGqC5cgCVfaMsQH8nidRf5+zIvO3XdR0mdtEzKRbcTgsBW6Vi+FF/HyNPizV
	 c/mmkv1kFMVk+N3hE4mPydSPhef33jbNna5VAwvww1GhjVUSe+n/hTFW3/59XeDTXz
	 CEfmaarHSNd9OXU7qk3f8Fk1srHSyGjdZ+8PES4fpLi0kYz+zxvV/AaLLYlh68CwBi
	 aumnLpqrSA1iMq+qlMPMx/j4l6CjXRpvRfmzjdaPHINncqq7N4socLqFdxNwzK+6CB
	 S9EQL3Ol0VfdA==
Subject: Re: [PATCH net-next 2/3] net: ipa: add IPA v4.1 register definitions
From: netdev-bot+sashiko@kernel.org
To: robertijtsma@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, elder@kernel.org, linux-arm-msm@vger.kernel.org,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 29 Nov 2026 00:43:22 +0000
Message-ID: <179591300298.3135.15100657932490371907@kernel.org>
In-Reply-To: <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com>
References: <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com>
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

- [Medium] The new IPA v4.1 table in drivers/net/ipa/reg/ipa_reg-v4.1.c
  (line 182) puts IDLE_INDICATION_CFG at 0x00000220.
- [Low] In drivers/net/ipa/reg/ipa_reg-v4.1.c, reg_ipa_tx_cfg_fmask
  (lines 156-157) defines SSPND_PA_NO_START_STATE = BIT(18) and…

--

net: ipa: add IPA v4.1 register definitions

This commit adds an IPA v4.1 register table (ipa_regs_v4_1) and maps
IPA_VERSION_4_1 to gsi_regs_v4_0. This lets the Qualcomm IPA driver
drive SC8180X IPA v4.1 hardware.

> diff --git a/drivers/net/ipa/reg/ipa_reg-v4.1.c b/drivers/net/ipa/reg/ipa_reg-v4.1.c
> new file mode 100644
> index 0000000000000..75f47b2f1a474
> --- /dev/null
> +++ b/drivers/net/ipa/reg/ipa_reg-v4.1.c
> @@ -0,0 +1,475 @@

[ ... ]

> +static const u32 reg_ipa_tx_cfg_fmask[] = {
> +						/* Bits 0-1 reserved */
> +	[PREFETCH_ALMOST_EMPTY_SIZE_TX0]		= GENMASK(5, 2),
> +	[DMAW_SCND_OUTSD_PRED_THRESHOLD]		= GENMASK(9, 6),
> +	[DMAW_SCND_OUTSD_PRED_EN]			= BIT(10),
> +	[DMAW_MAX_BEATS_256_DIS]			= BIT(11),
> +	[PA_MASK_EN]					= BIT(12),
> +	[PREFETCH_ALMOST_EMPTY_SIZE_TX1]		= GENMASK(16, 13),
> +						/* Bit 17 reserved */
> +	[SSPND_PA_NO_START_STATE]			= BIT(18),
> +	[SSPND_PA_NO_BQ_STATE]				= BIT(19),

[Severity: Low]
This isn't a bug, but these two fields were copied from ipa_reg-v4.2.c.
The field enum in ipa_reg.h says they first appear in IPA v4.2:

drivers/net/ipa/ipa_reg.h:enum ipa_reg_ipa_tx_cfg_field_id {
    ...
	SSPND_PA_NO_START_STATE,		/* IPA v4,2+, not IPA v4.5 */
	SSPND_PA_NO_BQ_STATE,				/* IPA v4.2 only */
    ...
}

Do these bits exist on IPA v4.1? If they do, should the annotations in
ipa_reg.h be updated to include v4.1? If not, should they be dropped
from this table?

> +						/* Bits 20-31 reserved */
> +};
> +
> +REG_FIELDS(IPA_TX_CFG, ipa_tx_cfg, 0x000001fc);

[ ... ]

> +static const u32 reg_idle_indication_cfg_fmask[] = {
> +	[ENTER_IDLE_DEBOUNCE_THRESH]			= GENMASK(15, 0),
> +	[CONST_NON_IDLE_ENABLE]				= BIT(16),
> +						/* Bits 17-31 reserved */
> +};
> +
> +REG_FIELDS(IDLE_INDICATION_CFG, idle_indication_cfg, 0x00000220);

[Severity: Medium]
Is 0x220 the right offset for IPA v4.1? That is the IPA v3.5.1 value.
The v4.2, v4.5, v4.7, v4.9 and v4.11 tables all put
IDLE_INDICATION_CFG at 0x240:

drivers/net/ipa/reg/ipa_reg-v4.2.c:
REG_FIELDS(IDLE_INDICATION_CFG, idle_indication_cfg, 0x00000240);

Most of this file matches ipa_reg-v4.2.c. It has the v4.0+ IPA_TX_CFG
layout, STATE_AGGR_ACTIVE at 0xb4 and FILT_ROUT_HASH_FLUSH at 0x14c.
Apart from dropping FILT_ROUT_HASH_EN, this offset is the only
difference.

ipa_reg_id_valid() accepts IDLE_INDICATION_CFG for any version >= 3.5,
so this entry gets used:

ipa_config()
  ipa_hardware_config()
    ipa_hardware_dcd_config()
      ipa_idle_indication_cfg()
        iowrite32(val, ipa->reg_virt + reg_offset(reg));

ipa_hardware_dcd_deconfig() writes the same register again during
teardown.

Suppose v4.1 hardware has this register at 0x240, like v4.2 and later.
Wouldn't both writes then land on whatever register sits at 0x220? The
real IDLE_INDICATION_CFG would keep its reset value, so dynamic clock
division would never be configured.

Normal data traffic would still work in that case. Could the offset be
checked against v4.1 documentation or the downstream ipahal tables? The
later patch in this series, "net: ipa: add SC8180X (IPA v4.1)
configuration data", does not change this offset.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125-qcom-ipa-sc8180x-v1-0-48a889acbe6b%40gmail.com
