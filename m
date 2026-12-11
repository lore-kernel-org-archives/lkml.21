Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019054;
	b=vMO/1+3d4PeNWLlVd/dLekpI3/CEXMjxU589R2d6wKQmNh/oFVFQgs9KSZg0LKmzCfpl
	 hQJWmqSbhmOUXy/Y4AnnFvIEK3CexZ29TkehrvZpwa2cWZ1aEz3KhMI2JnuHg7bPM9wnz
	 /xIjvnaCNmHFGunbCykhHlhW2B6bNmTJr09ZwWOBJLNf6w4KpAlVxdIGAmeRoXCPht7jW
	 vfA7Gg33cxiy5Wu3Kh5AWsGy8PhSE68HCwXVemAxCsu1gG81dqTXRFc3J3aLOzODbYH4D
	 jmbz2AlnW4Wi4vBU3TathQ7pNJZnbZGbc7gf2ujaQqvwfx/x/BKY4KNVnIFsSGWUp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019054;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=14MPJsu3YmBzDz6+BMuerAHuVzvM6qU1YsXu++XFFH8=;
	b=URmuY084jvIUasIFTBDk1InUQmboAXIfVwMWJMCfFbkgGLEI2nLjak20vI3y1KI0CVfi
	 CfpxrNaElg0c6Vs/zJ7XpTqQVVGslP1O/MWCcO5DowVuHr3DAKQM5Tjd+9g1vfhFqIwnF
	 kCy6tXaolE6Zzmg5qt/etKNUzKF4qmhc937OhWa7PrSua7VZvrycli5KWmwzqKG2Aov6G
	 uVchOCb7UFTcyR2vod42fRqHH2tVLNe3Y75qPe5r3gvXpkY98zC/aIQs8aCz9i7zPK+Vx
	 BK++tMUbnkZ9tMzwGCDfJ738iMal3qCDP+KL8XTrtvzaIYSBE8RUx5kHJgRSmUI6jiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ANtfDvhd;
	arc=none smtp.remote-ip=91.218.175.239
Received: from mta0.migadu.com (out-239.mta0.migadu.com [91.218.175.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9D9606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9D9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ANtfDvhd
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U+hUyMboVwOzCjbhs9Ip9WnASa3wjSBvrwGmzyloX08=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797019051; v=1; x=1797623851;
 b=ANtfDvhdWy93ZWV2/NcBHM5qerG+UL7aBWetmAyhButTXrSRtykBwKONkTHLCGIzf4WUN3j7
 abe9xgxqJheBaKjsiyrDP1UMzYQB88FwEM5CH0sPyJ97gdS8tATFXI+XWA3kiXSamjj5KPi9B++
 zvDjRGorj9ulyD0VEPWujJ9M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b7cdf63bea5c54e8;
	Fri, 11 Dec 2026 19:57:31 +0000
X-Mizu-Trace-ID: b7cdf63bea5c54e8
X-Migadu-Flow: FLOW_OUT
Message-ID: <e2541cbe-2cff-4729-bed2-24b8f7e88596@linux.dev>
Date: Fri, 11 Dec 2026 20:56:43 +0100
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
Subject: Re: [PATCH] soundwire: Remove bus argument from
 sdw_extract_slave_id()
To: Richard Fitzgerald <rf@opensource.cirrus.com>, vkoul@kernel.org,
 yung-chuan.liao@linux.intel.com, srini@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, patches@opensource.cirrus.com
References: <20261211165259.3071677-1-rf@opensource.cirrus.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261211165259.3071677-1-rf@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 17:52, Richard Fitzgerald wrote:
> The struct sdw_bus * argument to sdw_extract_slave_id() isn't needed for
> the ID conversion that this helper function performs.

no objections.

> The bus argument was only used to get a struct device * for two dev_dbg()
> statements. This forced callers to have a valid struct sdw_bus object just
> to convert an ID from u64 to struct sdw_slave_id.
> 
> The debug print is now a utility function sdw_debug_log_slave_id() that
> can be used anywhere and only requires a struct device *.

but you removed the first log, see below?

> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
> index 15c66effbf4f..a5a2420ebe8b 100644
> --- a/drivers/soundwire/bus.c
> +++ b/drivers/soundwire/bus.c
> @@ -794,22 +794,23 @@ static int sdw_assign_device_num(struct sdw_slave *slave)
>  	return 0;
>  }
>  
> -void sdw_extract_slave_id(struct sdw_bus *bus,
> -			  u64 addr, struct sdw_slave_id *id)
> +void sdw_extract_slave_id(u64 addr, struct sdw_slave_id *id)
>  {
> -	dev_dbg(bus->dev, "SDW Slave Addr: %llx\n", addr);
> -

unless I am mistaken, this patch removes this specific log, doesn't it?
I personally liked it, it was helpful to search if there was a matching
_ADR in the DSDT tables. IIRC this was also the same ID used for machine
driver tables.

The other log which breaks down the different fields is more
human-friendly but it's less useful to track mismatches between board
setup and actual hardware.

>  	id->sdw_version = SDW_VERSION(addr);
>  	id->unique_id = SDW_UNIQUE_ID(addr);
>  	id->mfg_id = SDW_MFG_ID(addr);
>  	id->part_id = SDW_PART_ID(addr);
>  	id->class_id = SDW_CLASS_ID(addr);
> +}
> +EXPORT_SYMBOL(sdw_extract_slave_id);
>  
> -	dev_dbg(bus->dev,
> +void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id)

could we add the adr as a parameter and keep the existing log?

> -	sdw_extract_slave_id(bus, addr, id);
> +	sdw_extract_slave_id(addr, id);
> +	sdw_debug_log_slave_id(bus->dev, id);
