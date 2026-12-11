Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961721;
	b=5UN4A/oFaYHI3qaxPvtQbsQjJLmv5QAXdU4/TUOSJXNCIvTHdjzsdSO+lD6VZggYpc9C
	 07I8BgDFyHWCJoV3zWWdjft9QsD9BJ5ZVYLvuBmbXHheA8nFwDzGYZDkZG+uU4HgBGCh/
	 4JvZooXLM1ZBdMr3ihwCEf/8NI6oY3zgW3qdk77CZPxI/3jAJpBX8tS8jGTqbMXdEt6Uc
	 S3cDQzm14pcRMUSwOS0VP5E7j5ssiGCdgXXhWA6yVFPmNlYUX+YOP9c9Ci3pwEP5ZgoC0
	 JYzVwylYjHVbRiidScjis2wrGixl05cpMNHqbLpwxjUOr2favHvuzucAIe+VVyfuYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961721;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BVksKicf4qYWhHDPzNU/hepQfa6O9FuQQBZ4L2bjs1E=;
	b=Gg7z1BH+Yn1WQfI0m12vhpxn170Iykzu+rcM3HtSJB7c2y7rR23se3MthxoiJcBsK5xP
	 +lYp3REHmsg5dfSMHLhTQW/fmtyVthvKmsND8nlKs3rEm2TZFXpQlPazZ0RhL6+JCXi/F
	 NwgXx4yy+fGpbO4N48l9UwJD34h+VUXejJjirKzIcQZreKMTB54Ooh4tTgAYsC9l+AiKE
	 VbueDgT4gNNcDY9gkr+Ldsjp2Aue/1ZEAw8uggnJWXQxormbY7rfFageYo1+KL4tEWBsB
	 ZheB75IDm1+SV6m1+qbT39x08QmCGagGzv8fo/Ol33WGuV5WJeVzbCRqz/tcqFiMY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kKJivBUX;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D877606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D877606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kKJivBUX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BVksKicf4qYWhHDPzNU/hepQfa6O9FuQQBZ4L2bjs1E=;
	b=kKJivBUXRe6eszqhNsHRMjMpgDu5M3vweF2sce4yrJ7HBSV7Vjg9EwagFHlgiI3e0G1tw+xSG
	U2+f/lFwXbBwtDzy4yuSMqz3DSwHxiBJm2I+gw6WLQEfwIrtUS5t1et9W+RHoBpzlMCklzS/uZ7
	9otLss36LcqiVv/i3wYzBFU=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jlwqD6DRFznTbX;
	Fri, 11 Dec 2026 12:01:12 +0800 (CST)
Received: from dggpemr500015.china.huawei.com (unknown [7.185.36.12])
	by mail.maildlp.com (Postfix) with ESMTPS id BF9A44057C;
	Fri, 11 Dec 2026 12:01:52 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500015.china.huawei.com (7.185.36.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:52 +0800
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:45 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v4 0/2] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Fri, 11 Dec 2026 12:01:39 +0800
Message-ID: <20261211040141.213-1-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq500014.china.huawei.com (7.152.184.187)

The linear IST size cap in gicv5_irs_init_ist_linear() is dead code: the
table is at most 256KB, well below KMALLOC_MAX_SIZE. Remove the cap and
enforce the maximum possible size at build time instead. Patch #1 moves the
ISTE/IST size helpers to the shared header so the driver can use them.

* From v3 [1]:
  - fix a comment typo
  - make the comment generic
  - (hopefully) this is the final version

[1] https://lore.kernel.org/20261208130904.643-1-yuzenghui@huawei.com

Zenghui Yu (2):
  irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
  irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time
    check

 arch/arm64/kvm/vgic/vgic-v5-tables.c |  4 ---
 drivers/irqchip/irq-gic-v5-irs.c     | 39 +++++++++++++---------------
 include/linux/irqchip/arm-gic-v5.h   |  5 ++++
 3 files changed, 23 insertions(+), 25 deletions(-)

-- 
2.33.0

