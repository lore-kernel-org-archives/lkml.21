Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975003;
	b=iUZQAGBZY330SSlIqUAtvQnTx++93ogEwr34Wet6SirP6/o8x7OrJ5+oJfTgvDziiq8+
	 CX5hqrUfqURdCMeNC2eKm/N9Jyhz/zsZ7Vf7kQbjKBla0ksTYISq2cK+gHpC5dDJkB8yR
	 6Up3UDZTPpzYHBs2/7MnkWDgcUqEOw8ZwE/KcyQrLijDem/nV9YzkxsbNMIWdDnemGAKL
	 pAfLjnwA6DkMRdFo8eto2+hwWZ5FtLBuCpuWMwspBX/YRvNB89EiodjZyiLjAXD9fEuP2
	 1If2RQy0tu98L90kTmHR+zxcZNBdglR90vVWAXcnJFCxl5z6Up8qE+lC2HiR5U0qDqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
	b=0KbndUCshg6Blptvwxv/nEkR0ZvjrWJ4XdM1RQOXKyG0UxUXc7jJBMjpYHkosIsBjGW9
	 YoWD+0v8qRpsZzYjgKBUHVdvk/e5Z0ZvdLyqIP6zCI3RUVHUajOLiVT95F0+99sAXgMS9
	 XSA5GTizWXpx7VyXyDmdFQE4kZI6WlJE04RiJj4JFSjEHq3kWCBgod/BKguLs98n2sPTi
	 QhtYX4gAgHzp3nhkOiQCpboxouBt4CvljacOm05QV5kkLeb2IbsFkmYUB7s1AzBNNaPED
	 eako9Nfg0wAMAN7LoDvctbyel0qU+uKgkaSiytF/PDYt44Z0bxF1/2z7P6bN+D/GdeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C26y85MK;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F54606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F54606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=C26y85MK
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1591295a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975002; x=1798579802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=C26y85MKoakGYf1H8NU32fGvlX57bzOPfiRJ+mHv8oX6gRQ4y7RGodzKlM9YSB4VKl
         Mb9+oWF0RoC1pYaZeQQi9bTXvyBXdhT1Ljl4rHuGWG/I8YYIkHsyA7oT2pn40/0yzUDb
         UoiGMtpvPrf+wlYbGkwZRy90NjvhhMTSpjerRyYmr65+CswRqDc+OQDMMcKxC3EYiNpk
         7lW+XXK8fcLTVk9Fux7lNc5HphzQVPbTTaKxliYSY1xMd92eszFNsI/Q1dbqFNsn1fHg
         RcZmK9q5/x2/86doSH8vwgjm7dXjG6rMzPGJT6XIKsa6Wac3azxNJqc8HdDgrz2A2Tud
         wSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975002; x=1798579802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=OphYtPEpgvhGxEp/eJg6AXehtmX+l7elJvLqLRG+5cqnR5mkog2cI1QI8exIaW3jkJ
         tCKadHw4gMSaQUJ4zbJcLLIMNZ2if45UXfB6PQi2UcXvwU/vx1bZw6NKUdcLBgd2ee5v
         po0DKrx8Spq9QN8zxqtrtMGpXS2WIKEwZNY/PocYQAZaEEKYkHhmgS4Kt9QVPk3lFU5/
         0+5bq+MfMtZq9RYyFL4MrdpzYt8MEs6tkyq7daL8woNKVUiA7slVzrKRkxZJPq0BVviK
         UUVT1AH7hcemVZmc4LfFw6rfx0hFfKQw9LySLK96rqUYswQU/7MlG4/QptK3ZPdLY97s
         LL7Q==
X-Forwarded-Encrypted: i=1; AL+hErFFf71faSEDj4xj9+lpQLgEt710kn6ZLtVPs0cC21lV/06R/X/YF68KmUVZMltoXYRyrCkpN6iGwphaKXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbqkqAlI9tdNK19+CXzRCHxoledIfAhd77AX2PnRCfeMwXdawl
	JkdasJG4EDTm4xiPz+mRSlyrOssqZWEWcERFdn6e2nIujREZ8aV/ts6Y8mdopyoBzg==
