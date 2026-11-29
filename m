Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912431;
	b=XmQ4wrCsZTnC+C6mKySA3qz3TBnBNHzborJ45lYuJB4QUxte0bloHU5QCSVXIltjN+/L
	 sS8c9Vzv8VEtcc5cloGTvXYY2hZVDGd9ETIvH6Of/vJM3ua6FALWfdGfqFuiyixIiV+8l
	 68Bk1bPamyLujka/Cc6I016d3W3FkZM7CsoaEfYEFF8Y95SIERSFFdXG1qZ9dtPht05IH
	 //zrhEhZatB6QjwXjG7bloJwcNPuO5Fqrp9aEBEzN9COTcx+75i7PUgmwi68f8Rs+EC4F
	 xWZ2PJhs4FRHzZTTb71RE6pwDIDCqEoMSW0qskGPYDWOCD1uusph71UuQAQHp5iYuNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912431;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=kiWvKzf741yKnVba+haDMgjpjnGE2jUPhf2WrV3ToNw=;
	b=ZlYJMxFBDvDBavGAHSsMPBNi0apMCthcAZI5EZxapUF9dSC4JCm7fDCP17symXLtJpoF
	 auG9fFcmW5F5ddDAE/tY+7yckJIFSKuqavgmgz3BQUDDD/AcbICt++Dp9zlcL46s1k+yF
	 KNIO7w09a847yH4w1JdYE/wj+/hSwYj94Jko2HHfNCqgr8FsxeFGPiPDgZfat/vbtfB2N
	 QC8WFGHUAiS/TWbK9DMB3KrTJVmJjPMLfac4KSQYtMive+rAhjciju1+xRnfN1Rw1idYT
	 nyTAD8gDTCwqYGePZHuphLc/oLzseXSBBW7hnir+LOvapZuIiZq2YdWevstLZy1apfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PyAq4iRw;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905BA606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 905BA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PyAq4iRw
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id XKhfxs1L1AR1iXSrWxKNyV; Sun, 29 Nov 2026 00:33:50 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XSrVxSrw7Gh2BXSrVxcO10; Sun, 29 Nov 2026 00:33:49 +0000
X-Authority-Analysis: v=2.4 cv=Aszu3P9P c=1 sm=1 tr=0 ts=6b0b72ed
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10
 a=oBGSyr-UrL0_s_d6Or4A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=kiWvKzf741yKnVba+haDMgjpjnGE2jUPhf2WrV3ToNw=; b=PyAq4iRwpGcvS967F1tzw83JWT
	ShRop57IUditdTx9PqTiEcdd2B6autLziCuLc6+V+/ovAn6iwQzVtnMBR89zrR79vDhmwGxCJDXbJ
	SHshKDkt7sv/m5yppy2LYtFjyEqHyC0PuMlGqoH8Lj3oMGu94aEPEMzwQkSt6kfVCY1/XwNcbraEh
	QdjPoQq5sROCisCbMIBJCxkrVsIFRGjI840MfezZYM4Y6fMAy+UPi+bFmP4JGO8ghf+54Se+s3EeA
	iXeK9ALlxTv7fnrXrYl6Tqajpg1LHaaMuIdL/pDmeV2b1qdifXr7ZgV4MhuC3JZBkdOPrinqRl/Fu
	8WAu7cAw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34068 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXSrV-000000030rL-0MOE;
	Sun, 29 Nov 2026 06:03:49 +0530
Date: Sat, 28 Nov 2026 16:33:48 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Tomasz Bojanowski <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (nct6683) Document manual mode on unload and
 MSI-only fan curves
Message-ID: <cba0defc-b9bc-4cf5-8a5b-f7abbe9a8a32@roeck-us.net>
References: <20261128205511.177514-1-tomasz@bojanowski.me>
 <20261128205511.177514-2-tomasz@bojanowski.me>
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
In-Reply-To: <20261128205511.177514-2-tomasz@bojanowski.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xXSrV-000000030rL-0MOE
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34068
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFV8VvS0TgfETuJ+33VOG2YN04rKgxJJVzMgl6CjQ78pdMFMR0UG6HhcHIBo0qD0+wALtgDOCoj/IbOAAhypysLam7sZnWJq1C57t8pTfmQAfS4Ltutw
 ys/r+IKZ/ezJh4pIGs+lrdkhOSAMoL7hsruG+trVucaC1LMpg9ZHjB7jHHIwzGC5iF6Q2FFNqkBIHG0i/D2gBe1qDedTr+v9KGF19kY6n3jSorYR6YThRDcB

On Sat, Nov 28, 2026 at 09:55:10PM +0100, Tomasz Bojanowski wrote:
> The fan control documentation has not kept up with two recent changes:
> 
> - Fan control was enabled on ASRock boards, which have pwmN_enable but
>   no fan curve attributes. The documentation still says that the curve
>   of each fan with a pwmN_enable attribute is reported.
> - Fans set to manual mode through the driver are now switched back to
>   automatic mode when the driver is unloaded. The documentation only
>   says that the curves are kept.
> 
> Update both.
> 
> Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>

Applied.

Thanks,
Guenter
