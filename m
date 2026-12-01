Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128303;
	b=aZPp8lohkfMy1UOVP+ctdMJCz648JTL6TU+Bzi/CT1glJSRt25etPPBkMPXrnvCgC346
	 cqVhy4ZfgWD3jM0b/YXLKoPvvRY+kApss/M8wGYzHcanUJP6cMb9tzYMC7MRXQu2NFTz+
	 mLQ2do1gU6JC+MQpDxkP8O2CjVMw85L31QW6Ct1rAKa6C0aklR4C0pjYcpoRTxN0sKKsa
	 Aoa876WrgICSqNX+eo+h3t06lkR+t+skDJ8XB7TEMm5qm8APOSzejnQEUoG0gN6waAIh9
	 Wc7fYU5Qmm/JwwdNx556Vead/gQEU2BGNxPWheVxlq2zCKGevviNS4AVd7bXeMxVQ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
	b=cjkAlJykhhRE8buhctyFrY93SLDaCwWOikUfvGgsRdRr7S92LgLmlau2A+fPAeqV2LLZ
	 joW2LXgBq/VvRptDY9uoTHgiCYr77nXUYme+H4H1WZ/TZrt8g8kxE0pOMcv8umKZDTHbp
	 fPSmVzjNK8luRG12B6dAaYJJiSqzQo2HdPGwH2fk2wj3/8mPg2hyTlwvYCJnANTWAnJfo
	 F+tFhPZnO2AjlnO3ax4SsmQ4yDTiWGUaYylWRpkl7Z4908WKW54R/t7hB2FyuwUPpShHn
	 B4d39RTXDkOKM+AtODr3uNqg0R7ZzEWCKjgykvWbeTRqJG6Yb3l6rq0rAHN76wQjdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7iIdOxr;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E79D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E79D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7iIdOxr
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0414c1062so69713795ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128302; x=1796733102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
        b=W7iIdOxrGWAirknnJ4LXnkAeeY+8RFw+e/bSKn3CeZBnPkUPC5NSRaAcSCBUFwJfJh
         0l9BK3jg9r3ZMDIV9vfY0Yb7oTiMBCPin6Qurt/ticFPHg+odiB0IEtT6KvRXxqBFYZF
         NH21u+cIwrO7li8a8BpjIiW4Ds5EzMzJ+87cLvzhJRtHSDqHAELQW9Rrep3fySdMxgWW
         cDYFGxEaniT1aOFRLbJBgGewSY0fc7YoEAT3foFgTCkCYw+N2+icSBKV6ON8v52uw0mN
         ZavrVWn2+qqtykMR4h/rrHhkdmBkwx5Jkho1spbVfpIS8J/t5ukEY08qvqvxAViBNP1b
         pcjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128302; x=1796733102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
        b=VnQb7AMrycIsACpcHS+g5V5Q2PDmgj7A4k1al7LarX109TAbrfETWpHdselJFmYlBh
         A17U7Dbodz4oQXJsB81k9HBjSOzJ3f68vauawJqXhl0lv0wy0sEhJbipo2GRzyLEA3n6
         wcL8P0JzF1jTmB3vvoLj8QO6yJkOFAWJlpTYWw5smYqz5PQa7EpGLfRriiWLdAQUe+xZ
         YOmH6D1/gevJ5QXc2dbtWBWObR/m3gyQ0l22abm2UExscExOqJvF+2f8flksTxs8M28o
         uXVAwBw5wEfuqLUCBO8rjNkcZVUwsjbYAAG9V8iWfiA7ggZ8kIwtLv7LnkQQWK8LTL4e
         eLtg==
X-Forwarded-Encrypted: i=1; AL+hErEc/krjLnHdo8gbR/wLseT94FNt+w+uUkb7yISpCT99Dl3uSyUvvzccmIuFYiRAHFVU7T5jyXpp5jwGg7E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HOvLSZNvC+TyOBsLTZVILH2+PMi8yxJibcpoSkllsSdAQDsrq
	LN4qcOz7fb7CelPd/2I1UIM3v2pD56qv7RTyC6w79jhrYIecZ92GInZZ
