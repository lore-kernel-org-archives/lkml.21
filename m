Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765659;
	b=mOMoeEI8aPinUeDisiJu/nGpcVbhpxAnN5B0vvMbRJ3zsUvHFBr5YaKQM86qmex6XMN6
	 2JGKFVve5481lor9tYyEFlGHs5DZRJ0C9yk49gzUTAa8SPUy0uXtvrncIGbaxs7h/8WEf
	 pgYZL9L2aPBNwvnaFJKJInXV7FSaeXJjg1ZY+ozvIt8RbbOmp6xUWNK0Rp5NEyBhKq6Ex
	 lWR2PX5sfYUvWJwcBoEAETFSF40tj6gjWMCSNlfrY0l7cOOjlWBpGLV4gfl+nFDFuLc+Z
	 1BhZ5YkCA3uznpACi7hd3rZdaSIXUtgxIKuaj3LRi2lWEzhj/D+P5+v30rZpt+XmI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765659;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=;
	b=HxrlcAXczq6uxUqxPzfKEf1lp17r5zzEYj4Fm6OdUlhISGTpokRqzKe3Y063v8zr1LbA
	 mKpXysKhyipKLwM9TOnwd+yi3JHPliny/Z0kZyNJSfD4cjuM0okeibDSH8nWut4iLfXW5
	 Hsvo8AilpMN+e9pTaN9du41L2X9epaoS4g0oaGB7XkHGuuVM4LZfiIUhdVFCBRd0NvIz+
	 tOQ+h7Y3pYWK4iXWVLoNQAOS0euZDUqWVJ3/7sZMTdi2QRtJmlbtFcNwnrqujz4FTiMXP
	 BFBLj/vepWZ0bbXDQN4KBwtf4Qcrf/GkPWD5o3nOlBqpxE9xR0PLxmZROAB114mnIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FzCSkDIw;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B05606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FzCSkDIw
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id ab1ixKH44X1kwb2pGxskrp; Tue, 08 Dec 2026 21:34:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2pFxPmUyI1BWb2pGxQbPQ; Tue, 08 Dec 2026 21:34:18 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1877da
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=JKehuDfFQZTrFoS_TUgA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=; b=FzCSkDIwpwuv7BfhNg5hfwWEml
	CD2hJy+S4hAY4ZAcqd1KdBLWqH8Jk4CodI/O3F96JQP4Dd+eKHEjUD9nXh7ZI2NuhddsdG/zsE7/M
	luPn2WH4I7H7Vk+UTRM/tBPfds3gVHDSLJs4kraAJGPCYgFDPoO4ZE5bANtfVSmb5tON4J5XL45SO
	fTlhl2BDkqvw1hCjlKutNe0vUCBOJJg6e6mv3IupgeEkVv0rUpvEGDsD3Ku82clPUGovH7Xng2LTf
	jIlO4ETSPOVYQLjJELoTG5i2PX89JNXA6Vw/BIyWYrRlk0FnHqlW72sywBlStZhY9VAKnrnoZqPvb
	LLJydmbA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47056 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2pF-00000002uaD-2L4I;
	Wed, 09 Dec 2026 03:04:17 +0530
Date: Tue, 8 Dec 2026 13:34:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
Message-ID: <d7bd656f-6635-4be1-9531-f42a4520bfbc@roeck-us.net>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2pF-00000002uaD-2L4I
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:47056
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 9
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCO1OzPsBHvMSZmu45QcQADarQ1EoWH/A5JqMsdfbQAedqzWMkqqgAnVaikyd2ppcbIKlGFWFT+BVJd2vb/l0gDlczC1x2g4vbyI7T+1WOHqzNorjVh2
 vfIH81YM/3FWQAwp/GV/NeIprVNKFVIadP7sUudIILzi9NNbd250FRLpItwsgqWOgNU9L6GtWOBd3cZf99nUHP94vKzgR1EqEIYxK+I5UMQR4sdOPS5oZqtp

On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
> protocol. Platforms that implement an older version of the protocol,
> or leave the command out, still get the request from
> scmi_sensor_config_set() and fail it with whatever error their
> firmware picks. Callers cannot tell that apart from a real failure to
> configure a sensor.
> 
> That matters since scmi-hwmon started to enable every sensor with
> SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> such a platform it now drops all of them.
> 
> Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> scmi_sensor_config_set() without sending anything when it does not.
> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter
