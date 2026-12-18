Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626636;
	b=ia/HilHRhTcwwb7etGp0s0enNnuIO4ijcLDj4OBoXswUQ8FtXgQqaop1EyBuecZEs1X7
	 mxIRuHLCGrMIGR5tFPglO09reiDDK/1gjAKdDtfwp+Z/REH7rsbpXj2EW01VvpWHO0yz6
	 Yu0OGbHlviojbaDjomH2ou8pLxVSxCfedwNdHYDOnp9KQxsynH9j+Dml9EQud6qsf5RxL
	 eGMxKa1Vo3/cyKCD2DDjgop4Xir2VCIagbbrM9O33NILY1bOW2zc63kcCkZYkUjxVSrZJ
	 dpA5O7diJ2M/EoilU5IHwO8H6U2hFAeIO6w4PS1VFNEQ5B/mLdnv55TDKOp23UWbkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KSjfOExvjNxdgb75sTw/z6uzTarUIt2S18DXQ58UhqA=;
	b=kpGGatT6GDZQFjRviNGUWhwFjFPIb4rcnQ2Bg/9Psdm54vBsI8MkpulfWbWXaG8WqaP/
	 PuhFXkK50VSkDqsHn7f2JCui9Oygvr/IbOPTdl5pqMR2ZNylaVfrYI6bbTSueLM56lvxi
	 9CsvZnoF+/RdXhzbGTkuOpowpLPbGTaFJARexM8/I1gzT2dQF5y/c2Ufe35fgYaGDfPqt
	 nzXXxZkSN5De7HdKVZjiqxub1noehrWRqAnqxNgG+sjN/c02h2Pl5R1V+B/XVoitq9OjV
	 6XetgvlCHcz+RRTkzMaBOWrvoUjTkzDJrdL8f79sMlbaLcptjLhYpi4cXq1ht1x2vTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KyzKouSK;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91857606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91857606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KyzKouSK
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1178558a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626635; x=1798231435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSjfOExvjNxdgb75sTw/z6uzTarUIt2S18DXQ58UhqA=;
        b=wnUkZVLwRLSPtA3wdEzYonNz7ffEDQlwwzjmiTBpLkQg6w5MZOETAEi67dwybcyg9X
         pMabC3CdYVlKV4IJ+FEyZrTLIvo5mgu+dhE5XzEk/itv/d1ByqYa3R1s04+8t7LBKsQO
         y7fy0HAeoOCqpDmsSZEXB6lLerUgXUgDxoyNBtWzfw9gDVHLwnUQL8E7hx3os94I2Wme
         6lrLZQwxJH0JhaMvXYRVprmhldFVfj992eHGLJxckL+hkkfAArp92hn4rvnjBnyjv5mO
         H9QlBMUoKbV3ufpeWCT8uF2B+U0Jve3dAq4Y9PRj8o+AG+Kwv6kuxL2/KM/0PMvcQ1E2
         GjvA==
X-Forwarded-Encrypted: i=1; AL+hErH7qSemtxaAGWB7QuSwMa5YU/WOhFp1gOqpyPtwp4hSTMyO5xCc/PhjPR/WE7UTDa8YBJzW9ubRFc4+ahk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx7Tkg0fzgr9770m6WYheFKElhkfaC7ayUp0wwouOK8CDJ21fW
	FUy0ouUOOWoHT6B0RO5WBL1mzrzXyM7K5cCSD2IrbR1p7SqrXOG35/AkeTcDlTff+oZ4U6aTfey
	HtIEAxpwUGPlH2Z8+GF5mgEdvb7nprImyNHnCnS0UviY3gw5fLDqsztU/pb+moNFvUZ5IRaFHzQ
	iwp30bAdfNuPS7Z7cRQLRVL7uOdnOmBzn8IthdLQCMaMbB44IbIejZlTAjGAd2Xe72tvWHkXjja
	HCnuN0DXLPWC8Sq