X-Gm-Gg: AZFdTZfpnMZNEKv41TwYsqXRkZtqOA4Ly/TXo8ZZN56FAEaHL9JVQAJRsJ+u0nPLaWi
	muHftym9+20KPrGAY3pVumUk9FgKqzopaOH416/HLErCobiGqh8LfYngKqW/yVTmcvr24sVR+Zg
	oT0AJn+TRc6Y8eJpaGhiw/4UklMaZohGg8PuyAf7GeX+P+evKgE9PO3ZnS0zTJ6ISohOqfKQ/Hf
	VxPVnfY1C9Wlh3RkAMDLs3drNNlcIuzm5Zj7i23yVKAtZmdZniOnrBph+4ejUZuyuJWyAhylcbE
	OJZ8/+siLUtHch42nQtQGLREUEi6caqq6RLyBbYR4qTCn0gM5m6FoUL0lBYPjp2jJvWuv/Th1ap
	7QmsbdONfndR1Y+OffXyOl94RlOvoEDfODp2y+63FiFKY4Q++HqHwc/osaL8hHawBOptRAfCX2p
	SzBIUxe+JjYuZozlBK+SssnL3VYVUL2zIvrvn/0W7UaoUwZCu5ZHPB0V6GlEZQeSWmlvArOHLva
	aqEQUW1K3UuQDRsRuz9b4zWFzMmNF79QyVG4idRDYf1ALh0JWQ1Hu9f6ih5CaCW/AMtdC/K59Bn
	QD4Sti2GRWi6WXRAzk0NFF743GoctVYcjPBeSnCkbSBvLvKjy10=
X-Received: by 2002:a17:903:1a68:b0:2ed:205e:eac6 with SMTP id d9443c01a7336-2f03f16993emr357038065ad.39.1796128302187;
        Tue, 01 Dec 2026 04:31:42 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:41 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] mmc: meson-mx-sdhc: complete failed DMA requests with zero bytes
Date: Tue,  1 Dec 2026 20:31:29 +0800
Message-ID: <20261201123130.814-2-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
References: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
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

The interrupt handler records FIFO and response errors in cmd->error,
while it records data CRC errors and timeouts in data->error. The
threaded handler checks only the latter before it unmaps the request
and accounts the full transfer. A command error can therefore report a
successful transfer length, and a data error can leak the DMA mapping.

Clear bytes_xfered at the start of each attempt. Wait for the controller
to finish or reset it before unmapping every data request. Account the
transfer only if the command and data both succeeded. Propagate a failed
ready poll as well, since the recovery reset aborts the transfer.

Check for an idle controller before programming the next command. Keep a
DMA mapping error local to its request so subsequent attempts can retry.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Link: https://lore.kernel.org/r/sashiko-outbox-192112@kernel.org
Signed-off-by: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
---

Notes (meson-v2):
    Changes since the RFC:
    - Separate the DMA completion fix so it can be applied independently.
    - Check command errors and idle-poll failures before reporting progress.
    
    Sashiko flagged the command-error case in the RFC. Codex assisted with
    the implementation and changelog for this revision.

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 85 ++++++++++++++++------------
 1 file changed, 50 insertions(+), 35 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..1f8f8f0fbdb6 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -100,9 +100,9 @@ static void meson_mx_sdhc_clear_fifo(struct mmc_host *mmc)
 			 FIELD_GET(MESON_SDHC_STAT_TXFIFO_CNT, stat));
 }
 
-static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
+static int meson_mx_sdhc_wait_cmd_ready(struct meson_mx_sdhc_host *host,
+					struct mmc_command *cmd)
 {
-	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
 	u32 stat, esta;
 	int ret;
 
@@ -111,10 +111,11 @@ static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
 				       MESON_SDHC_WAIT_CMD_READY_SLEEP_US,
 				       MESON_SDHC_WAIT_CMD_READY_TIMEOUT_US);
 	if (ret) {
-		dev_warn(mmc_dev(mmc),
+		dev_warn(mmc_dev(host->mmc),
 			 "Failed to poll for CMD_BUSY while processing CMD%d\n",
-			 host->cmd->opcode);
+			 cmd->opcode);
 		meson_mx_sdhc_reset(host);
+		return ret;
 	}
 
 	ret = regmap_read_poll_timeout(host->regmap, MESON_SDHC_ESTA, esta,
@@ -122,11 +123,13 @@ static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
 				       MESON_SDHC_WAIT_CMD_READY_SLEEP_US,
 				       MESON_SDHC_WAIT_CMD_READY_TIMEOUT_US);
 	if (ret) {
-		dev_warn(mmc_dev(mmc),
+		dev_warn(mmc_dev(host->mmc),
 			 "Failed to poll for ESTA[13:11] while processing CMD%d\n",
-			 host->cmd->opcode);
+			 cmd->opcode);
 		meson_mx_sdhc_reset(host);
 	}
