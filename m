Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523410;
	b=MPSCx2q0yB98UT5RSQ7glpzxt4GLvQ1Ok8yG7vMHa2wfi3t2jKwweSl+atn9pekaTzt3
	 dVGZotDcjOJvjPatBVXGKDmr7sTmkk0kMUfftT5KwuyQNbasGMXkfGhNwGtgmJWqW5JJM
	 9SxlY0nql2Gd6W/lMx8KkbsdfAg57riuVvGFaZCqIXSDw8IhpVXkgmO26Hw7nTvi3fcpe
	 RUHDrZzYyV6dN2ZIWppPJq4D2GcrdstrFTYkAvV5OloSNBj/BBVIxEbO1FBiU5wZINe5l
	 4BHeqKR5obPG7Ea4u7zv8rvjxDkN5zI/iC58fkAY+dnUk4C6Cw45DirEpUlsqh5+x1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523410;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=mGpBeCpfPB8XdXtVvuu6zEgPHqbQbN3ytZ4mWWuVr6Y=;
	b=TVpMobUq57iQkmCODU5gWZgG+Mot1j7NR4N6OmVL9oz7MIKCd5A9DyTiKqYFE3LYLauG
	 BiFL+V0rgbispJEy0sD1OTvCCxJoThakxQDC1Ktm+kwkPZLdg2HazI0F6xPqg9ZDD27GJ
	 gF4wtVq1jBth4/gQqnKcB64bHXWHWRapJU4w04RUVB9DEtLupmwowsCmsQQUjUETicajy
	 OSYEsh+cYh1czqlA/9FCiXGUxytVNiPFKoUn6UDm4pMJd/On+8kVif33TLlJeduRhEB7M
	 LyXvNtfauc7AUOpQfTbtUKN/NLakUgAyIRc9JgAScJCMHrqDbaTLjKDjUEKVZvg259g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eMNf48Qp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3491860A6F46
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3491860A6F46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eMNf48Qp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E588E1575;
	Thu, 17 Dec 2026 08:03:25 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C29D03F632;
	Thu, 17 Dec 2026 08:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523408; bh=s2+Rc26iMAwsMwUlAQAYi5AC6cH4zKpgzKt9gUd2EwQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eMNf48QpaXTgdxmTSoKqVjsLDjHPzoXA9TuToM4y/BsMQvQjhrNgISef1rWDLTWuB
	 QylQXo/oO+2SxjJ1zQ07M6ye/QI04u3WbBs+v0o6CmyGyQ5RkW8hX9gtu1jCvVI+7j
	 nabbaxvU+LHsvqu42JKm0OD1cdv4E3p7XIl7FCiw=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:55 +0000
Subject: [PATCH v3 16/20] coresight: trbe: Report truncated trace on buffer
 update errors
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-16-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=1669;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=s2+Rc26iMAwsMwUlAQAYi5AC6cH4zKpgzKt9gUd2EwQ=;
 b=MSthicHoNpSVfi65qbAXvHR2C24+LxdBcwKLW/PvLa82IBHB+B0lfLBojzHpak7pKpcMWO6Ee
 qlESFAWUMsyAuxZX1yfa1GnY4n0/k0hOIn5zzi9aXW6V1iCTAGgm+/u
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

When arm_trbe_update_buffer() handles a pending interrupt that is
not a wrap event, it discards the buffer by returning zero. The AUX
output is not marked as truncated, so userspace is not informed of
the lost trace.

Set PERF_AUX_FLAG_TRUNCATED before returning zero so perf reports
the trace loss when closing the AUX output.

Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index ad6e8dcb4bb7e7c7a15af8b77cb94cb2a55ba6de..0bc9060ef27acdbe5b84babcb821624143f6e7d8 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -295,8 +295,7 @@ static void trbe_report_wrap_event(struct perf_output_handle *handle)
 	 * Setting the TRUNCATED flag would move the event to STOPPED
 	 * state unnecessarily, even when there is space left in the
 	 * ring buffer. Using the COLLISION flag doesn't have this side
-	 * effect. We only set TRUNCATED flag when there is no space
-	 * left in the ring buffer.
+	 * effect.
 	 */
 	perf_aux_output_flag(handle, PERF_AUX_FLAG_COLLISION);
 }
@@ -921,6 +920,7 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		 * errors and as such buffer is empty.
 		 */
 		if (act != TRBE_FAULT_ACT_WRAP) {
+			perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
 			size = 0;
 			goto done;
 		}

-- 
2.34.1

