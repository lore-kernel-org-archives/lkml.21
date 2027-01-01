Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840823;
	b=CCeLiR48qILFq1b8XGjuA8FDzAKjNYUuA4ItIX/NZ6i6Szq3CzKtg66yl3T+7e89sj6z
	 ARwjcRFbzTwanFrx9oaYaWR1cGcD6QgMO16eh7TtPFWmznKh/xlcTp/W+cEhZTn4ZaHyB
	 cFZYHKxNUZLGXy9MwhKZjRJsX0rY+rljSb+K9BT5blG+tMpej8G+QMSzPLrd+zDdUhRap
	 up8YB1itI53zbzmeU6WEs0Uz7cyBAajs0EMxbMSSLN7AUMLGHpWRm/1uF0I/2IfxnpGkx
	 ZySxn2gECBfwQ+TEfyg0qa29kc0bDOJUpIQ+OBp3vSHF1+J8zddKF6wWawu618aZ4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
	b=VxrrwFOTS3oIsJJtqKsG0xgQoIfa1EDkqbNe6h7wmAgUyvOi8vohtGaCK6s8aFLO/uQS
	 U1dOVsEmT2+Kj4q4PIi9bq7BkXJqB2Lu6jnM+syAaWqUSKhlXeLf9oK522sdwA9fGvwOX
	 nj5+K1jpugtCMz4oPqJa93tXNJHYEpHYaICHC54GMjnPUNLeHBgBdRR2NKMzJBSQbI2s/
	 PN4lB5uv6nbqRwSH5MyWx8cBDLSQCitTFN7xeMv4qPpWdJ9u4LG+O5opJTQP6PFDf6Qiv
	 8CNEkZCDrtmg173ti/E4G2shZ8IKxbUlCRmcz9ICXaKtluQylN98z32b6kfGKkEtrkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppaIp5xn;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03651606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 22:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03651606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppaIp5xn
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so5753472f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 14:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840821; x=1799445621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
        b=ppaIp5xnmCzu11rZzcOqy0qWULVzVJ/9o6snIUHXELq4Luj+W5vofDbJGEJlS28w/O
         elXqPbzVFXhNvGAQQPIONy7MXEwlNn+/Hg3FVKP1wJds52btWkSmOTR+68sgisfyOaT7
         eSv3Fs4tM6zymff3kwd/T5Reh/h5cd80Hyevm1pnMh+n4yksVqz+B0TG+8iA7ozHis/A
         500+pJvmcO8604RYhfkHBBA7V+TjXF4kOm46Snyyiswh86p+uYeCiHba92ySxSMJi/KC
         m1H3C11n1Og5QZ16yGWEGQ9FqCUxbxdLKnOXVxj+kGpYNqbwMRZ5JkwnN3XTsTZJdTRu
         OYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840821; x=1799445621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
        b=Q7NHBsESxu93bishrP20SRBYb+Utt3cWa0GHI73ZFZCBVlePr9eQOAqSQhNZw1FeKG
         kZ1LTGiuBA0JcebyFWr0B0/Li6LRXncz2EO0pS7YfKXbCzSAOY49SAPwB34pAvm6jWlM
         ni/6dNe+mwocCK1JBIz6rpBHeR1Rhp+QTPrEWLru9MgMPAJhpFilama7i8Mr5PwCEJGZ
         W4eN4neeSB6iPGdmIAl5Z/QVIqOilKBHNp/PhyhLw2F2LJ0b4GQPTHd2xszEWvGpFs5b
         I/AmRuGJVT4sniaEE17O+OJvhki67Bq3z6D6uYphxCxi1e7dcSpStPHPvdLChTzKv6K2
         y/Cg==
X-Forwarded-Encrypted: i=1; AL+hErHM9+EpBZup4dc0AIqPXlxmsl+aA2+E/TFSGtbGbZl6kfV7ivnEj3LdaF6KTh8mqgTtW3yQk49301UKhzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP/Y8wQw6tBPYWeseqwm1tgnRHRfSuM7SkyxYT1JY61iyEA2nQ
	Pwi7JTeFLa3NO8OM3b3CtFda9QJwlnpqJ+0QHjN5539ifnlIw3wvhfiaV2YANoWo