+
+	return ret;
 }
 
 static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
@@ -223,8 +226,6 @@ static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
 		regmap_write(host->regmap, MESON_SDHC_ADDR,
 			     sg_dma_address(cmd->data->sg));
 
-	meson_mx_sdhc_wait_cmd_ready(mmc);
-
 	if (cmd->data)
 		host->platform->set_pdma(mmc);
 
@@ -382,12 +383,19 @@ static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 {
 	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
 	struct mmc_command *cmd = mrq->cmd;
+	int ret = host->error;
 
-	if (!host->error)
-		host->error = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (mrq->data) {
+		mrq->data->error = 0;
+		mrq->data->bytes_xfered = 0;
+	}
 
-	if (host->error) {
-		cmd->error = host->error;
+	if (!ret)
+		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+	if (!ret)
+		ret = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (ret) {
+		cmd->error = ret;
 		mmc_request_done(mmc, mrq);
 		return;
 	}
@@ -572,38 +580,35 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
 	struct meson_mx_sdhc_host *host = irq_data;
 	struct mmc_command *cmd;
+	struct mmc_data *data;
 	u32 val;
+	int ret;
 
 	cmd = host->cmd;
 	if (WARN_ON(!cmd))
 		return IRQ_HANDLED;
 
-	if (cmd->data && !cmd->data->error) {
-		if (!host->platform->hardware_flush_all_cmds &&
-		    cmd->data->flags & MMC_DATA_READ) {
-			meson_mx_sdhc_wait_cmd_ready(host->mmc);
-
-			/*
-			 * If MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH was
-			 * previously 0x1 then it has to be set to 0x3. If it
-			 * was 0x0 before then it has to be set to 0x2. Without
-			 * this reading SD cards sometimes transfers garbage,
-			 * which results in cards not being detected due to:
-			 *   unrecognised SCR structure version <random number>
-			 */
-			val = FIELD_PREP(MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH,
-					 2);
-			regmap_update_bits(host->regmap, MESON_SDHC_PDMA, val,
-					   val);
-		}
-
-		dma_unmap_sg(mmc_dev(host->mmc), cmd->data->sg,
-			     cmd->data->sg_len, mmc_get_dma_dir(cmd->data));
+	data = cmd->data;
+	if (data && !cmd->error && !data->error &&
+	    !host->platform->hardware_flush_all_cmds &&
+	    data->flags & MMC_DATA_READ) {
+		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+		if (ret)
+			goto done;
 
-		cmd->data->bytes_xfered = cmd->data->blksz * cmd->data->blocks;
+		/*
+		 * If MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH was previously 0x1
+		 * then it has to be set to 0x3. If it was 0x0 before then it
+		 * has to be set to 0x2. Without this reading SD cards sometimes
+		 * transfers garbage, which results in cards not being detected.
+		 */
+		val = FIELD_PREP(MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH, 2);
+		regmap_update_bits(host->regmap, MESON_SDHC_PDMA, val, val);
 	}
 
-	meson_mx_sdhc_wait_cmd_ready(host->mmc);
+	ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+	if (ret)
+		goto done;
 
 	if (cmd->flags & MMC_RSP_136) {
 		cmd->resp[0] = meson_mx_sdhc_read_response(host, 4);
@@ -625,6 +630,16 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 		 */
 		meson_mx_sdhc_clear_fifo(host->mmc);
 
+done:
+	if (ret && !cmd->error)
+		cmd->error = ret;
+	if (data) {
+		dma_unmap_sg(mmc_dev(host->mmc), data->sg, data->sg_len,
+			     mmc_get_dma_dir(data));
+		if (!cmd->error && !data->error)
+			data->bytes_xfered = data->blksz * data->blocks;
+	}
+
 	meson_mx_sdhc_request_done(host);
 
 	return IRQ_HANDLED;
-- 
2.54.0.windows.1

