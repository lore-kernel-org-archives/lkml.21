Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254617;
	b=gjgBD2oESMz2AKfObbYIejE7Hafy5TWiK60KIKjldmkbR4VtbESF8uqtXowCEXiAcrJL
	 gvaj9sN3GaxLMc6c2iCAreU/WeUOPYucLwiHjX7AMA3QjiH38ehSQ1Ijyey90qT7nRLYE
	 AfzsO9ABj5maj2IZke1l5qZMqHUSccZPgzoR33uVsxEoiR2BAi6YGK/v/PYQOsVWbZUwA
	 B5tj08ncyVCrN8rva4Qk3kWXRVfdY4JJccdur1k7p8J5OuiLC6+UNGWLrma7koyRJY6dO
	 lz2I5pCpEp75hSv0igpApgSVpqT40nlbwrmd172mqX5cUjziH4I9LUD08XQqIeJ1aQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254617;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jndgkp+4AfQrVKUNJLSeEcu4IoADRb3E+9i5DXoL6w8=;
	b=azqU2TVLJ0gYMAYH/jA1TKMOzaqoeLLfY+uZ292aaN9gJFNFy36UTiNgC//g0FbOnR1J
	 bnBIVAhr9BSGqPNjscTMRRwlHkAA6a+8cqYWX7fZWGG9KPXUdIUtZxYR5Hq3zslyA/JqK
	 f89wwgW0OaSUmD5iZBPjVACm0yAoq7rT+gxKfZtqHaUSC/sueSZw1TJfriV8OYQhsT9Z+
	 LPqTfa9oaK/HBZuDNmXFdL5AY5RdiQH5OzIw0hCBADn/dqCeQlrJyFbFppYVTu3jBL7pX
	 fYSN8KHCRpWh6y/xTh20u8uN53pBBSy5CJxrofwf53FtxX9eWolPhyH7Rwqh3JaxZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=k6lS1vYB;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A382606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=k6lS1vYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797254614;
	bh=ODm0NVDvaUr+OEUEQdO6yg0uKUYYFwbpsdW0bZPGyIQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=k6lS1vYB6yylV8mnHCfSErnDOA8PbJnyOtwVi/qGOTUO4ibNAGEQ1JgXTxxJZCOzd
	 UhCcGzW7D2cl+93mSQlDegjEo4SG5DmwW2Dtje5sRjopmazgI7mbP5LcZZb5dosrZf
	 iUB8egagXqHD112AVlOPdXyflMopYpVJkoPorMjdRLo5cKlbqvOdqGXw8ixkvmv3KA
	 PqSRwbd/PeOS3zZVWdkodiNBMEMp5CC9i7lXb0Hm2uYD7gtFquko8vRcOR10SEvKm4
	 xC24pVTn1aOwbRvo/H2MF1KQ/aInBwiPnLQBvMZIPNTvc2p3NVn88oXv/fjuEDx4IY
	 WVKK3ZRHyxbyg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 793AA17E034E;
	Mon, 14 Dec 2026 14:23:34 +0100 (CET)
Message-ID: <6acba2c1-bc83-4cdb-932a-fdcb2d2de2cb@collabora.com>
Date: Mon, 14 Dec 2026 14:23:33 +0100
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
Subject: Re: (subset) [PATCH 0/3] MediaTek SPMI 2.0 PMIF fixes and
 improvements for RCS
To: Abel Vesa <abel.vesa@oss.qualcomm.com>, abelvesa@kernel.org
Cc: sboyd@kernel.org, matthias.bgg@gmail.com, nfraprado@collabora.com,
 gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 kernel@collabora.com
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <179724681408.601956.15794973031056793521.b4-ty@oss.qualcomm.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <179724681408.601956.15794973031056793521.b4-ty@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 12:18, Abel Vesa wrote:
> 
> On Thu, 10 Dec 2026 11:34:37 +0100, AngeloGioacchino Del Regno wrote:
>> This series performs a couple of fixes in the MediaTek SPMI 2.0
>> controller driver.
>>
>> Specifically, first of all, the bank register offset for the RCS
>> interrupt was incorrectly calculated and would miss two interrupt
>> bits (which never got fired in the tested platform - so that was
>> caught by proof-reading the driver while doing other changes) due
>> to a typo (7->8);
>>
>> [...]
> 
> Applied, thanks!
> 
> [2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler
>        commit: b05a50e2bd26eee7d30de307231ef5a80fb473e6
> [3/3] spmi: mtk-pmif: Set up the SWINF channel before adding the buses
>        commit: 234647ecc92cd6bea7588105ca1009ef1b2d82fc
> 
> I dropped 1/3, since Haipeng Lin sent the exact same fix two days
> earlier, with the correct Fixes tag:
> 
> https://lore.kernel.org/r/20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com
> 
> The bit / 7 was introduced by ab1b3469fc28 ("spmi: mtk-pmif: Implement
> Request Capable Slave (RCS) interrupt"), not by the multi-bus support.
> 
> Also, 2/3 didn't apply cleanly on top of "spmi: mtk-pmif: retain
> controllers for removal", so I fixed up the context. Please double
> check the result.
> 

Abel, thanks for the context fixup, and more importantly thanks for the fast
action - anyway, I checked the result and seems to be all good.

Cheers!
Angelo
