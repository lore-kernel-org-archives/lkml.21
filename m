Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635581;
	b=aIyaeQnjsP9217qtj45b+Clrget64XITHzCY5EqDIo+SC/f2Sb2N4sffn0B58hetP3u4
	 GEOWHByO0xp30FVCFgkwmJ/F3zlMeARtd7M6m62n3Yle7zUDLY7eG/TEanyk75PS0qR1i
	 DUAKE5Vy5eThHGBovghYb+NAref7s6vZ5gwD6RKoQZigy285BvgUFR9I+kGDvd4sMP0sA
	 NDZPVTD4hgXBXruwsimuCbuGdyPq4EIky1P17MOZX2NGu0S8A31uGp2+Jr1ayGdVmR4hl
	 ka7nTE4ePBTQfYeuqdPz3epIBEYzO6ibqUyDidFfkkq7AXKXCRkWjyUAdYbKDE1Zo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635581;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=mzRpjCjgN11Y7U/6nOk+QHVw+gFz9d5Sh1vqFeud+KM=;
	b=EJtBQ2BpakmwWx64/WxzabJFI3PplQk5TUesGWrYVIeQQc3vNFRA1+JaZxQ7AgLbMLXW
	 JXdzZeJejNNu+ae1TK8vWoWPHcXepy/rWIRrfs7aYRDBZ8YJlsdFSClxpQMZVNJ2SZXnT
	 ztH5BIRbkX4hP8HmLy9Ul0b+vr1hBb44e0b9H38aUyeZQ49FHtShbSO84LcsgprI6nKPh
	 0wqPRntl030naS346w3zo2IklIsssxCILf4eXQYi88Uyj9uDc8/cCK8Ho9g7hn504S9TD
	 V9hdWuIj+7g2n3ULReXenkFMQgGlh7giq9kX0YvaY/Gw0irgVJsKxQQozyyYbHfPAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yv4V1wdQ;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3BF606A31F;
	Wed, 30 Dec 2026 12:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yv4V1wdQ
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c0580de;
	Wed, 30 Dec 2026 20:59:22 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	andriy.shevchenko@linux.intel.com
Cc: johan@kernel.org,
	corbet@lwn.net,
	ruanjinjie@huawei.com,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe failure and disable
Date: Wed, 30 Dec 2026 20:59:17 +0800
Message-ID: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2c708a38003a1kunm76f7e5ec9e780
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGU5LVhhJHxoYTkxOSEJKT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Yv4V1wdQIQRAIlXImNPK2biKG8tIhE/xaAmOFA+hDifIK53wp+neqWGUW5M+03z4PKenBmqejuKWhnaBx3cOa/h5JP+WlSZC5JPunEYJl5na33fMAeC3eAJQ6GdWbko8KvNIII+166m6oZTaRJKy38aeEcaDT77Zzxj08t4SEIE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=mzRpjCjgN11Y7U/6nOk+QHVw+gFz9d5Sh1vqFeud+KM=;
	h=date:mime-version:subject:message-id:from;

__setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
the per-CPU allocation both when probe fails after
mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
runtime while the platform driver remains bound.

As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().

Changes in v3:
  - Add patch 1 reverting commit 4d24145a7833 ("devres: Remove unused
    devm_free_percpu()") with the declaration in
    include/linux/device/devres.h (Ben Horgan).
  - Free msc->error_dev_id via devm_free_percpu() in mpam_msc_destroy()
    so the mpam_disable() path does not leak it while the driver stays
    bound (Ben Horgan).
  - Drop Cc: stable and move commentary out of the commit message
    (Ben Horgan).
  - Drop Fenghua Yu's and Jinjie Ruan's Reviewed-by tags on patch 2 due
    to the new mpam_msc_destroy() teardown logic.
  - Link to v2: https://lore.kernel.org/r/20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn

Guangshuo Li (2):
  Revert "devres: Remove unused devm_free_percpu()"
  arm_mpam: Fix per-CPU memory leak on probe failure and disable

 .../driver-api/driver-model/devres.rst        |  1 +
 drivers/base/devres.c                         | 25 +++++++++++++++++++
 drivers/resctrl/mpam_devices.c                |  6 ++++-
 include/linux/device/devres.h                 |  1 +
 4 files changed, 32 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

