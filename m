Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630622;
	b=Ke3JRTYgCwWuPWqV5+AzSGvhn46KHID2sb5Pa73jrHtCt8L3bpkY/ym3+HIrmvAA8n03
	 HFQNgoWu58HgROocpgLWzSi26yppN2ibD94YrEp7aRyhRS4J+2uWY80T+X8VBvrclmV9X
	 +5fRiIu3FG4uBNiMB5Bee+uo3fXMG9ZZDCembt0z5rmwN8e25bIXeLmMMzinAN+zL7sqs
	 r6iBvGb6DATkPCLw7dkWhw750NSeHfUCIXIEZnV2xMStai0OnkQNdzwf1lhX1QXMqefdi
	 qgoy+vUWBxjKG6/B1TMQH9HrwoDA5WVZmIMp4Wf204fU5xQgr+ROfq4+XmoVgO4pb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
	b=10uxIHllpA8LlKlCmLu9PhTZVVsZc2d33PhJ6F4yqt0YXZqgpuL/7g++APBfX5j6UxFa
	 DkyDhZwr0bK3GJAl5L0V/2lgzYCs79h44avsv57WNAwR7Pr5/VSEf9/Ctrig8sXEG2aPn
	 JiAtfp/GGZtNV+LD6MU1PkGagKbTL5AqQh7PWNi1qEpa8nX+UTfACDRGpSKx7jHjtOGcQ
	 JiMMpY+S+tJf1/8qffdDQOEnOUxK6itkT2hciCkVxNJGxE/LLgwDuaYbTN2nerTNifnCd
	 zzhT9jUbYFwH/OGL7V4AmWPZZUg65Q6HH+x+smIHLkQB+JpHlrAaAVdofni4mt3t9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvPenVms;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD8260A260E
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD8260A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvPenVms
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4506642f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630621; x=1799235421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
        b=fvPenVmssbieKjcXv/fxVkDdMdOkGrVgNlKG01x4nzEVzH8j8bZ/NOGHsrWQCzYYqU
         Ck/VO9USljfKwlY/AWG07PEVPFktEguG5ZF7Vw6dqiKISD9dEPbO7e+0so5r+cuUzkD9
         VDauEEJhmzMEztG1kW8A+088TMesGRHw1NIdzfNHrdQ3Ec5n0P33i+L914/Smg/d5oZn
         uwMs0xjG7HGt2h0qUWrGSHdccRjWf2dVvnbMyOz47BrOccSRdttkBQKzrOzRq6m2ywV5
         wINlx4y8G7NwxJ724u9GS3t/qhMVl89R+itfoIMjehpiBANTvgVRIfhutL5npLT8PxLV
         jNPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630621; x=1799235421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U1aiW4CS2oUgBYZ7jhh5xhKf1hY4Awl9Uufz6+hvQU=;
        b=nE6UfGkgfAPoTUZffZn5v5NaIJSGfzvacAhOWsxusJ/fzqyr2mYQ5Q0IVQpti6t77k
         0OtFYiaxxQOFJZyG5xZhnc/izO6/AW4WgXg2MQcVi2jE1QhNZUFN8M1Gn8QMt5wxBM8v
         h2sg7MxnnVZmFd0fQn/RwmEJU3V/EN8pUs53d4b41OvId6q9fE+/bvh5RFOYM7e5cMJg
         9SRo61cJtsJM2lWDrYoA1emPXMvqtGd0YhBvIaz6UpUo3Twdk15964R8JUrjcATiAaIz
         REPW14EgJOQ5tgGQXej2FOixs3keOjiFtpoAAh1TbOt47BV+SOUB/rl6Ayfc2MyZlwZs
         pqhg==
