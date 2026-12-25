Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184891;
	b=xvAPqCqrQHOXBFmYotU4kPdSWLmkncmV+LiiaVxez1l7qcACcFOk48C3L4aVmlGBThW2
	 u92SM7p/H20TytRdXUn9SiNoPgsK7Mg89gk6845iF4PtAf4Upr0h7s0nBM6YyNGbQpFA7
	 Lt3EWiIp7sRwYZg+C/8SMybV9T5a29exF6xAi7tRmVdmtkepujn5dAQW3sN5pIUMzXbzj
	 anWd4lBh/51/6ebcgJqwak6kOnrvGju9IaNCXfO8Fpw2AVsBVtOufDrkw6AJMg7v/dpsC
	 wqweIrdpL4uwiAQYDRaZ3CzXpMcrm6tx3dbZ/uBspMs3ldv2ec6xIh++cqrHxaX4rDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
	b=gcDS6aeYG0nI51Ppd6sRqFONsUjCG5DsdJZIeZAo8GjdRlgReAIhniQxzzOAG5ZMr/Se
	 8y43eJLR0zDf5xoL/6ZW8I/cFlTXbbuob2n+byR4WmS9Yl/0BB6OU0CoMy3Mvf71DIlSm
	 vlJu4aHeZoAmkCOSQTggcGVlBAH72I+nSsVV8f9fJ/DLwWrCvAMxAfLGSabtbBYsRnJYb
	 5jDO6lVRHaYpdslQwPic9Ts69h/HpNjTcAsGmFQ5TPsBwzv6aPlCBxIW5sMNmXJWo4x56
	 QNZQ4Rx8+3AgY051ksmGZ2ltV8Z6KdrJ/4DJOMUkjpk/NOmUJFNAQ/K8HTzHJ2D+tEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YjE/ehhG";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC67A606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC67A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YjE/ehhG
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1c00498b978so1942447c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184889; x=1798789689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
        b=YjE/ehhGEuxTeCqO9qoM9+kuCDx9qhNM4TRCxC4o8z+ZBvC9K27N/ih8l51PcSwwW6
         o2vneRxT13kUbA1SWvuCJdW1DgsdTPOMsE+aqPaXW51nV5VF5E24a1MMAfsbkyMF5ofn
         SPUkpLn4i5AVXRKb+KND25XkKVoMUWvkhmhijeClRSgt1mCkl3Bu3co/8Mn9K2XftohX
         h80jSqrPqRCPPU6YTsdRwV5r3dCXhnYwHic0S8Kof6lxnEz3Xqw9IQ5RtaOPmuIdRpKq
         ztlMuSyriVNSqOD8Rj0E2NcF+wJVb6/3Ipez+aVU7RUSlKUZ3iyoEY3NAnb6xfpGH3zA
         yQ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184889; x=1798789689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
        b=wgBSM/Tp1hPsXxrEiyUpSzeaJw0E5/5Tl1OBzHjq5UuNV8TOB15HvDgsOxkuMIonNx
         qcGND5b7102b4D9x1SBDHD70378cc3ffcFyoEXcr1gk81DYwT4ilhEqXFu0hUQhDeNjI
         9KPWF5YYRkhCErIRikGh+n58z9JPIoLYMUVpPaMH7QruQmNPDN8hJ0Sw+lGOP+uiZRJm
         psG+JxPwhjLklU19KqWxF9McusyJ37KZCw4a6RRObXfN3b5amrIZQQcEeDbZJhdQJcbH
         RA3Y6WDF7EDdg7GNQ0FDJ7rg0AOTdgHSBho4pbzvIsLcjZCG5BMzLEpNYK2/HTSOyYFm
         3M8A==
X-Forwarded-Encrypted: i=1; AL+hErHJRLDTNTNgi3BXoFp5jv0x6QTNa3VCtdmlPh1jKSy9vMtFOaC5mdY0xDAdVWCvki9KpCxxFu9NTldRkEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEPfVMtGkyLKw0FGvCokBeggP1zEryMxNcAkI0blBS/QL5+mC9
	uVmOJptMpUyJu+SWw0jypwvJrFfNumwslltfNOUyoG3kz84RF82KPM6R
X-Gm-Gg: AZFdTZcsAoC538LeLVlynxLq3FoCVz+AmbvxS1AiKonccIzvMKz9UXSVuAnmZ1KYY61
	2MqAAd9+JtfWMyE6BDUREYk4YUziVH1mNa2pLtHLlMO6ocNJfAo2C6DIBybLFP8EdlKGAPAvkGI
	7l+XgXVMvV2YB57iVtAZ+NIDqmEeNc/XI4cEAHfZemm2rKprdBLeJc7FpLabogRPzQpjGNh7Jxv
	JzFU3IVlWIOTV8XPZ8SVtufxrk+aZuDea6XKHCAWvIdHejiGP6/JG0bIMZCxrqgHXRK240XpR4x
	1K5x6/h5jiC16ouRAAg6nnu/1bG3a9bzui0rjfRkP4lTpm2hRGHf6d4222B12duGazKgawUdzzD
	GRjJQNhz3AgHwJn51NAbTfyzfqznuJe0ARerlSt8MFPDW7KHXeS6APUxfMm8alXxeuwiObMiv4i
	fW7LSWjJ2i9D8MgyySg30rHtehOS7QymR0s/BvFPHMpcR/n5rUl50FpWiyEv3uZIzMF73REJHqe
	vByxBSTYkZqvmTGvOh31tqtiokc5UDdMNryKgFBO/yk7/RyP6mOSrM4jE/zu6xATpD/y7/q+bTM
	bLdbto/oV0qrL7BXSJPBX7coYLFO+LXpxeNlIdh4Ux87DQ==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr17292344eec.3.1798184888922;
        Thu, 24 Dec 2026 23:48:08 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:08 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/7] media: sun6i-mipi-csi2: power off on remove
Date: Fri, 25 Dec 2026 14:47:45 +0700
Message-Id: <20261225074749.299670-4-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

sun6i_mipi_csi2_resources_cleanup(), used by remove(), disables runtime
PM without powering the controller off if it is still runtime active.
pm_runtime_disable() does not invoke the runtime suspend callback, so
the module clock enabled and the reset deasserted in
sun6i_mipi_csi2_resume() can stay that way after the driver is removed.

If the device is not already runtime suspended, call
sun6i_mipi_csi2_suspend() and mark the runtime PM state as suspended.

Fixes: af54b4f4c17f ("media: sunxi: Add support for the A31 MIPI CSI-2 controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c b/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
index dcc8c7eadf9a..ae71aad8bfec 100644
--- a/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
+++ b/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
@@ -707,6 +707,12 @@ static void
 sun6i_mipi_csi2_resources_cleanup(struct sun6i_mipi_csi2_device *csi2_dev)
 {
 	pm_runtime_disable(csi2_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi2_dev->dev)) {
+		sun6i_mipi_csi2_suspend(csi2_dev->dev);
+		pm_runtime_set_suspended(csi2_dev->dev);
+	}
+
 	phy_exit(csi2_dev->dphy);
 	clk_rate_exclusive_put(csi2_dev->clock_mod);
 }
-- 
2.25.1

