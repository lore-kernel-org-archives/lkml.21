Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672030;
	b=HfC5l0PncjzyeVuCqx+DkrD8GrOVlkR9VzeFNEYIeDYC7i45qZORpu1U/LcnzfN5of5J
	 Z/iBUUGcOrloONvInJHRNeYmoVoA7Uy0Xnznjtc3q6/zvPGKfaO3YCts+gEy+NcgC3OFt
	 4huzQ+8NVGJcFJ/OTghpH6iLbiULetN6SJ0fRYOQ+DeU3bCWpXbPq0d+stkvtPdPVM2V7
	 12oOow0OMx1tvoupLmv4ypz/dzGRm3bm5TIJkZUsv8FyQ5BBWIWclRzHugftmsdlmM/Fx
	 Puer9tbGj+Qy+ETf7rBDsGMBo82TYiVPEj5WfGw4ZQJIl9NK5PYVmPgI3esPTIB75Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
	b=NMqLuZC1YDRqBwhgadkA5Wi0I1URoVVokFwwxPLanONRuFGT7aHw2EmoFkD3hlcQCpC9
	 USw42nqW7KGpcMmVI0tdqj8KwFLJ4PgmvhTSGSGUtdyc/AFu8dB2ShHmg6/ewl9zXvkOz
	 9Bk0fP98jg3BHipaAbcSw1fNv4Tp52L7vx4x1ak413IvpHoMjBEplOeIfaMUy9x/asiIK
	 s60fnxhx4CNiJIjIHz8LtCylZ4TZrPmOfo0zXhcjwPcEIuC5x+cCRXD4MZqqCvqY1XPo/
	 UoSF6rmvZ6GjqdNbMRB8bJ4cqYGpHbA8GZQZ55j2PJfGiDJMRwsVqoCkc8mVThXyFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAAvE2sY;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DED606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAAvE2sY
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1c00498b961so1895383c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672029; x=1798276829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
        b=GAAvE2sYoI6xvf7r42AfJ+cmH0ieioHg4elLMXWrdAibrSfqxNBLY/IWAS9vStrqLV
         4T/n4v42HLnfe4tyZNByhzghI/cYIjXDxMkVgXp7h0bacYfl1JnLRmGMgyWFdSMasVlZ
         HJ3aXC25aYRV/qOXzkD2LcTFoel25CldNTd1zI/+HwOzkVEZ2vPmAYe5sjUTnoZXfHuS
         3n508jrnQ8PLJFxhFHEA3zlDN0xaSsaQb6lIy3BDvqkaaFUEHnvGq32tSHfUbkp6FGGW
         NVTPvc/YEudQlS8G6B0o65I1x3qqByUPa5+fCu8zsziJI2AFTj3P3NziQI+0vQB2TNee
         u/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672029; x=1798276829;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
        b=Xq70zdd2vgRIaQHYn98YQirCHp2VFLPCO8ftVat87uanJorahD7pHBf3KBghFTZ5CN
         MlZP090+Vo0jbx6im3plQpThLPRlWGtbBBzNIPuxs9IkYDzOw8W+sTwEvJuEIExTxpSi
         LJ3NTP6xd/ndjBsxaaKFE6IS5Xoi26w13F+LNlH2wekJpO6P8KwTlhSJe++8rukpJlSG
         g9W+vVo5XjnJEh7itrEf6pY9WdmfTUlyhRUuv+pbUMiIjLAdv3X0ejdCQVHIpF/xVwAm
         iAOWNHwRHlmvy4W3u/C/CFrUa5o8RS1KoG9hnsMcDIVB10l3LkN8joNbyKx1OMdlM/dr
         PYLg==
X-Forwarded-Encrypted: i=1; AL+hErHhtw0o7dOqiewzOu8rhcUG31joljE4Xvsw2W0Bwmrkoy/TTgsoYo9weGFw2RgcKKbjx6cLevmGT3qGkp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeAGlZeQ86lMzRQeU7qh3KKfbrSuHcKtCGO0jmg+OdcDw3f+94
	wHlVM+46GtwCfcviY+DsysIu4tJZm85JkChsK9vwUdogWO6kUeYFUu54KyCxM9mH
X-Gm-Gg: AZFdTZdsCz7Ewl9mBouaa4FK06elOIE37mlTII3jTRlCCOu7izrEl5nIaSYA3iZFgzI
	7NNbOTEOcN0GDI9aG0lx9imW/ykDFzHS2HZ2DL5w0ONfsxQsPACMrMQbmUwfrvK3eVfOe7Z5z4l
	p95HFpHUhir6tLrNoIJQ7QsGtgnTFXzk9thITIeXnHdbpAIhIziE+/cESTQILXXRZmonJHon9FO
	C1ZUiPsaJA7zgTLGEsQ5hIqz8+IFN16gBX1lmvCGrmnwIX3EmZH3j8gBJr9K7WggY8cIqbmn7qP
	L/yDJ7FmLs/ComQ7HucPVwOQdfxaSXHMjXWqUXPA/YZVq0CrzlAXSYCQPAvq0Pk36/6RgsTpLJh
	KH/9KkFajulG7TlZzVSNsRlIrQ1GM5klXkWwps9bLMaXRb4AsTW3ZYJ2CFXCHtH2zxeUJwqnErz
	FzUvXWUR/Ws2jJ5J3CAt1H1pnp3+4teF/XGXeW3T7767uy7XcSykrrDnZHLAezfvu+XTAUnPhd1
	+FqGV8n9OsIkmRmRBGM5rwcw2546m9GckLwsdYAHnDQvePcmyX9IR2CNYl8QtYaqK2sJsLtVQ0f
	Sdk/CoE5LVQYIdkZ7kbPDVlWItIF4LueRNx0SJ+QkLmbQjOykan0QggMNqaexN1uCBPVC+gsyHr
	xYHA=
