Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099983;
	b=kTq21P1JeuJ76dLOo0Sl2vGk7KUCueeIE5s3+MRF6EOjdr1eF67P36Omt9pDIzu6B4tp
	 +wfJNxiaS694T10n2+aFlDQQKGOmHLKyXj9257VoTVeCgKCG+3Vu3vnkAmt6HD77xnEjE
	 KIrs4FLLNl5qWPsds52ZqZnxyqARKRQCmY+pqFbJE9D39sGlld91eQkZsCW+t36tTQggb
	 5KuzMNIuxwy0vqXJq3nokRmmxKWAQ8GiYNPRvs3p42XKteaxx5d9JN/vvis/waVyEi5Aj
	 SWeI09wiIBjaveF+kV1jVksFpkX/k2WMeaqV7Ht4KhYVml5r4MR8aqi54euw6k390Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099983;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Ujm5VYnwRdzcTxU1BQow/tnRzZP9Ia51YJXzeEc7Ak8=;
	b=CkN5LDpfUrGMFOtBIZ+/9Z/ZM1XX+mrVPyOM97VrJS/wBZs54axkznmL81QyRs0ifUGP
	 SynW6XRQnBPLCybGHu3bYwIgaE1cTEsu0qw+K60xFUHfuRe5ORokoG5WnSWFwx+1/jKbR
	 nJDg/aLfIeojQ2j06I06IYxmYpKe7LzTI8Sd6M4F5mq6cdDj0B5yzQpCFhYxJkQwdRO1q
	 TsZkBTLOr5iWqR0QHgq7qQBigitjEs+8Fms8VQcauRkpx2BQ6qo62CJXsKtOjFlt54T9f
	 VOR3MdkwhWBA0zrQo3o8po4OI52onPyCJwKtQq2RBQ9RmvkpakZapREKqNx/IgEIl0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mcKHse4m;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CA360A260E;
	Sat, 12 Dec 2026 18:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CA360A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mcKHse4m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=ciGGxrRLZ4cnk5fXvcOkcJU4bRTFXls2hcVfjnXlcVM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mcKHse4muAPdVW8a7G2twE2o1D48CdIiBO4jM4RvoOQ2bjJAoJ90pyLtKsKBcTDZt
	 8cOH4hk9nar4zY8cewIHio7/jr/8wAgp5gYBiuf/nMeCHCjqvOrOH5aBzppVG/AR/K
	 hZrId+/IeuIw4DbbdJXmTQ6BeXMU4Xb9FGaUlnzvPvGZ2LKwO9PiK3UDPduA867Rep
	 lMUQdcipn/g3iWRi0XcqCokTcqYZEwTofcNNjdelxwPfhDYOA2eGFbaRLFNxQJHeoI
	 YHQra+7qZzMmBiB/D21XHmZU2cmwn9jz47HwBUIqGJYYTLYSWFh8R/ecAFWNtybdEx
	 iZI2P/YsPg4rg==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5232D17E3CA9;
	Sat, 12 Dec 2026 19:26:10 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 40E4148006D; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:10 +0100
Subject: [PATCH v13 23/23] drm/bridge: synopsys: dw-dp: Retrain on hotplug
 with pre-enabled link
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
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-23-0570a9844237@collabora.com>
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
 Yury Smirnov <yurymonzon@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1441;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=4eTqPyFdr6iOsucES5CeGeW8rJl9XYNn1WA4/5tsS4Q=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcFs0gMbpewzfr0EMpR8YWMWmnuaF9UGC
 9UcLAl7irUR24kCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHBAAoJENju1/PI
 O/qaxOYQAImaI67t2DE8Gj8A570M7OXPuWokKJpsWxWv53AF5blvomWV2P/GjCwi4Kc4rE/hx0A
 JXF/0fAzy9UCqcjleIIYzb+jtukF2os8t57Y8bjlt7hiWC43BzdIvyNrmGh0jceherS4SCKqCFB
 7WeehpKg/gsmGaJlxmCwKLgmoJnS8VUX04xjX+wFShvy30xEotygKDvcz54+/yfs1FDwF20aqWA
 4546bQPSp8wYbaBZ4tcy2Nmm3oxodkvocNCLLsJIKv3XsKwja1egiaMKv8pLhw66WAEK3udsyqc
 DMm0wYAVVr8xlHcZMn6TmjeqkVuvOnMpIrWMJJo6TmyjDLOvdAxECuxlQ3yv7xqiZ5RVwEIE5zM
 d6l1fOTt11j5Jl8UohKxc9YrodBI0kmvDjJbFGGggli18TYzLzoHTSF5zpyKA0kw3daqnwnCEr9
 IsybZdtuKr8KausN2hyM4EeOyQUCZDywZqHUHidHcsIBUghXX8ZwDOzvgShW22bVdj0mUFNxV02
 RZa82JW4bxcXu+MSJsBHgqIvHIgEufolTJU9wmVoCxRSwJENH6Q9YXB7V6Fcc5jx6rlB8e7qxx7
 mR2Qps5aOfX939PJX+aHkxI94uSoxvW8V0BILvzDDPvNIryuW+Roy9GgA0aw1DdymVE6f2K5zod
 42yqJU02WlVwAOwXNMgImbA==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

From: Yury Smirnov <yurymonzon@gmail.com>

A long HPD pulse only sends a hotplug event. When the sink is replugged
while the output stays enabled with an unchanged mode, the compositor
might not do any modeset and the link is never trained again, so the
sink shows no signal.

On a long pulse with the link enabled and the sink present, retrain
the link if its status shows it lost. The retrain uses the link
parameters from the previous detection. If they were reset by a failed
detection (e.g. a branch device reporting no sink), the retrain is
skipped and left to the modeset following the hotplug event.

Signed-off-by: Yury Smirnov <yurymonzon@gmail.com>
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index af54f74781e3..18d65c33ef22 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -2437,6 +2437,13 @@ static void dw_dp_hpd_work(struct work_struct *work)
 				dev_warn(dp->dev, "Retrain link failed\n");
 		}
 	} else {
+		if (dp->link.enabled && dp->link.rate && dp->link.lanes &&
+		    dw_dp_hpd_detect(dp)) {
+			ret = dw_dp_link_retrain(dp);
+			if (ret)
+				dev_warn(dp->dev, "Retrain link failed\n");
+		}
+
 		drm_helper_hpd_irq_event(dp->bridge.dev);
 	}
 }

-- 
2.53.0

