Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518765;
	b=Hg6F9j1YHc1UsI/UzijYYIpf57WyrU6kvrxsB628TXvzyNTC378RviVj37rmZJiG258P
	 3imYp6iNm6biyjCoCMmS5t+8HbJ7WFOz8ZzfHqsZiuVkdM1B8o5Yah41HURsOwnISXH2j
	 Va8UVCRhMDjsHoKsk+DVs5X+1U8nJTUVx/ZyTOxpjaJjT6+q/K0/Wy0UU/KWoTdhao+sQ
	 dEWjls8jUJfmoSnrZdHs8qnIkHseFAI0obAPgmDXwvuLTgQze4pbm4kcDYljh2wIfVKYt
	 JEhDumX4T7RSWjiaguq6TWymnz82VtRx8MmxNVz/PQjIiY5aN6hwmKjyfeSfXnB1nGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518765;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VVy5F9+3FGaKS5N4k0n0aWt6i6U7FaJyc/z+dYVfvVE=;
	b=ZFDXVNQ2ywsGLbgTtJ3WeR6xcRW8JyjW0ResS6RDjyOYUxlmb0hRSA+Wd1C8P5eaCgkg
	 GDZ+79HG21fGSV3GFu1mHSaYyr1pdoIPQCHIb/onv6qgVtO8ul/0+XfhMPxvRuaQuGcxI
	 +tGv0YLPCT4wE+AL5HATMo3DQH+bkosQbMK3U+Nfl0aF2r0TFCkVZwhKiOHmEcknRJe53
	 wP2S3MktcbFRafN/K13nG7rxUIdTZw1WOk0Vo6T3uV2di0VpWN6ePJaQ8uF1qzH9PGlEn
	 qsFAy0hYl7evsaNpizEOVGcxXU738G7Tuolz9FME9XgHa1iludvHSWnh7DInw5j5KFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iD5hxCHu;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDA8606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDA8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iD5hxCHu
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4TV1R8mwVFjK4zYokvp0Jg/dbs7pO4VwPc+lX79LZbk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518762; v=1; x=1798123562;
 b=iD5hxCHurc7SndqCkKPPwJldLDVR4ikcp7KmZyXsU7NWX2j+ML6s+oCRY+MdH/8J7ycdpe3b
 glKkMjQV0LHVMdDpgCrdHnFUuuRqsU/7SHjfuNYpslUD4T2Kzg59+XgAi7ut4g7gzGuV3GEIBMn
 0WT5C/RCF8S/1D1oTcVEZoGU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 110a2402bdacbfa7;
	Thu, 17 Dec 2026 14:46:02 +0000
X-Mizu-Trace-ID: 110a2402bdacbfa7
X-Migadu-Flow: FLOW_OUT
Message-ID: <d35a1295-d3a0-4347-9efa-e8fff425d016@linux.dev>
Date: Thu, 17 Dec 2026 15:29:32 +0100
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
Subject: Re: [PATCH v3 07/11] soundwire: amd: add IO pad enable/disable for
 ACP7B/7E/7F D0/D3 sequence
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-8-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261217111601.3595292-8-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>  
> -	ret = amd_acp63_enable_sdw_pads(res->mmio_base, res->link_mask, res->acp_rev, res->parent);
> +	switch (res->acp_rev) {
> +	case ACP63_PCI_REV_ID:
> +	case ACP70_PCI_REV_ID:
> +	case ACP71_PCI_REV_ID:
> +	case ACP72_PCI_REV_ID:
> +		ret = amd_acp63_enable_sdw_pads(res->mmio_base, res->link_mask,
> +						res->acp_rev, res->parent);
> +		break;
> +	case ACP7B_PCI_REV_ID:
> +	case ACP7E_PCI_REV_ID:
> +	case ACP7F_PCI_REV_ID:
> +		ret = amd_acp7x_enable_sdw_pads(res->mmio_base, res->link_mask,
> +						res->parent, res->acp_rev);
> +		break;

this again feels like the abstraction could have been done in a better
way? testing versions in common parts isn't very good, is it?

And switching "res->acp_rev, res->parent" for "res->parent,
res->acp_rev" in the two calls reads like a big typo...


