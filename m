Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838946;
	b=VIvyvCdJ0aALPRqY96BT8B7ddYhOajPskNsXMUmDelQwuUCpchfmvl+xyEmMOy9rdwY8
	 hIrzCjakrMQQDxkNj5hZhhw6wpuvwWEbr5FYS1NhveC0jymjhjVMBOAeCZ4EqhaJaKLBl
	 EoytLya7VB8qXrpko3W3+A3fH8g2DBdssqzjxQblS9G55aFFtrddRsgBX3tkQaHZF0IVN
	 32GxqBvO/ZCF+pIQU0aDA3gaZIDhcKxNesXKt60T7tKrOUszg3N73O2rZB4faPUbwYDWY
	 21YY5JtsJ1xA/0WhFGzk1q3xLKqcYa82LDyif8Au+PZDoqSpmphR4p/Hl80USKX+mRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
	b=fnZ9Yegqu8gPmSGFt3PZfztvTzyuvyESv9Yc/jDsOZRUw6LJLlJi452yOn7uKUmGBq4A
	 AvprrPZ4UxUrVITeE4vo8tvbSCpMjmrksaNpIMwMnxSJ13StEflpUKoLSGNKu5DpMYA++
	 iQTpdDnd0wxbH5eQXdrsbVdNkaCwNo03fZR5uWhkLQqBSQOUHHD8MKAt0WkoiO4yv/3HQ
	 1+35yzpUxvOl1K8JdG1QHzfuBCFuXpktaIox5cZ+br+JLH5neeka85je3Zgmg+zvb5kZY
	 hK/6w6omNSiwXIaIvrBVUJdjvBXcs3k693M5Df5w2jaRxD4ebIcxLI0XmkGALSN78dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOPnZLNw;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA31606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOPnZLNw
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so1873610eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838945; x=1797443745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
        b=TOPnZLNwjjYL6P06gpdpAC4K0SVYBxhs1VVvCwMo+fnS2gr+QqLmG65TZWdVI7BsKq
         eZsHi1SheGQ9wIC4Kk85gSbPU1rl+8k/X4hBnhhH5xBNZOgIl3hyN7HH0qicF8K3vwFh
         pWFWUFx5t4vPq19uHF3RpckCXvUP04Zi9qRkcQxglVbwpGYQQsYnqK4GuE7PXxvXlOb8
         G1r7KOaUAtK3AmEbNWsVsU9HGU9UFXK/5NKJjuJli7B9G9jhh4JzxwhhnO9qST6IOGFL
         Z/OWnH/Hpo+pUbCpsFJUNoyV0PiVkDqDVbTTEljRGC0KSjxYSAPaV4KCOtX1irxim0ww
         NupQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838945; x=1797443745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
        b=YX6knXleSVq+E/Hyti15VdYFDD8xQiAnmW8IWPsLsISXMQf51kWvqZx/rmUIfgSZho
         6GJM28QrQLt0NcxOV8Xat3ZsN1DpdoZAOZFpz3kk2aAh5jvqvck539+BK4h0SiOU3Kns
         wRkYmbZ1Qx3KD/76Udv02WllyROyGBT5L4zD4G/Lp0ww9JtUd/LsgLQpiYY8xIhcqFun
         xva73TU5q8d9nf2P1GwF1lkJTPxrsJGL/hHbvZbg3mD+LcYenyDvpZkOu3quuU3ID6Ar
         brLYuGfeW+WMnhtooIcsUCxyIjl+U6ZEsvQovt302muBAVIXQsnARYF53A/4zKhg5mpS
         A9IA==
X-Forwarded-Encrypted: i=1; AL+hErE3j8G76ZydA0ybcRnyh/H22UQDEE/2sWir/sermQOHTq/eYeqWhfhF7RY2MKpUg2RQ37Ikiw9Q96VJWMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEivKhyn3+pQ2tbaADz41ZjhoG1RGua42NV2A3iu1cdrTOW0ic/
	TfjRbqIw4FckquWU1yxKS9fnh/400j2mAeW6xYJYTHXvmjdB2MjMzfQ=
