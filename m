Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096138;
	b=UTd+5XjOc/ZVVUkE6h2C77w/D4FGBWpRxmdG0vztBfnPVFWrmi9tn1P673PzwRH8+r+/
	 JJuLzwp7WWwu9sMy0LOElWYeV8NpQm7aqcZn2xjf0RtPVlRJfLPhTtAOKeeH35J24Zmdb
	 W9QoAGjKggC12sCGmrSBqOPea4imkCw93H4x5A8gQ/tRqUzEOfjHi/I9YVN5gAM6DQkIt
	 mkJBe1guuauHpGGCUvItvY+EP1fY17sJzxOwzkmUt0Zsalp8yz+ZfXc5Qpzzqur0IqO94
	 hSMAVKWSU2F6yUNHBTfpsTViRHo3CbM8CAbSGptSN5udxkxDZmjTmoGYpxMr/9/aEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096138;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=DLKtCkXocQAD4AQHywTNWsw1kf2wdbUbCEmUmXy17eA=;
	b=Lh1LfzGW8/7B7KaMMQlPXiLgSi+vMRbvI/eZo57EGQifY3QaPQM27RdVPTh4UsPfnC9H
	 SBydNhGSeWTLpUre3r4/4AZC+KOikuB4Gt2n3LT+DNNwa5w7+tqXyd7cDu+DONde5BVd1
	 GkPJUPHFnO2IcfBPnNOQ1KhgzrNNhXbqrMh3DLg1LlUGJbOFoPcCk+FvO98mP4z4sVUe6
	 Kxz0NSEPljO0fadBjvUnoT5oaFNPtpxzwMGlL9eqG6pmw4eySV68KVEwuvEZ72Hs6GMET
	 EdDCFk9MOgHCjLrnCqlHtFyh07HXfKiX/QCsfXCXvBCGPp3bKVJcmd3obOxvH8eiOEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vZbiDYFV;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FCF606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vZbiDYFV
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id cGP7xbgmEVK9UcQnaxbhIe; Sat, 12 Dec 2026 17:22:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQnZxUNpaxnYNcQnZxQ8Mv; Sat, 12 Dec 2026 17:22:17 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b1d82c9
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=2pFeM1Adeg5BQY5Tx1sA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DLKtCkXocQAD4AQHywTNWsw1kf2wdbUbCEmUmXy17eA=; b=vZbiDYFVNJIFBdW/KU/vxIFzlP
	JXeRQkkVfp77W1xyGF4ASdXAUfrjwH8XbPet/VLKw04cchXYrtaZf7zumZrgEf/0G2GKKw+3rRc0A
	Fmjj/IvdykzJybG7i7gMXQQjKHuuov2EONd5PcFrVY5OGA8/6oIkw7OrB+uROlrRRTmW30vThZRrV
	05kX6e+l67x9uxry63uVEJvsxaNTk/tEytw9OfshhQDTBiUc1w9M22nQVp2fnmHVNjWP4xMkyl0sd
	mcyna+ySZgvHxvZGqodAfyJiM/VZwxMKbLMtyWDuBnd8cvjF8N/H6z0c0iF6dmxoFlg0CdpvShJ0N
	QqNgeK+A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60512 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQnZ-00000001GmM-0glY;
	Sat, 12 Dec 2026 22:52:17 +0530
Date: Sat, 12 Dec 2026 09:22:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: clabbe.montjoie@gmail.com, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (adm1029) fix out-of-bounds read of fan_div in
 fan_show()
Message-ID: <a2025198-e253-4c19-a218-ba0bafe28b9a@roeck-us.net>
References: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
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
In-Reply-To: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQnZ-00000001GmM-0glY
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60512
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 33
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFst62OFknjsx+Uf4VI4LuUInsuRUSulyzdh2KuBMNU78abgnsmoTnOVz/QFm000kWm32N82N+XDBTFLim5LIQ3lSDTU/pRxL7Ecjrjl3WsuSxhE5tk7
 MXQh1FaNrTfM7MBhXQ5ml1AWVy1sI6YTidj+oCF/cX6D+RpVynWglWAqY14OlEikc9vdtUU1rqWqqemVm7/Rh1T3urCzW3YNY1Z/LJEMgk2BUPXFQyCrcVw0

On Sat, Dec 12, 2026 at 01:57:51AM +0530, Ayush Kumar wrote:
> fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
> which fan_show() uses for data->fan[], a 4-entry array, and also for
> data->fan_div[], which has 2 entries and is the last member of
> struct adm1029_data. Every read of fan1_min or fan2_min with a fan
> reading other than 0 or 255 reads past the end of the driver's data:
> 
>   UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
>   index 2 is out of range for type 'u8 [2]'
> 
> and computes the minimum with whatever follows the struct as its
> divisor.
> 
> The minimums use the divisor of their fan: take fan_div[] modulo its
> size.
> 
> Found by running the driver against random register contents with
> UBSAN enabled.
> 
> Tested with the same change on Linux 6.8 against a simulated chip, with
> and without it: UBSAN stays quiet and both minimums are read back. Not
> tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
> 
> Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

Applied.

Thanks,
Guenter
