Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355799;
	b=wHKxKPurr65Ax5A+JgIQwHN3S9d4KOR+Xfo8FYWRlOLMvcNWjJIGZWBT+tk3jPS/sWZZ
	 umDAsQXWLUFE9zHuvJ+H3lquxmM7f+MBdrvciCLM8djP8VHCC8IXDucByBldxfnG7hp8Z
	 pAxv0EDLUVsAhUcYH5KPCXrtDYuzkGLqvj8HMgZdxsNGLBwVhxbzkcFSTP+Or0nQZpN2D
	 bIa01hWOrVGPDo9m2XqyEE9sTzefNpvMYS9/I5KY69IDiZGmXJQg3bq1PMdK3hPQzU0+Y
	 MRQqZGhwDOmQwUscvYjllyhGcwUdJ3nzEPl04hylmhtZnUZfQ9o1HW1Eetg7bt6fNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355799;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=QamuVzJgpx+V8xceaF2PeBFosE3/SIrsD6E1Fdis1Dg=;
	b=367WnTO4VnSYuja+gfL908aWn6jIXIoSwUdGDbYfGqa/M9reOGpjyx4qARNPSGL8qT21
	 Jz/1vjghh1/Uvrzj7mwnhegbKorQaou/6HJAi/ZWcFGVG1KTrRgNwuswU9SSkhSttCYkJ
	 Ygd5eni2tQbTdyuoS8waws0hKi8R3oYBGnhgdSQnv7cbcdcVsz7wOEP625Elyjeo0vNfM
	 H7928mA52HNg3flckxObq+MStkmfm2zboovy6MgZQRVbrFQo+k20IHAQjN7O9BIxVniWZ
	 QuaB5l6Iz8hEmG2wh1psGkEq43NUuuhu4FjYws9xlyfBi3m3XcmfZ1MN3DWRcjWGo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ujrH+zAD;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCD6606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCD6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ujrH+zAD
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id dW1Tx8k3xAR1idWLexYqaU; Tue, 15 Dec 2026 17:29:58 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWLdxkMIMdTimdWLexJjUt; Tue, 15 Dec 2026 17:29:58 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b217916
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=r0K1Fs9XUto5O090RI4A:9 a=CjuIK1q_8ugA:10 a=ST-jHhOKWsTCqRlWije3:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=QamuVzJgpx+V8xceaF2PeBFosE3/SIrsD6E1Fdis1Dg=; b=ujrH+zAD31G5sJMY21XXOUZgYE
	v/nM2BR7wLhcTqf6MIO2wiAqGixWk5PUAIpVhfGR9zOdTnxQgyyinO08r4tiPTEuPzAZzUq4nt7MC
	1zb6SC855rYbrzAeS1fpNowUG0iPiu5wAmzrjc/EQMJTVr7P2TBfHTc8fZFA1rfBGJ5DD65L9F8sC
	jED1QgrNttTmrrz/KkZJwHOVXkVyALlPWwztPIJIGUb5HPPnHrKYGaJt/xzswhvIWtnJ6uxqEV6A8
	Q+5YzgasfiNQ1saPoLkVN5cTiO59rusABpXhMI5K5S/juft4qQWN0uocmi81/a3jzztBW44/uQqWp
	fs7OtQQA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49846 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWLa-00000001LCE-26Sf;
	Tue, 15 Dec 2026 22:59:54 +0530
Date: Tue, 15 Dec 2026 09:29:51 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] watchdog: imx2_wdt: Use dev_err_probe() for the
 clock lookup
Message-ID: <6599fea2-1b39-44af-ac98-057cdbb264ff@roeck-us.net>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-2-stefan.ghetu@nxp.com>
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
In-Reply-To: <20261215125024.2253228-2-stefan.ghetu@nxp.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWLa-00000001LCE-26Sf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49846
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 23
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDahveTHi5GhDNDWjCpM9Soc7O9ltzIC2uP2i4fnxjvfHafYMbJSW+33ThFslGOylhr5xP2ZGATzj3sS/pIVHsbOyG47dDUfE6ru+ohmFTdUWZ44Sv0N
 guatqSMIGAAIvth2nNgniiZGrsemoFZyzTEJT3dsCAj85t0E0wSaa190d3l91gLmN9KyUPfgeu5DQ21JhPN1OVvY2gFchbPbgCtVcdJ627Dr7Rg0MRLTzd5R

On Tue, Dec 15, 2026 at 02:50:22PM +0200, Stefan Ghetu wrote:
> devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
> yet available. Use dev_err_probe() so that this case is not logged as an
> error and the deferral reason is recorded instead.
> 
> This is a preparation for allowing deferred probe of the driver.
> 
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Applied.

Thanks,
Guenter
