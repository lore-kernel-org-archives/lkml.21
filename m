Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241126;
	b=s6uiFWUwErgKchLdE7ubHP7trYMEv7tUibzRX6ASaGCtYeSXNpKEPa5YCNjNY+WGyk1E
	 tec/TfJ1CB5PKJGgxB8oydVz4eg+qY1IeH4Lvg01S7WWKgVUmb3uUyPV4XqzG86uQ56+h
	 Z2NhbPOwK8aMOa28Fewemc30jU1Be8BjCBM30w2DnXxe0KJH+R5O0s7esRO3d6yT+TPCj
	 bIqkQ2+6B2YHAHJJio5jPegTXb0xP3CFEFOGb3oWAe0wrcNTH/Ss8vxZ0q08jH5MjFSdt
	 bNecDLEMXWRpNR/J6CSav3WJZQxmzx84cneEBsJmTIBt1wyvK90EGf4oaQ3eAyRA3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
	b=ekPTXl1G8Y14tlRyNFV1XKVOfhKaYqc0Pfis9IcVI3fV6vJpVFkf1B83vgCbv8gVGf71
	 QPDGcnGmoP0pRDGpvd8hjUUVW8EcfpuAeJ0jUoXtQE4YDhOujgV5eJH3ciQ4j1q4JBQTn
	 i3BOVXAyAIWfgKDC4/ZFKtLr75NnRSQBqmVrUXYPImhWYIcUETw4kSqG8YSIVtSAagbHl
	 syzzaNqrQtbe2Nq2cPd8/QGn9Tfl6Y0GbnOLdr2qRr2cipRn3GrcWSieI/v7I5J5Z5W69
	 qLYrxjeWX9u8M2SuiIeqWHQlRvHq+guvV25cvNLHp11KbrjOsO6gDVe4tNIPwngJHXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nadDUDH9;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB08606A329
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB08606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nadDUDH9
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1621236f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241124; x=1798845924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
        b=nadDUDH9WCKH4ZiyIJ3tn125VAEfqLPBnRig8Bz+RFS1j6RG8OwzyUxiQbsryoEvJ8
         LnUElB4eZRikiTVoWz4o4XLG7Izvx7M5YSVIz67TPgc9zJ0bP9fbr7sXUh/ARSrEJP8n
         xUj39Vk9XSQKUcdZCric0S/X482APmtSUn+9KdMyKym5+eJeCSXP3cdSCsyBvamR5mQB
         Z5wnmYWW/CHLXdQk5jXyOA63chpzG/EBtpXmjZFL/mRkzlQBeI9bjbNCdkpgE8aUuniO
         0MQx4MVULj0Vfrvkr06veguJcOqitBXJA1QKxaD/C/JLE0XQiA/7N/6v+kXc6pidY/zd
         x3Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241124; x=1798845924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
        b=mqcjci4kpzWEjBhjR8yr0578IcKoti5nGuIsAVMwU+nCYULFBQBRR2uPdadfNVJr6s
         WHCMPke/+9ENu7k4+3RFAxmdfmIiUyse3bQNpmpNimuheyrm66vdDRYQwu5VbO3l1uy5
         +5YaWGbXe/ngZgoS7VI80817u+cH2ShxN/2iDQctmlXc+IkPRqCMWXJlxtMqFQcYkm7b
         w7xZqvTFEOuJlGeERr07g2e2O/S4mhUEDJ0GbZx8PDR8W78r68YxgT/x1bDfAMKNkCw0
         jc29Php3R7SX9VRK9nYnWLgN1EY2oX7bR8EqbhLg2LiIJkpkdZY6wTi2rnIdCk2USWa0
         9G1w==
X-Forwarded-Encrypted: i=1; AL+hErGjciO2il15hrwaWS1hzZ8pxXwetBkZJGFfAVjoP06IpIGy/UjsPQgRk558CaTaPoxQA5rswpZATthlVJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7GXnOmhJifNm18o2NyNCRw7zPSjp8AOuaKSmh17O60prByDEJ
	lgGWtLHAaUe7B3UzRdAbzZVTFRb64yU9NF8Mw7D1k6jA0W8Xa3ZwKX4=
