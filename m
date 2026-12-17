Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493019;
	b=dZT/V4lW6uQ0YXYLKmsdXYIpCdGo/n3/0hZzkVn8ixhv7q9Eitgg+v+F4XhsB0WcAacv
	 83npHCQ8rhaMHd1CNOpN2gFaIf5ka4t3FRzJanWRYcw5HIFFpZh9ROWd7dQiHOCPqCK42
	 dWu/uofR7hbWD3tuagWkX+NFAFLTCI30nnm4CXvca1PDiTQQoW0bA8MnDYa4bwIHYd5et
	 /JRxCi8OiJAEPa38DVBJPJuJrokulHhmFizEmgbZlrrkVos0hU9xpg/iibVNPuNNISZcz
	 O+iGC/YG5NBzA9jLFsy8a2/RV1exp+wn+0JAUFmRSq2rqkOT24G7k0B67XEZDkZUt3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493019;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GT+6stTAGShecyEkd0C+uxl3xxcJkCXCRBQZcWJwofE=;
	b=bNYXTw8c+F35PVbSby0M39rPqEUOFjQVC81Ao1PQva+KlapAlr4KGYgK2IDqa8O43hPN
	 CYsRjtGmPjLfMzYERncnx9/7g46ms2Lm5MKTvUJqDfuzFikuAIUjSco8lH5ru9vDJXP9o
	 e4LZKfBKCM2QyHfPprK1HaJiDc5Vqaayym1luPY44PggosueC8s9XQNQxRyMMaP2nUf9v
	 oGaj4nmgkgc81u8ZbwIPjboSqfEI4F7irUywW9fSfvXUBFhIuY8y9iCz0Ef3+dCbaBMEx
	 t1KPUKbY6eRoSRxSv3gMzhroV/UeqSv2JN95ihbybzt0+NoYdHDUAJm7Fq+l1g9z/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vLlrOY62;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8D2606A31D;
	Thu, 17 Dec 2026 07:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vLlrOY62
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B63EF4E419F8;
	Thu, 17 Dec 2026 07:36:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7ADF7604ED;
	Thu, 17 Dec 2026 07:36:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EFB26103C1FFB;
	Thu, 17 Dec 2026 08:36:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797493015; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=GT+6stTAGShecyEkd0C+uxl3xxcJkCXCRBQZcWJwofE=;
	b=vLlrOY62JELBB/8ht7czGdQ4xE96yf/6tZ98qA05Z9EMyX8Z8hV9vFaAOUOUsGjAUseOoL
	rVnoSVFdiBzwvYQm0BplHuLB24G72Qj0sAOXVCt9Q3nINZ5JP4RggRzlJqZpSaBUP+xt7c
	7VmKgn0ODovSeZdeCCFemfdWxopX9GwZOGCwA1woDzoavv9oltDuXSrN5pNZdDhzWLvlWN
	1rNXMnGr++kynex4kyX8qIR3tU0Jot/VwaVz75aSvVZvpy3iKA2hNeS5nTJsk0daycJTD8
	rKm+QFEmwf68vjkXqovU1BOxyPbpbzNArrGwuB+U3KvAAVge+TwvErRAcxCLqA==
Message-ID: <e6bc3cbd-acd1-4c6f-8d9b-03ee3e993f4b@bootlin.com>
Date: Thu, 17 Dec 2026 08:36:48 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: Introduce a selftest for
 ethtool EEE
To: Andrew Lunn <andrew@lunn.ch>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>, Heiner Kallweit
 <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Florian Fainelli <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <20261210155631.149671-3-maxime.chevallier@bootlin.com>
 <37e6bb37-9cd5-42e7-ae37-541fc4c451e8@lunn.ch>
 <5ceb7e9f-6423-4ce7-ae22-2154cd241db9@bootlin.com>
 <81eff0ba-ec42-47a5-92dd-5f8aca93cfd7@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <81eff0ba-ec42-47a5-92dd-5f8aca93cfd7@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/17/26 08:33, Andrew Lunn wrote:
>> I was also wondering if we should throw-in some tests that would actually
>> run traffic through the interfaces with LPI on/off on each end, as a poorly
>> configured EEE can also create instabilities, but that would also substantially
>> increase the tests's runtime...
> 
> Is it possible to actually determine if LPI is being signalled? I
> don't think there are any standardised counters we can use.  It seems
> to me actually testing EEE is working is pretty hard. I ideally wanted
> these tests to find the issues being pointed out by review. Review
> cannot actually say EEE works, just that the negotiation looks O.K.

Some drivers report these kind of stats, but we don't have an EEE stats
group :( maybe we should, but for later then

Maxime

