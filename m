Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626639;
	b=rvVmfka+ALWLt+pyeyY6xYwXkVvfOXAIAFVwU4HoGgcoMrsX3bN3yEjC+qqfrQln6Z0T
	 w70Gpn/7NDoj0AXiezIRqIdeH3eeV3JyRh3c1GJI7GtV6e+u+ILbUYRatF1HT9mGBS705
	 C4j1smz9WlldF1Afaz6TCEFol4AxCVhFoKn1dN+r+tHqcuZWzjv9xJa00shiFBuHHm/IA
	 Ywgwnu/cUxzskz0A8dRiToC0rTmrJTBu6+BRoVOoCIfd37IPrgwqO5pfg8roocyyDGYjz
	 r4WQk8orsoUZXjr4hOUVETtQIVlVf88VGvDEpilkOu+GSpCz0GnqI0dX8Gjx2dKhywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626639;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=G6seFCpUw2j4rihVDnjwdyXko2A2ZzxdkLa3u8gGCjg=;
	b=LeXTFlkZHFDEAaX9Nwl0vID8f2rPX5bDOleN3MRvBb/N0PF9M2dJ6y1IvqwOhUEhLB+k
	 W/IXL49BFkE6O0TKgxSZM8qNBn29UtslX3imTELPrBgH/F5/gZKXeTFTweQHNKU8U7cvT
	 9OqWL8t1GWqEy71rY62nyObRIwCjojNO07kMdYdDjSyeoWi/nuYb1Gk7qNqI1VtcRxTQi
	 zwwZiIvE/M/l8dcWlnRdunZO5MD16meGAMEJ7QxZotdj9WZvia0D9XAb9KSwdfGJzt8j5
	 uLKBn2ewl9CSEKvqqMo6izJOWXBsWCza4xHPJWWGvyadfNA26NYh3xPzeeUDSQ6HD4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=THZMPoNm;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F729606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F729606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=THZMPoNm
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8f22cb83019so498058b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626639; x=1798231439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6seFCpUw2j4rihVDnjwdyXko2A2ZzxdkLa3u8gGCjg=;
        b=UUVAGgnb5QmSaI2RuEzYjoedQuG+EpZKFQ5JGfVich7A9/djq1RWnTRSXSdVeuQgRZ
         ViqNMwF5iLhjMB192aSIdlKl1fgNQKDxf2Wx9ctRIcfh1exMAPN8szfEVGLdmYaQXswv
         HU34ey68U7yJFScLLxPrHHjr9L2p+qccrphEGuZyqxZEHS1ErV6ba9R1/Q7+A75lcCk/
         qicGcXzWEHmj1bUVxGv++YCCoEDN3TFsbQ6hwuVoy8PAvqdqyhPVSz+17zq4dFJIhPdM
         Pv4duNMv55q7NBx+oaPftRNHVHLRWWwgA9F6ex9D3WyuCP1ZCsprzhe+rXgSZWHhzVJR
         gMJg==
X-Forwarded-Encrypted: i=1; AL+hErHSgyC6vIrRPDb8Vyeh5BjMSs9x6Ji7p/RgCwCHLOiJrXlRjB84F2wxOfVhTPgKgsZwGG6YF9S4PmdATUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG03hlsTM/4hk+7bMjvrYkfJLQkL6GG3+P4im1B4X2jpqDX/fhA
	FBxWzA8SD0cofYhUuQfbwL4V1FJLUE9kfFapJGSnL6uEEEvPfy0+i6JHZfQp9n1m4ZvRNV4r8G/
	PEszCLGu+pbiymM/j8bN2hfU8qPf1gyYX9UaVu+jqllfY4fYqLbAdnkZU02IzLLfRCDBXeJUVWv
	d6pdUY6+KMxzidQqOl62rIoDmNy0BNFEyB+IdKCb6pNofd2eepBkLczqAnri94lW6H0X7CLexp8
	Uyrlb9ItAnaqqkt
