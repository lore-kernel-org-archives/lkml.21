Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839636;
	b=fx7zbmX92F60uqNh0Kjshe3eyD4LYKxePPVdrZpVf4xe2O0HzgAIcIlVpUK/0QDq0R7P
	 YyYhEbkhOM1GlX3T/2MgXy5xyT4OJjfiK0yv/rY2YouxtAYxPvKN03xBjsTcg4jto5gaT
	 qZGNii42zieXVskdm2mLKZEaU18qlMjOICiydamDQKMu5axYVdX8gbPMSUupuc0scrP29
	 pjborPR8vAT9PitXGVcDC6NIUWnhxyUUTEjq8ExheFxNEzcnET1XaCv+cgPJwKxuT2Hg6
	 rUiIy15qooUQoYgH75ySpWD8C/JDH8m4l8csrf4qpElDvIyJE/uTKAxNzqIzWksOrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2SVeiOM8mZpCwfLel8/Kx/pQMgH+KYyptDB/Bw2wymU=;
	b=rWBT2nlQXotSZDKt5FuwMftBfxjlz9eHLLoJpqsw6u//EdgnbjPRnrhE9L0QLwWO141j
	 NIlum+Y00JzDtiNl34IxcQoqJ8k6u6adI87oQdZjB6e1aLY8nOY6QR/qR1yIQXXtU2iim
	 T5zFRr/bAWPb5j1iy7FuG2o3DUPXAzDM+zf7KQymWN2ZHgpar+gTL6GMtpwXH5m9AHDVo
	 eq0Zw31KnVrEWvWCOoV0IdX96C0q+T6fCs7VFEOF1dTKdIXUdmp0caSkB6aimp205DLma
	 WY/UHy0rBb3BahEz/PvQXhFX0kzBm4jr4kCB6iDpev1top4kSq79/ijqwLYT5/5aOog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOlGP4SY;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85968606A329
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85968606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOlGP4SY
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1440742a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839635; x=1797444435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2SVeiOM8mZpCwfLel8/Kx/pQMgH+KYyptDB/Bw2wymU=;
        b=TOlGP4SYbbjsYWSoNv/DjmfSRamr8hAWhE+9qhDnfCCvPgYMP3O2N/M/Fib64HBdrk
         /yn7QW/hVXQfGMFInmers3Z9670x1E+9nvTX3rZ7D9n19f/nxMqvGJ3CDG8/I0/aBnSS
         /U1XRhSwPtav650RupwMnd2iVoVEvXHrjHXbKcliWVNtrkzI4G5hcdGcut6smpD072oE
         76aqys7FtIxc/0+DITz2rbcrozdB02NXSrONuGh+JGZwawGONXUazjVamXKS7M8+PTsV
         /V4T9kCIO6ccuovhEXnXzoHSbntZnESB32+L/WvFU1vh1yhGQVqzFhvpTG4DMdgR65AL
         WX6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839635; x=1797444435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2SVeiOM8mZpCwfLel8/Kx/pQMgH+KYyptDB/Bw2wymU=;
        b=VJ2RQ9uVOmgdP82JKacLUijPG0giCzvbgrXBa3MtWV68w22u6HgFZFtxj8B7Q+21/+
         eN64k9YHhjktqHAYf9rNSiCbPQvCZHYEA/aH0FuPwOVE9F14kQChKRHnZzE31BgrtbLN
         QbN4IAf5LKMEKniycBNPYJ2OVi+I2sMuCM50HkfKfKgAVOoxf5Ezxk/9MqxO/vc1y77l
         SCg82lkEivB4WKxI/qKPZCN03BcLpDsVKOTNz8TdJsUFzohGIqX7q/0HqAoEMLYT6ZbB
         U9Bb5egyWMZc94MVngqcwdjxjYQKlQHqzxthCTpnPUJnRHBts0pbR8oon5Z1bqboJXXH
         SVlA==
X-Gm-Message-State: AB4q+uGwJskHZ5fyl/SjCTC/wKYhB3jrkc97bYdby+ponbmNOwSvwlmZ
	ej65NeNF/GpdPwFdVrnOq/rYA7+M8yvmyoMFOGNpWBaohDhSRSKNPQiY
X-Gm-Gg: AZFdTZdkUJNlAIs5/Qh0XCy7By8n/2ir7Gb4CqctznGXkd9PDVfDgk8CPaoHFMzL0YM
	amvGhb1zEuH2hQ+aeBE/IbNbQh33ULmDMahnXeKzyKcZWaqRvZqbQmPChDaV5t3yH+dm9TiZPI4
	DjfyUhaI0qfY9GeeRku6FW1CjsdOgv5RlDlRkf7PFMDsUQGLVBxPKUi4qju3KTk8Jbenuh7/KGs
	iJjH5c5RUix2P9NxFmOrkx00kQ7NPibn5kwWo0N3w6AX7H4k6erpgPYRUUkJcbGib1uj6K8q7rq
	Ux11Bgy57kEtPtq+sABd7I97VMpxlA8DR8kNpVuckpYAWR45oBr4foXaoqSCYYBxJGVxPoPKuIF
	EsftC1D7mk19TbksQnx539XdEnM8Tm5ZW8byuSKAKY9iVI/nbxAuD6WnXxc4jIRBFoflhW6a3uJ
	Awc6bh+r1GCCjejjSH2ym1CaBOjwkNlilqWOb1DQPwEXpkletuXWrqD9oHvcMRqltme8NOPIgeL
	fw2wlVznK6qYlznipOpKlziRRoQfiPKtuVaMbOEEyOYHissNjcbLh2OLN3m8XDiv/Vbr7FFsEel
	SdpJrrj1aWFrg+8UI3zHVv/IKbn/oQ9kGAb2kjjKRLGmSpbtdOkqZTHSgQqFaUku4nK9uaYGCfT
	1WdxcC3E7xQ==
X-Received: by 2002:a05:6402:c501:20b0:6bc:4fa6:1eec with SMTP id 4fb4d7f45d1cf-6be65f6b7d8mr1605051a12.9.1796839634802;
        Wed, 09 Dec 2026 10:07:14 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:13 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 3/6] mfd: max8907: Convert to use device managed poweroff handler
Date: Wed,  9 Dec 2026 20:06:42 +0200
Message-ID: <20261209180645.22996-4-clamor95@gmail.com>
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

Replace devm_register_sys_off_handler() function with the dedicated
devm_register_power_off_handler() helper.

There are no in-kernel users of maxim,system-power-controller property and
all new users will use generic system-power-controller so check for the
legacy property can be removed.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 81664f21ab1f5..5ba28ab2f49c9 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -190,8 +190,6 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 	struct device *dev = &i2c->dev;
 	struct max8907 *max8907;
 	int ret;
-	bool pm_off = of_property_read_bool(dev->of_node,
-					"maxim,system-power-controller");
 
 	max8907 = devm_kzalloc_obj(dev, struct max8907);
 	if (!max8907)
@@ -242,12 +240,10 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add MFD devices\n");
 
-	if (pm_off) {
-		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF,
-						    SYS_OFF_PRIO_DEFAULT,
-						    max8907_power_off, max8907);
+	if (of_device_is_system_power_controller(dev->of_node)) {
+		ret = devm_register_power_off_handler(dev, max8907_power_off, max8907);
 		if (ret)
-			return dev_err_probe(dev, ret, "failed to register sys-off handler\n");
+			return dev_err_probe(dev, ret, "failed to register power-off handler\n");
 	}
 
 	return 0;
-- 
2.53.0

