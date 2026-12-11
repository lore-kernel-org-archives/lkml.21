Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011273;
	b=RcLrMjybxJF0ziZz2t6UW5V0Xn2+7ImP0o5wRukOTgN+p1yWyeBONumJO+MgL9/MkVEk
	 x9vuDEsATcyi4/lqn/xtun8l7qPaFo7do10OmS5cw+vEKgoPwxUPyP+rDcs3VIOHTCVVo
	 ZlUKm/ZaAo+R6UXWTPstPy43qBPnoEMIDvwSieB88mTZ/LnlsLa9AiKnKMAwMrfLtxG6l
	 DqbJP2aQyvoxqOR6URxJv0juy9Mi1e3ny+ZjsGn28sXasv+hTx6eKX9rrYMii0mtKMGPp
	 VLDkZUwgBcS/6qsony+L/8K61nY0/qJtTLg9JrtnaTPkUneveobUls1f0OjGsCCD9cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011273;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VZtCypbJiRi6CjBcAfdkju0+UfOUqjtmWUvyo3O2Yh4=;
	b=LMON30cTjkB2yI01LYLpVWrz+mKKRs+iKM6OTX8/Guy8F2EDPLzoOsjoHtvj2C4MJvij
	 AANCb6Hb9uGx2nst1rQR8HC8Pj/ox3NQfX8Fuqp8ia0UMHhEqJuLnUpIcqYXzm8keaNrj
	 Eohl5KCg5D0hCYE1lR5Vgm6oSDXKB/aQFCgqAXtWelz5TdspakGElquuOnmAV/RcgLZOQ
	 twYK5JW2vW9lfVsvusZrAwEKK1ARiMxvHofKeJCM2uSBEvsi/IRz8KJ4SdF2X7iFF7sVX
	 bNmOU0UsreQfksBj1yb+7/sbJ+QVRCa1O81gkebT0+djsVABn8Wa/5yAFm8b3k1O48w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=avBda6qT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E916C606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E916C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=avBda6qT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 763231476;
	Fri, 11 Dec 2026 09:47:49 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B6A633F7B4;
	Fri, 11 Dec 2026 09:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797011272; bh=VZtCypbJiRi6CjBcAfdkju0+UfOUqjtmWUvyo3O2Yh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=avBda6qTvc334c7BoIp2ky9dqM75Lui6CgDdEMI8VXi+Tov5IGcyNqSy4NlQccvp1
	 SqUBrac0tTGO8QPOmKhxcIVcjQlFLs4d0n68c+B5i9QYlughaE6pxgpimZUwPmwWRU
	 8btFsgOIQ4O6kjYzazR+vaUA60Rhr8xOs6UZARS4=
Date: Fri, 11 Dec 2026 17:47:49 +0000
From: Leo Yan <leo.yan@arm.com>
To: Eric Chan <ericchancf@google.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@linaro.org>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] coresight: Add missing dev_pm_ops to AMBA drivers
Message-ID: <20261211174749.GF7232@e132581.arm.com>
References: <20261211172333.888319-1-ericchancf@google.com>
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
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>

On Fri, Dec 11, 2026 at 05:23:30PM +0000, Eric Chan wrote:
> This series hooks up the missing dev_pm_ops pointers on the TMC, CATU,
> and ETM4x AMBA drivers. When these devices are probed via the AMBA bus,
> the AMBA bus already disables/enables apb_pclk during runtime PM, but
> atclk is left enabled because the AMBA drivers do not set .pm.

For the series:

Reviewed-by: Leo Yan <leo.yan@arm.com>
