Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523394;
	b=V0t0nodsMnHDCs0+heHWqmjxH+HTpZkTL3CQtTrdGRgrkB+RTZxTMXFUuoos+ch8xoF/
	 3TxqROQGbKZxylpBOxfZU/64m6IZA1bCscuhJuB3rwbaGz8vpiLyGt/0cwgMFSRmZF31E
	 H5Y723qr197jkS8SfFhEWBhCUoEcOFb98CGXMtUoPHABvpbaoZdo9NZuYXFivzlpc4juu
	 3parNnbx+EDFuIJBqPl70q5KiHWAXIkxF2X8fJxSc7Wp+Ih0Zll/HMPAIntqHC27ehaP6
	 kYid45pP2T4bn4wjXRVnu40Ltkch1elNnWqbPIPSBfRBi5MbeQnwQ0fNu4yvtCjM83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523394;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OsWnSKjc0XbFPadqBSCHCGxRvwGiGBusu0XBAg3pVSM=;
	b=gDTQUUzM7NaQgvdjvHO+EPEENma0c7Dolu0w9tqQvtWJWsuTJSz3X2+Y7UsoAsMxsYcJ
	 Wk28LFxa6EEOOKfWG/9QfHHhsu01bMwj8TNEJ6hkAXwmW458rmf0iO0RvpAEVhOc+kzS+
	 DHqkMFRkHwCzusBxqa/o3qXdA/tV2C4dk9dLKHXDDXMoen/IrNLtogiHRXdpZ2LqCQjzN
	 Fqj5lWMzUsgVN/+h0iXbJxkeFzNnaHvYlG6ChZl+KLW6XRZG9FzpqEiPm/c0fYFdTw3+e
	 bX20W1bvET60jU1XRsJEjW/5dNuru3XM5PokYDTi4wBjZMtVfYsdzsDHkSpKRzEuwNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dd9zJMcq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D79C260A381A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79C260A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dd9zJMcq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BDA811476;
	Thu, 17 Dec 2026 08:03:10 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 97A763F628;
	Thu, 17 Dec 2026 08:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523393; bh=AXoVvK/8dMtEYZcKhBcLXmT3wx5s4NOg+dsviqeL7tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dd9zJMcqTKYV+2UePDNfg8utt8c4SLs4RsUtctFd/nsDoTXZKzROmLGcbUg7qhqBl
	 jqIqAlG70bMl8XTYDAgzf/TS67eTpneEGBHbci8iRBuvhK8PQm3bdgVQrJBY4EyXX1
	 pIDuJogYKiJnJUm8itCSeb3PyVFfF2/B5L08cVqg=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:48 +0000
Subject: [PATCH v3 09/20] coresight: trbe: Drop redundant disable from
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-9-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=1507;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=AXoVvK/8dMtEYZcKhBcLXmT3wx5s4NOg+dsviqeL7tk=;
 b=wH0lGzxtCN9jt4FYJeKXzn1kQ+RyHXVmdJnD+5BQXtAdz/GdEg7z1JlwWD5NDS5B7lwlUNS/R
 96N+8XfT/g7BBFyQnMF9P0N7WjaSnTKwc/S6xmWXufVyN3n+hIY4TIG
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
index afc780c4c507e1c53344aceb732635fbdaee459f..33460019bcc48dba167f40df883ac8126a913af1 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -665,7 +665,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_hw_base < buf->trbe_base);
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
-	set_trbe_disabled(buf->cpudata);
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 

-- 
2.34.1