X-Gm-Gg: AZFdTZf0rVm2XzSI7kuXG22NqLBD3p29OD80vUl3r7xBiIOY499D1lSmmZtKJgvx/bP
	ymNWf+siL2iynij/ScVXWghgDkjGDkVgHZuRpEA4H20dh9WoJCB86OB+BCwXF8sdWrRroUJ7qk0
	TPQhEERfCWa6e6bLbqVpyEqeaYywIdFV0SwfzA7/ftx3VvjEWGBg3FnmZhDShlESkJSxiufurPE
	JQdIXXh268DSb1DqS3XkzDhz0IoscyVQ/fSf7NOAXDwBd7/11+HNjajPSmexVQPYzcsSPK2UBME
	q7NrAcvFF8cS3bk3YkNXlT9fNmrnze2bNS90De0SJ9JMfdspGPvwK+a2RAOBCv6tP61gobA6QNW
	OVQy8OE/M8W/OKVysBmiuo+7ktkmFT+tKG6VdqJzsv54zDU9LZVRxTETwSvwR5+4UEUguqHErn2
	FuXlP8IiQnh0+bKfM3LTv9zgzWf57PyJsCbMvZawK0t00exvNT5A9igcciUJMQN1mx2+WIDOZGB
	KVSYIfdpnMlul5/Vq8/hRHdQx6Xl2I96gvzg8QjQBnSxBAPgJrGFwpfMy6YwsMjMBtML1U6O9ms
	7i3VutltpgLc2g5j2SYxdZCNb+7e2NiZNLjDcGEkn+cAPvd58Dj635VFZehn4fR9zbIPO4qL21O
	OjZb5dVkihx9MUg==
X-Received: by 2002:a05:693c:6399:20b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389bc372704mr3232968eec.22.1796838944681;
        Wed, 09 Dec 2026 09:55:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:349b:8648:5d3a:33e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm10493186eec.6.2026.12.09.09.55.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 09:55:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] i2c: rcar: release DMA channels in probe cleanup
Date: Thu, 10 Dec 2026 01:55:38 +0800
Message-ID: <rc-vc182-v2-20261209-20f566d68802@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The out_del_device path in rcar_i2c_probe() cannot leak DMA channels
today. Only a Host Notify setup failure reaches that label. The driver
disables Host Notify on Gen3 and later controllers, and earlier
controllers do not support DMA.

As Wolfram Sang suggested, call rcar_i2c_release_dma() after deleting
the adapter. The call does nothing on the current path. If a future
caller reaches out_del_device with DMA channels allocated, the same
cleanup will release them.

Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
v2: Clarify the rationale; no code changes.
v1: https://lore.kernel.org/all/rc-b1-20261110-vc-182-eee62ef398fd@gmail.com/

Based on linux-next next-20261109 (630059a5a632).
The code is unchanged from v1, which was compile-tested on arm64 with
GCC 14.2.0, W=1, CONFIG_I2C_RCAR=m and CONFIG_COMPILE_TEST=y (object only;
no new warnings). No new build or runtime test was performed for this
description-only revision.

 drivers/i2c/busses/i2c-rcar.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-rcar.c b/drivers/i2c/busses/i2c-rcar.c
index fcb15be59cb5..b5c964c367e7 100644
--- a/drivers/i2c/busses/i2c-rcar.c
+++ b/drivers/i2c/busses/i2c-rcar.c
@@ -1241,6 +1241,7 @@ static int rcar_i2c_probe(struct platform_device *pdev)
 
  out_del_device:
 	i2c_del_adapter(&priv->adap);
+	rcar_i2c_release_dma(priv);
  out_pm_put:
 	if (priv->flags & ID_P_PM_BLOCKED)
 		pm_runtime_put(dev);

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
