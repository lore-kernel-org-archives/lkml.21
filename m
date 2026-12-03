Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277430;
	b=X1rY4BY9KYp0WpqPwt16Ze1CGQ5GuwgdTMRoRCpOX45jAtqcs/l6cIKkDloJKF+ULW74
	 hhOZUdGoRCVtviKWEAPXFpKQP6WF447Q+cVV9PLjBqVbAMQIiQwO9g0khTKLvMKwh5Vmb
	 b8wTSojP9jBvJT5yLVB6qNpoI8KrG4JLiuzQRRdJsSZm08dboWDOAigDeifAkUtWjdHBr
	 Ze8rQf3RKM+vzCRs31kab8yPts9461/uilCmZutKMu8NbvCfSu730cLO/g92fp7/UkO45
	 6AeFbcitEe2zpz2KsitwiQ9OdlF9QaJTt7BVBnjt4MPU7q0tkgUoq/hHYBd7GZ3VG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277430;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g3m2Poem94w3y+OECVAes1FfIiKUZlJaDMwK+cfhWOA=;
	b=WenJOGjQYaJZcLGtPYrTbrWh2+a9pT+zvIDut22cEITLzy0/tWY0QHYbubbRWOUFm0s0
	 HJcc3kNdeAWcny2OrDd7nqzJVK45we9ClGFAF1o5DPx953FL3eNFL9n5bglnQMHFLNWMp
	 5GZX4SYNC+McTpLrXcLL2kChV5wJtiz1fX+6aZgNlJ/SIZRgb9ZNvSkw35Ql47SpAJPgZ
	 be2kT/e7v3vqg8N8FSzVsXmzm5XgpYpk2hpU6R3P8lnTjiM9hRz1JO215SNXhEECd3bZV
	 1VJghjrL6LNtA5W7S8/7UNE9j2vc+tgmPOCv8U/boUinMKFu4bUiCyeVpRBljGSy0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bb6ATsFb;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5948F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5948F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bb6ATsFb
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796277425; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=g3m2Poem94w3y+OECVAes1FfIiKUZlJaDMwK+cfhWOA=;
	b=bb6ATsFbg7WtUzRPDwF2D9Dbl2KYK3V2TA6ijejL4ddrHwdbbWwV3G+vgpDfsOxKtiVJEDs5vP/aDjfTeIi/d7jgX9jXqZ39En97jU7MRWjcNZsUfalenFd0GVoh5kH+GAIDF1aJKdnDKjM/+HYoDV1aJ1T4uqvgW41NwUz7bJE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R641e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCzvJu_1796277416;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCzvJu_1796277416 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 13:57:04 +0800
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
Subject: [PATCH] firmware: smccc: lfa: Cancel PRIME after a partial failure
Date: Thu,  3 Dec 2026 13:56:54 +0800
Message-ID: <20261203055654.2456095-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com>
References: <20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com>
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

Once PRIME has returned CALL_AGAIN, a later firmware error currently
returns directly and skips the CANCEL used for timeout and interrupt
failures. This can leave a component primed while another transaction
starts.

Track the firmware-requested continuation and route subsequent errors
through the existing cancellation path. Preserve immediate first-call
errors and the existing timeout and interrupt behavior.

Qoder, an AI coding assistant, helped analyze the PRIME transaction
failure path and draft this change and description. The submitter
reviewed the change and is responsible for final validation.

Link: https://lore.kernel.org/all/20261203013817.1215179-2-jiangtianfeng@linux.alibaba.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 0ddfe7b98f5d..d876262b93cb 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -493,6 +493,7 @@ static int activate_fw_component(struct fw_component *comp)
 static int prime_fw_component(struct fw_component *comp)
 {
 	ktime_t end = ktime_add_ms(ktime_get(), LFA_PRIME_BUDGET_MS);
+	bool prime_pending = false;
 	int ret = 0;
 
 	if (comp->may_reset_cpu) {
@@ -521,12 +522,16 @@ static int prime_fw_component(struct fw_component *comp)
 			pr_err("LFA_PRIME for component %s failed: %s (%ld)\n",
 			       kobject_name(&comp->kobj),
 			       lfa_error_string((s64)regs.a0), regs.a0);
-			return lfa_to_linux_errno((s64)regs.a0);
+			ret = lfa_to_linux_errno((s64)regs.a0);
+			if (!prime_pending)
+				return ret;
+			break;
 		}
 
 		if (!(regs.a1 & LFA_PRIME_CALL_AGAIN))
 			return 0;
 
+		prime_pending = true;
 		if (ktime_before(ktime_get(), end)) {
 			if (msleep_interruptible(LFA_PRIME_DELAY_MS)) {
 				ret = -EINTR;
-- 
2.47.3

