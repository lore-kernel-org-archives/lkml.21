Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846816;
	b=ltlP4S8BKhRAX0JLSseORFZe+Npk0sgForzMsbGzKvTKYmlVUXxMVMcZa29jFEzdF9KQ
	 JzEyftWC8cPZi0SYH5fVkpRrDIx+OAiaDOZmYa1/h1zu5Uf1Zg75bRqX2p0irYzn58VqO
	 wse/Kifpb1D9N+wRvTeR10azzm6/LpE9hzRhCbIzbdlMKwo2SRnoxGskxfJ2G5UsMgJqX
	 tYeJ9N9vBRR2E94/eHzXcM+F6ZF64c32ECNrWLc7QyKsx6ul9Qc9x+0THQ5Auw9642p+v
	 zFRIKVxnHq+1agEtz95ppXhvi9n2HonxXJ1I4mQam62VcO23+S3iyDCvQUzLQUePY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846816;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=7n+MwyJueCKoCv383i49j3w/02ELKuzWWfYCSFEi1ro=;
	b=BPdjjC96DCIVngH/7I9uGeDX+HGCHcCDKWXAgXCODxx4zR/dCrzPXQ2UsWwU3ipox62T
	 f15YFWaebMDCNvNZZ2DyL43+/zQ6vN9A+HgDsdUrndmpMQp2UbwPB/CIBZaoq8YL//eiN
	 oVczGd4tkt38jztxFLcJMEgiPPMZ/TEdaUUllaF9CgoBZzEFsklNK5GQJDZe4HNh3TwKl
	 ftZ4EnoWtg2oR6hE3vo/Mui6wG8qqtLNRszzkFDqFq5eu1aK0JJZdSzKS+SfQCiHWW3h4
	 4BQyObJvANIcJvK3oDVpgzckjthkCGG9O8SdcbJOGqoFdjNxCXLdktwOanzEmMawTHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B+j9kmPb;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B22606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B22606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B+j9kmPb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CAF93C10B73;
	Mon, 21 Dec 2026 09:53:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8E69460360;
	Mon, 21 Dec 2026 09:53:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8C36A103C10D5;
	Mon, 21 Dec 2026 10:53:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797846812; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=7n+MwyJueCKoCv383i49j3w/02ELKuzWWfYCSFEi1ro=;
	b=B+j9kmPbgQJqAWaOF03d6U2Aokizqm7LhPt1969IKGoFkkB0yC3bjIzSwEMETbv3q/6xiT
	6XmRkuDHt6i7saOqzwyTw01bunS8gvkpzC2ypotamCyjwtIum4x2uqr1Ub54ayBLOupFBt
	uK5GFiZ1EC3m1BktjslvUPk9xZjVEUAfMyPn1cQAvYkOCE/gv8bOSEoQOKFKzrDKz6+Hmz
	fwgNqcP5+RQ0RfhTIXk+IMLUd630UiP/+6HzQRdcaqad7JRZ3y2HV4fee4yT13tg/wvSCW
	f/NvibhrdBg5/7d8kRgA2Cslb7IjWI6lklB89zVjCJDpN1CJRvAH55ZsJa+9fQ==
Message-ID: <0407b63d-4eb8-49a7-b363-2d636bc5c5d8@bootlin.com>
Date: Mon, 21 Dec 2026 10:53:26 +0100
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
Subject: Re: [PATCH net-next v4 2/9] net: pse-pd: Add helpers to convert
 between mW and uA
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261218-feat_tps23861-v4-2-932bd38b723d@bootlin.com>
 <179772819257.3147.4132858982409178752@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179772819257.3147.4132858982409178752@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/20/26 01:56, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit is described as a refactor.
> - [Low] The kernel-doc for pse_mW_to_uA() in include/linux/pse-pd/pse.h
>    says only "Return: the current in uA".
> 
> --
> 
> net: pse-pd: Add helpers to convert between mW and uA
> 
> This commit adds the pse_uA_to_mW() and pse_mW_to_uA() helpers. They
> replace the open-coded power/current conversions in the PSE core. The
> commit also saturates the result of pse_mW_to_uA() to INT_MAX, which
> avoids an integer overflow when the voltage reading is very low.
> 
>> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
>> index ae31175921a07..2987267f06bc8 100644
>> --- a/drivers/net/pse-pd/pse_core.c
>> +++ b/drivers/net/pse-pd/pse_core.c
> 
> [ ... ]
> 
>> @@ -1976,12 +1965,8 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>>   			       "Error reading PSE voltage");
>>   		return ret;
>>   	}
>> -	uV = ret;
>>   
>> -	tmp_64 = pw_limit;
>> -	tmp_64 *= 1000000000ull;
>> -	/* uA = mW * 1000000000 / uV */
>> -	uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
>> +	uA = pse_mW_to_uA(pw_limit, ret);
> 
> [Severity: Medium]
> Should the saturation part of this change be a separate fix with a Fixes:
> tag?

As it is highly theoretical to have a working PSE controller with less 
than 46.5mv I don't think it needs a fix.

>> +/**
>> + * pse_mW_to_uA - Convert power and voltage to current in microamps
>> + * @mW: power in milliwatts
>> + * @uV: voltage in microvolts
>> + *
>> + * Return: the current in uA
>> + */
>> +static inline int pse_mW_to_uA(int mW, int uV)
>> +{
>> +	s64 tmp_64;
>> +
>> +	if (uV <= 0)
>> +		return INT_MAX;
>> +
>> +	tmp_64 = mW;
>> +	tmp_64 *= 1000000000ull;
>> +	/* uA = mW * 1000000000 / uV */
>> +	return min_t(s64, DIV_ROUND_CLOSEST_ULL(tmp_64, uV), INT_MAX);
>> +}
> 
> [Severity: Low]
> The kernel-doc says only "Return: the current in uA". The helper also
> returns INT_MAX for an invalid voltage (uV <= 0), and it silently clamps
> any overflowing result to INT_MAX. Could the kernel-doc state the uV > 0
> precondition and the INT_MAX saturation?
Ok, it seems I have to respin anyway so I will change this.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

