Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523379;
	b=r/rRrJyyZG+0nDPCmhuLd6KKR0NamllJKRThmxv0kQaiHjvsJQsrFR4OVOR8NMsYmx70
	 YQ6NIWZd2hYL0moRGHJmG6m1Gex0wGtfBN+22aZnA/J0K/dUZ0BRDyyXrLie1q/ivCfiO
	 PQJTd7o5A1wKjfUnRUyUxP7fPKpvVIekm3HUlLudUJ/xeLb8rUfAevYOTZvyPmGCFeviU
	 RIu6NlSxcZvTmIboxSeJvippfAI66HC19laTIxsUnzj9j2W6W0D55s5+LJXl2N60kvP2A
	 R4uqfisCu/g8anapjTwry4D/4/YuchBO72+f2p+4lOCCkRFhciPlMqBO3VBl0EmHxfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523379;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qfNdo6y2ZYSETx5rlUemcTmcxXJFZ1nE3iw5u3RF7wM=;
	b=AiYNiUFPLRCna1t3tWoWR75DgJFafpvLRR1QHmcDXl4EzKKgJPnLIb2nMVEENewWa1ad
	 lUC32JxkbmJnu1T4S4nWBe1WkoQwNI0yawELdhPRoTihjXNoxyFvySchmw5ckkSWP4v8Q
	 s95FcomZm9FolrRw+RpUujn5aVKE/RfcUREWiFOa4Jau5HgSvN7eLIDwpPg3Nz6MOgNjv
	 VX+EUgkEgnXybWaZk6rTMp1wJ56xctFfpBOcKfWV3hStySU7jN6HKIScbGl8kVkmncB7L
	 4oEYkYqRy2vkmoIgSVM6sC0W9JByAb6YrRtdlnGEEnQbSL0rFNHz0BjAC5f25A7SrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BgR+1sI3;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B653760A2605
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B653760A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BgR+1sI3
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7381E1575;
	Thu, 17 Dec 2026 08:02:55 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4F5843F632;
	Thu, 17 Dec 2026 08:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523378; bh=ZAYpjuEb4W5geNeJXU90IkuLxbgum+nInO554Jc3KvQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BgR+1sI3x9jlSSY4obSg+3LtQL+S6/W49CD0hzWTALdDWSBEhQyEsyeZV0murG1tf
	 4pcXqo+y07+9LniLN9kHkTMAtI77jKDCAsuId/Hjzr4fohgC+FYrUVLFoVb5Fuym9K
	 MknqkQ1UZ5VgV3wruX+pEExRfIEmMptyfyfDN/OY=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:41 +0000
Subject: [PATCH v3 02/20] coresight: trbe: Make watermark range check
 overflow safe in __trbe_normal_offset()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-2-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=1506;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=ZAYpjuEb4W5geNeJXU90IkuLxbgum+nInO554Jc3KvQ=;
 b=zYh2TCrV1I7HkliBHMlUMF2qkEmcPccSqT6GGqvCcHnRnB7dxAh18icVtGxEapCC+I2G18rB5
 HvVokRv1ZDYAPx6uRAnyqbrxRLvnktdWb+hVfG8mQO+Rvm3lEQnldKy
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The current code checks whether the wakeup point lies before the current
tail by comparing against handle->head + handle->size. That addition can
overflow when the monotonically increasing perf AUX head is close to
ULONG_MAX, causing a valid wakeup point in the current writable range to
be missed.

Use unsigned subtraction to compare the distance from head to wakeup
against the buffer size instead. This keeps the check correct across
potential wrap.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index eca8e13a97447b46a4b383049aacb3fa7ad3c329..02d12445763a86d58c79bdf5143f761827456bc3 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -526,7 +526,7 @@ static unsigned long __trbe_normal_offset(struct perf_output_handle *handle)
 	 * +----|---------------|-------|-------+
 	 * trbe_base		limit		trbe_base + nr_pages
 	 */
-	if (handle->wakeup < (handle->head + handle->size) && head <= wakeup)
+	if ((handle->wakeup - handle->head) < handle->size && head <= wakeup)
 		limit = min(limit, round_up(wakeup, PAGE_SIZE));
 
 	/*

-- 
2.34.1