X-Forwarded-Encrypted: i=1; AL+hErGYAud4AS3fMasYOSzps8LYvyb8P3oD0KNv4fQ7ikHMB4MCdCuoDt2aQ700IjLxFgWhREmT8xH4HgocSK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYvE6AkATMxNR8uGIhK9ddAeDbqD9vp+TMYhqga+lvjmfrLSJL
	VasUfKVHYPzj3defaB58vwQ1RPdD3VJUCoUF1jDFCzcGvIFkDhunttQOUiJDJw0Tnhc=
X-Gm-Gg: AZFdTZcGHq/YhrNVF/i+LS9rpJkVv4/bxmzO7fiLarZnwij0FZOKQzogb0Vqz+F2YTB
	d31n1cgh59RtyCgE+Fg1+q5rYd4DTLa8rhOkP3N0qQjuyiicX4OWJosRM0ou59lXHsyxt5qosEf
	uaoGVnPYBq8ob4QlawAw5YSVR2O+YQFv0y6nWKwf6WhpA7ITm62w5fWwNb6HeAgFCjOve4bAl1/
	yyJjj0hxj6YcKy0fcjsJ2fgNvkI30OamDu6PkNrZoxCFemhkKy7JN91oLceGiMC3tV7x8WrIfb1
	17TTwo9YWaoPgrzBm2i1a7WhYLVwdW17MeS8mTCTC7zLawwRTiAHyz/jMqL33TbNJz7ooCMISP9
	doojkSh+9xpvTvkk0XZ4RvQei78zLTjut7IKgRrH6bBXeVwdkI+BY/OmLWglswpltNCrh3bQohj
	GzO2+UjGNmlgeO7HUKgk7dhtDXAv0dzPeUnmFZYJch72WA9Cg0RtuqOTABn0eZ9HzbNAcrkEpGB
	14m9Kxric6fruI9j9EdKYk/gLCg/cRor8XoVdMDdmbDRh0Z+ifUVzaYLTtoB5PdjNYAn78vFL8R
	mhAcGnsVnEB4OiKFtQzy9yOYEZ4pn+asX2aM2MTnAbl+i3cRxEJhDQRtjvm07CCwx5f0KIpUsBU
	xrNH2PTdcI5pWqj8DBCEY9XhvOOIIBjjJuT+cXd7FUl0xtXIVvGY8
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr415829155e9.13.1798630620724;
        Wed, 30 Dec 2026 03:37:00 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:59 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 3/3] media: tc358743: Report the link frequency
Date: Wed, 30 Dec 2026 12:36:54 +0100
Message-ID: <20261230113654.1816893-4-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113654.1816893-1-b2rancourt@gmail.com>
References: <20261230113654.1816893-1-b2rancourt@gmail.com>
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

Receivers obtain the link frequency from v4l2_get_link_freq(). The
TC358743 driver provides neither the link_freq field of struct
v4l2_mbus_config nor the V4L2_CID_LINK_FREQ control, so receivers that
depend on it cannot start. With dw-mipi-csi2rx, VIDIOC_STREAMON fails with
-ENOENT.

The link frequency is not configurable by the user, so report it through
the .get_mbus_config() pad operation, as documented in
Documentation/driver-api/media/tx-rx.rst. Compute it from the PLL settings,
as done for the number of lanes.

Tested on an RK3566 with the dw-mipi-csi2rx and rkcif drivers.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/i2c/tc358743.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/i2c/tc358743.c b/drivers/media/i2c/tc358743.c
index 8c33212c0..bf63f752c 100644
--- a/drivers/media/i2c/tc358743.c
+++ b/drivers/media/i2c/tc358743.c
@@ -1777,6 +1777,8 @@ static int tc358743_get_mbus_config(struct v4l2_subdev *sd,
 	/* Support for non-continuous CSI-2 clock is missing in the driver */
 	cfg->bus.mipi_csi2.flags = 0;
 	cfg->bus.mipi_csi2.num_data_lanes = state->csi_lanes_in_use;
+	cfg->link_freq = state->pdata.refclk_hz / state->pdata.pll_prd *
+			 state->pdata.pll_fbd / 2;
 
 	return 0;
 }
-- 
2.98.0

