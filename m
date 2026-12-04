Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405584;
	b=jHHPB3QptdAG+i78C2DmBBtMbIUkhf+znuf8usr9F1QZfG1d7LR7sGgRLFvSKyA86+Ol
	 yDZ+yp9BuFpMZ/Nxg103mYvcuEE99RAh4dFWNZrkA2th1GLPv0yHPijsm1UmlS06EBXLU
	 3OAVmEqUpbGERjW7MUUWuXDw9QwKyBgpooB/2vtnmUXwtTOH/u+zIVVpmLydtQl3HdP1y
	 igzr+7AFKCJRMtnquNl37EXCjwHS3Px5mI1ZZ8agp63smKiZJfbt+OUOJwRc9/MkOsSvh
	 PjoCqXdlLYRqrgfzV0VnZqgcM8aq5hIiOv+K03ksDNOjnWVfw1lQbkSPTom0PJIawUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405584;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zXYcPDeTq5IqdiX4wN8KccgzyoJn3dLIT+JAiqUDsag=;
	b=Up0F3vNiGn9hlg4kUEvTheEZIMIdJfk2rp0ACDYTWvgUCa4WwhTRPtvmKapbDnPs9uSU
	 K580mMBUujVYRiqsEM1UoMNkoxtym3PHonEFUOlIiVs3pyD927CDldfzemSFVCbpeHOGW
	 ibPjaK1WT6p6LjOWM87KNCephH1Tt7FBzZO0slz1fhzigLRpvnllns8psnXmAkCaGjx67
	 k6oMPm9QXoIkEuuxgjQTiY5jyhdTTXGEXFxTPT6L7pRbp/YRygH1lNZ7eG1vFBN6PBKYM
	 QuQDXnP5CTd2sS/ZMgSJaKD03nlIVHdlF40wlu7UBCo2l5PavI0ByuMn4fdM5YPDPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iNgAhoc9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D419606A322;
	Fri,  4 Dec 2026 17:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D419606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iNgAhoc9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 75DD814BF;
	Fri,  4 Dec 2026 09:33:00 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D30AE3F86F;
	Fri,  4 Dec 2026 09:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796405583; bh=qlj57rHDdYPxTugxBGDgYowD6xngV05W9Mojpza9Tts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iNgAhoc9/jysDd5WjV8Wp/KQ69DvnhORYmMZ293M+wbTTinGErb5Q+uDuNpyls66C
	 x91BQgXW7AGkffUY0xxF7KKH3uPvjScraFRWiPD8cXAFxaXspp5kPzbOCeSttwBI9U
	 BGDkjiAp8V7m6A+YKptobpSOC4IYsspdEg17Wvos=
Date: Fri, 4 Dec 2026 17:33:00 +0000
From: Leo Yan <leo.yan@arm.com>
To: iav@iav.lv
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Douglas Anderson <dianders@chromium.org>,
	Petr Mladek <pmladek@suse.com>,
	Feng Tang <feng.tang@linux.alibaba.com>
Subject: Re: [PATCH RFC 05/10] coresight: cpu-debug: Do not sample a core
 that is in reset
Message-ID: <20261204173300.GH3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-5-69d3ad1e0fc8@iav.lv>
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
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-5-69d3ad1e0fc8@iav.lv>

On Fri, Nov 27, 2026 at 08:38:42AM +0200, Igor Velkov via B4 Relay wrote:

[...]

> --- a/Documentation/trace/coresight/coresight-cpu-debug.rst
> +++ b/Documentation/trace/coresight/coresight-cpu-debug.rst
> @@ -182,12 +182,12 @@ Here is an example of the debugging output format::
>  
>    ARM external debug module:
>    coresight-cpu-debug 850000.debug: CPU[0]:
> -  coresight-cpu-debug 850000.debug:  EDPRSR:  00000001 (Power:On DLK:Unlock)
> +  coresight-cpu-debug 850000.debug:  EDPRSR:  00000001 (Power:On Reset:No DLK:Unlock)

I'm happy to just print "" in the non-reset case, but your approach
works for me too. Either way,

Reviewed-by: Leo Yan <leo.yan@arm.com>