X-Gm-Gg: AZFdTZcBILE7atBXTqoKdUzQ9EDH/8dxKiyuDlvzvNm5OZGN62eOi3GelUuZjqZdfF9
	uygkXdUUKXO20voh8npEbHVOpCDyhvF1DTIkTYt4GpWN+eIgcb0UjjkdR8UhnjdPc2RexPbKN7P
	ihzTVCeNDJZ3Je6ETa5dTjBIk4NtE9ibIhtyfxIAZyOAmhiPJXbqe7xi2coUZmz4fR69ada526C
	Qn9l66e5WUW/bd2TeDCc6xsbpT008QuVRelvQzQeo6cA+ZV4yefqgOx++ELBKE0wLTgO4ASwTzq
	+pcTYgDuoW6/iiQJv2CQBUPaZyAUHW9LlHqqX26IwMnAftoZFoxKtQQxisnB4KBOtxbCaGsXn3C
	EOmCcA0UzNz3twLz0SUWrVosAdDUMTLhn1MFo6GMd4WfsacyugFcmMcaUDWGt8MuEF4SypBVzRu
	VrNo975p8aogP3klR12X5dxc916rjUzTq19oIccwl+k3S34DNvqxj5wrr0bxlCVg70iQjH2vXin
	Lyk+XaIwDJzMSe/qrBucAfMKDWfUWh5KiDeaRtJfzxzcrvXBFz0oL0FgLM8XtLT0unxRbtDzkv2
	IZviYydX9TWdgL/N5TcCtOjC2OasaOaqSknR+zZDV/NJemty6OFr6p6KD2u7723pac3lXwEeSFQ
	7+cG6Xr0sl7JiT9LZSA==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr22209005f8f.51.1798241123946;
        Fri, 25 Dec 2026 15:25:23 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:23 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 5/5] drm/msm/dp: synchronize HPD IRQ before runtime PM put in hpd_disable
Date: Sat, 26 Dec 2026 00:24:45 +0100
Message-ID: <20261225232445.23102-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_bridge_hpd_disable() drops its runtime PM reference via
pm_runtime_put_sync() while msm_dp_display_irq_thread() may still be
running. This can deadlock in two ways:

1. If the IRQ thread is inside msm_dp_bridge_hpd_notify() when
   msm_dp_bridge_hpd_disable() drops its reference, the IRQ thread's own
   pm_runtime_put_sync() becomes the last reference and runs
   msm_dp_pm_runtime_suspend() on the IRQ thread itself, hanging in
   disable_irq(dp->irq).
2. If msm_dp_bridge_hpd_disable() triggers msm_dp_pm_runtime_suspend()
   first, disable_irq(dp->irq) waits for the IRQ thread while the IRQ
   thread blocks in pm_runtime_resume_and_get().

Mask HPD interrupts (reading back REG_DP_DP_HPD_INT_MASK to flush the
posted write) and call synchronize_irq(dp->irq) in
msm_dp_bridge_hpd_disable() before disabling the HPD block and calling
pm_runtime_put_sync().

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 2 ++
 drivers/gpu/drm/msm/dp/dp_display.c | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 2c0bc719a221..0fde8bbef381 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -650,6 +650,8 @@ void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux)
 	reg &= ~DP_DP_HPD_INT_MASK;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_INT_MASK,
 		     reg & DP_DP_HPD_INT_MASK);
+	/* Flush posted write before callers synchronize_irq() */
+	msm_dp_read_aux(aux, REG_DP_DP_HPD_INT_MASK);
 }
 
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 84f65656adee..f0b8170bf17b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1751,6 +1751,7 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *bridge)
 	struct msm_dp_display_private *dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
 	msm_dp_aux_hpd_intr_disable(dp->aux);
+	synchronize_irq(dp->irq);
 	msm_dp_aux_hpd_disable(dp->aux);
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
-- 
2.50.1

