Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843860;
	b=idBIiWOp8AXyfjWmGXA9Tu6fOeRanHOKNO8SpuYJ8EBrZLg23zTSg+Ptq1jdyvE+RJoZ
	 2j5qPxnjRrESH9bAZJn8QTHLhA9mKmh1b5Om8VWINZPsV27aTZUjmhxaff9DyK4OhmfxW
	 fGq/A/qUagnLv6p4WvpsosnuW6fcfm1vS6/I2CzEle4LaHSiKg2PTyRiS39uw7imczKPU
	 s0F2d0mPnXDbekkBRho45oAIdoC/q25xPITO7mqNmGoNGWpY31NajNqyTpPH9foR/dxjo
	 00iLTzUhj15zSHAI/m2GPnz7zo9CzpgsYD3ouoCb1I5lcADK24R36aFjnhFijNalhKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843860;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=iJ2QixP1MrVjo4rKAT0FwJcgPOfkHcQgzpQspJDnwac=;
	b=G8BFbN4bptN+weSZSb60BjtceMhudLFUiKLzXJ+12Cld3LsaZOvp8pdI4ef3+Sz8cpz7
	 GyfQXSMz9L3cY2XuQ6VecpeAp8oHhkGu+GbKibJndvz+Q6J1mP+JPQkEdIhNyYZLBglWg
	 ET8pGYJ91VBhIwiWaKHzMxPaBLTTMudCsx1MVpbT2beqg1XNw6vXJXR7dyJ+ZqodPzbr5
	 U5WWljLKwVqdwNnKLwelammGoRLHJACPJY2ZJ1W+cr8HA3RZZtuzmljp+GHRW0NjLSa/Y
	 2TSdVD8BrT45cleqltqUDQpx/ankIg+Qi9ueY0liHxUosQtkqh9Vq9g/3LW5idMFChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wrL+9HsU;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB898606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB898606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wrL+9HsU
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id bKfnxb6jeyb4YbNAZx73oQ; Wed, 09 Dec 2026 19:17:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bNAYxPC4F4QrnbNAYxPLmm; Wed, 09 Dec 2026 19:17:39 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b19a953
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=3OfnbWqpRXkE7MXKp-4A:9 a=CjuIK1q_8ugA:10 a=CszV_25IrEwA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=iJ2QixP1MrVjo4rKAT0FwJcgPOfkHcQgzpQspJDnwac=; b=wrL+9HsUtV3AvRRJJjij6giIEO
	M9N+PayikcXF/oWpcRT/AVVjXBvL1FdnBD1vIQdTHpzjfnYyZ8H2LRKc5iGApqR8R7H6ZpQBiCDVq
	6a4VF1uI28P70FfRVXPsKZMFBhatcI8yr1MiQYiCX9sGFbmisA8HIu4TrCSInZYMejQ4As1lEW+V+
	wVlYqq+ZNiiLgiwpZARIGrRapbSCWBr29jMKdzAIh4Zb1/WKIj/l2M0u5tc15jl+5F+1z/8X6Yo7P
	QGel5U+ohRd2sOKIVEJp5xy5XBGLdqShHVf9pL9FWC9huAbz0gIJ/pC53jBE/DqM0FZMgXcqETyPx
	+lHVGz8g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52098 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbNAY-00000000pyc-0UhT;
	Thu, 10 Dec 2026 00:47:38 +0530
Date: Wed, 9 Dec 2026 11:17:37 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Add Panther Lake and Wildcat Lake to
 the docs
Message-ID: <4090c8ff-0b0f-4e53-9577-095a6ab6b9d9@roeck-us.net>
References: <e7026f4928d9f969d2d127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com>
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
In-Reply-To: <e7026f4928d9f969d2d127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbNAY-00000000pyc-0UhT
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52098
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOUOhjTNDej8KjUIeoKSGKVe+O4kCrxt5ZtnlBs7LQ3sBM95kswfkC7XDpjuoibQsU0Zenp49oDYG8v23WyJL5lP+awFWbkBTt5ap54Rej4I7FRDKe0b
 UCQumpdpxP2VFS7ulBjB/HtheWc8K+VAWBLoCoiK4/YybWvE+wF73nV90k57zzNcxf6oEl6OiT5dxh2FQPAVpNwJK9qiCNcxVbxdQWvdD/E1g9plKmQQYdi9

On Thu, Dec 10, 2026 at 04:54:09AM +1100, Aveline Noir wrote:
> Add Panther Lake and Wildcat Lake to the existing CPUID examples in the
> coretemp documentation.
> 
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Applied.

Thanks,
Guenter
