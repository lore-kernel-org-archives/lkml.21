Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682919;
	b=UNH5o8/gzOesLTvj0c0XBr7tOXH/S0O0NnTye6BcxBRjLNbmT8cWYl7iQFaUruD2/Ndr
	 FPRlVePeaVYBB5jV6s6mPFz4ZakF8kStK22fJebNzrmRiugD0sg1DMk5VggiapNC63CHU
	 +C0TlSMhflWEGZ9k3KNs60n76ow5RAuOiLGwV0iOyVFwz7c5mBMgsX70XhdbU8esoCQsm
	 FXpO40xz6iB0wghyCZ9u+RnVFV+Cmj2w7WK16pZZj4FSVHlJiEwhtbbpyVdvXPPDMbATV
	 eBEs4WNVd9U603shq7NXmXlgIG2nQAt5b8llSoUkCA9DAxTs4215fHQoZXpU8OapU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HeO2aR+loekAupxiTc0o9cnijarpsMEwxw8QRJ18GHk=;
	b=K8OTfLgXxUAA29UDSvpk4vj5Rsv68DzVTm8e69gbvicFPslVjolJPPTEUn9tVxarf39k
	 /ti/ufZQ2+XL9z1fbZ1wUoCbjK4Jla2D3A2HmK/Zck8urf4zE1kFWl32JoosB23X/DSrY
	 +yiGNvgLMKIiM+yYQQ5Nq8lsvqMobFaWVzGTmiePqvhGdHLH9iZOpBPpDCxeWvZKKcIz6
	 iFjqsfRkF1jjUUTy176tBOIKQIbHsoA+CtLbnPtbwnJgeBzHZxTVI+Zbj0LcRVmEpa5hd
	 eS8hcWVJF5zQQJzygLjjNjupZVwdjGggV0Ru/C5b/hmM4lFiOSE4FngtYZqeWEl0kJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8Ozh2iW;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5BA606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5BA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8Ozh2iW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso82133f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682917; x=1798287717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HeO2aR+loekAupxiTc0o9cnijarpsMEwxw8QRJ18GHk=;
        b=T8Ozh2iWeck3BBRnrQKshDxZthsF05fJqdj2QoujcI0U4+PzMm1HM6SrYVvcbaRmqY
         gsLsnYEW4u1t+LWL6d3lSM1URyiU6SiWTpD3VuFUyeIU2u/pmQ96HB/Pq1IaIM6vbyre
         I2bW9Cbu0O736EyRx6b/yrImXdja1LWTHUNgyrirODm6klXepox+Vv69rGYBzd9UcRML
         arPKPxdy5HnkI72cj1/4iw/HzeO6wlXV3AERFmt7sm6t7c2SJI5WzSFNuKTvpag+2hX7
         K9Cwr50OkrfSUdCyCCqn6/F0+F8WUjg1sr3dSu7OpedKw8MhEkF5P8tjhOYnVFNHrBna
         +ntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682917; x=1798287717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeO2aR+loekAupxiTc0o9cnijarpsMEwxw8QRJ18GHk=;
        b=bzI+gaH/NrymhxebMISRJSjDikH+WpOBb8ft6/AA2OMV6hvwQGO5wwXSEoZZMg7Htc
         2ZPdhfw38hfMAaWm/i1kDmhmDbQnhJgMRdjqRbP5WlcR8TpdXaXOBQVyJhLIXT9wnBNg
         ckHRWXms35sJlq13zXsSoHMFWqc8e6Sb19rWKHUS63EaCFfcYzKGiM/nF2DLhDdesEx0
         IkeHB+Iz+5lmXW3eQDUwNm2oaB14CMrFLSYR0ds+5ShaZACe9cejMnwsjmcYQ1M5f99J
         GMaCY3u282nowKjA3d09Ia32/b7kYG9P8p4ukP0B/py59CDNwHWlLOCVQyRkPvFbTjSW
         vwdw==
X-Forwarded-Encrypted: i=1; AL+hErF0u0isqIaTf5uInD7vmUMv+IukGJGTtRvpyAVAhEhVnWuSupCOXYpe5GUaEe4lGNhch+ZJ/T6cCXoaDII=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLPKnSr5ELfQCNzturKWDiUBpweqtPyHWinukJQvn0DD9zKzXo
	DCt+IBlUY+f06LE+XhmsskU4Bd/SiRIA/YcIdOqBI9jx2kRdmFwH32Q=
