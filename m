Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608181;
	b=VD9GE6ISe7AmCVGNnVPliZ3zNdYlLzecYNal4HcvZbO7HSbNMHxmt6rOWdy9ZCRImYeR
	 It9wgt4SkpHqcQ28eeAeK6OXyqFrS2mcA0DBzj3E7zwz8dGnzAPQXF7uZ28qO8JWhwPZI
	 GdrJxSMWzor32m/5v3bcs2Ej5aD81tTEuQVDxtWuLfJCrDIgTY8zXQua85B2aTydCVB4q
	 8J+qtZ23dsvVr8iI5b0+TWMVYVHS7cnTz4V+L5we0TgbrAMCU2/jTmK4WZQcv29zYKnX1
	 MEZav8UsPbPmwZAetane38aINATqJm/0UbLIZuEwWcd19CwSDB/qWLSwV/QcQmJBv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
	b=E/d0P7zsNRsJh/Ky2FfzGJg7jpcFm4DPtma9jp2beYxppI+alY6Wbng+JnBOx6ehRuLq
	 7vFAvqgD6yyIxJGeGR73HlTv0mNBsE/naRbdbl70yFOuW1xwf9jHWnShudzNz88lM/dUw
	 v7Z1xrYW35fu5w8FWa44PSuozkNU4wDP5q0qVE1CdyRyuGxfpqZzVOhPw9+4ARDZf29Wm
	 xnsgOL+bqbiVY31DZbofHu33FvRYC2sB5pjOdmDTWlwnkV4wx/KSKnnGpnbBLd+LEc9hJ
	 6DWJ5K58EUyc/zbtwOJQWCKmXiq5O+3lzvJpxTgbLVivQ+/kCQ/xtUMlWMgSEdASJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuIslVGh;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A54606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A54606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuIslVGh
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866a9a463b2so3487344a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608180; x=1799212980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
        b=IuIslVGhdNZLwSl55HVDzN7A4IY8pTorlG/d7p9ry6zm5OZcAnATpGKh8iEMNsODPg
         WV0y1Lmk4HMFwjPVSDI505RALBVWGxJRNpNNMN/O/BJkH1WYG3cZ2mE9QBOgvawCtq/P
         //TsjfWO2BS5U3kM6T7PgR/HFuuQwEUCHOL9r1Vkj3GPBy3uMPx2/gohYeNSPBO3EV6D
         QFjl/XwIIkjuf66vD6CQ1S+SJQEtDxvRQsC0LVa50lYcFcRsS00clAGul29pAUgYbb+h
         5oIYZ9Xd7fpzwRnW1cOBgTld3rUZXuuKdmaLja9/eiJBKDHARpylWO5Xwp3MuITfje1z
         cIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608180; x=1799212980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
        b=ooro60qLzaXCT0TL+FsUb8Yh0HHVdRTM822yuVyZrz74B9eK/IdCwieWsNOMFZmKyn
         J7f1ky9gcCo3bECKfKk5Zh2CgCxpeBYkylWTS6B2G2w+YsQ1ftuzJ80ac61TzW1ziynH
         hI8Ua+GeS/s0Sy50vEdCNdHyNU6BV2ZJDNYb5HuXjbmReoN4/evB2l6ObYoHYFBcBLt5
         QHIW6E7et+3hzKXR/8fAQgdLixGzW26In6InylA/SImQXS7mYm4At1N6R5QgAOqdwcf7
         n4bbvcHicSLxFKac6NcpYRZoIOHU7OjlJLGm6pdEX+m/u4bj/ylqYfrkXpjb9007a0Kc
         O+hw==
X-Forwarded-Encrypted: i=1; AL+hErG2r7o+734NyRTJnhzHF5sVa1uKZQ56smJUY1TMvCieoCz+2fhGzto8/nlud/gsM/Lyf2VoKBt1OaaE4eQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGukoeqbGEjUFd1oqNmfHabG98SEzeilb22rZDRe9zZWLgmq8Pb
	lSpZ7BUWUYK8KNh953P+na2uYrGk7f2Hd7QVwq0khnE+oVHeOw4KsiQw