X-Received: by 2002:a05:701b:450e:20b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1c1c1a1645cmr905665c88.6.1797672028533;
        Sat, 19 Dec 2026 01:20:28 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.250.137.32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm4596038c88.1.2026.12.19.01.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:20:28 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: jh80.chung@samsung.com,
	shawn.lin@rock-chips.com,
	ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: dw_mmc: don't send CMD0 when no stop/abort command is prepared
Date: Sat, 19 Dec 2026 14:50:08 +0530
Message-Id: <20261219092008.18685-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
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

dw_mci_prep_stop_abort() prepares a stop/abort command only for block
read/write, tuning, GEN_CMD and SDIO CMD53 transfers. For any other data
command, such as CMD8 (SEND_EXT_CSD), SD CMD6 (SWITCH_FUNC), ACMD13
(SD_STATUS) or ACMD51 (SEND_SCR), it zeroes host->stop_abort and returns
0.

send_stop_abort() still sends host->stop_abort with host->stop_cmdr as
the command register value. That writes CMD = START with opcode 0, so
the controller sends CMD0 (GO_IDLE_STATE) to the card, without the
stop/abort flag and without waiting for the data transfer. The card
drops back to the idle state and loses its RCA, bus width and timing,
and every following command fails until the card is re-initialized.

This happens on a data error in one of these commands, for example a
data CRC error while reading EXT_CSD, and on a command error such as a
response timeout. A single failed EXT_CSD read during initialization
thus turns into a card reset in the middle of the init sequence.

Send nothing when no stop/abort command was prepared. These commands
transfer a single block, after which the card returns to the transfer
state on its own, so there is nothing to abort.

In the data error paths nothing else is needed: with no command
complete pending, STATE_DATA_BUSY already ends the request once
dw_mci_data_complete() has reset the controller. In the command error
path the state machine would move to STATE_SENDING_STOP and wait for a
command complete that never comes, so do the cleanup that
STATE_SENDING_STOP would do and end the request right away.

Fixes: 90c2143a8f6d ("mmc: dw_mmc: guarantee stop-abort cmd in data errors")
Cc: stable@vger.kernel.org
Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
Found on a board with a vendor DesignWare MMC controller running a vendor
4.9 kernel: a data CRC error on the EXT_CSD read sent CMD0 and reset the
eMMC. The same code is still in mainline. This patch is build-tested only
(x86_64 COMPILE_TEST, W=1); I don't have a mainline-supported dw_mmc board
to test it on.

 drivers/mmc/host/dw_mmc.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index 24caae7e830..aef460f537e 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -536,11 +536,23 @@ static void dw_mci_start_command(struct dw_mci *host,
 		dw_mci_set_cto(host);
 }
 
-static inline void send_stop_abort(struct dw_mci *host, struct mmc_data *data)
+/*
+ * Returns true if a stop/abort command was sent.
+ *
+ * dw_mci_prep_stop_abort() leaves host->stop_cmdr at 0 for data commands
+ * that have no stop/abort command, e.g. CMD8 (SEND_EXT_CSD), SD CMD6 or
+ * ACMD51. host->stop_abort is all zeroes then, so sending it would issue
+ * CMD0 (GO_IDLE_STATE) and reset the card.
+ */
+static inline bool send_stop_abort(struct dw_mci *host, struct mmc_data *data)
 {
 	struct mmc_command *stop = &host->stop_abort;
 
+	if (!host->stop_cmdr)
+		return false;
+
 	dw_mci_start_command(host, stop, host->stop_cmdr);
+	return true;
 }
 
 /* DMA interface functions */
@@ -2101,10 +2113,24 @@ static void dw_mci_work_func(struct work_struct *t)
 					continue;
 				}
 
-				send_stop_abort(host, data);
+				if (send_stop_abort(host, data)) {
+					dw_mci_stop_dma(host);
+					state = STATE_SENDING_STOP;
+					break;
+				}
+
+				/*
+				 * No stop/abort command was sent, so no command
+				 * complete will follow. Do the cleanup that
+				 * STATE_SENDING_STOP would do and end the
+				 * request here.
+				 */
 				dw_mci_stop_dma(host);
-				state = STATE_SENDING_STOP;
-				break;
+				dw_mci_reset(host);
+				dw_mci_stop_fault_timer(host);
+				host->data = NULL;
+				dw_mci_request_end(host, mrq);
+				goto unlock;
 			}
 
 			if (!cmd->data || err) {

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.25.1

