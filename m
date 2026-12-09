Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839639;
	b=nmH+mz6WZCZx3ThAXZVBxo25YddYg/uzmL0ywtTx02yc/fCycwpag3zgFfEHpYPdG+b3
	 cD2cI9yMQlbafyHMjac/J3Js94qJgkwLOJvgxnRPa+fHee/Hx2gIgNfumxzTuCgPdP1uv
	 uLi1QkRMnxmOMK8xAjcLH82Lj56VlwQMFklDHLxeZLwzyGmE5RgJfjcgLxovrL6r/j4TI
	 BU0GQZWBg8IDB3uNC2XfYokgGvkbxMQ9EA0cuHt2SGBHS2DMrOGtKkcecW6zd23OAuA2m
	 leMzUDBPlZsS4p+pZ2FvUg80o+WGtAGgixmrRiY0ydgl+VqFL4qPac/gFNx6IHVaovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U7vVsaZnzQ9Q6x08IvDd7vErkuAVzkMhClMPZDL1YaE=;
	b=X2Rx4Z22Ma2CfVxdYO+OA93hZ0Xx6Y3n4D/LvF59y+8QtHTF9R7ZqtXOjndlaZZ1bBjC
	 rhbWAhrMzNADcMuxA9WYa/76z43qWor/+Pv548MNYqepPwhSEkjv+PSPY31bCVSZvtndv
	 A9X+15m+EOyL1cyN+Nj6IpOR2cR/pK7edfaaHIXH3fdKd+Q0FVu1LRbAYgn1pm4LvDEKF
	 RUfKateUF9nf2+E9lBeaJL0r/MzMLCHm4slnkcEHDXlqhJ4ux8/s7wfm3+cObrgsjwZFq
	 8DsglstipBtkzXvGAst6wOuDYBpB6abRdW6CI2RkhHkjKP1svwiL/ChSbpwZ2bdX3bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmwK5qKA;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48BE606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmwK5qKA
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1863264a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839637; x=1797444437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7vVsaZnzQ9Q6x08IvDd7vErkuAVzkMhClMPZDL1YaE=;
        b=XmwK5qKA3sIawzLHKU5xhb9/leb6TmIJyJ4onSp2vOmEn+G6/1+Fo+zoqZSSbj2eZx
         E8+rrAsU5Iqv/kNzASNAmNIcyIptj3cSLoBpu+ceH+JjU/T+fexEUFcBT8qhGDpG+Mbx
         xWdwfrv6cZwNHbAlyCn9SijyzEFhVJNf2fbHW3JyBKGv4uauD6hpFRuYQ/90rPGnL0bo
         szkQC+t4haSd54bKeMPwg2wUp66k/vb/SgZwvigMCVHwEnKaBvDgaof/gZ5dVLmIcYO0
         v+dGSNy2qlhcK1CaFO0tOaYGIuK0NBNq9/bSH/60dYFZ7qlPbbbeG6LJytU9X69YHXSM
         SLcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839637; x=1797444437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7vVsaZnzQ9Q6x08IvDd7vErkuAVzkMhClMPZDL1YaE=;
        b=SnmnbwOhlopeEtBQecN+lXkpNGc8F9yXr4CP0I6R3PkElaXOfVRe4Q+ylUzRN9XQEK
         ik3SDdGwrPqz9/eac3ToZ02Cogq3SUuMN95qllvy2LTg2tQnN8qEbG4utOp+yT7muO6f
         mJ+ZidRI0+W0dtrq8LVH5LGK2UJDZDsiVRwzT/xlumIq2r0jYsaSB+vNWJhNyHiS+Z+D
         WVNB7PZl6OPDB+VAi6FA801xQUE4qohy/PRLvIEwMj1qwtK4OFO7Evv4L13drLo6jdcH
         tAS4vaPGwGSjfoqLSTbAH0uPFWBBhFECCroaQSHjsCdMKkK9Tvh65B/g04FNwi3QRez4
         AYVg==
