Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261921;
	b=DLuZ0M/quzh1M7llS/okbexGbGAOZ7MWs8ii54J1Yl5+kwsJ85NI00GQp7ufuyp4wl6w
	 yIq+Cm9a+VEvXZnkc7CpCMki2sZkkAZlWwrDY1nDWohAwngIsmpaJyldAXMD2nElRZ1TP
	 3Dnkx9mJ2f3rTgyVDvDBJagso86/UYL2SIRh92r2wD21okyrJOHxJ5nVHOGC3FFNL7El7
	 DIQQCAgVqXzyopnFIMq2jrrab3VARoZd4w512kA2Ov3AndyCLtmJIxZFIvZYC5GVdVyHI
	 6bupUWbsyUnkJRGAznuCQyWb+4GrzkAu0m4Q33pT0ol5QSsmq2rBuXQ1/kaRzy9Cdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261921;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=91IEkeTAim+lwSfrO4GHhfsbVakv7U/m0U9HBkuObJg=;
	b=3I8hgfxebLZT/ibxo/H2bTvXQxiwUVCoDtl7nBPwj2dZvi0iQYflrwpXr0RSoUr8ZUer
	 IOZAfbdu/raz20Mp+FCPTvbRMCqKfHPg58wX7Natnt82R4PRHFfwMUU24PIf/4uyS3CMt
	 ntL2/CJOgkxG7uoG5FAGA0Ys7Yfswk/gXwtU/tqaDlsx4hhc3XWpojoFkkR45bOGQBYu/
	 tyGtbYkxaGpoYEYWS0kKuGbFN9+gjZl90ehxz80X2KKQj73t34HU1ibzyHU/Mi9Jb1SGf
	 cbo3P9nRhunS4l9g4CIvyiRkoe7gjldpg48hFk/D52pWnH1Q+UEAic1zYPkApXoX1KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kdrlOR7i;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15364606A680
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15364606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kdrlOR7i
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261913; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=91IEkeTAim+lwSfrO4GHhfsbVakv7U/m0U9HBkuObJg=;
	b=kdrlOR7icXPx8w7amxOso9kBf6YQDb8LtQyP5b5wkW5JtXcCKuizW9PZ4iODAOhwapOqgIgs9VFq6xSEEXQ9xYEhcq/d4kWoMeLFjY71yhp8j1z5YhAM7WffwHj28Vqeb5bpJk5RiQS/evagPu2fynL1g6fVdVLm6TqG6Lz//D8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R881e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLwDq_1796261911;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLwDq_1796261911 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:32 +0800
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
Subject: [PATCH 2/4] firmware: smccc: lfa: Drop nested CPU hotplug read lock
Date: Thu,  3 Dec 2026 09:38:15 +0800
Message-ID: <20261203013817.1215179-3-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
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

stop_machine() already takes cpus_read_lock() internally. Taking another
read lock outside can deadlock if a hotplug writer starts waiting
between the two acquisitions.

Call stop_machine() directly and let it manage the hotplug lock.

Link: https://lore.kernel.org/all/705b63c3-297a-4bf8-9eb2-b826e280e7da@nvidia.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 383157ab7cea..1864176f3410 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -460,10 +460,8 @@ static int activate_fw_component(struct fw_component *comp)
 		comp->use_cpu_rendezvous = comp->cpu_rendezvous_forced ||
 					   comp->cpu_rendezvous;
 		if (comp->use_cpu_rendezvous) {
-			cpus_read_lock();
 			ret = stop_machine(call_lfa_activate, comp,
 					   cpu_online_mask);
-			cpus_read_unlock();
 		} else {
 			ret = call_lfa_activate(comp);
 		}
-- 
2.47.3

