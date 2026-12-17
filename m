Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518763;
	b=IOMqgPG4egduiu7Pyp3sssyXLVrxdGbWn6ca7bShaJW5DZwEzkQ74DW0a+WrhggFrXsi
	 V6hwYFcRva8nGcMmf1FHJTVVj6QZJmNzAlyNCDMH3KSOMMxlssAVgLmhcEL2Bv44evo5H
	 zYsnGJvj9/4KCZLxhrDhNBKDCorvBUA5Zw1cCS8K9WSADVKT9szO65g2vAFpO/Otodm0S
	 HM7Vz26jKaydbdoAlYShM0PFKnPHj/dCTfueKSGtWYDSbWPGlssqgZ0KpD51F8Jf3GmDy
	 SNOZACnCd3p9maTqreOVPn+LwTt1/KtUTgRbXpOXryXZRaqfO67h8TJe2aC4zITzj/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518763;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ydphRjiyOY4Fihnkb3wo9TAUs92FjK6Hr3Paf8Gn58A=;
	b=429mLWbF4or0u6ftNV5110LwgzBb/5JM0IBwT6tBl0YIe74YIh6coCAJvJ3hSNRIYgsJ
	 UAUv3CUA2irnpZeSJzFkAe5/bDfEtZ+onWUlKaM3f77yOM+/tqX0dAUfIrbkvMVv0TEs0
	 FVxYdQQYoxv9oGNYyBxbsahvlPLNQGGxzm/OkYyTYlZ5yKmCHonDIJacDSsRP4vSKP3Nm
	 6+daNcoRjRHD4t72Xjh76ZXXfr1HP2myfcReSpG0NlM6SL9FwegurIMOG1jMV2hXyBVFf
	 CRZHAIXHndz+2vgYqq989dEb/bqbFq81IBqFeO3GJEBtgBUfcTmxdaBEav4OrPoq30w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G2AMmNcr;
	arc=none smtp.remote-ip=91.218.175.188
Received: from mta0.migadu.com (out-188.mta0.migadu.com [91.218.175.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16133606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16133606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G2AMmNcr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=od7RwSw0JW8iIrENGH5NESVE1BHnnELsKc2LXA9adMw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518761; v=1; x=1798123561;
 b=G2AMmNcrT38jwiXDHupl44DljS+IS1iEOwDAot0M2MMJSAMPioJRGl90iNUxvKnTZbUEAVRA
 Zr+CBYry9wFc03TnEVlgVxnhhUl2CIdzxSQqO/6Qh1CC0+DbN9F0qDHStOofzrN6gk6eHI2shtY
 uMWAf1O0G2cfRi47IuZwfNLU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id faedec39461b9a7b;
	Thu, 17 Dec 2026 14:46:01 +0000
X-Mizu-Trace-ID: faedec39461b9a7b
X-Migadu-Flow: FLOW_OUT
Message-ID: <d6b033aa-327a-4fa6-a4f9-56d771c36883@linux.dev>
Date: Thu, 17 Dec 2026 15:23:47 +0100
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
Subject: Re: [PATCH v3 04/11] soundwire: amd: add ACP7B/7E/7F DAI PCM
 capabilities in register_dais()
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-5-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261217111601.3595292-5-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:14, Vijendar Mukunda wrote:
> ACP7B/7E/7F SoundWire hardware supports higher sample rates and
> additional sample formats beyond those of ACP6.3/7.0/7.1/7.2.
> 
> Extend the acp_rev switch/case in amd_sdw_register_dais() to set
> 48 kHz / 96 kHz / 192 kHz rates and S16/S24/S32 formats for
> ACP7B/7E/7F DAI streams.
> 
> Tested-by: Deep Harsora <deep.harsora@dell.com>
> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> ---
>  drivers/soundwire/amd_manager_common.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
> index 4c1765cac1e7..f74ae24912e9 100644
> --- a/drivers/soundwire/amd_manager_common.c
> +++ b/drivers/soundwire/amd_manager_common.c
> @@ -425,6 +425,14 @@ static int amd_sdw_register_dais(struct amd_sdw_manager *amd_manager)
>  			stream->rates = SNDRV_PCM_RATE_48000;
>  			stream->formats = SNDRV_PCM_FMTBIT_S16_LE;
>  			break;
> +		case ACP7B_PCI_REV_ID:
> +		case ACP7E_PCI_REV_ID:
> +		case ACP7F_PCI_REV_ID:
> +			stream->rates = SNDRV_PCM_RATE_48000 | SNDRV_PCM_RATE_96000 |
> +					SNDRV_PCM_RATE_192000;
> +			stream->formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
> +					  SNDRV_PCM_FMTBIT_S32_LE;
> +			break;
>  		default:
>  			dev_err(dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
>  			return -EINVAL;

Maybe it's just me but shouldn't the _common parts avoid any
hardware-specific switches? This sounds like an abstraction that's not
optimal.
