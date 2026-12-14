Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279155;
	b=Bc7XnlKrE6B5YE0Htc3GUpaKLChtSC2Zro+SqrCrk7yjZk8dtYxI7CaxnbekPzTa8YF2
	 +/81NdYjJHQRlIF77emioaBsEIPjltY98zH5N8A91nOlxZPKjwEqzag4H9iOcLJlZc6gW
	 syO3+cA3Dbtf1E+PHG32YnIkcA689XjYQauzd2XqEs4eAVqikYJan1x8RyXk2mk7aTHmL
	 HfPSwYaxbx+Coq4VM7M+B77yUAJATZz4MZV0Xnf9i13N6hLoIqYsJSSN4c+cgBN0Bp4NY
	 6wUeZg6DZPV+u5RsG5Wp9Vg25tAOODftxMxCG+2AfBd3L4zvvl+QEtScV//g+CKPnQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279155;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=AUwJot2oXOZ4ydL8g0mEI4NHgz97TkO9vgj/DuKZ0/w=;
	b=LgoiYZhLU543tvGDB9sm6QuFG9MPtLTTGSd9XnBfP3L1cr/ueZ1sTHr6mRJ/LPXmo+F+
	 BZ2pWdmzrf/ekXpq3BqXBUUADkqVpxYUcnZren57uKRy9gmQZt9V+D+AdFmLhxjHZMd3G
	 3s09RyX6BlxK+r7DxVF2AlivzLDfLef9iKYLwfiRpRBSZq+WOfqu2n6xBvXA2wwnrRKYq
	 Q/ntFUx07DpdcqY/Yazmutzgj+aqGYx5/Ezo4PeTxHtnTRcYJEbDznNPZdaiI4FtRwBff
	 z2ZDSNd5bCegklYjc6nXOrsXS4Hk3yqp4XS+V6Urfcnjjjwcd14pFm7f+ThgPhguVFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=JBOSCdw2;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2646606A31D;
	Mon, 14 Dec 2026 20:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2646606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=JBOSCdw2
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 97F5A10215E;
	Mon, 14 Dec 2026 21:12:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797279142;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=AUwJot2oXOZ4ydL8g0mEI4NHgz97TkO9vgj/DuKZ0/w=;
	b=JBOSCdw2EzRmUC1Fgeolm1902XyfpgK/gubzmpKGLzKzsm5p3Rp5TGPm9VEKFsiinM4FIp
	UQCw1hma7p/Qupd/yGYJ6jXgLDkjB0m8G6Ak69Yxmwmu/rAtw37xahFQni1PcBCJyRih08
	Z7W8rSZt943bkt7C1sZqY41Sq6V29hgzX+eSK7ELfD1e8b8MKn02UvZGG6pJBObSZrIEFl
	RhlsIyxLGnofZ2qKzOLUwiATQMLlIR/hjhhyJRCWRfY2thRi2zJf4VpUOXrL/V8a75ib1j
	XqppfUW5uk3f0HD/qeMw0AMUDCI2e+Ya9LEyHjxqJPOUK5UHjmFQkEa8KTcnWg==
Message-ID: <bcfc94f1-e59a-44d6-be56-ec953382d997@nabladev.com>
Date: Mon, 14 Dec 2026 21:12:16 +0100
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
Subject: Re: [PATCH v6] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO
 PHY
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 linux-phy@lists.infradead.org
Cc: Pankaj Dev <pankaj.dev@st.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Rahul Kumar <rahul.kumar05@st.com>,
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
References: <20261212180851.160666-1-marex@nabladev.com>
 <456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/14/26 6:52 PM, Fabrice Gasnier wrote:

Hello Fabrice,

>> +static int stm32_usb2phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
>> +{
>> +	struct stm32_usb2phy *phy_dev = phy_get_drvdata(phy);
>> +	u32 mask = SYSCFG_USB2PHY2CR_USB2PHY2CMN |
>> +		   SYSCFG_USB2PHY2CR_VBUSVALID |
>> +		   SYSCFG_USB2PHY2CR_VBUSVLDEXT;
>> +	u32 val = 0;
>> +	int ret;
>> +
>> +	if (mode == PHY_MODE_USB_HOST) {
>> +		if (submode != USB_ROLE_NONE)
>> +			val = SYSCFG_USB2PHY2CR_VBUSVALID;
>> +	} else if (mode == PHY_MODE_USB_DEVICE) {
>> +		val = SYSCFG_USB2PHY2CR_USB2PHY2CMN |
>> +		      SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
>> +		if (submode != USB_ROLE_NONE)
>> +			val |= SYSCFG_USB2PHY2CR_VBUSVLDEXT;
>> +		mask |= SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
>> +	} else {
>> +		return -EINVAL;
>> +	}
>> +
> 
> Hi Marek,
> 
> I've seen some sashiko findings (as Dario I think). I'm not sure if Vinod is expecting them to be
> fixed ?

I have seen the wall of generated text, I didn't have the willpower to 
read any of it, maybe next week.

-- 
Best regards,
Marek Vasut