X-Gm-Gg: AZFdTZeqJ3OJhGcbVZXD3BFFsbhINDXlozKxXP8/mBt5CFyHsDkYPMynFiZEVpJ0Glj
	C9mkj0rz0FwqVJaIlnCtkQ9zNhCb5vMExboFNxRIO855+NJL344DuULSQsmB7vTvI39yWwt21Q5
	bEP57M1b5htMdrka7lE6xp9SwzqIfyNQMoB5kPCw7WTQim836dJFOrabmHwYi22AgYN+DE23iKk
	uNeubX6jndjYv5JyZaTGzvezB8swUdtbmX6a9fRRrh94uv+Nr2to05I/Lk6yNaCf7bKGA/Dvw1V
	BEXc2+Gz5uIriHsDZPsd4HHfOYGzkp75CHBGWLbP2y+QLeIMHhaQNQx7MqWrrytIk7BrfsnZtGd
	FAQoBNwrzqHMNTBXTzlrS97GU08ZKVvkyHDO1zdDE3TiQutmPaH3WkKm5lBPta2u3XFlZ6dT299
	xRYN2pC41XlBRnp3Z2xTNwHEAOZ179m+TRapaaBhODkLWjEzW0C3QdvV1FHVUuSkbA3vgPG3k3Y
	0qCt10c3HDT2DLwkDw7DVFKI8bc4Q81JWbdJvxZ9v34ImioILE7Txk4dlDX3gYrZ5719bdx5EhT
	bwEQMzt8TsbFY9yU/UoNJFX9DFIqqskoh5ChRuznC08NjyZIepaLwQYplqfDTVedJ8CQPEWulTi
	48h/sz3SSC+P+29FB8AD/cAurQfLg3YSB4AFf9wDJcFj4nNZbew1FIr1eTE0LtO1d8x4qyoUOOK
	25Zmdy+syVabwgYHhzviGIfq2H95y2ojWETMk5jMtvdNjP607PaofNQ47fSgSTxKaGkK9eNo+NV
	R9ySITUYqThyy+xdVlpacGHhthymBfH5Enx3JwisJmk555i2mTa9cMZPkVh7q5I7lILS95ukxQc
	Zw8Fzhw/ZR6XVgBCP/ioq130uEMZPyY=
X-Received: by 2002:a05:6402:2489:b0:6d2:99f8:9884 with SMTP id 4fb4d7f45d1cf-6d2ffda175fmr2107673a12.27.1797975001755;
        Tue, 22 Dec 2026 13:30:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:54 +0100
Message-ID: <20261222212954.1594349-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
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

From: Robert Marko <robimarko@gmail.com>

Allow ath11k devices to supply calibration data through a Device Tree
NVMEM cell named "calibration". This mirrors ath10k's calibration cell
support and lets boards use the in-flash calibration data directly,
without creating a firmware file in userspace.

The NVMEM cell is preferred to the existing per-device and generic
calibration files. If it is absent (or cannot be read), retain the
existing fallback behaviour.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Robert Marko <robimarko@gmail.com>
[julius: put the cell after each read, a firmware restart reads it again]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 48 +++++++++++++++++++++++++--
 1 file changed, 45 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..a7325fc6782c0 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -15,6 +15,7 @@
 #include <linux/of_reserved_mem.h>
 #include <linux/ioport.h>
 #include <linux/firmware.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/of_irq.h>
 
 #define SLEEP_CLOCK_SELECT_INTERNAL_BIT	0x02
@@ -2410,14 +2411,45 @@ static int ath11k_qmi_load_file_target_mem(struct ath11k_base *ab,
 	return ret;
 }
 
+static int ath11k_qmi_get_caldata_nvmem(struct ath11k_base *ab,
+					void **data, u32 *len)
+{
+	struct nvmem_cell *cell;
+	size_t cell_len;
+	void *buf;
+
+	cell = nvmem_cell_get(ab->dev, "calibration");
+	if (IS_ERR(cell))
+		return PTR_ERR(cell);
+
+	buf = nvmem_cell_read(cell, &cell_len);
+	nvmem_cell_put(cell);
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
+
+	if (cell_len > ab->hw_params.fw.board_size) {
+		ath11k_warn(ab,
+			    "invalid calibration data length in nvmem-cell 'calibration': %zu > %zu\n",
+			    cell_len, ab->hw_params.fw.board_size);
+		kfree(buf);
+		return -EMSGSIZE;
+	}
+
+	*data = buf;
+	*len = cell_len;
+
+	return 0;
+}
+
 static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 				   bool regdb)
 {
 	struct device *dev = ab->dev;
 	char filename[ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE];
-	const struct firmware *fw_entry;
 	struct ath11k_board_data bd;
 	u32 fw_size, file_type;
+	const struct firmware *fw_entry = NULL;
+	void *caldata = NULL;
 	int ret = 0, bdf_type;
 	const u8 *tmp;
 
@@ -2461,6 +2493,15 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		fw_size = ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE;
 	} else {
 		file_type = ATH11K_QMI_FILE_TYPE_CALDATA;
+		ret = ath11k_qmi_get_caldata_nvmem(ab, &caldata, &fw_size);
+		if (!ret) {
+			tmp = caldata;
+			goto load_caldata;
+		}
+
+		ath11k_dbg(ab, ATH11K_DBG_QMI,
+			   "failed to load calibration data from nvmem-cell: %d, try file next\n",
+			   ret);
 
 		/* cal-<bus>-<id>.bin */
 		snprintf(filename, sizeof(filename), "cal-%s-%s.bin",
@@ -2490,6 +2531,7 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		tmp = fw_entry->data;
 	}
 
+load_caldata:
 	ret = ath11k_qmi_load_file_target_mem(ab, tmp, fw_size, file_type);
 	if (ret < 0) {
 		ath11k_warn(ab, "qmi failed to load caldata\n");
@@ -2499,9 +2541,9 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "caldata type: %u\n", file_type);
 
 out_qmi_cal:
-	if (!ab->qmi.target.eeprom_caldata)
-		release_firmware(fw_entry);
+	release_firmware(fw_entry);
 out:
+	kfree(caldata);
 	ath11k_core_free_bdf(ab, &bd);
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "BDF download sequence completed\n");
 
-- 
2.53.0

