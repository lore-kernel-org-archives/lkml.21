Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099010;
	b=xioxZJRLb/G1J7nd3HTWv9UVhBGTAgjqjQsdq6SHiJCCeK0ZBQCadi6OH9GTWQVnuY//
	 YubXMfWw4yeay1eD/ya/K7j3zKkF8TIcNJl2HcQ1U6jTQ/pOo6g95iRiTClC9OQkB7dyy
	 qyGfup3vlf8ysH0VxfNgMJTsbksy5T6qmJ2dreRE8JR2azP+tRo/c21yECHIDI5yzYuwO
	 0wMUk/AYxW3zzXz49jk46fJ2kn1KAf1TS47mtPQOTQeifO62qOnEvWbCbrre6WT4rIi33
	 ZeLF7P9PDx5VtzLZlMzTg2zoaIfQ/dO4j5vHfuuYj3USUySq91DyraZB3W7dER38SCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099010;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=bquZVgfYJHbUaiTSt4JU5DLQ2G60kwvuRimopHAqYag=;
	b=aSCAQIgJ1wrQ+jeg39Tacc16tIG7T/xBXfB16h1asLlA5WdcgJ3MneCsRQ0MJrurWX3w
	 f8ZWQK9BcrcrK9gVuHIlXuZaexcESOjnlC+vauvVzUnF6VqVUZu9qxuL2EirwOCp8ZlkI
	 6SOCjNQUCT/aYEdIb3o2bT82qHX9ODQia3mtM4uhjA+pL/pkm0uWLasDBTvs1NmN6CbIw
	 I3im07a6lKdelyhoIsRi9CeYhWNw0FfY4iMWpS/rhW/w8IPB325GPOfoNFiH08IL3XJaX
	 LTk9IJT8BY3dPwnwXt64rJfNm9DyfJPDMG/0gFestpPGpgg6FwOsPEWdmi6rtUdbu7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Nq4SGy4U;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE73606A31D;
	Sat, 12 Dec 2026 18:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Nq4SGy4U
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE7CF102081;
	Sat, 12 Dec 2026 19:10:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797099003;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=bquZVgfYJHbUaiTSt4JU5DLQ2G60kwvuRimopHAqYag=;
	b=Nq4SGy4U1MGZa9KY8mMm/LsQowb0al6/VV6qKmosGL4D6UaOtKmINvodwRSTfdGsRAGfhg
	kkf/86mzD3qyimhwk/UpNqXQsnSRKcHzmGeNxEPUFQcKOqyvMxrSRALpauTILDAwkYuGL5
	DtlFsdCYkjY0OO/Jr+gDSjf/QjGZDIfIiqmF4pZZKF7v19bOvMQcHIpKL0H9Wq695tJkb9
	ie3xfamDITEnntg8gbpFbcmeveqzOj/1XOp2BWing8EdFZvduHAP5kk8A/o1trvU2vI4pf
	kAjX01yfWWDJs4iDTPtBUJrhP8ksAvV8zPhbDMTstda0eRYb0oB8GWRKQ5sPcQ==
Message-ID: <5748fea3-2cdb-4b3d-aab5-03f311dd4d0e@nabladev.com>
Date: Sat, 12 Dec 2026 17:13:23 +0100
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
Subject: Re: [PATCH v5 2/2] phy: stm32: Add support for ST STM32MP25
 USB2-FEMTO PHY
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: linux-phy@lists.infradead.org, Pankaj Dev <pankaj.dev@st.com>,
 Rahul Kumar <rahul.kumar05@st.com>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Christian Bruel <christian.bruel@foss.st.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Rob Herring
 <robh@kernel.org>, Rosen Penev <rosenp@gmail.com>,
 Vinod Koul <vkoul@kernel.org>, devicetree@vger.kernel.org,
 kernel@dh-electronics.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20260902141312.649406-2-marex@nabladev.com>
 <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/8/26 10:59 AM, Dario Binacchi wrote:
> Tested on the STM32MP257F-EV1: USB host through usb2_phy1, EHCI and
> the onboard hub.
> 
> Tested-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> Marek, patchwork (linux-phy) marks this series as "Changes
> Requested" and the only review in the thread is the Sashiko one.
> I can test a v6 on the EV1 if that helps.
I'll send a V6 shortly, which will be simply a rebase.