X-Gm-Gg: AZFdTZcTPmfRL7lT5GD5AXmNU0rMUxBl8gBA8dACBEPmSUH+DVgk7P5PKPSHKgDhK4H
	YpMe7bqFUY2AfO71NnxSMmXTp61y8XGXVwxKZU53xhD6gHq1BfrovDfWpTxsWnlyyU7Rok59a/+
	z1u+MVZi/wMm+CYysBixf87PCFY2CTTN2rn0szwFZVonwlpOEw0dulpf5dRuHHANtP2G1WAV2R7
	tTPuViBSEgaPx/Yk3XiQKpj8PuRaSwRYYX0wrKWhcdj5Ns6P5XT6g14ypr9xVI4Fmr0cRUgIJu0
	Yaaul0up1NyJTIJtpdTBZFxZAy64W43mtX1DynNGpU1oTC2ACgrbouG4GCDJxvobjV2X+xAbG5Z
	aDmpF+GdyHEOCrfh/0qeoIn32kAuDu1NmabG7a31y9lPW9ozr3DMa9XirARdCAmmtFDQRVIO3qK
	OdaFDSU5KvGPQ3lEZlSdNmpuGf6QOWjPLrd5MqZwRXMf+8D+7qoO+urxVL4arZx7A80ztT06Axd
	PG4bDFr+lTkPBQ8DKnuJAd3qHd+OIH1FjL6rjeo69JbOYq5UGq9cLXSBDcPs5srWbPgb2T735ix
	UsM1uMXsobuXR43HtKpGdxevbSbbv7wXK81aDiV8cAO6suOijKA5SdThDaM4Cn1YEIf9XEWzz4o
	6pH7YQlEYVWrgFgJ6oJy8Z+1/lICnZl1VjzdcCV4p62BjS9tF3rSzJrrJd2iWfom5fxE0jYAwTH
	+gaBLWTH8KA3jbPQ==
X-Received: by 2002:a05:6830:2302:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86684008460mr22631271a34.13.1798608180394;
        Tue, 29 Dec 2026 21:23:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:22:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/4] media: i2c: ov64a40: Disable runtime PM on probe errors
Date: Wed, 30 Dec 2026 05:22:44 +0000
Message-ID: <20261230052254.667640-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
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

When a step after pm_runtime_enable() fails, ov64a40_probe() returns with
runtime PM enabled and a usage reference held. The next probe then prints
"Unbalanced pm_runtime_enable!" and the sensor never suspends again.

Undo both before powering off the sensor.

Fixes: 03d93f8ed7e3 ("media: i2c: Add driver for OmniVision OV64A40")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/i2c/ov64a40.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov64a40.c b/drivers/media/i2c/ov64a40.c
index 6fa7070a969d..88b27c1a8dc0 100644
--- a/drivers/media/i2c/ov64a40.c
+++ b/drivers/media/i2c/ov64a40.c
@@ -3591,7 +3591,7 @@ static int ov64a40_probe(struct i2c_client *client)
 
 	ret = ov64a40_init_controls(ov64a40);
 	if (ret)
-		goto error_poweroff;
+		goto error_pm_disable;
 
 	/* Initialize subdev */
 	ov64a40->sd.internal_ops = &ov64a40_internal_ops;
@@ -3629,6 +3629,9 @@ error_media_entity:
 	media_entity_cleanup(&ov64a40->sd.entity);
 error_handler_free:
 	v4l2_ctrl_handler_free(ov64a40->sd.ctrl_handler);
+error_pm_disable:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_put_noidle(&client->dev);
 error_poweroff:
 	ov64a40_power_off(&client->dev);
 	pm_runtime_set_suspended(&client->dev);
-- 
2.56.1

