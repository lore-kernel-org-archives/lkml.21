Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261919;
	b=vHI7/GtM10HWlE7D+GeklALTyvWR21D5fvY1Lf8FEPtl4nCV0ePneZJyIkWh8ZqDAq/v
	 yziChmQ//jL+ZoNiRNXd+UyeClQrWRBg8/80sXBCGl48/G8NDMfMYlq58lcUZqhoB5Vu6
	 YXg6bl7ZnwZaPif3RdEDcYuaKD3MJXoInTZGsz4fGDvPTBBvOlCkU43ewNjrFu/Mug+CQ
	 MTI3Afs7OqhmhnQpPqmY0PWfie9z1yC/zglontTc3uLlO5PZY6loPVvGBo4kMl3ebyM+J
	 i1VsXvmmMl8/DIcaPostg362QBPu6zUJLwKoMNCOpUuRjWqYTyi+ajyQXr4rR/LAR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261919;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=drWYXtLdTJAcoVJkK7ahtuOAtr8kfKDXTLIBFcw849A=;
	b=jqg6ihKvbM/tg/CB8saA6zGpAXZJEZslaXd3niM108+wdoKCdVmRupYp+6AaPch4YMHY
	 3bOixvWIATgmrIbPK5hR2VHkbq1/1pSKEN1ucv09pmLrcxCWKf1l8Z1TaeG1dC5QsNg2Y
	 OGsElzNaDqnx6bpI3hrWFW7GRNv4VS2KDJ29kz+wTK9amzyS2IGnJ0YJBdqUeIr1yv2EJ
	 W3IDYslkqc5DIf7qKe1PvUZbBBIVv6GFRVyQJXZY/nG64eOVqhOCHylhrUwa3+HGXUkk7
	 e6D3h4q2j/AfwlYVg1/XjzJJAgFXsPtXxA3ThjWJHlPv5xkBvDYJ1J/2mq/PBg7i4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PFpu5E5O;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED69606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED69606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PFpu5E5O
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261908; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=drWYXtLdTJAcoVJkK7ahtuOAtr8kfKDXTLIBFcw849A=;
	b=PFpu5E5OLv/1vodBwVZV+r9EF0Pw8rzKdXxUh5BQdKApJwZyPQZURCCwZqVFgMEWWqcfGDQ95lKF1OwMpctLBfrHMlRbiIBsJ5efk1BAjIqRCrso1dmytb/8/mU7hfrM7RuM/j3xiAswv11i+hOxVIoZHhN+CyDCJOpwjwimHpA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R291e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLw9z_1796261899;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLw9z_1796261899 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:28 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Cc: mark.rutland@arm.com,
	lpieralisi@kernel.org,
	sudeep.holla@kernel.org,
	salman.nabi@arm.com,
	vvidwans@nvidia.com,
	nirmoyd@nvidia.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH 0/4] firmware: smccc: lfa: Fix deterministic v5 issues
Date: Thu,  3 Dec 2026 09:38:13 +0800
Message-ID: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261102165421.3651202-1-andre.przywara@arm.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andre,

This small series addresses four deterministic issues in the public v5
LFA series. The first three correspond to review comments from
Vedashree and Nirmoy; the DT IRQ lifetime issue was found during a
follow-up review of the rollback path.

Please consider folding these into the next LFA revision if useful.

The changes are limited to PRIME completion handling, nested CPU
hotplug locking, probe/notification rollback, and DT IRQ mapping
lifetime. Larger inventory transaction, lifetime and BUSY handling
questions are intentionally left out.

Only build and static validation have been completed. Real EL3
firmware, notification and activation testing has not been run.

Thanks,
Jiangtian

Jiangtian Feng (4):
  firmware: smccc: lfa: Stop PRIME retry after completion
  firmware: smccc: lfa: Drop nested CPU hotplug read lock
  firmware: smccc: lfa: Fix probe and notification rollback
  firmware: smccc: lfa: Close DT IRQ mapping lifetime

 drivers/firmware/smccc/lfa_fw.c | 64 ++++++++++++++++++++++-----------
 1 file changed, 43 insertions(+), 21 deletions(-)

-- 
2.47.3