X-Gm-Gg: AZFdTZdmWiXPnnt35vp9Pyym0wyLUzUufCIDhpufYtsRWugtqmL+3sD5EqBoD9S5y3t
	rHANdU92jiqLVbM27MPKwOAycZG7r5UTJW/8ybImWrBMC8wppTZkaEuRruvVc0y67VQWn3JD4Pw
	ZTcLti14dSJqbMmuDBZLz/Nfqg1h/PbVPXA0kqQblowwE1k+P9vEM3o+BNr0g9L/VN2KXtHKixp
	Ot+JvrK4p+pJ1xQTa+AaQMQI9VqiOsD0FEwkL+JLDdX01oB+osUk2+wFszRg6YuCa+acgklewJB
	KHLSOWBVXZuNdi0r2MU5lmP6RPpgDT1ctQ/UxoZYXZq9pcQajfMRJ1Dy3IayF4nZ/9zvqFl8hE9
	CuvtU+05R1lo4V89uurU6Si444pFTLPsJPHdF0GuGZdxSpwjPCO1T1CY9jNqJtOksQy0hqXNJNW
	sonnjWLcboh/xGmslhWnMrh6kheLkWU/oT0foacbIEj6SgAB7q9TwFRHMireDbVkxMh0d6FSaye
	u30GnjgofgA8JMuNnhDHT1jMmNG7M402jbi0VK/osItEnwY4lGB8wH3MtTwhDW/f8sdMY9k+vhv
	c9K0jYiHTBMEHuBuGx1B3f+XHKV50/Q90cqb/iYUv2p2Zp/eBWXSn8kAf7U113oVLVWgbx4U3g=
	=
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr423822515e9.2.1798840821340;
        Fri, 01 Jan 2027 14:00:21 -0800 (PST)
Received: from localhost.localdomain ([89.16.219.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm697769305e9.3.2027.01.01.14.00.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 14:00:20 -0800 (PST)
From: Stefan Dej <meteyou@gmail.com>
To: linux-media@vger.kernel.org
Cc: dave.stevenson@raspberrypi.com,
	jacopo@jmondi.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	jai.luthra@ideasonboard.com,
	hverkuil+cisco@kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Dej <meteyou@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: i2c: ov5647: Reset HBLANK on mode change
Date: Fri,  1 Jan 2027 22:59:39 +0100
Message-ID: <20270101215939.11543-1-meteyou@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ov5647_set_pad_fmt() updates the range and the default of the HBLANK
control for the new mode, but not its value. As long as the old value
is inside the new range, it stays active. The lines are then longer
than the mode needs and the frame rate is too low.

Set HBLANK to the default of the new mode, as is already done for
VBLANK.

Measured on a BIGTREETECH Pi 2 (RK3566) with kernel 7.4, each mode set
after 640x480:

  Mode        before      after
  1296x972    24.2 fps    32.0 fps
  1920x1080   25.0 fps    32.4 fps
  2592x1944   11.7 fps    15.6 fps

The bug was found while testing the camera with the help of an AI
coding assistant (Claude). It also wrote the fix and a draft of this
changelog. The measurements were made on real hardware.

Fixes: 87b2b6cef208 ("media: i2c: ov5647: Add control of V4L2_CID_HBLANK")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Dej <meteyou@gmail.com>
---
 drivers/media/i2c/ov5647.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/ov5647.c b/drivers/media/i2c/ov5647.c
index e1120ca688..998a36133d 100644
--- a/drivers/media/i2c/ov5647.c
+++ b/drivers/media/i2c/ov5647.c
@@ -814,6 +814,7 @@ static int ov5647_set_pad_fmt(struct v4l2_subdev *sd,
 		__v4l2_ctrl_modify_range(sensor->hblank, hblank,
 					 OV5647_HTS_MAX - mode->format.width, 1,
 					 hblank);
+		__v4l2_ctrl_s_ctrl(sensor->hblank, hblank);
 
 		vblank = mode->vts - mode->format.height;
 		__v4l2_ctrl_modify_range(sensor->vblank, OV5647_VBLANK_MIN,

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0

