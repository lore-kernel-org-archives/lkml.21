Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995781;
	b=It6LNXXEk2dbOMmrBpEVDqlflyxwdfidnwO5nXe+4z6kLyRaRLiAm3fVpfX7v/lWeS3u
	 WCpUSyWLo3tU256HOwdP1UdkFcrtYcVTfksUds3IxAeKdodju1+w85UTYI+gNUlU/88A4
	 dNbzRA3Qmx2HucSU/U042TJEB2lubEKwzh7ErRznTlQPb4oNNqAprRTQv+T5Pll7mct0p
	 s/9ZlQgYrmuyaT8KkybM/ZI0sceeiNzXwgOLFWViSp1Zmj/jSmfCAnzPQg+ByB9ls/viU
	 9M6HQIS84u4wK/tfHS9AOjT9TeqY3Gke0SQz6EVDRZw1Jv9TXOTOAXUmAwGS7DRQ1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
	b=O+0sSbtQZ000joHJYWSA7yrA5RMc6GtIHrrZHEBnpNGl7wF8xpfZ6NC/e5rsmapN4xxS
	 G4KbKfiWJyzwJT45aZikSCaNl2R1675SP4NlMPkle6ojCOfoK+P+4Att6NW7cLQ7ETlDy
	 /P6PBY60W5E/2yiybC0NKktTc3c/7wbWnG/V84ae1HWcOvBMXqbk+cGMTj4TvWq8GyMMH
	 SlR+tVHAjh2ZVjxZnplj5y9jxSSjsHG00I4V56cAmWY9hrrkJ4AGuv0g5JhzMK4xTRGFJ
	 lK9aoGeaMVfU301K6t0mULq44bySauiowF1uOgy1b7ewNBsxeawmPBSjac8f3Bsc33w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDZKExHy;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A17606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A17606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDZKExHy
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6204713f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995780; x=1796600580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=DDZKExHyiV7cpewXYApeDgJHzzCw67ihI13Vsfz+X3J3FyodAmVZHL7/P7gxvAkiAR
         iBgx7yA8WFuX3621Z/SsdI2s3khRw8YoJY2SoUB/fSuY5qJidCUldPgxcufn7rbdspLp
         WgDI5i6l2zt9vyC5Jdz77nXr7rUpRfSjmglJkNQro0GeAxanfLBzFflNEeTo96LvRx05
         38zkJs3q7JsZ7m/FrU7QKO8Sa/Osp4UvJ8lKSEVV9pUi1Q/1TiCBXEnpAVwZOrgSzQUn
         v1bX42+PX3jt0NPy8CEE8/pqfqZ9fAP7gfi+fDBX1tBsLBWqoyuyhWmNd/YuiPagkYNW
         Ultw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995780; x=1796600580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=xjdPEJtbwWsiRtY8kxwLLM9mehgWg9fnBvhB7uXX5mmXdvZjiZ4AZbIxMhnEDYysiY
         gqoKAjfDLKmtOaQtw9HT4GB3tCBUhgRtjbIC/mqVgD8pQHXL/g8d+zunTnC4yz1ibb2Q
         EFkEG9yC8Z6NzLakDdDuYAywaKPxDR8hLGxuagX8Ff3YVkHp82sQebHpVWsW4hIb/eZx
         ZdJNThkrvQrnjY00fYQt5JXChs3C6JBEZL3mwoKoaps+uZuc8ERLOfOMKKPZHeogjbBh
         dP7Gh4B9O8yoWfNt1wMKglXct4vmhXf4HNBKU/Lbp9iIms2IrmnMxMA4s0t1nOOoTf7i
         lUHA==
X-Forwarded-Encrypted: i=1; AL+hErG/uVDLHpIIb1xio1v1VvrmYgwMuvY66/3CfxtUcPWQ4tDoy7ohFGcyuH1JLVl66oFIB4qttiO7GEE5jco=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8qls1yBm7dMcTevi4/SRPKzyZIBWz6ubU6xaEt9pdYk/Kkk4n
	hge63i7mIO+4R04zj3iyiY7DyKHq+OBwPDKRv0husYxDYUtUPOu0ks4q
X-Gm-Gg: AZFdTZcXK4dtvJdyoCcN8/f3HTkm/xDl1Cgvr1MnqKTNRcrK2MBzwvVC8+G80X5BuUu
	93I5fkQRpFoSGF6cBdpJO3/i3ujGDwtJ5P9lBqj5gjgZg8wIoc9F+3XsfhZGmSofNAjiZr+wDWV
	gHe1sKrVdnwUvZXCBu1BDbEYQ4iY/JnFVoGmvGC2r9IrFeA9cZw9YsMu3c8Gvkrfx/Sg1uPIA95
	PFwc17O6vyMMZkr/n5IKwj8OqS1EehUdQTa+iJp1+XQSNnj5unz83MJ91Cr64q5qHMV5KnWrHsi
	MWCOurG3SckWlGORO060qRe1QqV3sVAPQM0kHYS2azX0tgjDU/XlRC8rOCgoKNPM+KiDdMnT6bW
	x+IbZaXnmkBTaDOHEA727FJlZM3TZJLQtD1+nYx/+IaEz+WZ9g6Se6NZdXMkFd8zGYnrW9LNjrB
	yNBf1BjMPBL0jig01KqUk9oJh0FWDzv7AEj6OvPRya79UzKzbW9V867N/3D7qYTy9p0zM4qB5nm
	PK+KTknsNEfuMBHIzLgrmhy2cZTjmVAA9zSiTkgogjI79stoVlupbf8EWZvEQmPoNkcHH6mgzKf
	YcXeYdC/9ZVM/VTmZhNlucKStrvkz8CgMBXE//v9Uw==
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id 5b1f17b1804b1-4bb887c2cb0mr687036085e9.2.1795995779618;
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-hwmon@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] sy7636a: power the panel only during updates
Date: Sun, 29 Nov 2026 23:42:05 +0000
Message-ID: <20261129234207.138115-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The SY7636A hwmon driver keeps VCOM on from probe, so a display driver
can not power the panel only during updates.

Read the temperature only while the rails are on instead, and drop the
MFD option from imx_v6_v7_defconfig.

Both patches depend on 5f828ac25ef9 ("regulator: sy7636a: bind to the
I2C device directly") in regulator for-7.5, so I would like both to go
through the regulator tree.

Tested on a PocketBook Verse (B288).

v6:
- resend v5 and v4 2/2 together, based on regulator for-7.5

v5:
- patch 1 only, rebased on regulator for-7.5
- add Guenter's ack

v4:
- drop the patches applied by Mark and Guenter
- patch 1: keep the hwmon name (Guenter)

Pablo Mazzini (2):
  hwmon: sy7636a: read the temperature only while the rails are on
  ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option

 arch/arm/configs/imx_v6_v7_defconfig |  1 -
 drivers/hwmon/sy7636a-hwmon.c        | 35 +++++++++++++++++++---------
 2 files changed, 24 insertions(+), 12 deletions(-)


base-commit: d23ba232a8fefe909aeb9366e3905a95a429ebfc
-- 
2.52.1

