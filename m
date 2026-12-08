Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735363;
	b=R1R4iKLmU/LAadrNzVpqLqTOqEFs9xtRU5UrG2hU9sJ1did1Iu0voFAAAj7VJmLgoLDv
	 DSImKWBoS44R2fB0Tk7V29DBjwEWo5ubp3ORfkzvzoON5mgCYCRU48EI6pkWUAAkuzwoI
	 1pFREGMDAtqAh4MOFDTUg6M64EwQviMO2QfU7zHnUSOtvST6wdKe+bvnshgBCYZWVQTSB
	 VXUXotnkswXcj2jwB429a3sIyDqP5A6KvSFJa0pI6ZmuM23g64rbBVYnAKPzYtwoBgvpa
	 H+NvBlSGXURlygi0iKVTZc5XJQpe5Ooepa3k2fy1oWOFeNa/3Rzfaad5n1uY3MnaoLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735363;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=n1AzUi16Y8v4tMiHb8qBDw9oIQwOimtLrziy3t10/E4=;
	b=PXUOYRUXgZKoiWKSNzgtL6S/Hv1TRkS0AkDHeA02tQKnRWhI7Y6NekxdEobNgTpdf96T
	 zKQ0+QfisBdIaer5aGugiU6KJgeWOcfUz5VxoFTQ/kowZrwN6ds3ToOUdcOd0E0Bh8jOS
	 VdS08UZF475AmeJM+llMYqhFJHHGoRKCqyhWq+cxj6IUlLmMf2Tq7uECVaxivzp4H3Lox
	 7jGSBXnD38hYJ/LxxMI+e0dYGUv/WdP3fUPkrGLVFNTPlpp0Kfy8sbFDp+Uu3/to2+eaP
	 QB1ugEnNipGlogaLr2TzJD4JLCFHXzPqp5+j7IctJ0JexBYk4thoH2iiWZPUG+/kSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EKj15a33;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C5606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EKj15a33
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=n1AzUi16Y8v4tMiHb8qBDw9oIQwOimtLrziy3t10/E4=;
	b=EKj15a33pSHHTAyIzPwDVtiZVbDrtu40CvsfKUjR2b1hHnrIPkLIl/JUSuwS4riecxWOzLFP+
	ot3N73RUsybubww9KWs9jJ0jrWRRR3Mtzgz85dUjiIkDZqhcH9l3APXYCs05+9obltBGxXYW2fp
	T4yIxbaHK3WNh1wmrA4iZLY=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jkK595NjxzRhRK;
	Tue,  8 Dec 2026 21:07:41 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 2C5664057F;
	Tue,  8 Dec 2026 21:09:10 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 21:09:08 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v3 0/2] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Tue, 8 Dec 2026 21:09:02 +0800
Message-ID: <20261208130904.643-1-yuzenghui@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemo200006.china.huawei.com (7.152.185.252)

The linear IST size cap in gicv5_irs_init_ist_linear() is dead code: the
table is at most 256KB, well below KMALLOC_MAX_SIZE. Remove the cap and
enforce the maximum possible size at build time instead. Patch #1 moves the
ISTE/IST size helpers to the shared header so the driver can use them.

* From v2 [1]:
  - add patch #1 to get rid of the magic "+ 2"
  - drop the misleading comment paragraph
  - use MAX(LPI_ID_BITS_LINEAR, 14)

[1] https://lore.kernel.org/20261207081554.404-1-yuzenghui@huawei.com

Zenghui Yu (2):
  irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
  irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time
    check

 arch/arm64/kvm/vgic/vgic-v5-tables.c |  4 ---
 drivers/irqchip/irq-gic-v5-irs.c     | 38 +++++++++++++---------------
 include/linux/irqchip/arm-gic-v5.h   |  5 ++++
 3 files changed, 22 insertions(+), 25 deletions(-)

-- 
2.33.0

