Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523383;
	b=v0RXyiVDT9tO9EOwsQvYFpEOwt9QWK4hasGuau4qqz+MIr5SttMtx+LowypFGDadQvnb
	 FQJbxPw2sfODbDRz1thnx3E+O7+0gPCtN7uZPOBRhjT++G4ttBxH4gbF4poG55k2w6RfC
	 8g5YcoAhWtoh6s+vxC+DGPiUIUd8hM6CJob/CQyqGlxbaBVEZRwyn1XnlEmIhDmLdlSYY
	 H+mYjG3dVhqaoCXe8jtemE386OhxQ8oqgICrvKaFFW/XlWyR8g8LszSn7od9H8rN/qXFr
	 018SkwA3KYI5C+IM2lYGB+Y1m9G0QbBsgCnwWgdU8wkpvya1Ry5C37F+eXi4E9PPqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523383;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3OOvY/9Mz5kRyvhONlikYer8VK2SmPQ3uhh9YwwumQg=;
	b=kA2LxeQL4HUorIFwy9SSG8LHL8fBmDltePeafHMiYRmvj/uJPg1b5LqlmAz60/tOH8Ei
	 xOVs5mQjN1kKUdoQJL+M3mkVufT4ta3krr/AQLLaKq2ql4jMleEj3W+UwTcZYc0uFcMGX
	 ORe00tS5L9U44oLbmHnv6O2QuauNUmGedqHTRto+sXSvwsAMqco5lZ/galSTfmgMsq8Xd
	 ky7CLPwqedTeUGaraQFSOi5Ts7v8BudsQSdOZVvn9o6k3DyuszXIYw2riknNfup2OkzqC
	 djsVH2+xQQgWdRlGH95AkdrXrmhkoof7E/qfhceh8KOgByVfciSCU53643WkH3Z0y/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KDTOhiKE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4755660A2620
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4755660A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KDTOhiKE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C3843175D;
	Thu, 17 Dec 2026 08:02:59 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9F9523F99C;
	Thu, 17 Dec 2026 08:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523382; bh=qmsrn32ARmQbn2k9S3QUDARDZWpbzuejKxZ0HAGUhw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KDTOhiKEXSJ0cuc7nJzXsLnC5FOQW2Z0GGN2cuRuwALkfCeGKBGBj6J+mqaHkTgOd
	 p12hzR/Snh0pWYPX9CGA3Xw/0zW9qAVrLly++5XGG7Y/potAnaZiDhwCnUN/l3XrB8
	 ynVEN2sK55wlfKVLhWoj898bnKf2F0oha1/Uf9/s=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:43 +0000
Subject: [PATCH v3 04/20] coresight: trbe: Clear stale external abort
 status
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-4-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=1280;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=qmsrn32ARmQbn2k9S3QUDARDZWpbzuejKxZ0HAGUhw0=;
 b=SWNrPkcRVHvUFYLZkOwnnsXHinMp4cdN7uvCkk0NvNu9MoZKoK/JRIMvOlJ3w2n0ZYdG5+Sfa
 2xOH3u5mW+DC7z3qYEisPyk8ZoqntFfFYUSKhRRxX/Yqh5oI9t1MtaH
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

clr_trbe_status() clears the buffer status and syndrome fields, but
leaves TRBSR_EL1.EA unchanged. After an external abort, this indication
can survive into a later perf session on the same CPU.

Clear EA along with the other status fields while TRBE is disabled.
The status captured for the current fault remains available for
classification, so external aborts are still handled as fatal.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 9f4cdb6a208e7970ba8a2fc2ba4a35a7d842ec89..088ee15bfa4cc5dd938bba908ac28c69badc5ded 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -618,6 +618,7 @@ static void clr_trbe_status(void)
 	trbsr &= ~TRBSR_EL1_IRQ;
 	trbsr &= ~TRBSR_EL1_TRG;
 	trbsr &= ~TRBSR_EL1_WRAP;
+	trbsr &= ~TRBSR_EL1_EA;
 	trbsr &= ~TRBSR_EL1_EC_MASK;
 	trbsr &= ~TRBSR_EL1_BSC_MASK;
 	trbsr &= ~TRBSR_EL1_S;

-- 
2.34.1

