Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761262;
	b=CI/4UAtA/178nZJ7OAuK8DD2Mx0xGJ5SywzK46Q/NOTtgpO4O1Sf2vsyKpVKcfhelREz
	 PkwIoIJ5IdkD0DakMHIJDFWxLbdTFGfLzgpuc/+lt4Q69DyQHU0BfuwPhjLi2Lxol68cE
	 anYjh0adBcHE7UHSQ7+YlDpFLCdamc9ZpwHycyBHdb69MAeYUEv8jUK1VyhbmCuO1XJFU
	 O2shlWJ8YwrwY3H4aB92n7Gds0Q3PIq2kcUIRU+YniBihzZ6oZP5OsjPrrBwrsC+aFvFx
	 T6WVe41aVBBwl4zlPcou6VHpqJEwFXklQ1ITg1jXsWDRYH2QudLGq286qWwTpDFbMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761262;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=THMu05MBsahANcmSb1mp1+WOuMxw/jPz5MrWkANX+n4=;
	b=XRq4S4MgpXxSqpOY2DBGOTA1FRCt6gi+LbWVwf5mONo72CJ+XLVirhlrET2GcJHJdmb0
	 fm91D0yQlKuDUYO9R/DVSKHhUCbq52lJqOcXfEa1r/laKkRZa/j9qQCCWoojCfjydGcoE
	 Twf5qAYt1A4U5rZg1WBzYRWpdLnemcorClA6uoAKpcqpo4BFhQlQKL2msNtHBr15A3PYK
	 WENrkEO7q08jSS8zp0xixcgOvNy6466w+Vcqnz2pgjGCAGrs5ZXIV3y1pSacZEpk0s7fh
	 8QZJmgSKGOFyCLUeeB2QM8Dhsja7jvSnDBOlKaMB0PUtDr2LIlCufCPJgsK6iqRJXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=M9nLDqP0;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A34606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A34606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=M9nLDqP0
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id aun9xdCcRAR1ib1gMxfSrD; Tue, 08 Dec 2026 20:21:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b1gLx83RHDPUgb1gLx0lvt; Tue, 08 Dec 2026 20:21:02 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1866ae
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=QyXUC8HyAAAA:8
 a=J_uAHEruYwMJBbodZd8A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=THMu05MBsahANcmSb1mp1+WOuMxw/jPz5MrWkANX+n4=; b=M9nLDqP0w2J8NG1oan2TvybtPO
	dH1a6TZthfyqmDGHgY9SG527zXGxY8FSzcB2GrTlPke28QW48jOmOGIs1Z6GgOYnEIGCkRFGaXUuf
	67l/me258wLjI3NDF9ooiUudYiltC5c0k6GcUAIWuThWW1vtUnEBMpiw8GNITd7G4zLHnKNibREa1
	8sl5KrdO30Zq5QQXF9YikZ0MimY2ZfJYtl1ZHPds73zfBXDCO5nqDSJmrZK4OSa71OBMfd5tvbob6
	UOAhOTpZvf79eFcv4cXXWXFkEQbk1w62ARRHVYKnMA4ivdHWJopY4mzQtxDzcKJ0bE2NnwkEseaDc
	W86u5Jpg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35652 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb1gK-00000002Nba-2Us1;
	Wed, 09 Dec 2026 01:51:00 +0530
Date: Tue, 8 Dec 2026 12:20:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Cosmo Chou <chou.cosmo@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: (pmbus/mp9945) Add support for MP9946
Message-ID: <afd15339-8dcd-41a9-973f-8a13bd5b889e@roeck-us.net>
References: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
 <20261208154214.4116969-3-dawid.glazik@linux.intel.com>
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
In-Reply-To: <20261208154214.4116969-3-dawid.glazik@linux.intel.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb1gK-00000002Nba-2Us1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:35652
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 13
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLZXwbg7gHExVKTW56mrugT5yswTAqbZb2EomYdbUyOPFNDa4bm/OQZ+M5kKIHNyd9HPrS+9JKnxx7RfnpZ2mwXdHdK7hF8OvnWys4c5kO6jIGPxVwv/
 VKns1/wyJ5ajjp8IJAemt4V4RvQFbkprczOiaj1u3NTHxJbce92jGZquRY9pRUb4FF8Iq/vD5J+sDEdxwpVQB66EkC/pv01R0TJ1O7Yc6uwhbHdeMH2cucl6

On Tue, Dec 08, 2026 at 04:42:14PM +0100, Dawid Glazik wrote:
> The MP9946 is a 20A single-phase digital step-down converter for
> VR14.Cloud. It has the same PMBus register map as the 40A MP9945, so
> the existing driver can be used as is.
> 
> Add it to the device ID tables and the documentation.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>

Applied.

Thanks,
Guenter
