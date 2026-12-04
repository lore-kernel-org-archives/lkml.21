Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400671;
	b=gDdrzAJdFIzCMuvsaK8XbWajURTiEQ8/ERM8hR9kC5eEppfFZnbFyFmmaCebckWJmBDe
	 8RUK+7QShWfO75PDk+D5C0NjhB7Iaur1LzBBxLAUzd8U2ijfni3C3l0AYfgPe67gTyH0K
	 L/ENKxk1tkTje5Jhjx/ME5i+/sAIgSGzzAzs74lkOmt+0IQO0HocFEmhaptLsGPhWBSVw
	 1Tj3SsnNvufSdc+Wx1sOm/W+XChToBUoY6FrizPA66MnalPYT/YJA8FKPMQ+L1WrYTpIz
	 Xv75Q744pqe8VM0XKVuspF89E8j/ggJw8iJM/vhvgxuYj36vANTrKN36M8YZNVyc+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400671;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NhImPkPeQQ5tPTB+zCSB4vS1H8rZ7iiuA+Id+pEQKq0=;
	b=cM5JzJI5v3FOWh+mlhKqPWiWAunBv1rqOX2w6WJcaPFZEq5ERGgpcTLBTLJtxmhvUP7y
	 XpBRsMkrtM9PEzkcRwT7LJeXZm3bBNg02/ydYkbig64hC5CVyemA/K/CQgho7znVHH+DL
	 DBXe3HtyEXvvpKtX0I1tsJxenPBY1NHGTk/O0aEi5J1qhu5xRO4miH6/+yTy06tAS70XC
	 4LGWffRwuilEFY/ID6VMV+aPa4QA86SdH/G6ODtxbRSLWO1s4MsytyxhS5uZ3VsRl/ao1
	 tiG3qoaNwItU6xTH8nPrrri9deKNYn6cmxNkZ663IW5LWdfb5eOPH4sDxkHAB7ymnkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="r/bOSFPJ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1E94606A322;
	Fri,  4 Dec 2026 16:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r/bOSFPJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1F65014BF;
	Fri,  4 Dec 2026 08:11:07 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7DBCB3F632;
	Fri,  4 Dec 2026 08:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796400669; bh=NhImPkPeQQ5tPTB+zCSB4vS1H8rZ7iiuA+Id+pEQKq0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=r/bOSFPJjoNY0RfYtc3aoaxdnEZILjfrKdqKjwC9nKigyYZ6HdMwqrRZsfaj3Fm0i
	 dxkOh4XN6yO+Ibk9kxmh9iTT1y7rWyDz2a3snTaaoj+N/W/g4iT3CdQs/vGgx+QhD4
	 11aNocfB3iZcKP+r731NJK7UjpJkGS/2uxHQqUUU=
Date: Fri, 4 Dec 2026 16:11:07 +0000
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
Subject: Re: [PATCH RFC 02/10] coresight: cpu-debug: Make the enable
 parameter read-only in sysfs
Message-ID: <20261204161107.GD3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-2-69d3ad1e0fc8@iav.lv>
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
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-2-69d3ad1e0fc8@iav.lv>

On Fri, Nov 27, 2026 at 08:38:39AM +0200, Igor Velkov via B4 Relay wrote:

> Leave the parameter for the command line and for module load, and the
> debugfs knob for run time, as the documentation describes. A set
> callback that does what the knob does would also work, but one run-time
> interface is enough.

Makes sense to me.

> Fixes: 2227b7c74634 ("coresight: add support for CPU debug module")
> Signed-off-by: Igor Velkov <iav@iav.lv>

Reviewed-by: Leo Yan <leo.yan@arm.com>