X-Gm-Gg: AZFdTZcGCelgLAyz5uHRoWNzgAcniUspwOFufTdgw2ayLVTNYZUz1m1ScxQRVGgskj8
	sXf5UwhmCb8MEkuShqC82Qgh1T/QOTnWZzPHrKj7N32dx6Z+ZX+7Z1Ab/bLV/TEy/VobIKK/oGJ
	YyarGvfUpqYdkmxecjdZYoexQUMUJp72T/iHhFSkBn5o5T+JAg3G8AU+j1Yx7M1u8a6XilErhct
	7oufntIBYsmtP0fXAkw/u51zAQVhgIHk+bUt/p2j98TQwIAcjRzXNqFaRL+XNgHve0I05X153iH
	6H92DCGI5b0RQaOV2MBtir0CXQCPfCEfz1SSOo7HFMuNl5wYFeTG++g7d9jqOXXtKo+9iFVuGPu
	vCVa1k2faPoBF/3KvqgYTHtMep4BnVBTz557bEzDzMIMB7UAwLKygGgycncEYOWe7Ox/FeHeLWM
	t8UPqOFInoWhhkWTuAQDy2II02u8gUCBp7X9QFBGDpIno+7Szk6tip+QBA7lP+f+M1g4s0rvTZi
	jxrPP2HWuNGN293f1x/YIiVhv/5hIInykd2/NFytpNnpraUSJtz6M3pXUeC3/DMLj6ZwdNJSp2z
	V39pABXoOp/DlZ2sDfkxdxzFEOkRTSAyuBEXTxcJTimAJ6sWp5jO5ueJiJZoIFLWj0I5TfSzcbf
	Y3R1CXc+urDOmweWvv1fhuLkIXtxP276YsSA/tyFesCvIet5iTRBgT+SuEdiYGcZ6Mg==
X-Received: by 2002:a05:600c:46ce:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdb31724e0mr20850575e9.4.1797682917032;
        Sat, 19 Dec 2026 04:21:57 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:56 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 2/7] wifi: ath9k_htc: count WMI commands and timeouts in debugfs
Date: Sat, 19 Dec 2026 14:21:40 +0200
Message-ID: <20261219122145.2089392-3-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A WMI command that times out is logged only at debug level, with
CONFIG_ATH_DEBUG and the WMI debug bit set.

Count the commands issued and timed out in struct wmi and show both in
a new "wmi" debugfs file.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 .../net/wireless/ath/ath9k/htc_drv_debug.c    | 25 +++++++++++++++++++
 drivers/net/wireless/ath/ath9k/wmi.c          |  2 ++
 drivers/net/wireless/ath/ath9k/wmi.h          |  2 ++
 3 files changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_debug.c b/drivers/net/wireless/ath/ath9k/htc_drv_debug.c
index 9d354b1d929c..b9c9d2374964 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_debug.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_debug.c
@@ -310,6 +310,29 @@ static const struct file_operations fops_slot = {
 	.llseek = default_llseek,
 };
 
+static ssize_t read_file_wmi(struct file *file, char __user *user_buf,
+			     size_t count, loff_t *ppos)
+{
+	struct ath9k_htc_priv *priv = file->private_data;
+	char buf[128];
+	unsigned int len;
+
+	len = scnprintf(buf, sizeof(buf),
+			"%20s : %10u\n"
+			"%20s : %10u\n",
+			"Issued", priv->wmi->cmds_issued,
+			"Timeouts", priv->wmi->cmds_timed_out);
+
+	return simple_read_from_buffer(user_buf, count, ppos, buf, len);
+}
+
+static const struct file_operations fops_wmi = {
+	.read = read_file_wmi,
+	.open = simple_open,
+	.owner = THIS_MODULE,
+	.llseek = default_llseek,
+};
+
 static ssize_t read_file_queue(struct file *file, char __user *user_buf,
 			       size_t count, loff_t *ppos)
 {
@@ -506,6 +529,8 @@ int ath9k_htc_init_debug(struct ath_hw *ah)
 
 	debugfs_create_file("slot", 0400, priv->debug.debugfs_phy,
 			    priv, &fops_slot);
+	debugfs_create_file("wmi", 0400, priv->debug.debugfs_phy,
+			    priv, &fops_wmi);
 	debugfs_create_file("queue", 0400, priv->debug.debugfs_phy,
 			    priv, &fops_queue);
 	debugfs_create_file("debug", 0600, priv->debug.debugfs_phy,
diff --git a/drivers/net/wireless/ath/ath9k/wmi.c b/drivers/net/wireless/ath/ath9k/wmi.c
index d35dffd3483d..9fede90bc107 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.c
+++ b/drivers/net/wireless/ath/ath9k/wmi.c
@@ -381,8 +381,10 @@ int ath9k_wmi_cmd(struct wmi *wmi, enum wmi_cmd_id cmd_id,
 		goto out;
 	}
 
+	wmi->cmds_issued++;
 	time_left = wait_for_completion_timeout(&wmi->cmd_wait, timeout);
 	if (!time_left) {
+		wmi->cmds_timed_out++;
 		ath_dbg(common, WMI, "Timeout waiting for WMI command: %s\n",
 			wmi_cmd_to_name(cmd_id));
 		spin_lock_irqsave(&wmi->wmi_lock, flags);
diff --git a/drivers/net/wireless/ath/ath9k/wmi.h b/drivers/net/wireless/ath/ath9k/wmi.h
index f9c0fe54a884..2e214df1e0ba 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.h
+++ b/drivers/net/wireless/ath/ath9k/wmi.h
@@ -158,6 +158,8 @@ struct wmi {
 	u8 *cmd_rsp_buf;
 	u32 cmd_rsp_len;
 	bool stopped;
+	u32 cmds_issued;
+	u32 cmds_timed_out;
 
 	struct list_head pending_tx_events;
 	spinlock_t event_lock;
-- 
2.56.1

