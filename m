Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111272;
	b=RT89V4Ov85KJi6rtWq3viwfCrVMTL/SwRwGry7Qcv/dLIVU2IV6m/HrdGo/VKcHRY9WP
	 i720fgEpdzO7wsf7ehL2yWtPp1XQDNIKZ9fEofVm+duuNP0Wr4b4vWziK2BnsnMBMQFWE
	 QG3AuQnoI7fHukyxah6DLxpZFxUTem2GuB87xLsIq6AFw31AgKStSo6Rkj5iBAYS2AkRs
	 XPIsuFuAtwcR9JlhTJ6NE4Az5uO8aVX0PeKZ1fiL6Up8rdTv6whwdajMyK0NYaTuCcGRt
	 RjbrNpU4V7UBdPWdeaWTXe04jIMJd2HvJv8kIF0KOsA6ScJk101xDkGR3/NwPD5NQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111272;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JKtJSDjmZ3F9bedeo/Tw3zEjquRxPcUvhJUIk7RgxlA=;
	b=d5fOiMtIKHIun+pa4WfXM8/Cp41nRyJozg9nElpkEAUc83rsuXIcu8VbpB0r3fIqs8v3
	 FKJMPd8YACjeYaY7aVU6Cpp962rJTHDCR93yrOUeqOjEs05KXewbPh0kcwbtiheIzl7fq
	 NWrp5Fm1gM714FPZeUTYlwUeZCETZNvy/YJNvOLTWBNQv9twKVZhO327F41+CMJ8zgqFX
	 Mv/I0Dt26FPfKb0vNEc5mauD7qQoxbGx1OMdNKHNbUgggD1fHxNbNIEcURcWH8YI5s+7Y
	 uhdGOf1GYE7IsApLe3k/cok7Fi74Ok3yHrmaXN8X8e+HuvJXX88ep6TRuFulfk1sMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tFmTeIkH;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 889FA606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tFmTeIkH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=tFmTeIkHon8nQkLf+hCXeqBG0URrPGXlWmDarzkHc5VBDs3dj5Qdwv6PBpvm1Iqc3CVH2cV7nMEpN
	 3eMJPC2XzCS/kTk0YmlDxB88yXVqw5Wq8ttkeqxST6LgeMqPDxsFiLQOfUrfH404kY3m2852qcPjeW
	 p5AmL76f0DVFTb4o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b0e7ba1811-c03e0;
	Tue, 01 Dec 2026 15:47:50 +0800 (CST)
X-RM-TRANSID:2ee26b0e7ba1811-c03e0
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0e7ba43b9-15c37;
	Tue, 01 Dec 2026 15:47:49 +0800 (CST)
X-RM-TRANSID:2ee66b0e7ba43b9-15c37
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Tue,  1 Dec 2026 15:47:47 +0800
Message-ID: <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
References: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Joerg, Will,

A gentle ping on this patch, sent three weeks ago on Nov 12:

  iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261112021845.1867-1-laixiangwu@cmss.chinamobile.com/

rk_iommu_of_xlate() takes a reference on the IOMMU platform device with
of_find_device_by_node(), but when the per-device data allocation fails
the error path returns without dropping it, so every client device whose
DT translation hits the allocation failure leaks the reference.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai


