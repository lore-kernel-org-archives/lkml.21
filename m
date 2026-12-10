Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943909;
	b=xumlCA9SqXec3jDZSVy3conZiBWVZFW3QMJ2zVcNRyq4APD3F0TxoZC2ArwSs0tOpGqx
	 o/fsYjx8Y+WOu16zye4U5BeydwDeD2/jHsegFjCPbs4n+nID9+o5THsXqODksozyIEIZz
	 1jQCXC5cSe1/3m5iUi8xSrSlcpEmMZSh2pFeEZXNGvtGJ8eN7LQK/j6YGg6aEjnIQnkZ6
	 vQAjbjTdS2ioGghXMnuKQaLJTpbuyW5c7tWBdzW5HFIZl5uoJK0KughKCUduGEPjv7tzp
	 eRc1njnd5ZmOH7g1JJfQXEjKOmePRP22bQxx98urtLSG96fZUfToCMowidixWIclPIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943909;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IkGS3mj6C5jGyawpgvdg6yotpMiDNeSJlWgYZoBWLbE=;
	b=0L59yk06rc8z6gvZ96k7F9cZS+Nyc3kQnFAQOwNJuHmL3WemvogXipr+MK7mqC6IpdWw
	 uM9GDD55yDsvqkdzvqVIQ2EEILdgI4q7tvd76RmBDv25i7nmO2pNwlCoqXiOKPoolU73x
	 NFQfQQEndE7qFS4w54oDOMl2Oj8RmhIZ4nCqT6DnVQeV73KvldlXdOTo/TK2LGSSfjuNT
	 PE//PidKPZY52HIJj0+Mbi+gipp2sKXiBM3b9vWk+MK84SAtGiyQ8TM+XVYyMzXABtHWx
	 rgH8GPZgqH4yBPTYe/zR+pRaRb7G6uzT5jKG7z9OxZAEnEw/J3LL+50Pk8mbO6YL6Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AYRSStgy;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C194606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C194606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AYRSStgy
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so21275b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943908; x=1797548708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IkGS3mj6C5jGyawpgvdg6yotpMiDNeSJlWgYZoBWLbE=;
        b=uu6I3bqtdwS7G1M5pCHhJzLACcuygqlOeky6ddU29x1PkzsTu9drhlCy+Usx5QBJ56
         GxL8f1XVuB26y/1tZIThR1MqWxr8zvKlYb5eM7ji4S/JaHFHZOutMdPxzHv42c+3fyd2
         D7pqxM8aoRgVN4jmrrWqUum5hvEpl1UxBH+awbD5jxgIqIHqE9BaJP5LJSX3ydkRkAuN
         ZUin2jSs+72hr+W9Xs7ZB5Fi4Y5IrK34rKzMpu2TjANeuau2O3eISB/g78pnLxdw2VC4
         tRiKCCsUMdJ0/rVtp2IdEVPvQIhs1tXlKY/l21GF3fRhfSHRdweg2vx6NP31fNAWihT0
         hknQ==
X-Forwarded-Encrypted: i=1; AL+hErEbokqa/yxpnVXqwuxpRSzmn/LNjN2+UhpGBtKk+UCIVmJP+jfX1wfYqPovoPmIZtsnC1kLFdhP1PLDE5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAM1JKWP7VHJroX1HSxwmTUW9FKEi/kPeF7SzHiQOYxRcJgARZ
	z6+N8WtDxXSgODDkIxeEzH+OuKq8SerDKyxcvY27I0R9NLLxAgjFKMoymwrn0b/gFGs2LdRhw88
	j4zVuverRmqVxDh7BSd5aBwdQl9QbX1ppr5ECKo4WdEVU+B0viZeO9ay/HmWAyXARZ7gP/JnF0d
	b3Y2Tr9Nvdus4AnXG/68uaH79kmJm7o0qA0oxWSX01LHil/RzjGH5YNaPzwSqbY7o4nKOg3/bhi
	WpIH+I8koVrI1OR
X-Gm-Gg: AZFdTZd4/laFvSFc8raBMcmzgQoS6KUUci0xj8QnHVeFgfh+k5mhOT+OkYf4J/nhbvT
	lrrEzFJARDk8dCbKVwjlLPt5SDG+9OTssZN8lTvqm3yR7l3O850bGGSNWsuLizE8567wUgeIRyJ
	7VDhOLFBO4aIjcV1SV2zjZb9oPaAYktgNYm/tLIVdj3kroRzowgGn7oyoWBUoDwDzsjqTYqjgV6
	/JuL055bOTm55hegw6oiX3bWa9n6BQo0ZGUoYMz3fBC/ym30ZNjS5T9mJtcLDRhOhHJ6e5Kzrs1
	NOSy6a+N6+Jf8gDOfsPmak57/e/Pvs5UsIXNfOAjlfZDepG0c0hpKVKvoHcx9tFkgKQmuMHiBAF
	CugrBcnd68l9kfeKbTTIHbpELQXxpvV9X3yr0/K1Eu3V1CvNWHUegBN8w
X-Received: by 2002:a17:90b:17c3:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b8ba824e73mr417919a91.39.1796943908402;
        Thu, 10 Dec 2026 15:05:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b90e9257sm240533a91.0.2026.12.10.15.05.08
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so51302c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796943907; x=1797548707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkGS3mj6C5jGyawpgvdg6yotpMiDNeSJlWgYZoBWLbE=;
        b=AYRSStgykf+J+uSJbn1L178bV6TNCZ8QzEdCfudHM7qtrasYRnCnJm7sfq3AvkAvzm
         VFu13Z6ynjuN1Ht74lxtfmvjg+X8csgjRf+KKmEhVpiMePy/vYroSNGp43kiwlBDnExr
         yG+WS/+T6ecGDskKqKknNY6z/1vJEsjZET9OA=
X-Forwarded-Encrypted: i=1; AL+hErEAYcd37p9rZSoHlZaiBXM3SRonjPExdGXctUwqq2O6gouqqW+dmIpjvls/IZSrY/Y7QsxIrPfoNV3Lw5o=@vger.kernel.org
X-Received: by 2002:a05:7301:380c:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-389e368466dmr732978eec.34.1796943906688;
        Thu, 10 Dec 2026 15:05:06 -0800 (PST)
X-Received: by 2002:a05:7301:380c:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-389e368466dmr732934eec.34.1796943905963;
        Thu, 10 Dec 2026 15:05:05 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e434677fsm895462eec.0.2026.12.10.15.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:05:05 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/4] mmc: sdhci: Implement panic-context write support
Date: Thu, 10 Dec 2026 18:04:55 -0500
Message-Id: <6a51e253480f1b8c997165c8f1d0ad2d85ffda61.1796941054.git.kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796941054.git.kamal.dasu@broadcom.com>
References: <cover.1796941054.git.kamal.dasu@broadcom.com>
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
auto-CMD23. Completion is polled, so PIO and a CMD23 sent from the
interrupt handler cannot work, and ->panic_prepare() returns
-EOPNOTSUPP for such controllers.

  sdhci_panic_prepare(): reinitialise host->lock if it is held, switch
  off the command queue engine, give an in-flight request a bounded
  time to finish, mask the interrupt signal so that sdhci_irq() cannot
  run while the request is polled, reset the CMD and DATA lines through
  ->reset, then restore the status enables, clear the latched interrupt
  status and the software request state.

  sdhci_panic_poll_completion(): poll the interrupt status for the end
  of the data phase, which also ends the busy phase of a command with
  a busy response, or for the response of any other command. A
  command with a busy response but no data completes at the response
  on controllers with SDHCI_QUIRK_NO_BUSY_IRQ, which never raise the
  end of the data phase for it. It reads the response and sets the
  command and data errors on failure or timeout, and then resets the
  CMD and DATA lines so that the next request is not blocked by the
  inhibit bits.

  sdhci_panic_complete(): release the request's DMA mapping and clear
  the software request state so that another request can be started.

Vendor drivers can add their own controller handling through the new
sdhci_ops->panic_prepare() hook, which is called after the reset.

The software timeout timers are not armed while oops_in_progress is
set, as a stopped CPU may be inside the timer code, and
sdhci_send_command_retry() uses mdelay() instead of usleep_range().
Panic I/O is bounded by the polling loop instead.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/sdhci.c | 163 ++++++++++++++++++++++++++++++++++++++-
 drivers/mmc/host/sdhci.h |   6 ++
 2 files changed, 168 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci.c b/drivers/mmc/host/sdhci.c
index 18aca84834fb..9a54fbd9ce1d 100644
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
@@ -507,6 +508,10 @@ static inline void sdhci_led_deactivate(struct sdhci_host *host)
 void sdhci_mod_timer(struct sdhci_host *host, struct mmc_request *mrq,
 		     unsigned long timeout)
 {
+	/* A stopped CPU may be inside the timer code; panic I/O is bounded by polling */
+	if (oops_in_progress)
+		return;
+
 	if (sdhci_data_line_cmd(mrq->cmd))
 		mod_timer(&host->data_timer, timeout);
 	else
@@ -1774,7 +1779,10 @@ static bool sdhci_send_command_retry(struct sdhci_host *host,
 
 		spin_unlock_irqrestore(&host->lock, flags);
 
-		usleep_range(1000, 1250);
+		if (unlikely(oops_in_progress))
+			mdelay(1);
+		else
+			usleep_range(1000, 1250);
 
 		present = host->mmc->ops->get_cd(host->mmc);
 
@@ -3075,6 +3083,156 @@ static void sdhci_card_event(struct mmc_host *mmc)
 	spin_unlock_irqrestore(&host->lock, flags);
 }
 
+#define SDHCI_PANIC_POLL_COUNT		4000
+#define SDHCI_PANIC_POLL_DELAY_US	250
+#define SDHCI_PANIC_DRAIN_TIMEOUT_US	500000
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
+/**
+ * sdhci_panic_prepare - quiesce the controller for panic-context I/O
+ * @mmc: MMC host
+ *
+ * Gives an in-flight request a bounded time to finish, masks the interrupt
+ * signal so that sdhci_irq() cannot run while the request is polled, resets
+ * the CMD and DATA lines through ->reset, restores the status enables, clears
+ * latched interrupt status and the software request state. A command queue engine
+ * that is active is switched off once the lock is usable. host->lock is
+ * reinitialised if a stopped CPU, or the panicking one, holds it.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the controller lacks ADMA or
+ * auto-CMD23 (completion is polled without the IRQ handler), -ETIMEDOUT if
+ * the reset did not complete.
+ */
+int sdhci_panic_prepare(struct mmc_host *mmc)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	u32 present;
+	int ret = 0;
+
+	if (!(host->flags & SDHCI_USE_ADMA) ||
+	    !(host->flags & SDHCI_AUTO_CMD23))
+		return -EOPNOTSUPP;
+
+	if (spin_trylock(&host->lock))
+		spin_unlock(&host->lock);
+	else
+		spin_lock_init(&host->lock);
+
+	if (mmc->cqe_on)
+		mmc->cqe_ops->cqe_off(mmc);
+
+	read_poll_timeout_atomic(sdhci_readl, present,
+				 !(present & (SDHCI_CMD_INHIBIT |
+					      SDHCI_DATA_INHIBIT)),
+				 10, SDHCI_PANIC_DRAIN_TIMEOUT_US, false,
+				 host, SDHCI_PRESENT_STATE);
+
+	/* Completion is polled, keep sdhci_irq() away from the controller. */
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+
+	ret = sdhci_panic_reset_lines(host);
+
+	sdhci_writel(host, host->ier, SDHCI_INT_ENABLE);
+	sdhci_writel(host, SDHCI_INT_ALL_MASK, SDHCI_INT_STATUS);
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
+ * sdhci_panic_poll_completion - poll the controller until @mrq completes
+ * @mmc: MMC host
+ * @mrq: request that was started with interrupts disabled
+ *
+ * Sets the command and data error codes of @mrq on failure.
+ *
+ * Return: true if the request completed without error, false otherwise.
+ */
+bool sdhci_panic_poll_completion(struct mmc_host *mmc, struct mmc_request *mrq)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	u32 done;
+	u32 status;
+	int i;
+
+	/*
+	 * Controllers with NO_BUSY_IRQ never raise DATA_END for an R1B command
+	 * without data, it completes at RESPONSE like sdhci_finish_command().
+	 */
+	if (mrq->data ||
+	    ((mrq->cmd->flags & MMC_RSP_BUSY) &&
+	     !(host->quirks & SDHCI_QUIRK_NO_BUSY_IRQ)))
+		done = SDHCI_INT_DATA_END;
+	else
+		done = SDHCI_INT_RESPONSE;
+
+	for (i = 0; i < SDHCI_PANIC_POLL_COUNT; i++) {
+		status = sdhci_readl(host, SDHCI_INT_STATUS);
+
+		if (status & SDHCI_INT_ERROR) {
+			sdhci_writel(host, status, SDHCI_INT_STATUS);
+			mrq->cmd->error = -EIO;
+			if (mrq->data)
+				mrq->data->error = -EIO;
+			sdhci_panic_reset_lines(host);
+			return false;
+		}
+
+		if (status & done) {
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
+	mrq->cmd->error = -ETIMEDOUT;
+	if (mrq->data)
+		mrq->data->error = -ETIMEDOUT;
+	sdhci_panic_reset_lines(host);
+	return false;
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
+	sdhci_panic_clear_state(host);
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_complete);
+
 static const struct mmc_host_ops sdhci_ops = {
 	.request	= sdhci_request,
 	.post_req	= sdhci_post_req,
@@ -3090,6 +3248,9 @@ static const struct mmc_host_ops sdhci_ops = {
 	.execute_tuning			= sdhci_execute_tuning,
 	.card_event			= sdhci_card_event,
 	.card_busy	= sdhci_card_busy,
+	.panic_prepare			= sdhci_panic_prepare,
+	.panic_poll_completion		= sdhci_panic_poll_completion,
+	.panic_complete			= sdhci_panic_complete,
 };
 
 /*****************************************************************************\
diff --git a/drivers/mmc/host/sdhci.h b/drivers/mmc/host/sdhci.h
index 98c1fe20bfcd..c7440429138f 100644
--- a/drivers/mmc/host/sdhci.h
+++ b/drivers/mmc/host/sdhci.h
@@ -724,6 +724,7 @@ struct sdhci_ops {
 	void    (*dump_vendor_regs)(struct sdhci_host *host);
 	void	(*dump_uhs2_regs)(struct sdhci_host *host);
 	void    (*uhs2_pre_detect_init)(struct sdhci_host *host);
+	void	(*panic_prepare)(struct sdhci_host *host);
 };
 
 #ifdef CONFIG_MMC_SDHCI_IO_ACCESSORS
@@ -906,6 +907,11 @@ void sdhci_switch_external_dma(struct sdhci_host *host, bool en);
 void sdhci_set_data_timeout_irq(struct sdhci_host *host, bool enable);
 void __sdhci_set_timeout(struct sdhci_host *host, struct mmc_command *cmd);
 
+int sdhci_panic_prepare(struct mmc_host *mmc);
+bool sdhci_panic_poll_completion(struct mmc_host *mmc,
+				 struct mmc_request *mrq);
+void sdhci_panic_complete(struct mmc_host *mmc, struct mmc_request *mrq);
+
 #if defined(CONFIG_DYNAMIC_DEBUG) || \
 	(defined(CONFIG_DYNAMIC_DEBUG_CORE) && defined(DYNAMIC_DEBUG_MODULE))
 #define SDHCI_DBG_ANYWAY 0
-- 
2.34.1