X-Gm-Gg: AZFdTZcVDgYIiVv7N/UEG+46/5K5V/FhLjD5oqJtriw0Zd97WDaP5mvzgGORsOcR+cB
	HCvtKmDzldivyqLu93dal9CEt4pI7ELix5MUThSEXI3nqZU78RsQN24kvcHjquDHDFGLSqqTmgu
	2SCc896tVnAjOX3DqPl4YV+qO1SYSF2bDlFpM+oY/pBG3XMVQCrRj3mD0XrHM1FD6EFFCf/fLmn
	c5RDMYt4fs5x5CHS2jVI6wJuYvklvOZLUnNSIXEGhVXFqQ0BJpS7Ajxrpn1YBrEv0vtQ9v5JgzL
	sFA76zxHIEgWiLxQt7dU88cFFSeNp1gEs9Q2/GkqY2ZSfpG2YXlFGTMr/5VdlGAwynoPlfG1SKI
	QVdjkaEpcFK8nZuDQqSU/D428qSQ6pKhoia0ri7SYJdIZBrrqPvJrTosdcgYmd+VKal1aYLtGi+
	QFNuAOG7+mijOrcgxnfpPEwIH+OxUcYOy9W5K8zjx3
X-Received: by 2002:a17:90b:4a49:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b9701f98b4mr5743699a91.18.1797626634785;
        Fri, 18 Dec 2026 12:43:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6af1372sm347297a91.3.2026.12.18.12.43.54
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so7167625c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626633; x=1798231433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSjfOExvjNxdgb75sTw/z6uzTarUIt2S18DXQ58UhqA=;
        b=KyzKouSK34gzsKM1yNpDcnX94aT8WMIZJFadvW+pIofdgv1cEbK1mUYMz/0AV0PbbE
         2Uyx7K2+vXWyFRlxQgMMMq4XQFpGULLuUMB3fEdEJGXZ6SCFa08/+ixStCtvSJcSP/xQ
         KgGI59E55deYUDjnyz2h2tUT6+mg7E/ptqFZ8=
X-Forwarded-Encrypted: i=1; AL+hErFVCGJfe59qholaVcvzwxiSogBIXU6BuN1GN7aB1wxI32cUQXulUZRCcJqK431AoO8zMQsDwjPr41B6Ymo=@vger.kernel.org
X-Received: by 2002:a05:7022:b197:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1bc0acc8538mr6408958c88.17.1797626632711;
        Fri, 18 Dec 2026 12:43:52 -0800 (PST)
X-Received: by 2002:a05:7022:b197:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1bc0acc8538mr6408915c88.17.1797626631916;
        Fri, 18 Dec 2026 12:43:51 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:51 -0800 (PST)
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
Subject: [PATCH v8 1/6] mmc: core: Add panic-context host operations for pstore backends
Date: Fri, 18 Dec 2026 15:43:35 -0500
Message-Id: <20261218204340.226441-2-kamal.dasu@broadcom.com>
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

A pstore backend that saves crash logs to an eMMC has to write from
panic(), with interrupts disabled and the other CPUs stopped. The normal
request path cannot be used there: mmc_claim_host() and mmc_wait_for_req()
sleep, and a stopped CPU may hold mmc_host->lock.

Add four optional mmc_host_ops callbacks, panic_prepare, panic_request,
panic_poll_completion and panic_complete, which let a host driver quiesce
the controller, start a request without taking locks and complete it by
polling, and mmc_panic_claim_host() and mmc_panic_start_request() to claim
the host and start requests for that I/O. A host that cannot do this leaves
them NULL.

mmc_panic_claim_host() refuses a host that is not runtime active, because
resuming it would sleep, and one whose bus is not powered or whose card is
suspended, as commands would not reach the card. A host that does not use
runtime PM counts as active. It detaches the activity LED and clears the
retune state, so that no lock is taken and no retune is started, and calls
->panic_prepare(), which has to switch off the command queue engine and any
in-flight work without taking locks. Only if that succeeds, and the command
queue engine is off, does it claim the host, by setting claimed, claim_cnt
and claimer and clearing ongoing_mrq without taking host->lock.

