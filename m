Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370056;
	b=t8GLUl+1f5cqZ5G488sHgtEBVGq0o84LBMQGPyfeAn4Go0tNOh2fU4p1iY2N0rO1Qa0g
	 F/KNurjWMtPT7sPAfFU3uyBKRhMb2ZsEppQgDf50wNbZJlz8ikUJDWS8qzTMz4OKz45C/
	 E9uJg2rxpC96Z/M/J8qj6CJUITvk75aJtjo9+WqPvnitwur5N2Qj9aayr9A/nH3fNNXky
	 ShMN6pL3KjTbFiGtLfgHIs7/bNelpibcP2J2XKGY4XMQ3WjnumMS7igmg0xeWSQfmSgF2
	 YhFnnCJ/6iL5qYQzHGrRp7Phm+SpLV27uJhOIfNZh0VUsaxrwXwQVP7MPYfq87CKfRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370056;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7d9QWVUOtSz5h6weuBtCdKmBqEM6JkDg8MgO3RQthJY=;
	b=PsQGNsi12hTOsMBJoXCSb00ZjRxsKDIsz8VbABp8vjlTKQ6fCCLNfaiEwsTCYbwk0l6n
	 14CiLTDkIDoD6+MdYAyrpEV3Kx5Mt0oUmk2N6rn2nZELr4+cE0jxiQlnbionNuu+1KPxW
	 lT6kAPtb/zaCShEySSXNXHbH0jbq+8qPEC9YSozhiRjexikTbDjxrWaUDe2snttx8mNzG
	 7q47nsvvWl7kih3+YlI6fcmwLtPpNi3hoB79KZ3sd5CuIoWyleKf1stBT8g7siKH0CJEk
	 XN0LGd8EG2QLFO0qnUa9bsAOYplH9gf1Fura5yK3zgefgYZlIf5tS1W60Z02+cMsjEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Hxw6c5Ky;
	arc=none smtp.remote-ip=209.85.222.99
