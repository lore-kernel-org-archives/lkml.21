Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099983;
	b=qoUHLHRBGB+5H0+dO4WSHNfOIyhOWRa0tmjwLC3EIdRSbaE28Uws0OYmDdyq64ZhmZLo
	 6xOJT29M9g9ff8OwV9yhuFUVnRtmFTxMZoH3XGUgPrl1u0qlxAKtiC2RCvdPC/U+0P/xM
	 qW0qAAf+PXMi9xOFsQdGKjyl68kR3qybByX+DBYOioEsrD9ZsHrM3Geh08JtO+6mieQjM
	 7eNO9CeblVg5whZyx5A3QIYtqts8WtbCuB8r+A/JaoZL0NRC4lrCR4Oei45rzHgptqhvL
	 /JfkkoegkDafHCdksAZWttQpENK0WCp/hO1cBBWiX4rCU+ycIAviYKSSYhXg8Me01eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099983;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PqPd576Qtkc+r/vOAZ/DXGefs++miaZ9L0FbHvFVyq4=;
	b=QV0APmoyOlM3hMVRUlwJRmQfiI8bO0WQFUddjG4uyH++zS3t1J1z0SJl9qyrgRs2OVYc
	 BYUfQ/lRFtR1B7IVLZBICAjhBJqrvKD31uhNmHoFOI+Y9q/JBjJBK32/RpeFzjqlLnJvV
	 tevSEi6eTwWkirzE79tNgq8gxhfs/E+RekW/HZI8LqP+wFjuoGqhJp/7+my99dpmljqIK
	 lNFY146/0fIiWGNMkkPWM0z+0PUCDh3joHS6CD1lpOkXmK7CYxAOohqxJftnkN7WAPLp1
	 /8tT1TMAGIvrkzNlmsLvSweVWKlU2Tv9hPdMhW44rqKiSuQKmKEKedo3x5f7YfrWAQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SsDtLqZd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DE060A2616;
	Sat, 12 Dec 2026 18:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37DE060A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SsDtLqZd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=qRaSNtlMAKRB5iByqjyCm1rQISmc5ICrbn+Rjx9G/Zo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SsDtLqZdYMrzVHNs6krWLrs3acqBRmEt5Xp9zk13sPqluR7vE9SmQr1cerTErsx+6
	 aJRZvdlf+l28E1K9bHzA7Yk6//40uORz4eqEFVKYiuCugGHgmg/RBPUNdhtAtvDj4N
	 /m7ojn2VCYklOxjbm+41xUqGxgYZ8pVSrcH4ZJQXlS1ghrAUzp9m3sm404vbr6uQJV
	 NMPI3hMvM50IgRFUZgV5DP+3WPgfBGhdFg4GfVyQfQfmqfv5d9UPdD3D092nrueUSN
	 sTtcPcKlNbRtZeaK5rB40w34JMs197T0SbaYAIgkKFFgA/yN+FOwS98Ojr7eRGOPl+
	 Vlv/MPFrA9WZw==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1923917E3CA4;
	Sat, 12 Dec 2026 19:26:10 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 337DF480064; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:02 +0100
Subject: [PATCH v13 15/23] drm/rockchip: dw_dp: Add runtime PM support
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-15-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=qRaSNtlMAKRB5iByqjyCm1rQISmc5ICrbn+Rjx9G/Zo=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcBLvteoY+dphd4t+c8L+fNl7KthDMH0k
 p3sVhRVLJ3k+IkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaJWkP/2lw+RtceRq+HF/JaS/FTZQjUGcEP8bocj1j4FE4C9WQXMeLojniNiQlMLunWe5m6dF
 cvhpMPSY32cjrDV+L0yb2R0mz6zQ044nkH5LdhZJndKdpjB9zxikm4ujzXXzBk0hB3vOtt3zMkK
 GBwzetRUFdJzSlWz6LCseA0bHVOL26P6kh6Udxek7E/TjMPobL+IWu882xIYwAjCzwAAQpvS41x
 4SYSOR8FhuI3kdEXBTxAVhL9YOnovJ5eUuwAkBzWsiMl4vMUjCWwwz+zQUQUOZc4e8Q3HxBQXLD
 juLLJw7Du3YJ1+vWS85lJsZLIhQ54DZqJ+fD5D1jNbrHSfEXKBy7r9yFRJ+SlTfjFbKJ1fM1Xn1
 uaP6NUqEHXwpDfNDxKoGsK3KIFDY4alqxF7o+06ApqAl1AK30vOZKgEUNOb4zN+kruJ3D4qvxUs
 WC14gqEBTORcZQhh4Rp1U2Z2XloAzUdoKfkP5bOcZGu8s1M0uJ3k7P/TEeh1k+KIMIONy3R2H7k
 bmzlNM4P2jCGv6T2B3V6gyyZvY+eNuyUSqx7lKWuzwWewucl7vRf1U3H5BQHSd7tURI8nHbjCJh
 yQPISQgo6yXrowUQs8j1VbcYYgdkJ+6aYk0BlNOv2FZBpTzBLhJB1hTSGQg7J0r7o29mJs0wnL7
 3CPJeC3YSu83bLeJ55qQqvQ==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

Add support for runtime PM to the Rockchip RK3576/3588 Synopsys
DesignWare DisplayPort driver.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/rockchip/dw_dp-rockchip.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
index a1e95108b598..070d2a92e6c5 100644
--- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
@@ -12,6 +12,7 @@
 #include <linux/mfd/syscon.h>
 #include <linux/of_device.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/videodev2.h>
 
@@ -240,6 +241,7 @@ static int dw_dp_rockchip_probe(struct platform_device *pdev)
 	if (IS_ERR(dp->vo_grf))
 		return PTR_ERR(dp->vo_grf);
 
+	plat_data->autosuspend_delay = 500;
 	plat_data->max_link_rate = plat_data_const->max_link_rate;
 	plat_data->pixel_mode = plat_data_const->pixel_mode;
 	plat_data->hpd_sw_sel = dw_dp_rockchip_hpd_sw_sel;
@@ -262,6 +264,24 @@ static void dw_dp_rockchip_remove(struct platform_device *pdev)
 	component_del(&pdev->dev, &dw_dp_rockchip_component_ops);
 }
 
+static int dw_dp_rockchip_runtime_suspend(struct device *dev)
+{
+	struct rockchip_dw_dp *dp = dev_get_drvdata(dev);
+
+	return dw_dp_runtime_suspend(dp->base);
+}
+
+static int dw_dp_rockchip_runtime_resume(struct device *dev)
+{
+	struct rockchip_dw_dp *dp = dev_get_drvdata(dev);
+
+	return dw_dp_runtime_resume(dp->base);
+}
+
+static const struct dev_pm_ops dw_dp_pm_ops = {
+	RUNTIME_PM_OPS(dw_dp_rockchip_runtime_suspend, dw_dp_rockchip_runtime_resume, NULL)
+};
+
 static const struct rockchip_dw_dp_plat_data rk3588_dp_plat_data = {
 	.num_ctrls = 2,
 	.ctrl_ids = {0xfde50000, 0xfde60000},
@@ -296,5 +316,6 @@ struct platform_driver dw_dp_driver = {
 	.driver = {
 		.name = "dw-dp",
 		.of_match_table = dw_dp_of_match,
+		.pm = pm_ptr(&dw_dp_pm_ops),
 	},
 };

-- 
2.53.0

