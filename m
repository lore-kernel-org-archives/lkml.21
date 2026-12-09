Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819613;
	b=fcwOMZI1nH+vXsiIUNnypUT1m0a2P81H/PqG33GCDc2zv0LLvTc30DfCnZ5QDI3cvYV/
	 4fSCgGlBD4hewXeuhZXX5CFlB4TJ+ZeX5HUwbx9zFyxLFC/ubmDmBGLmibjtJfzEVVZeQ
	 Lhd5SzbyC8/02mnLrROBvvghFe1NLzna+xSeM4R0lQcL/LHvJ4htY8RAzFi974ogF802A
	 TsCEGC4MpIahQzh7I15sKJePAIbJvEMGfw516Q6MLv/i/3GTh0vw+dpO6b1tLfkfWlPdN
	 7FJkCrRZqkyzWWgyVVSTnbZPPXgOo82aNMVJlODbNxxS3lzySxVlfNpauR87JAHkb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819613;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cWca/k7pjhMFoHZJ4IA6e31NtR/rCeWiYIK4VUDul4w=;
	b=jsOvEZNleR/jLwc5v2ML4FzM09rszsBZkvKyfwnddLPp3UfgGXwdoHIW/Uayfh4m9CMW
	 3UdbseSF+ZZm7JV4yVt1WNhrKszA1UBmba8JOJUL94KD+BoZfVX0qPy6i/1C6ZzBNmPl4
	 tXoOxsCFGrvodBieQhlrttUcI558xjcMfGbB92T4Ku1Zq90czaSv90ezQykDx571u/Kc8
	 UxhSjGqWAppL+7yAggCDiNQ+RnyOyoE7QdOLDcB1rtK26aQ97NbmfsLaxjHZZHG/pTTg0
	 hdJPJjGkAHEk6kMg8UaoxicwGhmKo2cPMhFP42qXQYUV4wIep57iB2ikMHrWzxJryLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mRAXzhU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F5E606A31D;
	Wed,  9 Dec 2026 12:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRAXzhU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445A11F00A13;
	Wed,  9 Dec 2026 12:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819613;
	bh=cWca/k7pjhMFoHZJ4IA6e31NtR/rCeWiYIK4VUDul4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mRAXzhU/v12PaHhLOT2PeqhJ3wTSL+WgolOFl6kGYBzDpm3pbmxdGaHLCXPpceMAP
	 rB4MuDx2JFgcKPQhXOOeYBG7lJ47TQFGpvG5Gegrl9b2wVYKP7sFdE8rwo0WRFatp9
	 DcgszB5S9yJgsOWfGuWgu2U2hHULHE/3ZUKyzlsQoxNtTVWNNecVfGAva3prwg0lU4
	 0UuwuSx84GpBiEgdSeG+eilagW1KyaUsr9zos8pAbs1FJpyq5n5aX8B17kAGSFJ4zk
	 n9Iu1TwcO9xPRwrOepkMJ3unKGDpuKAAEdu5EEx3ryJ/5PzaAxb9/6yF7S7Ur6AhcO
	 fGpgH7HX4sFGw==
Subject:
 Re: [PATCH net-next 2/3] net: ipa: clean up IPA v4.1 configuration data style
From: netdev-bot+sashiko@kernel.org
To: robertijtsma@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, konrad.dybcio@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:33:31 +0000
Message-ID: <179681961181.3148.6741049814710989823@kernel.org>
In-Reply-To: <20261206-qcom-ipa-sc8180x-qsb-v1-2-07c845ffa369@gmail.com>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-2-07c845ffa369@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In commit "net: ipa: clean up IPA v4.1 configuration data
  style", the subject calls the change a style cleanup, but one hunk…

--

net: ipa: clean up IPA v4.1 configuration data style

This commit reformats ipa_mem_local_data[] in ipa_data-v4.1.c to use the
multi-line struct initializer layout of the other IPA data files. It also
drops the AP_HEADER comment and removes the IPA_RSRC_GROUP_SRC_UNUSED_2
limits from IPA_RESOURCE_TYPE_SRC_HPS_DMARS.

> diff --git a/drivers/net/ipa/data/ipa_data-v4.1.c b/drivers/net/ipa/data/ipa_data-v4.1.c
> index bc10d29a39c80..f55d855b3c399 100644
> --- a/drivers/net/ipa/data/ipa_data-v4.1.c
> +++ b/drivers/net/ipa/data/ipa_data-v4.1.c
> @@ -214,9 +214,6 @@ static const struct ipa_resource ipa_resource_src[] = {
>  		.limits[IPA_RSRC_GROUP_SRC_UL_DL] = {
>  			.min = 0,	.max = 63,
>  		},
> -		.limits[IPA_RSRC_GROUP_SRC_UNUSED_2] = {
> -			.min = 0,	.max = 63,
> -		},
>  		.limits[IPA_RSRC_GROUP_SRC_UC_RX_Q] = {
>  			.min = 0,	.max = 63,
>  		},

[Severity: Medium]
Is this hunk only a style change? It looks like it changes the value the
driver writes to the hardware.

IPA_RSRC_GROUP_SRC_UNUSED_2 is still a counted source group.
IPA_RSRC_GROUP_SRC_COUNT is 4, and rsrc_group_src_count is set from it.
Because of that, ipa_resource_config_src() still programs limits[2] for
every source resource type:

drivers/net/ipa/ipa_resource.c:ipa_resource_config_src() {
    ...
	reg = ipa_reg(ipa, SRC_RSRC_GRP_23_RSRC_TYPE);
	ylimits = group_count == 3 ? NULL : &resource->limits[3];
	ipa_resource_config_common(ipa, resource_type, reg,
				   &resource->limits[2], ylimits);
    ...
}

With the designated initializer removed, limits[2] is zero-filled. For
HPS_DMARS, X_MAX_LIM in SRC_RSRC_GRP_23_RSRC_TYPE drops from 63 to 0, so
the register value changes from 0x3f003f00 to 0x3f000000. Source group 2
can then no longer be given any HPS DMARs.

ipa_resource_limits_valid() only checks groups at or above group_count,
so nothing catches this.

No AP endpoint in ipa_data-v4.1.c uses source group 2. However,
ENDP_INIT_RSRC_GRP for modem-owned endpoints is programmed outside this
driver. If a modem or uC pipeline sits in group 2, could it stall now
that its HPS DMAR allocation is capped at 0?

The other data files seem to follow the opposite convention.
ipa_data-v3.5.1.c programs group 2 (IPA_RSRC_GROUP_SRC_MHI_DMA) HPS_DMARS
as 0/63. ipa_data-v4.5.c keeps HPS_DMARS at 0/63 for both
IPA_RSRC_GROUP_SRC_UNUSED_2 and IPA_RSRC_GROUP_SRC_UNUSED_3. Those files
only leave out an unused group when the vendor value is zero.

The original v4.1 values came from the downstream msm-4.14 sm8150 IPA
v4.1 driver (commit 294cb48bac47).

This file also keeps non-zero limits for IPA_RSRC_GROUP_DST_UNUSED_2
(DATA_SECTORS 3/3, DPS_DMARS 1/2), which do reserve resources. The SRC
entry removed here reserved nothing (min 0).

The later patch in the series ("net: ipa: clean up IPA v4.1 register
definition formatting") does not restore the entry.

Should this entry be kept? If the change is intended, could the commit
message describe the change to the register value?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-qcom-ipa-sc8180x-qsb-v1-0-07c845ffa369%40gmail.com