A host with a command queue engine switches it off in ->panic_prepare()
with the new optional ->cqe_panic_off() of struct mmc_cqe_ops, and
mmc_host->panic_cqe_tasks tells the backend that tasks may still be
queued in the card.

The first user is the mmcpstore driver added later in this series.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/core/core.c  | 98 ++++++++++++++++++++++++++++++++++++++++
 include/linux/mmc/host.h | 44 ++++++++++++++++++
 2 files changed, 142 insertions(+)

diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
index 9b1de79fe95a..fab7b5b9dcbc 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -862,6 +862,104 @@ void mmc_release_host(struct mmc_host *host)
 }
 EXPORT_SYMBOL(mmc_release_host);
 
+/**
+ * mmc_panic_claim_host - force-claim a host in panic context
+ * @host: mmc host to claim
+ *
+ * Claims @host without taking mmc_host->lock, which a stopped CPU may hold,
+ * and lets the host driver quiesce the controller through ->panic_prepare().
+ * The activity LED is detached, as triggering it may take locks too. The host
+ * is claimed only if this returns 0.
+ *
+ * Runtime PM cannot be resumed from here, so a host that is not runtime
+ * active is refused instead, and so is a host whose bus is not powered or
+ * whose card is suspended, as commands would not reach the card.
+ *
+ * Return: 0 on success, -EBUSY if the host cannot be used, or the error
+ * returned by ->panic_prepare().
+ */
+int mmc_panic_claim_host(struct mmc_host *host)
+{
+	int ret;
+
+	if (!host)
+		return -ENODEV;
+
+	if (!host->ops->panic_prepare || !host->ops->panic_request ||
+	    !host->ops->panic_poll_completion || !host->ops->panic_complete)
+		return -EOPNOTSUPP;
+
+	if (!pm_runtime_active(mmc_dev(host)))
+		return -EBUSY;
+
+	if (host->ios.power_mode != MMC_POWER_ON || !host->ios.clock)
+		return -EBUSY;
+
+	if (!host->card || mmc_card_suspended(host->card) ||
+	    mmc_card_removed(host->card))
+		return -EBUSY;
+
+	/* A panic in the middle of tuning leaves the host and card mismatched */
+	if (mmc_doing_tune(host))
+		return -EBUSY;
+
+	/*
+	 * host->panic_cqe_tasks is left alone, as a panic write is retried and
+	 * ->panic_prepare() may have switched the CQE off for an earlier try.
+	 */
+	host->led = NULL;
+	mmc_retune_clear(host);
+
+	ret = host->ops->panic_prepare(host);
+	if (ret)
+		return ret;
+
+	/* A command queue engine that is still on cannot take legacy requests */
+	if (host->cqe_on)
+		return -EBUSY;
+
+	WRITE_ONCE(host->claimed, 1);
+	host->claimer = &host->default_ctx;
+	host->claimer->task = current;
+	WRITE_ONCE(host->claim_cnt, 1);
+	WRITE_ONCE(host->ongoing_mrq, NULL);
+
+	return 0;
+}
+EXPORT_SYMBOL(mmc_panic_claim_host);
+
+/**
+ * mmc_panic_start_request - start a request on a host claimed for panic I/O
+ * @host: mmc host, claimed with mmc_panic_claim_host()
+ * @mrq: request to start
+ *
+ * Unlike mmc_start_request() it does not retune, trigger the LED or switch
+ * off the command queue engine, and the host starts it through
+ * ->panic_request() without taking locks. The caller waits for it with
+ * ->panic_poll_completion() and then calls ->panic_complete().
+ *
+ * Return: 0 if the request was handed to the host, or a negative errno if
+ * it is invalid. An error of the host starting it is in the command of @mrq.
+ */
+int mmc_panic_start_request(struct mmc_host *host, struct mmc_request *mrq)
+{
+	int err;
+
+	if (!host->card || mmc_card_removed(host->card))
+		return -ENOMEDIUM;
+
+	mrq->done = NULL;
+
+	err = mmc_mrq_prep(host, mrq);
+	if (err)
+		return err;
+
+	host->ops->panic_request(host, mrq);
+
+	return 0;
+}
+EXPORT_SYMBOL(mmc_panic_start_request);
+
 /*
  * This is a helper function, which fetches a runtime pm reference for the
  * card device and also claims the host.
diff --git a/include/linux/mmc/host.h b/include/linux/mmc/host.h
index 3c0ea74e3e35..d6dc8597e54d 100644
--- a/include/linux/mmc/host.h
+++ b/include/linux/mmc/host.h
@@ -273,6 +273,38 @@ struct mmc_host_ops {
 	 * negative errno in case of a failure or zero for success.
 	 */
 	int	(*uhs2_control)(struct mmc_host *host, enum sd_uhs2_operation op);
