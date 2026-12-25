Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184894;
	b=nYHjgRw+aa6zhFO0LLXTWOK0tyyW1mOoil0Pwh38zUclGoiEZA9kdXq/2nHCmmEs2e4A
	 wVit0KhQblg9bkgQU2z7NWFd1v6MPTGvM11ZzYQzJn/Pfr6VRt1eGDM4UifTz7V/qaMH6
	 dNvmczr8xOM3E11Dg2O5oslf0TL4Cz8jwgMgRQ+8UGjMt6v1SWoahNrIiCcU9/OvRcVRD
	 8JWruUi3j1JFU66ZmcDouRdg30dCSOZ6Sjg3USIK7IcMqcxSesf7M6Imw4hVyZHdzbn6G
	 DKLpf+wgfDjbRIIYsKb01nMOFY61WpBUI9WOtcr2ZN9VT4O35O8u/G+FMmguY//+/Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
	b=sYW+BW9WnU0wSAuHWm8hoJ8aL1jJiFBExw/K8xeaoEBlaTxvz+7dHQsVKLkd82aduQ5M
	 hHx46Pj1xhK9y58I4Zv1rGNAnOuvVIqoqUPs2dmpCw5+M7qrVFFmC+udjQy6ayzKko256
	 CndiWQmJF7U0W8CZHtop/HGUCbYwYHoN6zfNmP02tf2wAiGjEERaZEhSRvGSF/lxt+nTK
	 E8gSnDALdV9TiBC84vB+PjdqNCWpJOSurqy+8oV/YgNWqai9ccESsEoCShDEHTFzQnveh
	 PHQwdOyl3fcY14xIAyIMurp1kU01HpCEzZbL8Ni5GJoZPr1jxVHdi9Q3isoxkrMEZtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCUwkbdK;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8C6606A327
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCUwkbdK
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4289935eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184893; x=1798789693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
        b=VCUwkbdK+oobRll8Q37oDMgksUkLBPTMjvr75AT3sV4lYERBZQP1LXRNzXEvS9Qzaq
         N0XBYtzcVp5tfBecUetUzTsHrLHa7Vbc3PNG5of2XzzoUu3FB7kpQMsEU8EQuchu/IQD
         PNsjZZQtzObL8/kFM2tkM/JMJ2T1gm1E5MFbWoPksm0qkYD7VAdWCszdOzO+Ozbooz21
         lZHkQl6HIEn9US6JihWGJ0xxd01RLnnfnkcSFJrTxdl3SMzN3pi8FXQULwrtm5ud54yI
         WscQ7hNr5q3ZyGzo7xnc98VkOJZ+6hJOkgVeG5ExxKVKYhD4s/05RZuDym1L0XiiP84O
         qdAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184893; x=1798789693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
        b=IFfavGWyxeliHrWid9oisuoF5pOz1ORaPZcZXzyWDF8ZXxLYrQ3Nkf/bIhoKh1Y5Pu
         FNj+nS3DSkhJ4BL1crOhZaEgN6r2nClCrqs4iwpPcqExV/Mt0YIHftzWIRfv2+YoNRTG
         vs5g+u6cta68UuPzur3ABOxE9Z+uRn2RAQlHvn1pOXZjn+MiroSgDOhvty9MdJUg1mxU
         1f9bi9Q7D3Y8XJtf+DXXbcYtoZuqvrhYHzyLnQWrOaFDtLcRsRYMNDCdeYIWWAo2xXKT
         IFyrpe31Z+DUJKBgCx1eJ9T+PlvsmCiSpyBWRbKuTuCqW7epD3QsYBtnEvzsJ0wpJY9D
         an/A==
X-Forwarded-Encrypted: i=1; AL+hErHdRArupgCt9vcLi++8wZqpaVSZDkst1yftsDBQyEAtVp07llM5ZaTwMasxJZjdspzOIQZcv+W1qRTdxmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD8twLcJeln8/ow1nDmXQjT/BJtxY2EdNLhDW57Sk1OaUQWVUV
	GCU+r1ZvbkZbelxnB+hyVUB/iDOCn8GN2zUYuO/ge82vvKDzZZDL8DBo
X-Gm-Gg: AZFdTZfpD7gBzM67R5fBO9PyvC2FHGUkmdmnNume3kkobt1HPp6tqHKPhHYho3p51Nk
	Zr+NEC7+SjpVSuVaqpTYVvkBN86R9RmiTWyBMqyGflZ8gfSLhRX90b17vCKsToN2L77Yz41bKlV
	PNTy/dFyOb7MkaEyMV8RaQ2vcvdOZqNNTA1cZVICpMeMRZ//jIx0mEYgEhbGLU9lq6Oo2EFd9qV
	iD+f1eJ4DC9lpqzV7p0t2v2wm5JzyihER36L9F9xlrnBXr2fnFn/uQtin1lpnZbuOpxK4df1BLG
	8HndD09bkIlN/mOYmpuL9L7hDlD0NCiwd1ewmmWbx3R3mjwEGcwtnYHgN3q+7pjqJxz0H14AgJ9
	S44oRJ2ieHbxHWzPv4J6+XrY94Ca92DQx9l69ld674OJ9v9jtVbbU3jR8r07MeGkt6YMN4x3bW2
	DxSE3R28GrXBu3M5OcCTX5jgqetnOBxKg6eMHAGgXnAhNZczTCiORj2jodCEj9NvMkz7xB/IWoK
	GXwPjyiBjlNR6IHlZWgGgt2kAb9sFJjNzakCBnt6YHB0d/oAuLiO5ngTBOVu8LKHBIAx7ILxFxl
	hYZDUXn+2VgKF8YpXNtkTp7EEquy9Q/6DGllVqcsG2FtnQ==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr14592538eec.8.1798184892673;
        Thu, 24 Dec 2026 23:48:12 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:12 -0800 (PST)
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
Subject: [PATCH 4/7] media: sun8i-a83t-mipi-csi2: power off on remove
Date: Fri, 25 Dec 2026 14:47:46 +0700
Message-Id: <20261225074749.299670-5-congnt264@gmail.com>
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

sun8i_a83t_mipi_csi2_resources_cleanup(), used by remove(), disables
runtime PM without powering the controller off if it is still runtime
active. pm_runtime_disable() does not invoke the runtime suspend
callback, so the module clock enabled and the reset deasserted in
sun8i_a83t_mipi_csi2_resume() can stay that way after the driver is
removed.

If the device is not already runtime suspended, call
sun8i_a83t_mipi_csi2_suspend() and mark the runtime PM state as
suspended.

Fixes: 576d196c522b ("media: sunxi: Add support for the A83T MIPI CSI-2 controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
index 46604dcc8dcc..8915cf4050aa 100644
--- a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
+++ b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
@@ -773,6 +773,12 @@ static void
 sun8i_a83t_mipi_csi2_resources_cleanup(struct sun8i_a83t_mipi_csi2_device *csi2_dev)
 {
 	pm_runtime_disable(csi2_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi2_dev->dev)) {
+		sun8i_a83t_mipi_csi2_suspend(csi2_dev->dev);
+		pm_runtime_set_suspended(csi2_dev->dev);
+	}
+
 	phy_exit(csi2_dev->dphy);
 	clk_rate_exclusive_put(csi2_dev->clock_mod);
 }
-- 
2.25.1