Received: from mail-ua1-f99.google.com (mail-ua1-f99.google.com [209.85.222.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEE2606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CEE2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Hxw6c5Ky
Received: by mail-ua1-f99.google.com with SMTP id a1e0cc1a2514c-9851592ada1so309951241.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370054; x=1797974854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7d9QWVUOtSz5h6weuBtCdKmBqEM6JkDg8MgO3RQthJY=;
        b=W4YV63JNtLQHj7s2H0Fasgb3WzceMeuADdnuzAewz+AIicFTMmCzam5s7sqOsBrpxX
         fmBmPMSImQtEh0AjcIHlsjg8GDi7Q6/Cy3iWRX7ONaJbTxh2OJWKD/XcgDrVv4VIifAi
         0XuTzMM4KZrCcCzKaAZd6ciHCE6YCkloZ/6qNAfU3kW+4isRhXRXxGaGMrC3tBcGotq2
         JszQwgE/Y4AePYSgne3kXQt0R/wZwwTKF2qOrqXck7HVZRWitbqo6Pr+ZJK8aN9vB5lB
         xQ7dCgUJ9CPRRvElFCpJGlsCVn3OSNy6vK+5TiMVoCtOnl90nEOjSC3BGHaZVi36cvhN
         2sDA==
X-Forwarded-Encrypted: i=1; AL+hErG+pWas1++Izx3gyJNdemVPmyk2Ex+NaRF4u/3FYIJFTPKeURqVcihEoH4glZJ1gAPsM0ptGxRwrJb7G5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDeHUCAJNZnWhEWWDVHDn6h7OF3PQjmt6+vNvwsnzsunQp3yxY
	TSRfS68c9qFvq4A5ywC8WQFlwGCWqA3KjSTAQ4krMmy2jIEDPGZz8yhXQv3+888qiwgODBBKaKQ
	JJ6bmBszQfN4rwHyu4BlAf313uSgOXDIJdmR6AzciHKjnkBNOBH9VCY7/0FBRJhYbGDz3LJcHJQ
	3pfCC37GuJX7csZZOkn+SZsWiomfiGO3VuYXdSm67MLkoZK0KPLTMQPoDr3ZilYnvvfW9y4fP7/
	LN8BcguVBvI7T0m
X-Gm-Gg: AZFdTZe2ObZAmQOIf9IbUrXNFE6mnIBs54gVXHrKsXKd5rtlmt7nelxwKYRNTD/qbWw
	MKsUa/DFkaZ4lzTDa/dQRP2PZsFP5U+a2I5sG94ciyB9qNpBaaAQ65jL59xqGfO6G5UQlu4s57x
	cDtzjY8qfmAw9jTsluw7MAjBL7YksWr3yVxc+jTSzxcTM568FdFqtrj8Rw/bTf+y9/wKKq9oJFg
	JYhiqzcGGk2hPSC5BdRfoYPjrKOrrMiQ7ijJ5f6Wci8+CTY/l5pPB53xXSFa4g9Aw3Le+DhtNAG
	cPI1U6Uge2IOggthFmQH6XLWJ5h30UDcAPV1maAvYFwBv9BlxY+hbugh2l1CNzAtLLOFfYRYYF4
	/AJ2ApJWNPW94DlYIDzUfPgp3HtNfbEaaDiLjPdrn0fWKh/qUVuKvJ46R8pXRo1tpjCmW5SeLNH
	rRViHqkOsDfNkJUDKaHP9lttq26vcxnw==
X-Received: by 2002:a05:6102:dd0:b0:7a1:f980:e934 with SMTP id ada2fe7eead31-7dbd256b209mr89461137.16.1797370054317;
        Tue, 15 Dec 2026 13:27:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dbc0539fb4sm58399137.18.2026.12.15.13.27.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so3084886c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370053; x=1797974853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7d9QWVUOtSz5h6weuBtCdKmBqEM6JkDg8MgO3RQthJY=;
        b=Hxw6c5KyvDxM51QRdHDXbzvFaSK8upvaqTWyie5L63J21j17u8ivfSuytQ6tnq/PJq
         sjlDNMHRIgrjxHDHp34JLWqAB1IHFbb9j2Ykr7mPt7TQvGDO1pi+YklFJC03xrFeDiXV
         0JWKU/qLFlp2+YqtpfD6GWu219uYugaVEbXuU=
X-Forwarded-Encrypted: i=1; AL+hErFKPS+EPeUxryCj+Oc5vhV/gysY9DFlRN1BE/1s3kDPRPSRTYjQpnpvgyl2d0DpT7VtTOA7iWuCfNWzwt8=@vger.kernel.org
X-Received: by 2002:a05:701b:2203:b0:1b7:86d3:3c11 with SMTP id a92af1059eb24-1b8ed53735fmr27656c88.21.1797370052482;
        Tue, 15 Dec 2026 13:27:32 -0800 (PST)
X-Received: by 2002:a05:701b:2203:b0:1b7:86d3:3c11 with SMTP id a92af1059eb24-1b8ed53735fmr27627c88.21.1797370051723;
        Tue, 15 Dec 2026 13:27:31 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:31 -0800 (PST)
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
Subject: [PATCH v7 2/5] mmc: sdhci: Implement panic-context write support
Date: Tue, 15 Dec 2026 16:27:15 -0500
Message-Id: <20261215212718.4053829-3-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
References: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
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

Implement the panic ops for SDHCI controllers that use ADMA and
auto-CMD23, and whose driver uses sdhci_request(). Completion is polled,
so PIO and a CMD23 sent from the interrupt handler cannot work. Other
controllers do not get the ops, and ->panic_prepare() refuses them too.

The panic path takes no lock, arms no timer and queues no work, as a
stopped CPU may hold the lock or be inside the timer or workqueue code.

  sdhci_panic_prepare(): refuse a dead or runtime suspended controller,
  switch off the command queue engine, give an in-flight request a
  bounded time to finish, mask the interrupt signal so that sdhci_irq()
  cannot run while the request is polled, reset the CMD and DATA lines
  through ->reset, then restore the status enables, clear the latched
  interrupt status and the software request state. A command queue
  engine that is on is switched off with ->cqe_panic_off(), see the
  cqhci patch, and the host is refused if it cannot.

  sdhci_panic_request(): start the request like sdhci_request(), but
  without host->lock, the LED, timers and work items, waiting for the
  inhibit bits with delays only. A failure is reported in the command.

  sdhci_panic_poll_completion(): poll the interrupt status for the
  response and for the end of the data phase, which also ends the busy
  phase of a command with a busy response, except that a command with a
  busy response but no data completes at the response on controllers with
  SDHCI_QUIRK_NO_BUSY_IRQ. Errors are any of the error bits. It reads the
  response and sets the command and data errors on failure or timeout,
  after resetting the CMD and DATA lines, and an idle controller without
  an error counts as done. The interrupt signal is kept masked, as
  starting a request with data enables it again.

  sdhci_panic_complete(): release the request's DMA mapping, clear the
  latched status and the software request state so that another request
  can be started.

Vendor drivers can add their own controller handling through the new
sdhci_ops->panic_prepare() hook, which is called after the reset.

sdhci_reset() counts delays instead of reading the time in panic
context, as ktime_get() can spin forever if a stopped CPU was updating
the timekeeper. The software timeout timers are not armed while a panic
is in progress, as panic I/O is bounded by the polling loop instead.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/sdhci.c | 270 +++++++++++++++++++++++++++++++++++++++
 drivers/mmc/host/sdhci.h |   7 +
 2 files changed, 277 insertions(+)

diff --git a/drivers/mmc/host/sdhci.c b/drivers/mmc/host/sdhci.c
index 18aca84834fb..b70c57963100 100644
--- a/drivers/mmc/host/sdhci.c
+++ b/drivers/mmc/host/sdhci.c
@@ -15,6 +15,7 @@
 #include <linux/ktime.h>
 #include <linux/highmem.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <linux/slab.h>
@@ -214,6 +215,23 @@ void sdhci_reset(struct sdhci_host *host, u8 mask)
 			sdhci_runtime_pm_bus_off(host);
 	}
 
+	/*
+	 * In panic context ktime_get() may spin forever, if a stopped CPU was
+	 * updating the timekeeper, so count delays instead.
+	 */
+	if (panic_in_progress()) {
+		int i;
+
+		for (i = 0; i < 10000; i++) {
+			if (!(sdhci_readb(host, SDHCI_SOFTWARE_RESET) & mask))
+				return;
+			udelay(10);
+		}
+		pr_err("%s: Reset 0x%x never completed.\n",
+		       mmc_hostname(host->mmc), (int)mask);
+		return;
+	}
+
 	/* Wait max 100 ms */
 	timeout = ktime_add_ms(ktime_get(), 100);
 
@@ -507,6 +525,10 @@ static inline void sdhci_led_deactivate(struct sdhci_host *host)
 void sdhci_mod_timer(struct sdhci_host *host, struct mmc_request *mrq,
 		     unsigned long timeout)
 {
+	/* A stopped CPU may be inside the timer code; panic I/O is bounded by polling */
+	if (panic_in_progress())
+		return;
+
 	if (sdhci_data_line_cmd(mrq->cmd))
 		mod_timer(&host->data_timer, timeout);
 	else
@@ -3075,6 +3097,237 @@ static void sdhci_card_event(struct mmc_host *mmc)
 	spin_unlock_irqrestore(&host->lock, flags);
 }
 
+#define SDHCI_PANIC_POLL_COUNT		4000
+#define SDHCI_PANIC_POLL_DELAY_US	250
+#define SDHCI_PANIC_DRAIN_TRIES		50000
+#define SDHCI_PANIC_INHIBIT_TRIES	1000
+
+static int sdhci_panic_reset_lines(struct sdhci_host *host)
+{
+	sdhci_do_reset(host, SDHCI_RESET_CMD | SDHCI_RESET_DATA);
+	if (sdhci_readb(host, SDHCI_SOFTWARE_RESET) &
+	    (SDHCI_RESET_CMD | SDHCI_RESET_DATA))
+		return -ETIMEDOUT;
+
+	return 0;
+}
+
+static void sdhci_panic_clear_state(struct sdhci_host *host)
+{
+	host->cmd = NULL;
+	host->data = NULL;
+	host->data_cmd = NULL;
+	host->mrqs_done[0] = NULL;
+	host->mrqs_done[1] = NULL;
+}
+
+/*
+ * Completion is polled, so keep sdhci_irq() away from the controller and do
+ * not leave latched status behind. sdhci_set_transfer_irqs() writes the
+ * signal enable again whenever a request with data is started.
+ */
+static void sdhci_panic_quiesce_irqs(struct sdhci_host *host)
+{
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+	sdhci_writel(host, SDHCI_INT_ALL_MASK, SDHCI_INT_STATUS);
+}
+
+/**
+ * sdhci_panic_prepare - quiesce the controller for panic-context I/O
+ * @mmc: MMC host
+ *
+ * Gives an in-flight request a bounded time to finish, masks the interrupt
+ * signal so that sdhci_irq() cannot run while the request is polled, resets
+ * the CMD and DATA lines through ->reset, restores the status enables, clears
+ * latched interrupt status and the software request state. A command queue
+ * engine that is on is switched off with ->cqe_panic_off(), which the CQE
+ * driver has to support.
+ *
+ * host->lock is never taken, as a stopped CPU, or the panicking one, may hold
+ * it.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the controller lacks ADMA or
+ * auto-CMD23 (completion is polled without the IRQ handler) or its driver
+ * has its own ->request, -EBUSY if the controller is dead, runtime
+ * suspended or the command queue engine cannot be switched off, -ETIMEDOUT if
+ * the reset did not complete.
+ */
+int sdhci_panic_prepare(struct mmc_host *mmc)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	int ret, i;
+
+	if (!(host->flags & SDHCI_USE_ADMA) ||
+	    !(host->flags & SDHCI_AUTO_CMD23) ||
+	    mmc->ops->request != sdhci_request)
+		return -EOPNOTSUPP;
+
+	if ((host->flags & SDHCI_DEVICE_DEAD) || host->runtime_suspended)
+		return -EBUSY;
+
+	if (mmc->cqe_on) {
+		if (!mmc->cqe_ops->cqe_panic_off)
+			return -EOPNOTSUPP;
+
+		ret = mmc->cqe_ops->cqe_panic_off(mmc);
+		if (ret)
+			return ret;
+		if (mmc->cqe_on)
+			return -EBUSY;
+
+		/* What sdhci_cqe_disable() does, without host->lock */
+		sdhci_set_default_irqs(host);
+		host->cqe_on = false;
+	}
+
+	for (i = 0; i < SDHCI_PANIC_DRAIN_TRIES; i++) {
+		if (!(sdhci_readl(host, SDHCI_PRESENT_STATE) &
+		      (SDHCI_CMD_INHIBIT | SDHCI_DATA_INHIBIT)))
+			break;
+		udelay(10);
+	}
+
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+
+	ret = sdhci_panic_reset_lines(host);
+
+	sdhci_writel(host, host->ier, SDHCI_INT_ENABLE);
+	sdhci_panic_quiesce_irqs(host);
+	sdhci_panic_clear_state(host);
+
+	if (host->ops->panic_prepare)
+		host->ops->panic_prepare(host);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_prepare);
+
+/**
+ * sdhci_panic_request - start a request in panic context
+ * @mmc: MMC host
+ * @mrq: request to start
+ *
+ * Like sdhci_request(), but takes no lock and arms no timer or work item.
+ * The controller was drained and reset by sdhci_panic_prepare(), so waiting
+ * for the inhibit bits is bounded and uses delays only. A failure is reported
+ * in the command of @mrq.
+ */
+void sdhci_panic_request(struct mmc_host *mmc, struct mmc_request *mrq)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	int i;
+
+	/* A manual CMD23 is sent by the interrupt handler */
+	if (sdhci_manual_cmd23(host, mrq)) {
+		mrq->cmd->error = -EOPNOTSUPP;
+		return;
+	}
+
+	for (i = 0; i < SDHCI_PANIC_INHIBIT_TRIES; i++) {
+		if (sdhci_send_command(host, mrq->cmd))
+			return;
+		udelay(10);
+	}
+
+	mrq->cmd->error = -EIO;
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_request);
+
+static bool sdhci_panic_fail(struct sdhci_host *host, struct mmc_request *mrq,
+			     int err)
+{
+	mrq->cmd->error = err;
+	if (mrq->data)
+		mrq->data->error = err;
+	sdhci_panic_reset_lines(host);
+	sdhci_panic_quiesce_irqs(host);
+
+	return false;
+}
+
+/**
+ * sdhci_panic_poll_completion - poll the controller until @mrq completes
+ * @mmc: MMC host
+ * @mrq: request that was started with sdhci_panic_request()
+ *
+ * Waits for the end of the data phase, which also ends the busy phase of a
+ * command with a busy response, and for the response. Controllers with
+ * SDHCI_QUIRK_NO_BUSY_IRQ never raise the end of the data phase for a command
+ * with a busy response but no data, which completes at the response.
+ * Sets the command and data error codes of @mrq on failure.
+ *
+ * Return: true if the request completed without error, false otherwise.
+ */
+bool sdhci_panic_poll_completion(struct mmc_host *mmc, struct mmc_request *mrq)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	u32 done = SDHCI_INT_RESPONSE;
+	u32 status;
+	int i;
+
+	if (mrq->cmd->error)
+		return false;
+
+	if (mrq->data ||
+	    ((mrq->cmd->flags & MMC_RSP_BUSY) &&
+	     !(host->quirks & SDHCI_QUIRK_NO_BUSY_IRQ)))
+		done |= SDHCI_INT_DATA_END;
+
+	/* The request has been started, which writes the signal enable again */
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+
+	for (i = 0; i < SDHCI_PANIC_POLL_COUNT; i++) {
+		status = sdhci_readl(host, SDHCI_INT_STATUS);
+
+		if (status & SDHCI_INT_ERROR_MASK)
+			return sdhci_panic_fail(host, mrq, -EIO);
+
+		if ((status & done) == done) {
+			sdhci_writel(host, status, SDHCI_INT_STATUS);
+			if ((mrq->cmd->flags & MMC_RSP_PRESENT) &&
+			    !(mrq->cmd->flags & MMC_RSP_136))
+				mrq->cmd->resp[0] = sdhci_readl(host, SDHCI_RESPONSE);
+			return true;
+		}
+
+		udelay(SDHCI_PANIC_POLL_DELAY_US);
+	}
+
+	/*
+	 * Like the polling this was built on, accept an idle controller
+	 * without an error as done, for a controller that does not raise all
+	 * the status bits waited for above.
+	 */
+	status = sdhci_readl(host, SDHCI_INT_STATUS);
+	if (!(status & SDHCI_INT_ERROR_MASK) &&
+	    !(sdhci_readl(host, SDHCI_PRESENT_STATE) &
+	      (SDHCI_CMD_INHIBIT | SDHCI_DATA_INHIBIT))) {
+		sdhci_writel(host, status, SDHCI_INT_STATUS);
+		if ((mrq->cmd->flags & MMC_RSP_PRESENT) &&
+		    !(mrq->cmd->flags & MMC_RSP_136))
+			mrq->cmd->resp[0] = sdhci_readl(host, SDHCI_RESPONSE);
+		return true;
+	}
+
+	return sdhci_panic_fail(host, mrq, -ETIMEDOUT);
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_poll_completion);
+
+/**
+ * sdhci_panic_complete - clear controller state after a panic-context request
+ * @mmc: MMC host
+ * @mrq: completed request
+ */
+void sdhci_panic_complete(struct mmc_host *mmc, struct mmc_request *mrq)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+
+	sdhci_request_done_dma(host, mrq);
+	sdhci_panic_quiesce_irqs(host);
+	sdhci_panic_clear_state(host);
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_complete);
+
 static const struct mmc_host_ops sdhci_ops = {
 	.request	= sdhci_request,
 	.post_req	= sdhci_post_req,
@@ -3090,6 +3343,10 @@ static const struct mmc_host_ops sdhci_ops = {
 	.execute_tuning			= sdhci_execute_tuning,
 	.card_event			= sdhci_card_event,
 	.card_busy	= sdhci_card_busy,
+	.panic_prepare			= sdhci_panic_prepare,
+	.panic_request			= sdhci_panic_request,
+	.panic_poll_completion		= sdhci_panic_poll_completion,
+	.panic_complete			= sdhci_panic_complete,
 };
 
 /*****************************************************************************\
@@ -4548,6 +4805,19 @@ int sdhci_setup_host(struct sdhci_host *host)
 		DBG("Auto-CMD23 unavailable\n");
 	}
 
+	/*
+	 * Panic I/O is polled, so it needs ADMA and auto-CMD23, and it starts
+	 * requests with sdhci_panic_request(), which only matches sdhci_request().
+	 */
+	if (!(host->flags & SDHCI_USE_ADMA) ||
+	    !(host->flags & SDHCI_AUTO_CMD23) ||
+	    mmc->ops->request != sdhci_request) {
+		host->mmc_host_ops.panic_prepare = NULL;
+		host->mmc_host_ops.panic_request = NULL;
+		host->mmc_host_ops.panic_poll_completion = NULL;
+		host->mmc_host_ops.panic_complete = NULL;
+	}
+
 	/*
 	 * A controller may support 8-bit width, but the board itself
 	 * might not have the pins brought out.  Boards that support
diff --git a/drivers/mmc/host/sdhci.h b/drivers/mmc/host/sdhci.h
index 98c1fe20bfcd..ca05fe25c394 100644
--- a/drivers/mmc/host/sdhci.h
+++ b/drivers/mmc/host/sdhci.h
@@ -724,6 +724,7 @@ struct sdhci_ops {
 	void    (*dump_vendor_regs)(struct sdhci_host *host);
 	void	(*dump_uhs2_regs)(struct sdhci_host *host);
 	void    (*uhs2_pre_detect_init)(struct sdhci_host *host);
+	void	(*panic_prepare)(struct sdhci_host *host);
 };
 
 #ifdef CONFIG_MMC_SDHCI_IO_ACCESSORS
@@ -906,6 +907,12 @@ void sdhci_switch_external_dma(struct sdhci_host *host, bool en);
 void sdhci_set_data_timeout_irq(struct sdhci_host *host, bool enable);
 void __sdhci_set_timeout(struct sdhci_host *host, struct mmc_command *cmd);
 
+int sdhci_panic_prepare(struct mmc_host *mmc);
+void sdhci_panic_request(struct mmc_host *mmc, struct mmc_request *mrq);
+bool sdhci_panic_poll_completion(struct mmc_host *mmc,
+				 struct mmc_request *mrq);
+void sdhci_panic_complete(struct mmc_host *mmc, struct mmc_request *mrq);
+
 #if defined(CONFIG_DYNAMIC_DEBUG) || \
 	(defined(CONFIG_DYNAMIC_DEBUG_CORE) && defined(DYNAMIC_DEBUG_MODULE))
 #define SDHCI_DBG_ANYWAY 0
-- 
2.34.1