+
+	/*
+	 * Optional ops for pstore backends that write during a panic. They are
+	 * called with interrupts disabled and other CPUs stopped, and must not
+	 * sleep, take any lock (a stopped CPU may hold it), read the time or
+	 * arm timers and work items. A host that cannot meet that leaves them
+	 * NULL. That includes mapping the data for DMA, which takes locks with
+	 * an IOMMU or a bounce buffer.
+	 *
+	 * @panic_prepare: called by mmc_panic_claim_host() before the first
+	 *	panic request. Switch off the command queue engine, terminate or
+	 *	reset in-flight work and leave the controller ready for a new
+	 *	request. Returns 0, or a negative errno if it cannot be used, in
+	 *	which case the host is not claimed.
+	 * @panic_request: start @mrq, called by mmc_panic_start_request(). It
+	 *	has no return value, so a failure to start is reported in the
+	 *	error of the command of @mrq.
+	 * @panic_poll_completion: wait for @mrq by polling the controller,
+	 *	including the busy phase of a command with a busy response.
+	 *	Returns true if it completed without error, with the response in
+	 *	the command. Otherwise returns false and sets the error of the
+	 *	command and data of @mrq.
+	 * @panic_complete: called after @panic_poll_completion to release the
+	 *	request's DMA mapping and clear the request state so that another
+	 *	request can be started.
+	 */
+	int	(*panic_prepare)(struct mmc_host *host);
+	void	(*panic_request)(struct mmc_host *host, struct mmc_request *mrq);
+	bool	(*panic_poll_completion)(struct mmc_host *host,
+					 struct mmc_request *mrq);
+	void	(*panic_complete)(struct mmc_host *host,
+				  struct mmc_request *mrq);
 };
 
 struct mmc_cqe_ops {
@@ -293,6 +325,14 @@ struct mmc_cqe_ops {
 	 * to deal with that.
 	 */
 	void	(*cqe_off)(struct mmc_host *host);
+	/*
+	 * Optional, for pstore backends that write during a panic. Like
+	 * ->cqe_off(), but called with interrupts disabled and other CPUs
+	 * stopped, so it must not sleep, take any lock or read the time. Sets
+	 * mmc_host->panic_cqe_tasks if tasks may still be queued in the card.
+	 * Returns 0, or a negative errno if the CQE cannot be switched off.
+	 */
+	int	(*cqe_panic_off)(struct mmc_host *host);
 	/*
 	 * Wait for all CQE tasks to complete. Return an error if recovery
 	 * becomes necessary.
@@ -569,6 +609,7 @@ struct mmc_host {
 	int			cqe_qdepth;
 	bool			cqe_enabled;
 	bool			cqe_on;
+	bool			panic_cqe_tasks; /* tasks may be queued in the card */
 
 	/* Inline encryption support */
 #ifdef CONFIG_MMC_CRYPTO
@@ -761,4 +802,7 @@ int mmc_send_abort_tuning(struct mmc_host *host, u32 opcode);
 int mmc_get_ext_csd(struct mmc_card *card, u8 **new_ext_csd);
 int mmc_read_tuning(struct mmc_host *host, unsigned int blksz, unsigned int blocks);
 
+int mmc_panic_claim_host(struct mmc_host *host);
+int mmc_panic_start_request(struct mmc_host *host, struct mmc_request *mrq);
+
 #endif /* LINUX_MMC_HOST_H */
-- 
2.34.1

