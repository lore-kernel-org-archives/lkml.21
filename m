Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576386;
	b=KZuHBwGFIFoQ5dppsSzUznOgei8kmClZZ6MUfaYXLkkDd3t7/VAcKpJrJZZT1UDSbZW7
	 Ik6w63GAmfJdX+IGzxvZQbGAdEqqrctgQd2R2c2MlbkQrYk6c6gj4Sl5Ljy5ITr65sAGd
	 cLXJqZfd4lB9PSwUskT6xLdH5BSWJO/5UiMAABk5QBWHtcx9jsfZ5R9yppbcUVG15GLCa
	 muP+99CFWxU+Q6ffk4ts3tDZt8SrENY/D+3yWQ4SEXOXMtbxVfGkRKbJ5hi7i2XoxG3Ak
	 NAETGln+iMblOCwAl1AFJHvVHAVQS+RG4y6/Szk7gOUKcSNmQpv3X3+BXVBkLkA/iWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576386;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AU5pU8DCLADWvaSMSqVQ6Xq8VCmhmdatFIcbVrdZALY=;
	b=qJJYoPh2wmDNnVXhKap/jBtGx/75hpJ6bzCq3iqxe4C8NfZsokgaxUmCVZU3aqsl/fPs
	 7clAz0+WddtEviSEYW1iVGLR/gvNaQ4HDduzRzycbgcTWwPZ5O+sopgXhdt0jjyAbGI+B
	 b8UWcEpsA5WU5TcsPU8wCzHygytpp/Xdqs2I+VbESYLXzyuSDielOMDBBg6vrn9KGMwQt
	 PM+bxNAEyGJhfn6Uc0MQu8e/8V4kwpMWC7V42XG77H6JQwhQEmskvku3kZ8WsjO/WyEmI
	 ecbdG5lB8VcDysonEuHwfK1FiX7VFdhDeEJqwtxYXVucE7F/dLwszKA5bvz2oYyhHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=S4L9saU0;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6FE4606A685;
	Tue, 29 Dec 2026 20:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FE4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=S4L9saU0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=AU5pU
	8DCLADWvaSMSqVQ6Xq8VCmhmdatFIcbVrdZALY=; b=S4L9saU0r8h1iXrWJ/Y1H
	OOrV2LwDy8SA/llCx2kMbgYHmTZWvl12aiJ1CfyEDCFZ+EtIxWGivixep+Lbn3x6
	yGd6pWGU5Aq54vT+BVCv7UWrTKB4PdT+J85axXOyVJGLy4lMZexE8WaLhsPeoWeq
	LKl83reAPoeur6qBHzUN1s=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQB3RTnzGDRrNshIAA--.40197S2;
	Wed, 30 Dec 2026 04:32:51 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Moshe Shemesh <moshe@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] bnxt_en: avoid devl_lock self-deadlock in bnxt_fw_diagnose()
Date: Wed, 30 Dec 2026 04:32:49 +0800
Message-ID: <20261229203249.96167-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ywQGZQB3RTnzGDRrNshIAA--.40197S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAw43KFW7CF4xur4fKryDKFg_yoWrWFWkpF
	WUCas8KrWxtrWYqa47ZrWUZrsxt3ZxJa48JFWfCw13Z3W8Jr1ktr1ktasIqFs09rZ7Gr97
	tr4qvF98ZF9rZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUyKFCUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQYQCWszurdG6gAEsj

DEVLINK_CMD_HEALTH_REPORTER_DIAGNOSE holds devlink->lock before invoking
the reporter's .diagnose callback bnxt_fw_diagnose().

When bnxt_fw_diagnose() detects an unhealthy firmware status with
!h->severity, it sets SEVERITY_FATAL and calls devlink_health_report().
Because bnxt_dl_fw_reporter_ops provides .dump and .recover callbacks,
auto_dump and auto_recover default to true, causing
devlink_health_report() to call devl_lock(devlink) and self-deadlock on
the non-recursive devlink->lock while holding h->lock.

In devlink_health_report() context, bnxt_fw_dump() already returns
-EOPNOTSUPP when priv_ctx is non-NULL, and bnxt_fw_recover() returns
-ENODEV for SEVERITY_FATAL. Replace devlink_health_report() in
bnxt_fw_diagnose() with devlink_health_reporter_state_update(), matching
bnxt_dl_health_fw_status_update(). Unlike devlink_health_report(),
devlink_health_reporter_state_update() transitions the reporter state to
ERROR and emits a DEVLINK_CMD_HEALTH_REPORTER_RECOVER notification on
the state change without incrementing reporter->error_count or firing
trace_devlink_health_report (which remain reserved for asynchronous
health reports in bnxt_devlink_health_fw_report() from bnxt_sp_task()),
while h->diagnoses continues to record diagnosed fatal errors and
subsequent .diagnose calls remain gated by h->severity.

A static concurrency/deadlock analysis tool flagged the devl_lock
self-deadlock in bnxt_fw_diagnose(), and we manually reviewed
drivers/net/ethernet/broadcom/bnxt/bnxt_devlink.c,
drivers/net/ethernet/broadcom/bnxt/bnxt.c, and net/devlink/health.c.
This issue has not been observed organically on physical Broadcom NIC
hardware or production workloads; it was reproduced in a 5-vCPU SMP QEMU
VM (CONFIG_PROVE_LOCKING=y) using an out-of-tree kernel test module
invoking bnxt_fw_diagnose() under devl_lock() on an unhealthy firmware
status register, triggering a lockdep recursive locking warning on
&devlink->lock_key and hanging the caller permanently.

Not tested on real Broadcom bnxt hardware (and hardware kselftests were
not run without physical NIC hardware); tested with W=1 and sparse (C=1)
builds, checkpatch.pl --strict, and 5-vCPU SMP QEMU
(CONFIG_PROVE_LOCKING=y) regression runs verifying initial .diagnose
transition to ERROR, repeated .diagnose calls preserving ERROR with
unchanged error_count, and direct bnxt_devlink_health_fw_report()
error_count increments without deadlock or lockdep warnings.

Fixes: c90005b5f75c ("devlink: Hold the instance lock in health callbacks")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt_devlink.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_devlink.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_devlink.c
index eb17a3454b4c..7ce3936cabc5 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt_devlink.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_devlink.c
@@ -98,6 +98,7 @@ static int bnxt_fw_diagnose(struct devlink_health_reporter *reporter,
 {
 	struct bnxt *bp = devlink_health_reporter_priv(reporter);
 	struct bnxt_fw_health *h = bp->fw_health;
+	enum devlink_health_reporter_state state;
 	u32 fw_status, fw_resets;
 
 	if (test_bit(BNXT_STATE_IN_FW_RESET, &bp->state)) {
@@ -119,8 +120,9 @@ static int bnxt_fw_diagnose(struct devlink_health_reporter *reporter,
 			h->severity = SEVERITY_FATAL;
 			h->remedy = REMEDY_POWER_CYCLE_DEVICE;
 			h->diagnoses++;
-			devlink_health_report(h->fw_reporter,
-					      "FW error diagnosed", h);
+			state = DEVLINK_HEALTH_REPORTER_STATE_ERROR;
+			devlink_health_reporter_state_update(h->fw_reporter,
+							     state);
 		}
 		devlink_fmsg_string_pair_put(fmsg, "Status", "error");
 		devlink_fmsg_u32_pair_put(fmsg, "Syndrome", fw_status);
-- 
2.25.1

