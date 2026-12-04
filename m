Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405888;
	b=oLgZ066dWKpmbjAAdxGA1mvT/2QXY03NuQqnFL+P+TMEIEw7IvaiuSPRBgRNZ3Bl2sxq
	 CUJtlvuW5sQI/bWbo2k/36beHJYTXeDovJg+2gZj6USu+Z/HQi7zjYrlZnmUEuxRqfQkn
	 qeUfPspUlKm1LXh5dA4km9cpV01FMhq8uwpib5u+WgI9JO+moXKX5QHJMUtBA+Oa3jIHO
	 xnsCIWCBAPak1PcXqg3QeT1jbD9/7MwglHm1tZudOxobXAZKSbyasg1+KT6gUzokYqbv6
	 V8HcyIFg+sBJlx99qd8e9eocv6WyHXI3LTj2aYQc1w8dZvNRmKk2Qr7GmDkYicKKP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405888;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ieofn/XOWLdgsB1cdWvyy/m7yXf8W9+M4xqyeXimQKE=;
	b=joLepwQ1KF3gH67PEvOfGGbClZfsoQjZqoGdIg5k4vBFSJKVimIOENh6ASI1q45sl0is
	 IuLvRYbBOdtaCWkaWlNif91NmVSMO+5abP/4QOWXUiSrBLX6rQ+urAF9B4V3/7FuQhBy/
	 4o/wNnuXG8Iue8yMpb3sZ6T9LjmlOjud36yVj9x2RISjKKU8IdkhoiXClXKxvkSH5qxp5
	 5Pa747+PPO/rTve9dUuMPBu9kgVMhhTXYgEBzy0EyHw/jmMI+fdvuTnx/swe6CTIDLXCI
	 7OO8mcbX4frZ3uJdmKUX+TPG8f26qXAhTdoem5FbO+OI9GVq38Raa+IXohXGhiITAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CXsZ3Vm6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84ED1606A322;
	Fri,  4 Dec 2026 17:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84ED1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CXsZ3Vm6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 05D1414BF;
	Fri,  4 Dec 2026 09:38:05 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E8AF3F86F;
	Fri,  4 Dec 2026 09:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796405887; bh=exNq/p4uVQ0U4jaRzjX1ngyvEZS9l9dwQKZY0bk2r8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CXsZ3Vm6ficobfpzj8MCWm7MGB3MVF3JggRy9rthSosso4bn8Szr6HDIuQk+38KOI
	 OhHGW56wiNtAYB5+gJrqpr4o8a1lLiIhOB7pgFdHPXadk3IrIIGY6CFDNJl58RzHVg
	 WbbVjzouIYdGPCHxU8BFw3f1mhflEWYMLPZ9iJtI=
Date: Fri, 4 Dec 2026 17:38:05 +0000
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
Subject: Re: [PATCH RFC 06/10] coresight: cpu-debug: Factor out
 debug_read_pcsr()
Message-ID: <20261204173805.GI3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-6-69d3ad1e0fc8@iav.lv>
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
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-6-69d3ad1e0fc8@iav.lv>

On Fri, Nov 27, 2026 at 08:38:43AM +0200, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> Move the reads of EDPCSR and of the registers it latches out of
> debug_read_regs(), so that they can be reused without the EDPRCR power
> request.
> 
> No functional change.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>

Reviewed-by: Leo Yan <leo.yan@arm.com>
