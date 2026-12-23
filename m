Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033049;
	b=ZGe5HT8F05o2fzfyBsmUKBfcYyg9q9wjbLW2yGiH2ylJsMBUNQSkol9DtFlKP9oBeXUs
	 sEZ7JMxSSSPgAhVvKo/e2K2X1hilS7LqY9/yMx1UtjiNh3jVYIbh3bEyG9mwuO+2/qC/J
	 gpEudOlsQ3NOYVDoqB4EPYK/SmK/X1fGxkyG4ZgPx9qWZH2RPEjplmh4lzmKKbOjb0kXa
	 NM+rTOaN83EdsQV7Y7/NjWsI6Cvhc7zlQy5cpajxertUobOQcrWFeSsXo3+H91/p0iuQ8
	 TpR8SbhE60kbAxMP9khBmHBDy8K/xGJ0AdwmhD8OYehxWeYd+bPXgZs1C3Dh442Ca9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033049;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CqeqTajyRHBgda94MO7zsAnN8BtG5i7NCboyNLiWzik=;
	b=ibGoAXT+DK7VzJzUgt95fRsgWmtupBS1KJ+Xwx6a5mxZIuMVM2JMd0AgsS1k4FL554ov
	 K7gIjFsA4cBUvTcOEeYZBK2P43y15KqjXmKYENsNw+lO+in8L3jao9osVEoYbzSMNyRz4
	 ZPNgJCXcgrr+G3ZqqtNjV2/EDrwF/1ocvStZ8N94ZCLL8gn3+Ivc9T9qF1LMabTv+Q0mj
	 Ox5mKZaMxQa9lvwoiBU+DzisJ97pWXZSVlIu/VZ0rcbib5a45hHVUOyuV5hQf5mMCe2dB
	 E4QtUVfww+EdIVkJQMnjr067eTCXdFXNo5B09KYQmX/jxptPVXlMjZFC3EAY76g26kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KlgtDBPl;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 922E1606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922E1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KlgtDBPl
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 576B61575;
	Wed, 23 Dec 2026 05:37:25 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2FB843F85F;
	Wed, 23 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033048; bh=73XUtY06MaPDYNErqSqLEI485nuz7v9auFHOVn6olIY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KlgtDBPlJt1+TzHYLco71RapC5dBDjwvvXBSfzqSsFcD8Fle/xeN+31CdlCuZUNBa
	 VF2jBdPOlIwjhKQrqLNycZs83boGeL02WLdB27mTXJqAMHdGfc/7Mabq97utg//SmZ
	 G/5gQRm5fZep5+X5xjcNg0QzwuySA+wkZSu/oBdY=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:55 +0000
Subject: [PATCH v4 11/20] coresight: trbe: Drop redundant disable from
 enable path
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-11-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=1507;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=73XUtY06MaPDYNErqSqLEI485nuz7v9auFHOVn6olIY=;
 b=yaAL4PA1jEGHjmQWt5lVjAfrUkeVAdN0nTrjE2S6FY9OhErhV+saU61bj58fAS9Z9RmI8x41F
 IW06bBdISYKAn9QGYVbNxv4QM/tWUkPS8aa0UGJAq51fGLpv2YZw02/
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

TRBE is already disabled on entry to trbe_enable_hw(). During CPU
setup, trbe_reset_local() clears TRBLIMITR_EL1.E. The normal disable
path clears the same bit when tracing stops, and the IRQ handler
disables TRBE before restarting it.

Drop the redundant call to set_trbe_disabled() from trbe_enable_hw().

Arm ARM rule R_DJMDD (DDI 0487 M.c, D6.2.2) allows the PE to ignore
writes to TRBBASER_EL1 and TRBPTR_EL1 in self-hosted mode when
TRBLIMITR_EL1.E is set. Even without the call to set_trbe_disabled(),
TRBLIMITR_EL1.E remains clear until the driver has programmed both
registers.

Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index d6abb5e9fa509ced86f0d0069b5b703090e58134..4b073ba4ac14f8a2118e6f3d8ccd147e8ac9b227 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,7 +666,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_hw_base < buf->trbe_base);
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
-	set_trbe_disabled(buf->cpudata);
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 

-- 
2.34.1