X-Gm-Gg: AZFdTZcCtCxUwFgXrbwGoefCQ/CxwidLmWK8nDscKdVZ1Er4Q+W0pRCnLOfRCpSYKcE
	Sd93Mp95y2TK4Vq8OwUGTQQQmyt9R9bNTdf3swoOGE8H27wigkIqldqP54U6M3/GcBL9TCKcFYF
	YhMxpGCMp+87keHXBUtgW+KN655m0Mb+7hi/9wcu0mjN9IKR+IplM8fFa9bQYyimfGPq/gkgW0h
	ViHdMB0wx52yMYE+kn0qShMkB4uTYHYe/TJ7msTzx3pfI00CttwTuSkLTY2GLcmFLuFFgR8eidL
	XZcQDWVEUu6XTHI9Krwnuj//aKbqFgp93pimtpP+fQWWcD2pRKs/gz993qoLroJe9sN4HoBmZB9
	tapSWmGDNxUAyu6va/+38w/NyPVDFH1/t/njiUcBtHpFPtghp3dom9uu8GQwcSYxrK+1emrDQzo
	UPtH4o7Ct+TTMTbVaEL2aN52nqMX+UnixdhtA7Nl+8
X-Received: by 2002:a17:90b:2e4f:b0:3b9:6646:1314 with SMTP id 98e67ed59e1d1-3b98f6e0e8bmr2714591a91.55.1797626638558;
        Fri, 18 Dec 2026 12:43:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c57aac8sm729417a91.4.2026.12.18.12.43.58
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1025149c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626637; x=1798231437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6seFCpUw2j4rihVDnjwdyXko2A2ZzxdkLa3u8gGCjg=;
        b=THZMPoNm4vPSRD80RftQHFiqMqgStEan5+T3wz+DpgZ2/kj1wiZ5fToFWP6wjSPlMn
         sYLaAlWxvH8JO6miEV0V3Vee2ac4yY3PVo2fPbA7ujY169KHZgNK5OaZn9//J2NUYPLB
         xtaQI0mmltn2i6+KwbazzyUqQ9q++J4bvZ23c=
X-Forwarded-Encrypted: i=1; AL+hErGbb7fbJiPPIPZ6J4OCD3OISELfb2Tlt55r4T6JX0qoeL1EqTZhkKgY7WJExCpirTrGzJ0lwVUpJksDQXQ=@vger.kernel.org
X-Received: by 2002:a05:7022:b042:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1be9a48a582mr2902482c88.29.1797626636611;
        Fri, 18 Dec 2026 12:43:56 -0800 (PST)
X-Received: by 2002:a05:7022:b042:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1be9a48a582mr2902457c88.29.1797626635831;
        Fri, 18 Dec 2026 12:43:55 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:55 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v8 3/6] mmc: cqhci: Add panic-context CQE off
Date: Fri, 18 Dec 2026 15:43:37 -0500
Message-Id: <20261218204340.226441-4-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218204340.226441-1-kamal.dasu@broadcom.com>
References: <20261218204340.226441-1-kamal.dasu@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A pstore backend that writes during a panic has to switch the command
queue engine off before it can send a request that is not a queued one,
but cqhci_off() cannot be used there. It calls the host driver's
->disable(), which takes a lock that a stopped CPU may hold, and it reads
the time to wait for the halt, which can spin forever if a stopped CPU
was updating the timekeeper. It also returns without doing anything
while the CQE is halted for recovery, which leaves it on.

Implement the optional ->cqe_panic_off() as cqhci_panic_off(). It takes
no lock and the wait for the halt is bounded by delays, 500 ms like the
wait for an I/O in flight in sdhci_panic_prepare(). The halt is decided
from the CQHCI_HALT bit, as recovery_halt is set before the recovery work
halts the CQE.

The part that belongs to the host driver, which ->disable() does in
cqhci_off(), is done by the new cqhci_host_ops->panic_disable(), which
must take no lock either. Without it the CQE cannot be switched off in
panic context, as ->disable() may do more than the host controller
library, and cqhci_panic_off() returns -EOPNOTSUPP.

Tasks may still be queued in the card when the CQE is halted. That is
recorded in mmc_host->panic_cqe_tasks, also while a recovery is in
progress, when mmc->cqe_on is already clear, so that the caller can discard
them in the card before it leaves the command queue mode.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/cqhci-core.c | 60 +++++++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci.h      |  5 +++
 2 files changed, 65 insertions(+)

diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
index a466cd88b043..f7eb5019dcbe 100644
--- a/drivers/mmc/host/cqhci-core.c
+++ b/drivers/mmc/host/cqhci-core.c
@@ -399,6 +399,65 @@ static void cqhci_off(struct mmc_host *mmc)
 	mmc->cqe_on = false;
 }
 
+/* As long as sdhci_panic_prepare() waits for an I/O in flight: 500 ms */
+#define CQHCI_PANIC_OFF_TRIES 50000
+
+/*
+ * Switch the CQE off in panic context, see cqhci_off(). It takes no lock and
+ * reads no time, as a stopped CPU may hold the lock or be updating the
+ * timekeeper. The part that belongs to the host driver, which ->disable()
+ * does in cqhci_off(), is done by its ->panic_disable(). Without it the CQE
+ * cannot be switched off here, as ->disable() may do more than the host
+ * controller library, and -EOPNOTSUPP is returned.
+ *
+ * While a recovery is in progress mmc->cqe_on is already clear, but tasks may
+ * still be queued in the card, so that case is handled as well.
+ */
+static int cqhci_panic_off(struct mmc_host *mmc)
+{
+	struct cqhci_host *cq_host = mmc->cqe_private;
+	bool was_on = mmc->cqe_on;
+	int i;
+
+	if (!cq_host->enabled)
+		return 0;
+
+	if (!was_on && !cq_host->recovery_halt && !cq_host->qcnt)
+		return 0;
+
+	if (!cq_host->ops->panic_disable)
+		return -EOPNOTSUPP;
+
+	/* Tasks that are still queued have to be discarded in the card */
+	mmc->panic_cqe_tasks = cq_host->qcnt > 0;
+
+	cq_host->ops->panic_disable(mmc);
+
+	/*
+	 * Look at the hardware, not at recovery_halt, which is set before the
+	 * recovery work halts the CQE.
+	 */
+	if (!cqhci_halted(cq_host)) {
+		cqhci_writel(cq_host, cqhci_readl(cq_host, CQHCI_CTL) | CQHCI_HALT,
+			     CQHCI_CTL);
+
+		for (i = 0; i < CQHCI_PANIC_OFF_TRIES; i++) {
+			if (cqhci_halted(cq_host))
+				break;
+			udelay(10);
+		}
+		if (i == CQHCI_PANIC_OFF_TRIES)
+			return -EBUSY;
+	}
+
+	if (was_on && cq_host->ops->post_disable)
+		cq_host->ops->post_disable(mmc);
+
+	mmc->cqe_on = false;
+
+	return 0;
+}
+
 static void cqhci_disable(struct mmc_host *mmc)
 {
 	struct cqhci_host *cq_host = mmc->cqe_private;
@@ -1128,6 +1187,7 @@ static const struct mmc_cqe_ops cqhci_cqe_ops = {
 	.cqe_request = cqhci_request,
 	.cqe_post_req = cqhci_post_req,
 	.cqe_off = cqhci_off,
+	.cqe_panic_off = cqhci_panic_off,
 	.cqe_wait_for_idle = cqhci_wait_for_idle,
 	.cqe_timeout = cqhci_timeout,
 	.cqe_recovery_start = cqhci_recovery_start,
diff --git a/drivers/mmc/host/cqhci.h b/drivers/mmc/host/cqhci.h
index 8fbbc48c3f85..f14a161ebe64 100644
--- a/drivers/mmc/host/cqhci.h
+++ b/drivers/mmc/host/cqhci.h
@@ -290,6 +290,11 @@ struct cqhci_host_ops {
 				 u64 *data);
 	void (*pre_enable)(struct mmc_host *mmc);
 	void (*post_disable)(struct mmc_host *mmc);
+	/*
+	 * Like ->disable(), for panic context: must take no lock, as a stopped
+	 * CPU may hold it. Without it the CQE cannot be switched off there.
+	 */
+	void (*panic_disable)(struct mmc_host *mmc);
 	void (*set_tran_desc)(struct cqhci_host *cq_host, u8 **desc,
 			      dma_addr_t addr, int len, bool end, bool dma64);
 #ifdef CONFIG_MMC_CRYPTO
-- 
2.34.1

