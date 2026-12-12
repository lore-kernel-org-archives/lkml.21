Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096048;
	b=4qM+Txt2BHXMj5EwCggdjVzGaaRTYRGZKZtcSGLEzVZNAaF3B4Zzmpk+mBsdM1rOQqCV
	 BTVUawKT5JG9keKuhOTrqwPwaG3XK2AbBKCDiA0CPGVyf4APPr7SjSQs4zyQcxCElTxDh
	 ZQRwdwmz0bMaIUmO+UmdTYNsezQaAM3TR8CpowEKKBKXHvW40HHJhm0zne2QVwLeGPKwI
	 LQQbqsrCcvQn+PsJe1bN4xvM1nHln0aeZvOpgY4a/7jbseV2GOFmLtM/39LBLUmYgU+9c
	 31uVjbQZ0Y1ZesZowe6TW67c/qoYQvQjU58krPpiPuYVNpCgQSA63LRPZZ+rUSX/0Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096048;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=fGdLbHKbVg9XIcH4vjozk0YP0gdAtha5YQltpf9ap84=;
	b=WBVl5FdcN+tiDOfe8VkLloaY1rTUfPz4ckbF5eFcf0G4QdsB4XKD4E/+cMZpY2ENMNWj
	 DHfVBspBP6GuEQmjemijfVxl5N8BiaiZPfm2iMueBWk3rgjQfuS/udQsZVZWLH0MiM8+p
	 4gcUAN3tIBVR/WjB/y2X5Q69R0UIJC4x6QJDe3FzjflHNaLoYeR7Q/YrXgi+KHBSJQf0N
	 kMohasRZXYtne8+ktzHRsHyRGTfy4B6J/Tq/FQpee+j9lBmM/sbuR2GF4P0pNLnRMBI//
	 cIBXPQHzKh4sNHTYUIgB5w6ueIpuCDCEYcddx03Ji/UZZu2ZGLLHdVmccl2zGB0eicQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=R3jPxtGR;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473E4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=R3jPxtGR
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id c9asxaG0tVK9UcQm7xbgxv; Sat, 12 Dec 2026 17:20:48 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQm7xiNaNDPUgcQm7x8BnQ; Sat, 12 Dec 2026 17:20:47 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1d826f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=3MH-SCagSvRF0SbpOfMA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fGdLbHKbVg9XIcH4vjozk0YP0gdAtha5YQltpf9ap84=; b=R3jPxtGRkjxOpr51jt1TqbNKA8
	fJbxI03fOWXvdSOL/RRncF4pjkPt+SbgygTNCY5Ea1K9xDUTAAHgC4LhSNHS2J2o1HxVe0kpxaxdb
	FNTILacz68s0Fa8RA5twaPCo/lwy2EwxIkC7AcfwYMNf/hcN1ZZxeJK2glPz9eZ7G1U0Co2alMbxq
	EoELT/87NyUpZ5+rEaUM5yLY42a/te2rgp/XXhrMrsE0om+ZH/lANEPTLTufmIwfCgxbZu09N1Imk
	LUAxKFWoGlrBcBBm2kCIYsnnNwy6+1QUVLBXQst+PlB2xZ7Hi+IssGeYyQar3b/OJ98Hp+XQbdYX/
	Gm59TiPg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50874 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQm6-00000001FR9-3ViI;
	Sat, 12 Dec 2026 22:50:46 +0530
Date: Sat, 12 Dec 2026 09:20:46 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
Message-ID: <f25e1fe1-4d99-4788-86c3-90c8e49a1578@roeck-us.net>
References: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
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
In-Reply-To: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQm6-00000001FR9-3ViI
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50874
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 30
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOn9LRFxdpgjGXVYGwuP7KqYBle1AG2qFrU0L/imY9hkbLu6zwCneEsIZSczhHzOUMucoOuev82vmkcswqxAV7+7QfuG3sXql0wjEvoVKsQAloxFwbZy
 MVbhhcC63qEOPHRbbXrIVA/ihiFBa+oHC4Ud0Flhdna/y8+0FTAYisQsf8fPec+AkYLi+LB7a60XfsMHacX3VUnSdUpP1uPmaaxHLVwD3qJZzLEw7oaWKYH4

On Sat, Dec 12, 2026 at 01:57:57AM +0530, Ayush Kumar wrote:
> LM93_INTERVAL_FROM_REG() indexes lm93_interval_map[], which has 10
> entries, with a 4-bit field of the PROCHOT interval register. A value
> of 10 to 15 reads past the table, and prochot1_interval and
> prochot2_interval report whatever follows it in kernel memory:
> 
>   UBSAN: array-index-out-of-bounds in drivers/hwmon/lm93.c:706:26
>   index 11 is out of range for type 'int [10]'
> 
> With the register at 0xfb the two files read 1685091679 and 7105653.
> 
> Report the longest interval for the values the table does not cover.
> 
> Found by running the driver against random register contents with
> UBSAN enabled, and checked with the register set to 0xfb: 37200 for
> both, and no UBSAN report.
> 
> Tested on Linux 6.8 with a simulated chip only, not on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
> 
> Fixes: e46957edfb85 ("hwmon: Add LM93 support")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

Applied.

Thanks,
Guenter
