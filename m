Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317020;
	b=hg+M7TftR8JDTqO/zKmLWo8t90PSRSaetDaLJgYOYZudGutXsmN5A2wmiK8WDGoIMndq
	 6iDGOnD6cd0xDomBVR8MO7pztGdFr/DJZj6pni2ZARAZikiff6YVym4NfpqgzLINqZ4A/
	 o1TbQA40x7qcLvh/OjyuF/s86N5wZjS0YGR22ef8esNx4MHPYqULgPVXJKngPnox1H8QK
	 30DcAgufz62h2EaUlVqzX72aKAmVEUANspMhfe93rS41Udw8a1AUug66rzuqdP75OFpcv
	 xgywWxY1nVYmmSTKNCG0g5Mhv92lyZATXqEUfOLnP9wcu3agdSK1jGDGPPEWxuIB8iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
	b=flHMklOQB6e3wF8d/dmr7KZMMPDeBDVeh+0CMoNrzdRj8K9D4qTSnR12pXHewmjVO5Cj
	 it6qJVJQcMRUeuvle6dA/9SkhT7YbPMvizzsYXFvKEUsJrI5phrbfTQ4YpmS1JJtAxFQN
	 vsvniUy52Vjyg4U8/e5cmZL4Ghn57aVvc9cfhoZtKvg1wt6ZGfagE7CmgP3rv9eKiG05Y
	 mOUKf9ZI9sGrxbC30sg/v94+0wyXRsfnvHDJFznK+LgpbN9xjH1S4oG2fTYetwZmgNKr1
	 lD0TFtYuDP6190KUbcHBvJAZid9CxHEVagKOv3iG9qSWwcp1YFiOC0v/d/KW3sXVJ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qbb6246J;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BBC606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BBC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qbb6246J
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so53801f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317018; x=1796921818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
        b=Qbb6246JikI7pDW7ydDu6oFRRk5zBuxeoK0S0xOGyXocjZGprkF1Cv5O3EnZABdnNh
         ZOsHq5E2WBV96PJ1jGPoDo9hZwc0DoSs/pK84GPS/vaTFKtJi0JGT05V10czpherSzYK
         uALrzWSFPRR0GWloe0b3Qexo56s5AWAaIOTO+qepDCo/nvfgpBgWFVIQNedXVuv/zrVo
         7sb50jmH+iQ0ICTIuxOH0vfhbNJ/a9ImhG+wtCu43//kpBCqa2h7wHkI4m+OTgAYvggq
         MpSW04+opd64PueFBbjbUOIyJQoHWCn7j2s5LYf1gsOK/f5sfrIAuNYM6bIrScxOnN2m
         wQlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317018; x=1796921818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
        b=jxJDS2lAvGynivxlssaTQGHg7wGMOEUWUSfB0JcgkUqwWSrcNgJj90zMZyrwJtLHHG
         jAvp9UDK7lmti+y8B4UqgD+ounUsFQYSze1DA6CsWQfV199RfuGhc1SMVwT06DEA6Kga
         sUV5HfSM57Aszc21mhUlMpmQcXWuTkH60bSRqXbNjYWJ0G5gV8GX7r6rAva+JUqew1rF
         zEsmTvbF83qq135bbAcDUdygMvrjXzLx4ZBMroNvFc+XSiqnNFLhQ/Y3DAHqqTVQrtol
         L3a537+vsf5J/apGBtvRDYIAr1cZVJMcw2lSn6Ac8QH2NHSdbygJ9tkWuX3daGRzf4Sb
         N81w==
X-Forwarded-Encrypted: i=1; AL+hErH3IkdIn6+1qQQpjJeddQeNKPQFNrG4iry0ww76UtEv2slM+bZnVUwW17mAuyLtwMOdlK628O1oLK51b9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u0ikrCL7WMNPC+P2YYnXL9b9fFkMivqScqqvpivM4OsvlcjcL
	q8x5t5bweVC+zEBEn3WfTv0m4AN8DLprRkpSbp2KEi9kyuqM80woX4aV9neFu10W+J8=
X-Gm-Gg: AZFdTZf/jihdbU8nENyKl7/rbH4sodUZwnBUjKT985phqPH2tEegU9BSEFrejH4VsSn
	1ZBetzfrBjsqBMPHTX/3GO8MxyXKSXiU5F5epeActixVvr8zfZhYtzhpRV/y2IA6mn9vSv1HVaO
	zNJswtwvEc5c+uXsHh2NHNf6wMs64nUAtp8pTX+kpjUgj0rrppPP8V+pCX187YqGpllj2yOJS6g
	betDu8Ohzlrh0eD6foJqbidNkR5Lcjf98gqpGE+8pyWpslS4q5Jkwe1JuSNSlubfU+d7lxxYA4X
	ISFd/yo0nLWRLQfBnSnYEBi6UEvxUMSjeOk5KIIFYGAVHZaP8Xvo0jj/sZ7dMkdNlfwfvMa5hFb
	c2B39vRjB0I2C3v6Fny39Vd6emiYU5//p0kUBATk3eL+quVCagjQa1Q9jhNZhT+uKZoLoR/R76L
	5f/mBcmwBBDLuw9OAuiEv+Xr8C7zyYvOOPTxXadNghdBMnAP7YFoBAD27mqj12IobLSq0xBIOF7
	JGUUIWeZ0l07uPmywinrVGuXFhNLOIMMY/dQX3XsSgK1R27pxxRhU6WAkRYPS7jWCILgxQji7t/
	5C41DVMJy1gb6Xay2xG4QT0sSi5h1gl3m7Sw3lPDAU29H1VXKojUlJ9pocPioAP5Pzxyh3n/y2f
	UrC3HDC9f9FNfWadRrm8SrzlV543mx0GV
X-Received: by 2002:a05:600c:5306:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bb887c9af4mr801549625e9.4.1796317018597;
        Thu, 03 Dec 2026 08:56:58 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:58 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/4] iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET wait
Date: Thu,  3 Dec 2026 17:56:52 +0100
Message-ID: <20261203165654.54866-3-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

The 1 ms wait after a SET or RESET is tSR in the Operating Timing Diagram
section of both datasheets. Describe it where it is defined, with the
revision and page of each datasheet, in place of the comment at its use
that pointed at the datasheet without either.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index b651f01e1b5d..8142ba741ddc 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -63,6 +63,12 @@
 
 #define MMC5633_CTRL1_BW_MASK		GENMASK(1, 0)
 
+/*
+ * tSR, minimum time between SET or RESET and other operations, per
+ * Operating Timing Diagram section in
+ * - MMC5603NJ datasheet (Rev. B, page 15)
+ * - MMC5633NJL datasheet (Rev. A, page 23)
+ */
 #define MMC5633_WAIT_SET_RESET_US	(1 * USEC_PER_MSEC)
 
 #define MMC5633_HDR_CTRL0_MEAS_M	0x01
@@ -144,10 +150,6 @@ static int mmc5633_init(struct mmc5633_data *data)
 	if (ret)
 		return ret;
 
-	/*
-	 * Minimum time interval between SET or RESET to other operations is
-	 * 1ms according to Operating Timing Diagram in datasheet.
-	 */
 	fsleep(MMC5633_WAIT_SET_RESET_US);
 
 	ret = regmap_write(data->regmap, MMC5633_REG_CTRL0, MMC5633_CTRL0_RESET);
-- 
2.45.2

