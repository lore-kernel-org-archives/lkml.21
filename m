Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127497;
	b=1VWjlZiFkq9UNT/MwueWDJbjGwitem1QufCEwrhCIoKD7ADmtaW8az8AAI0eOYyqXOi/
	 fMoi+I39EKx0FAttmRwV6fCoTgnxnZom81bxBQbHMYF2kNSIo8cgM8FIxouPk3nn7R+TN
	 LO7VOMKQx0E7m8MzZGzctgOjfiXbPiDYDt03vTB/JWtVpTbC/PdJKC0ac5J3DLRDeQBJT
	 R2EXgNG6rkNc+KRf1MpZZkIr4CBCML0Dwr1QlsC8eG8uaVOtWpimJ/x4eS42uyDzlwLoE
	 E4mVQDlWkoh6I8ITcR22c6KPeiGHk68qtzmYD8eEpbUDvX481ie4NkqbHUyX8E9MS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127497;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=WjyHeZydQQ/6zYSsK7v58bK263VUtqah6u5lkXDTUlE=;
	b=ZuGaTYyFqtoRmmtPM3qu5NEzdjyH1aI6vuWP8oeRRsbxXJt7VWAg9GcCKHIoltxeXLS7
	 5xZoLN69ct4uhIQ5zsyX50rYQnIowo3UazV8/OAQqcK3SQEvt0x6K6tQ3SkcGTJrYJEAi
	 JoDh7BTyXIA2Aoi8FcUDmpFpqUIxI3yJyjTzImD4Uk4w/3n56sD1jwBtnhqTDcHZQM5/8
	 xOmzFVTWzCSkFkRxTczAafr8VjQvRttunUAj9ZVonT32MCiXePIJjAu5lrTu8fCD7XO3H
	 pXq/amjfvvO4RhEAIag1x57PEAnkJ2lwqd5cEsZVOClMVy7hkqP3cbVSUr7JRdwEpXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="4ilqiOL/";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2371E606A31A;
	Thu, 24 Dec 2026 15:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2371E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4ilqiOL/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=WjyHeZydQQ/6zYSsK7v58bK263VUtqah6u5lkXDTUlE=; b=4ilqiOL/zJvxN7sdmsU8bnnZJB
	lyh/EGbyhSemSRwcr78o9458IopMl535YpjllOVUK9zByHRkHUp8Bv62UKpM/BoDEg0S7WIs1O4Nl
	uVzhmXzeNVUgXbjJnlwESAnAogGfaZokJA1TKME3ku1KMwosqnYQmf7DM0dvDBl35Z+A=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgl6E-006vu5-25; Thu, 24 Dec 2026 16:51:26 +0100
Date: Thu, 24 Dec 2026 16:51:26 +0100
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
Message-ID: <2212ad09-a0ef-4c31-9cde-2b57a8043482@lunn.ch>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
 <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
 <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>

> Do you want that changed? If so, I can add a patch clearing
> 1000baseT_Half in aqr115c_get_features() to v2.

Ideally, the PHY should indicate what it can actually do. Either by
reading capability registers, or using the correct hard coded link
modes.

	Andrew
