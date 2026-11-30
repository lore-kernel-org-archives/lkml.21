Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036209;
	b=JHiQPg+kTIn1hNt0lBcLwXSj6FLObQnkqnbVMpspCX6v4R3dQewDJXcQW65iSV0juoh0
	 yFLjUZ22EEK5j/jIThGNUqSaMYKwqydgpFJhbN4NtaRbKpW56NuMDQ2nvvHTJqOBGKY98
	 eaJqZ5Mjnq8Kz4OiSzU6kmCBAHIluqhM/s/R5Sy9KiTP00SRoEZAnlTW2FzDCsnLt9dhu
	 2v8OFltHpO78ctp68RRTTCf4Y8RbCGjNSoG9vz3LqfgIReW946N0QWwl3SGYSlaNfol02
	 Vlhe4trIIwaaTHw52w4j7twIYyIcWk6STCuf6nTUWmIBhHZb+gheUH4/HG0CLfaspmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036209;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gooQawesv71Pcfa7eQ6hOMx3miYYHmYNYXHTbF/LZkw=;
	b=mm2gwlJ4XOidBjETvpC2uT+Qjh2GfnoZYuHeet+XT8U/HnCGmR4v1Mssh8sCXyVm2iSU
	 zhvtDVx9/YF3tUcjzXRWdMhUAzwJEWuf5QynpGA0Et66ED3Jt0ZplcOuIbwgGvkzRfcF9
	 5usBbsIm+qTogGwR4DEvEVNHoihlKQTjPZ4Rc1W5x3UN8QQ/rBAHS/MV91ahaEf5cV6PJ
	 dMexvMSle1wMvHDymeGsLdYm05Rro2x3Jz5rDD/PlLzsF9uOOqu8JIsnSjW6dnelu05fL
	 YUEzzIWu2OcKE1a3y4wHkAU+lWVZv00gviqlTnWTv9Bc8Q70qGHVb3zpizs6LcEV7Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="NsqboM/l";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDCC7606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCC7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NsqboM/l
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 420681570;
	Mon, 30 Nov 2026 02:56:45 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3229C3F86F;
	Mon, 30 Nov 2026 02:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796036208; bh=S1fpiubNhNhl+fLY79mGo7Uk5+sRoaY2XUuMaxUUloU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NsqboM/l72tTj5LHpE9qzCfDAJFB16fYhX4tojlvUhS78Tqc5JXSbG6HNTvZ5aEG0
	 h2uFYL2cU449DB0e1xVCJJ+6BM6s57mRKgyf45i8kb8NmU/13G2ce5Za0NLqmbIvvd
	 ym1FHgE7uGlRjzWtjJ3mPQSaVqOjDAlEUIvwMJ0Q=
Date: Mon, 30 Nov 2026 10:56:44 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] arm64: cputype: Add Cortex-A320 definitions
Message-ID: <aw1WbMuYxzSSo3V5@arm.com>
References: <20261127151157.406111-1-ryan.roberts@arm.com>
 <20261127151157.406111-2-ryan.roberts@arm.com>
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
In-Reply-To: <20261127151157.406111-2-ryan.roberts@arm.com>

On Fri, Nov 27, 2026 at 03:11:54PM +0000, Ryan Roberts wrote:
> Add the Cortex-A320 part number and MIDR definition. The MIDR_EL1
> description in the Cortex-A320 Technical Reference Manual specifies
> implementer 0x41 and part number 0xd8f.
> 
> These definitions will be used to identify Cortex-A320 in the BBML3
> allow list.
> 
> Link: https://support.arm.com/documentation/109551/0002?lang=en&rev=0002-04
> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>

I thought I acked this already (and patch 3). Anyway,

Acked-by: Catalin Marinas <catalin.marinas@arm.com>
