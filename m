Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557565;
	b=hiKuVvD0NX0QYYVdnc+dMTsm49JuN2oG5s6eLbtCT1++qwi0wG8ZqEDJ8fLEvF0/tKbR
	 TOWjun65xN/gdZ9/4AlPJspyWQ0w7fzhNWrHZZ08OR9G6iMxA3wag5XIwI7gBhmI40z5l
	 zarx/OizLkzsP+kda1nBDAU1dp37RGGdGiaM0EkLDRj2edgJFEcCvvRS5H8/TZJ4R/yP/
	 8Ps10YKYh0RzVVHUpLf64oozQX7wAwFJLgxoj2jStQN2HyQf2WlF5d1P9h5SU1BpyjVp1
	 ozTPGvOLrf5uQPwssTV1Obnd48cXk9JcdzFRKpuYRo21g+HCgBBP7hGAuz+Es0jSthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F4pyE9bZpcJNM0LDmbyH0T/v9S1MvLAAsvy/Oz5Ttyg=;
	b=h27bzxLwXM5MaTIh6oHa0gNy8crUfatpCKcXLR1UK+pj7j+TawokjwmcsM/IGRCPGfEC
	 Utj5MJzZRgg9JdDa9k/HhDqeggDGw2oA8rv/j9a/O8tDO97vExbB0xGbWXgpWqXjT49n/
	 DkGHmpKfi0y2Z8RrovEZsTUJQ8LyHJ4dQ/Xrfqkq0H2R1uAqyxCSPJe0WXK0Yg+2esJks
	 d56usA0GOx9ZhKximJq0Mad8Q0MBalwdcaNeGlPAk180uh/rTY6hSe9XOpLZSdOEQJI+U
	 LSsLeZctlRR1Zs24vFxeykl6+1i7OAkyYjmk26yrZ9mPPeqcjF0Yd7PNXNAhiPkr8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYaV8xhW;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96E1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYaV8xhW
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f71743cfafso37022765ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557564; x=1799162364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F4pyE9bZpcJNM0LDmbyH0T/v9S1MvLAAsvy/Oz5Ttyg=;
        b=PYaV8xhWSfrLXmAYGxAMAbFCiDVnIy1IlbovTeRj+PWToh+b1DqVZo5BsdBViG7pAa
         fspkaO48dRrphwaZzFY4jfYi8iJ7vbLNUSOMHxq03ef0jByhi/ve8t1IdKaPXOQHSboR
         qoGneTebRaCKBMjtwShguAM2CvnceADtI+ZFrnv8GxdEk9tF4+PY53wNh9FM6mSG5S3E
         lolNhaniHEO5dOB0Il0w5PAQkevhY5Njhuq39MshbRIKODBxBvS/cRtmdbgp0Ja6KDmT
         xoUjudRL6xaBt2AgrgYllgGU27U9oIZ3rRLjh3DSe4KS9oB/Ja3rXKW2PsqPFl5t047S
         nUeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557564; x=1799162364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F4pyE9bZpcJNM0LDmbyH0T/v9S1MvLAAsvy/Oz5Ttyg=;
        b=C2rMoiNIKnDIJNBIR+8qjUJQhiJWuytcFnfbEJ3zY18FAMIlZYK64zajkWqod0ea05
         lGr4l9Qi5STu+Q6fw8+W+gabAlJpm4rTX/TuiE2DTo5/GwkqMmbW6gB4jEsX3PXfM5Xy
         /jhtyfDetV9pvc6VjYFFneHD94DrS6gyhtohqMYj5Ge0a/EkmBS/bwPFw9zj/bwjzXCX
         o2+Bf6IclcZD1D7w233o5OD4JrsYdlrSo3ZRfsY1ChKiQrn8AlaD1aEEJaZuWSh2G4UC
         luJuaGPzXhHJKmzahxtb8pIPT/DEObAnUiyr/IinxuxO+SVlalMG6Z+rrdovEMaZ2ovr
         BCXg==
X-Forwarded-Encrypted: i=1; AL+hErE4ZlDTc5rlun6PHt+Dl6NdpSmzgk340m1s8Zq6lcJMknUPRjGr/SLqdlsOLrvFkXIZ58nYLdD5J/Q4Kvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjGnHMVHXtjLWiBfyoM2ARu7rsfv2j020teUI2F114A4Aiqgrt
	RoYrgIU6isib+SDdAzHZJHp5usvyRPMtaOa/hKVQUpXjN0UXzu0qp8bZ
X-Gm-Gg: AZFdTZdRI/8ugCHkdc7Z2MoyOG0ucWyhBIWji1UKMVzSdvLuck8VzqGyCm/HwiIW7xw
	Cu9jmB8mZd7HhUnTaVBIwuLCC+C8PNy+Xa4I0fF7WSA66e/IJoXt7a08nE05KNwddGL28tt2SKW
	7c0fSHRh1XECGw7S5KBsIexdGSCJ4svnvPfgAjfHikMl/dmkq9m9qYgAA+jQJXMTm5M/1z8SHZF
	r9mUuypB3ipnABLv/MWokIDvZbAqW90/YUxv43E64Ou95jxKsveqTVylr3ujK6FkioOlniEus8z
	LpMHeGy0jV2XHd5OPyVpGt+WusKebEnOtGP6EpjoEM//7L9gg+Or4FMHURJuf/vohwxnq8A5x1p
	QwWCl+OGl+kBCRie3Tu2MpKsKrvBfQ4BTFM3MgSq/Segbdgj9xdBtKyqcygXCmi5/KtNmWHeMX3
	EIY49KiQLt3Avxzcc0RxFa1T8MsRZWQk0qbTtmpQNaUhGav6H36UkyIqiZtb0QdCVY7k1G0A9Dj
	dkdO4S/tWnVbaKI2kZJ8iby/glXuG0OMQHgn7TfUHJMPb/nb3Y0Fx3cCRWpxBL5GInDVpv8aJ3v
	WmSY+gmZOm0gh8xn8fQODS8H92CJWE8oPTM6xtqbTl/WRg==
X-Received: by 2002:a17:903:284:b0:2f7:458b:f3b0 with SMTP id d9443c01a7336-2f77230ef68mr201891265ad.59.1798557564207;
        Tue, 29 Dec 2026 07:19:24 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm75968145ad.23.2026.12.29.07.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:19:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: microchip-isc: fix error path on v4l2_device_register() failure
Date: Tue, 29 Dec 2026 22:19:18 +0700
Message-Id: <20261229151918.1552988-1-congnt264@gmail.com>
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

In microchip_isc_probe(), when v4l2_device_register() fails, the error
path jumps to unprepare_clk instead of unprepare_hclk. At that point,
ispck has not been enabled, runtime PM has not been enabled, the media
controller and subdevs have not been initialized, and v4l2_dev has not
been registered.

Jump to unprepare_hclk instead so only hclock and the ISC clock setup
are undone.

Fixes: 91b4e487b0c6 ("media: microchip: add ISC driver as Microchip ISC")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/microchip/microchip-sama5d2-isc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
index 5e41eee45dbd..dfd53a158beb 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -520,7 +520,7 @@ static int microchip_isc_probe(struct platform_device *pdev)
 	ret = v4l2_device_register(dev, &isc->v4l2_dev);
 	if (ret) {
 		dev_err(dev, "unable to register v4l2 device.\n");
-		goto unprepare_clk;
+		goto unprepare_hclk;
 	}
 
 	ret = isc_parse_dt(dev, isc);
-- 
2.25.1