X-Gm-Message-State: AB4q+uG1rc4cK3DsH28nmkbew8RK1R9YTnqUkirKeI3Nj7OFAg3ny+jM
	0sVnHYJSioQjp3gj4Vgkw+paCZAQP1GaCghBiSgvCfD+p7Xv/DPBwnie
X-Gm-Gg: AZFdTZeUEKdJlOXgdkbEW2X6MR5yJXgbqIRPYQKRIvCQsb0blNbRBrl/swSWVy2zYRl
	w5SmcFwpespBAN8nlQGjZIOd8db/Xb3Ri4zJBx04FUgGMYzuJ3kSyRzzJTYdF6MAZc3sTRWkHTZ
	o7sJA8GhWqyvH9l8rP+jrQC8GDrhRXdttGXN22vLuuJxm5QGup3m1uiuKiS4fcUiIQT/wgEj8ga
	nMiuQBLc4nw1pliJbiT86LzxqY3qaTbskcL5fX0QBbzAYxEsReFzmeGC39K+W8FKjwOsjL466bI
	LLnHSRgLSFXnOu2YUeosZn3LVV+SHiIpcL0l5Z0t8tlFXyieugk0Erp+eiZU4U32HKUNf18QGrj
	nvrxiP9B9XjNZA+GnemA6+cheNC/WVPl6UWaJWgOrxcbFNdTjnId8y64r/iIb5ZFDDItI6rj6o0
	dY3OrVYcevim3QKndDwVTiWRFX7RRATulniwmYWDs/yeAN42NpJF0kqnuUFSggyIixf0klg1Bcj
	rqIFsTTPw29GNBJVuTsi/Rb/uWLFMHRzIMGkM7tyj6BwMeg1q7UncZ//PUaovThvTwVvH9bLkXg
	Ge8ySrtav11Yii2KY6fMPuf8gWbPWKXVagVGTUW9+E5CuYzt2TBLu2pSLSZexdOBWJBlg26pTSI
	7UINDsawSQA==
X-Received: by 2002:a05:6402:4506:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6be65e0e61amr2280869a12.26.1796839637079;
        Wed, 09 Dec 2026 10:07:17 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:16 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 4/6] mfd: max8907: Add restart handler
Date: Wed,  9 Dec 2026 20:06:43 +0200
Message-ID: <20261209180645.22996-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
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

Add restart handler to reset hardware properly on system reboot.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c       | 14 ++++++++++++++
 include/linux/mfd/max8907.h |  1 +
 2 files changed, 15 insertions(+)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 5ba28ab2f49c9..12f60b968cc63 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -185,6 +185,16 @@ static int max8907_power_off(struct sys_off_data *data)
 	return NOTIFY_DONE;
 }
 
+static int max8907_restart(struct sys_off_data *data)
+{
+	struct max8907 *max8907 = data->cb_data;
+
+	regmap_update_bits(max8907->regmap_gen, MAX8907_REG_RESET_CNFG,
+			   MAX8907_MASK_SOFT_RESET, MAX8907_MASK_SOFT_RESET);
+
+	return NOTIFY_DONE;
+}
+
 static int max8907_i2c_probe(struct i2c_client *i2c)
 {
 	struct device *dev = &i2c->dev;
@@ -244,6 +254,10 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 		ret = devm_register_power_off_handler(dev, max8907_power_off, max8907);
 		if (ret)
 			return dev_err_probe(dev, ret, "failed to register power-off handler\n");
+
+		ret = devm_register_restart_handler(dev, max8907_restart, max8907);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to register restart handler\n");
 	}
 
 	return 0;
diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
index 35b2ede54f856..9865ae52877fd 100644
--- a/include/linux/mfd/max8907.h
+++ b/include/linux/mfd/max8907.h
@@ -164,6 +164,7 @@
 #define MAX8907_MASK_OUT5V_VINEN	0x10
 #define MAX8907_MASK_OUT5V_ENSRC	0x0E
 #define MAX8907_MASK_OUT5V_EN		0x01
+#define MAX8907_MASK_SOFT_RESET		0x20
 #define MAX8907_MASK_POWER_OFF		0x40
 
 /* Regulator IDs */
-- 
2.53.0

