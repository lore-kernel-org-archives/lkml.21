Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108852;
	b=GrchqMnvbaSVKw246JFT86SwlFb7DM9vojO6O5sL3F6Pua7gLtSVsvEF7VeoWjlbu7mV
	 Wfqk1IIvfYTqdnXM9TzSaFEoSW03yiVlxmwnIeTmygzsx3z0B2nN2jhhHL5Xdstn6k7la
	 nz3Rp1h1eD1QCMi0M1OSr88tOlnxcOqqA/wgy/jRu0zodMHx3lrxwPp/cuwEOGL/iyDdD
	 iWeew8J4+LZKX8qTXocX8LQPsgp1PY7NsVdEcNMjev6CW/hX/P5DysipAkr+vafh0We1p
	 KlfUqyACeJAUAQQ962WS8Xgw6i5qPmGWiD6zRWZoguIgt5nNJLI9c323za3NzDfhrlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108852;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=25FuZ1pPLcFy8ehTf5hoCPll/gFnb/fn9SiDjEW+qhA=;
	b=QyqTDuPttUTdUqAP9uL5m6js8ZzNJTQHkImUb6iF6VnPpgM9rnmFJDnn0fhScxHIT9tA
	 ANtsmwQ86KRgFyAgK1hT0Nm6BoPcNFD63WJVfa+NXp2SH5N3ACmW2DkYy0Vx7C09QbJ3T
	 WmqlQTfS4Q6d03FmWhLFiPJEzDtKNf+Xsyw3T4flcIgo/ceci+OS0N33RufuSnMU/4LmW
	 XPtcBvlBG6XzRrIGVTNBzt4El0x67k3Ab/1HXPeFZAiAB3IuvMpX0Pb3NH13cdiw/L7PO
	 ep4XpVBj85YLyZkjYEycIfRI7CoUti7i2dgPbp55KRQVZFMYBRigioLUyLGlNJvyfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Y6aUqfcM;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A7D606A31A;
	Thu, 24 Dec 2026 10:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Y6aUqfcM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=25FuZ1pPLcFy8ehTf5hoCPll/gFnb/fn9SiDjEW+qhA=; b=Y6aUqfcMSC2XVD/5efkT9GAbSm
	NJagYKPHiX7O1DRhDakr28NjyumlBBik+y213P9WOB6X3W1CTj2aRKmvj1+MyvIKdtpul60oUXoOQ
	clCkfycYwccGH8KFE+TVw+qY1JFnKyEVAlzMQ820ke3sI/XXwuMzPBV+z5q8f5hgQQTo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xggFX-006tWv-LN; Thu, 24 Dec 2026 11:40:43 +0100
Date: Thu, 24 Dec 2026 11:40:43 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>

> The benefit is that the link modes come from what the PHY reports,
> rather than from a list in the driver. The fixed list advertises
> 1000baseT_Half, which the PHY doesn't report.

That is not good. It needs to be fixed one way or another.

	Andrew
