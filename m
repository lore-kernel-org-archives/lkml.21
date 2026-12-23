Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033027;
	b=EHDcubbkL7i1ljWOp3pPNKBwrAoxdC4/hh0B9+sAenztmviXy0CT0vvp7XPpO/N2pGda
	 e/UZ35P+mOTi6ZLXjv1yc7PCU+1uPnY4LBGdx4qjxttx5UICR2vXIikvS2apl+q3sIzDE
	 N7vmNZmLKWqji8gblr+vK0PLJFvXe6qMJ6Ow4sml5O1SOANxrP+171DerJ4AcUoto4Xnv
	 ++9yfsr3Yo11LNBLxpftntvrzOZnd+pVz8teyJ/ZMnIwF1SLDTf/f1kvBSxUqDFgZ/INz
	 jVWx5s8jlj83pvSg0aDnKj3BcldXQAM7yK2R7POjDnpwBl6ap+Vw+SBmqiszeQln94g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033027;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qfNdo6y2ZYSETx5rlUemcTmcxXJFZ1nE3iw5u3RF7wM=;
	b=Y6C0WqVC0oQ8axJc8fcBzj2F+RtpIzQT+w9SySgDm04pp0XNu685465Lxt0eIeebe7sw
	 yHiaLHf0ipwV+aOhAwcfIRICA3wfwg+hLUHYqgCBGChyBO2trgpub3HVXyjboUfMXNeJe
	 guaKDh2qaOYtwlzkQAO/LPEJPfDA90PMy3j+ckBLikOlVnN3+2QNeYvzGefcSw0M38AxK
	 JR87xYaQVcA/wGEY2G8JgpF9wpEO+AO55HQdV0OafpRR47tpzuPEqkamPpbFZCkcbpUN9
	 UMMHZyj0GkpOYwyrItvRdOyiPoOjfYvvTwE1OsG4gur+dn/058q3nr4X5WFuJMD8UYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="qto/lbok";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF97A606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF97A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qto/lbok
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7FDCF152B;
	Wed, 23 Dec 2026 05:37:03 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 55BCE3F85F;
	Wed, 23 Dec 2026 05:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033026; bh=ZAYpjuEb4W5geNeJXU90IkuLxbgum+nInO554Jc3KvQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qto/lbok58AuQ+f6TvtxSBGKaUuO/CQwb5TnCrq7AsITnR24viSvRXq0pPrpxZHsY
	 TDsdopRxjqDYt0beH41N5QRfoYUCXNh1NJIr2xAwI4ZpMIE1MrwdUq6EpS6emhSLz9
	 aUR6B+Esu1f2d2M3aiMoSN0SxHrrr5Mv2lBO+IYg=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:45 +0000
Subject: [PATCH v4 01/20] coresight: trbe: Make watermark range check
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-1-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=1506;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=ZAYpjuEb4W5geNeJXU90IkuLxbgum+nInO554Jc3KvQ=;
 b=akhI5d9BGE/IFfRGXcUbnWdI9WFNet0VsuMzUQ1Q0WnhQHrt8/VhQ56UZYdo8UYvstN2oivhk
 Pn96EUqSmPHDv7kWTFwGke6YqVMI/192O+f+LCkqTGr3z4Dp8ufukyA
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

