Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400212;
	b=3KqZca9WKPhPfbSgM6+p9E5YozNiypAfL4Cj+y5hSm8VPFGSVuSFNEDaDOAi1GXQ/eVd
	 H4DzpjjP29dM0kY5qY3QGVTA6nd0bWP454n5L7Qdtv1k8ZgMEeplQPus5AqSAbFFMS/cy
	 YqYHbkFCc2rX9cJe5b9D6Hts1BxuWr6fsIOJv+x4qFd5dv/pc216+BWxRDILTBCZNsBuC
	 F34NvLQ2MUYl9JxwHhUu/F7lwsX9QGDlJ4H+9tp4B4zGtcsFxV9EoEjj+2DBbiNop6ZrK
	 j4l16infrZoV22AMiu/fe7XH5+DjrF46+ij1eGQHbp+rF/JQ9gG3LTibWHgCE8Hwsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400212;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=a02M9wLFK/Qpje5jD067GlDo/ureJ1DrOCSzF1Mw0O4=;
	b=R0C0bEWLJRw8pEmvAgdqdh9RThuDz+ZwrJZ1B7xXG+OfjQkBu1DiREiSKb0OkXKtSWy6
	 OdsfvhLSeL9117go1uRyubtYUByomu80GqzJx7XY2djQ7ZzCrWAsdjUPU0k497/Ttv1oe
	 BUIOmQN1l9y5pCikkxUjuwXyAHi2aFWYDR8y1b73sim2fc6shsAgKhnWsWaMf1IFz5I6/
	 vGJ58nmb2+4lJ/+52i+6FOlhEidKSWJkC1txutlX5DlQL2mUgWIwJXBZO2GR40xGXsJet
	 Zr09/2CHvnoyLzb+G3qK27UV2Ne10SCtPi2/bY8GTjCBASWyxDiDmpmXotEqxolJyHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ds2Jof58;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C63BB606A32F;
	Fri,  4 Dec 2026 16:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C63BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ds2Jof58
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4BF7814BF;
	Fri,  4 Dec 2026 08:03:27 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A916F3F632;
	Fri,  4 Dec 2026 08:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796400210; bh=mHvQQSQLHV3riJkVYOoTBFv1HjQSOxm7bKUOzozxKIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ds2Jof58Ib08rho/jGHJLyVbgokhXD/jGz0N2SS4HT/z35Wxk245kWhk2Urv+bRrM
	 c+l1y+ZLTHMHMSsd/C5GEI4t3JN0vCkp//qZWLFmP9EfTYzcL2fl/KCW0Iz3Rlan5A
	 5qkP2U8FR66DrcuRY/n1pZO8ozvYSAdTn09dH5j4=
Date: Fri, 4 Dec 2026 16:03:27 +0000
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
Subject: Re: [PATCH RFC 01/10] Documentation: coresight: cpu-debug: Fix the
 module parameter name
Message-ID: <20261204160327.GC3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-1-69d3ad1e0fc8@iav.lv>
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
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-1-69d3ad1e0fc8@iav.lv>

On Fri, Nov 27, 2026 at 08:38:38AM +0200, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> The parameter that enables the debugging is "enable"; the module has no
> "debug" parameter.
> 
> Fixes: 0cd555c35131 ("doc: Add documentation for Coresight CPU debug")
> Signed-off-by: Igor Velkov <iav@iav.lv>

Reviewed-by: Leo Yan <leo.yan@arm.com>
