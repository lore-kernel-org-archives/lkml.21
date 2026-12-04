Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405344;
	b=HR8bUx+4Bu9Th2oGv7ZpetieJYzgITT42wfvbajYL9eag4oXMVmX0U6b1vSML24VhuOH
	 vrnD9/0gAmOaSj7b22ud6j0ftQJ5O/LchYIBC0aS/W7BI52O/CmfuY4DHJBILEiMiY5lL
	 FNZFaNYkTf+Oj/xt2UPkztLgoe2V/e5zfM/k0bWqQR2Ztig96sD3EMe3qpow1baQK8Rl+
	 HXNtsNJO8aH1rbuZZWxUNOuhhLekalIDHTGeZWh1fiaiSN+LdnmEEcZpVwTJZu83ghvfW
	 lB9+4pB9nWOGM3RJA0uuse/KXlW40UPPe1+pH9GzuznFweDe90/wHyp1/2LFFPpy8Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405344;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PHGAYJfHwKbDJ0OasXCSHfIHLdg4PPQp1WUb9hpDG6g=;
	b=f13cUFqahEuy4j+iPJIhlEgmELbrr6EeWzMS8y3Jp9BMbdbP47GLIXb8kkuagiThnKdc
	 dP0f9V8AV+bz1jru9WWYVfwFxMaz4BfhYgPqjbEStSoqLZi/oHHwmELDYGNJJeJ79Saxc
	 ICoNkxjzQmitNkPLA1+rWc7DwA8OqFNXttwnkWEzJTH9NfFpCbWkhd8P0AupV9gRsnWTj
	 sXf5XjjqPgeKdIxdKrXoPcVzy1+dqz78TqYEgDZx4gA+WmKiO61TaJIRXgXo3c2eh96ih
	 sIswJgCwkA4+DyoQsALJJup33fq0zB1WxVPwjueu/lbTf/SIyABk3tjAUF0L1YDc3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rjWC7sJh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E849606A332;
	Fri,  4 Dec 2026 17:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E849606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rjWC7sJh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BF67514BF;
	Fri,  4 Dec 2026 09:28:59 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 299EA3F86F;
	Fri,  4 Dec 2026 09:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796405342; bh=ile15RQnynAam6+V4+UM65sCMXEjabBZIJNVfZdEUnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rjWC7sJhAE1VyjZNdnkw8GZFSJY/x1G0dbU8Mw0wiD6aYnB7i1ZADbK23CBS03riM
	 USMNxEqwU8Daxf8bLktO9iuHU7EbaSIHRfjNXKYtxE9I9umoR0pbEvoeL1KartsUw2
	 +9h11oSPKckD/vzPDADxV/nEOvQ6gXS0WbCALjvg=
Date: Fri, 4 Dec 2026 17:28:59 +0000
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
Subject: Re: [PATCH RFC 04/10] coresight: cpu-debug: Bound the power up
 retries
Message-ID: <20261204172859.GG3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-4-69d3ad1e0fc8@iav.lv>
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
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-4-69d3ad1e0fc8@iav.lv>

On Fri, Nov 27, 2026 at 08:38:41AM +0200, Igor Velkov via B4 Relay wrote:

[...]

>  static void debug_force_cpu_powered_up(struct debug_drvdata *drvdata)
>  {
> +	int tries = DEBUG_POWER_UP_TRIES;
>  	u32 edprcr;
>  
>  try_again:
> @@ -186,8 +188,8 @@ static void debug_force_cpu_powered_up(struct debug_drvdata *drvdata)
>  
>  	drvdata->edprsr = readl_relaxed(drvdata->base + EDPRSR);
>  
> -	/* The core power domain got switched off on use, try again */
> -	if (unlikely(!(drvdata->edprsr & EDPRSR_PU)))
> +	/* The core power domain got switched off on use, try again if allowed */
> +	if (unlikely(!(drvdata->edprsr & EDPRSR_PU)) && --tries)
>  		goto try_again;

I'd add a helper to poll the CPU power state:

static int debug_poll_cpu_power_state(struct debug_drvdata *drvdata)
{
        return readx_poll_timeout_atomic(readl_relaxed, drvdata->base + EDPRSR,
                                         drvdata->edprsr, drvdata->edprsr & EDPRSR_PU,
                                         DEBUG_WAIT_SLEEP, DEBUG_WAIT_TIMEOUT);
}

We can then call it twice (one is after setting EDPRCR_COREPURQ and
again after setting EDPRCR_COREPURQ | EDPRCR_CORENPDRQ).

Thanks,
Leo
