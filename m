Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011048;
	b=ycpWXlHg77nitkrhHbUXjInBZOEq8W1BlFpcPwzY/qQaaecIRTYe7wYhIR4p9HGfhGwz
	 0HxYR75D6XuwBPfvuxvhDp7yihcB9qFMW0PwGK1LkXHmfVf0on3RLGAkIpbe59ovLT9WG
	 QXBtMpYV9uBDMO+0OoQACSDj1ClisCJ9anTKyRAZdpCaragCeJOeLTgdang7ZWbEeSeXi
	 qQJ/C6E0IqxRb8qTCpEFbh6ZAcQjLrBBRPxZNybbvnlhaTxNzrFu3tV6MnTs0HwklbbAz
	 Yf0hy8fRZyCn1y6/NMgas1Wbhp6AY14f+VQK7Y6H6jT85DEj0RavD8s76ztpCbDWQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011048;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7RKoz+7D+rJgPFm0L36YHDgEHMCPlHbASHSqH2eQ1Ws=;
	b=y/UvO2zvAD99q64E330udAFPUiMC1iaT6sPbXirBMsiydpqSeEUATRmCbJwOvXpfXgp6
	 e/FZfR9xAeqoeOB8mv9fqZMmyiSatKT251zYXIA5tuRcx5tyqrqgM5UkSm7qS5Uf19l/S
	 tZOfPCZrkl8HNPRhRqpyJ0hFEM2KnuDulksdSA4MSYKDh4YiPFAlMypfllqjD2lqZ4VwJ
	 gR9Tpdck0LrY+C8A8Eq/OWpl1Y864SnA6ckFAuisW81YANlC3H0cc9+h/XmDFJOfeJtpl
	 lCWeMqihUjUsN1u9eQfYVhXys/fwK+Z0RnzT8IT1ndFAoLUkJpbqM6j8+Et69BiO4YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Us8SySqX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB821606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB821606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Us8SySqX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9DE1E1476;
	Fri, 11 Dec 2026 09:44:04 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DE3CB3F7B4;
	Fri, 11 Dec 2026 09:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797011047; bh=jnBbjtc0W+1znUNLSU5SmaLD/KJr4TcXrPPQtH++qJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Us8SySqX0XHdA+M75Q5hz/M6qPL+B/DIXyWw5vfWnSmBbAfhng8GiTJHpQ93nXNJn
	 /p8E2AtbWWfePYbJ2ZvkfWsN0zc8uy3kaO7nd/2G7DUUKUDeKmVgqp1q8Yi8aItCVf
	 opns1dYiCsvNcS7fYzyOJRVaV2Ft2xvS8fGfyw+M=
Date: Fri, 11 Dec 2026 17:44:04 +0000
From: Leo Yan <leo.yan@arm.com>
To: Eric Chan <ericchancf@google.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@linaro.org>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
Message-ID: <20261211174404.GE7232@e132581.arm.com>
References: <20261211155614.730489-1-ericchancf@google.com>
 <20261211162013.GA7232@e132581.arm.com>
 <18f042e4c0b6b0d4.3137322e31362e3134372e313234.d8b9e.0000sendgmr@google.com>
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
In-Reply-To: <18f042e4c0b6b0d4.3137322e31362e3134372e313234.d8b9e.0000sendgmr@google.com>

On Fri, Dec 11, 2026 at 05:23:21PM +0000, Eric Chan wrote:
> Hi Leo,
> 
> cpu-debug and tnoc only use pclk ..., and for AMBA devices pclk is
> skipped there because the AMBA bus already manages apb_pclk.
> So setting .pm on their AMBA drivers would be a no-op now.

Good summary.

> Do you think it's worth wiring up .pm on cpu-debug and tnoc
> in a separate cleanup patch now (even though it's a no-op today), or
> better to leave them as-is until needed?

Let us defer until needed.

Thanks,
Leo
