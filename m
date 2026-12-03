Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261915;
	b=vK9mYUGLWZPDGAgEdhd17hrFSHJPqiEjMziKfSZtLNfAI2Hs1fcDy1OqZbRvcjhgCrv+
	 0IM5tWvh8xncU68I5v5HWYB147pBGCLG2jMho0aH7OEoeUYyDlRTdIRPT6BgzFMAxAX9P
	 jNc0h/RTN9EryM76A7xgDNXdVVESXejeceOPckqP34USG/SI8onWxqqLIO05YAq9PwpyB
	 +R26D8CWJMgZhWLlDeaKx+NOmheGOBcGG+bS9vGzl8QuuZz/o0bXQk2kf0cz4WJDOYBWb
	 P9SynXtl+Rufvo7bDfec4jnKcaaKqA2ldZY58Ad8vVeWNHOvEeUZd00mNmWXokHe6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261915;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tst8YKkUhkM0og91+QK/5/iuoyDdYGn79eJcVyLUNXg=;
	b=C3hXYrR9W+Xzc1zGjeBSCyBN+WxREKMUGoov+LSEv8/mFPzYvKRMS3tjaPQ03S7peLQW
	 18ofySfVfpmEc8Zj1Z+XaNKyVlNHiD45AnyRYNhIzDTpuZGTWKnd968AnNmugquEOp/2V
	 LAqJLHR2wEw1oalnRDICH8Ghat3vz+WLEqTHM0sXyc9P4pxaDzrpQEbFb/ICH+94ggvcw
	 3vRuD2ho/eU9lR5D2+oVO2V1zaOKjZL0p+elqj6bFqcgNRreDezPqMpICdf9HusZYBoAM
	 84MyALZp1xlljTF56dzkGnHyGYpobxyMRSa731d6xfl9Q6ozQfQnRQWLkSQxxHWVcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bcRXo08Y;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4849606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4849606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bcRXo08Y
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261911; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Tst8YKkUhkM0og91+QK/5/iuoyDdYGn79eJcVyLUNXg=;
	b=bcRXo08YL/snO84+a0Vf0jMG2NeMP8CFMhSfPFt23M7N9eQb9e40sO6V4pLos8b098eRlo0We1jYZbTl3uOHx3Im3o4uQoBD6/NhBA55vryLbbCPuuss1YZJrf6DVhp+aczppgSqvGxt3UxmmqPvdjJ/FnLR8XxNcJ2puxtG8m4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLwCm_1796261908;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLwCm_1796261908 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:30 +0800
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
Subject: [PATCH 1/4] firmware: smccc: lfa: Stop PRIME retry after completion
Date: Thu,  3 Dec 2026 09:38:14 +0800
Message-ID: <20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com>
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

The PRIME retry flag is set after CALL_AGAIN but never cleared. Once
firmware reports completion, the driver can keep issuing PRIME calls
without sleeping or checking the timeout budget.

Return success immediately when CALL_AGAIN is clear, while retaining
the existing timeout, signal and CANCEL paths for incomplete or failed
operations.

Link: https://lore.kernel.org/all/705b63c3-297a-4bf8-9eb2-b826e280e7da@nvidia.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 3ff368dca949..383157ab7cea 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -495,7 +495,6 @@ static int activate_fw_component(struct fw_component *comp)
 static int prime_fw_component(struct fw_component *comp)
 {
 	ktime_t end = ktime_add_ms(ktime_get(), LFA_PRIME_BUDGET_MS);
-	bool retry = false;
 	int ret = 0;
 
 	if (comp->may_reset_cpu) {
@@ -509,7 +508,7 @@ static int prime_fw_component(struct fw_component *comp)
 	 * be called again.
 	 * regs.a1 will become 0 once the prime process completes.
 	 */
-	do {
+	for (;;) {
 		struct arm_smccc_1_2_regs regs = {
 			.a0 = ARM_SMCCC_LFA_PRIME,
 		};
@@ -527,21 +526,21 @@ static int prime_fw_component(struct fw_component *comp)
 			return lfa_to_linux_errno((s64)regs.a0);
 		}
 
-		if ((regs.a1 & LFA_PRIME_CALL_AGAIN)) {
-			if (ktime_before(ktime_get(), end)) {
-				if (msleep_interruptible(LFA_PRIME_DELAY_MS)) {
-					ret = -EINTR;
-					break;
-				}
-			} else {
-				pr_err("LFA_PRIME for component %s timed out",
-				       kobject_name(&comp->kobj));
-				ret = -ETIMEDOUT;
+		if (!(regs.a1 & LFA_PRIME_CALL_AGAIN))
+			return 0;
+
+		if (ktime_before(ktime_get(), end)) {
+			if (msleep_interruptible(LFA_PRIME_DELAY_MS)) {
+				ret = -EINTR;
 				break;
 			}
-			retry = true;
+		} else {
+			pr_err("LFA_PRIME for component %s timed out\n",
+			       kobject_name(&comp->kobj));
+			ret = -ETIMEDOUT;
+			break;
 		}
-	} while (retry);
+	}
 
 	if (ret)
 		lfa_cancel(comp);
-- 
2.47.3

