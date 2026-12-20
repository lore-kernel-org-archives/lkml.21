Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781276;
	b=lXLyoWpouw3M5ixhfxKc5WdYZ0v9nT7ykzlAOiRQNB2jAZZlWCnhjKGxOHV3ytKPLQHl
	 YF3K7sSN9TgOlerau4cKSYoc2I/LE4pkTzw13oL63Ti/PcaceTGoMt297LEWh2ac4yddn
	 k2wjUWuvTHGgt62OpwgxMKbXmEbrTA75hJKGaYxKPNLZqmpgeRZOynRVHnMj/oY2g1Eqw
	 bO0WxrC046B8M8m2K4uk+v/CAzb1iVEdMzFikEIalryOPofTSuMtzJhvqyAkPSww7+0r2
	 cOdRF2Q5+quEdka/VzM5DdKokGXVnDbYNEOtjumIMS6TyHj1gK/2CdXBNQSM2Ku1P0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
	b=Kv6AqCEBCqfliRgGcCSTwsNUd+7wSb/YHdU3p/UCdHLPCwX69+ReqopF/O3jDu99qIPb
	 mvJp2PRDPqdcxCPPOM+VzoIGCkvpNbkOQqZ59tzrvMS2u9BYHRg9OT2iH801Ce3t3XrEW
	 ao3TcFlmwjBMGYJFHH+EFBIv7KyVvUXA6JhvJrxmql3EBhMUgjq9FesXsiTiu192/okbD
	 NEd8qFRMg8OiDrFaD/Rt9pSPF5UOkEbe3Yp2jEeqhPgFdOwSGp5rUmeVlHwlzfip5oyoq
	 7YPJkji66XDeaXA0tRNhZDHAz/Bt5Ywn1cmCAcPahptRvxC5cbOm7jks+upVfJjjxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suIHsi7A;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216CF606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216CF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suIHsi7A
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1250256eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781275; x=1798386075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=suIHsi7Aun8pHKWx9rBty5TufsbOleXjhvVFK57onlo4IHk4K76LbVNnFeAwWIt0yr
         Cn6ekVWA7HP6KiFClGO0hjaqKLxOm+R0TFcSMLrXSxeS6t0kDm1M9JrD5snMzglYL0iR
         ad9vayk5BQj/H56Oiw69xB3Fs3krYVJWFK0pfX9Wqhzy/rL5OUxneACrT49zohWPhpl2
         H4qFpNQQELkRgodfQ+k85spNCiHJBuKudfYfeAUSKEYKtrrjQmHmKb/ogVk73Eet5Mdp
         gJ6OlOIj/HwZFszuIoDvQjHT7m72umOrRM5ilUD9EWNs7NBm9jOHh9lttspqxVpsZZ8S
         Elbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781275; x=1798386075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=0TJeFzYd5hps56QjCv/KGpaq4BHpbT/QTTyoHAfeEQqx5IaqMocJEXbxqMlYNjZQMp
         Dnp6SJLa65//YyQgom4x4LlbQtMZ/AyZnF79gNrAs1vnZ+M8vlvxA1c34W6UyIwuvhTT
         gG7Nf8YI7B56CPEkEm+0gsROXNjsvC/aQtTimOnhGkhIZ4GH0DMdxJr8PetISXqAWgsY
         +6j0YFarGHWb4D5xMAAGwp1nkP61KbL4toy5oGNEooB2p+sfLcAQZev0zZ0/1E9iBcG/
         JaVMG0EscvBSH2zYHW9oh0F1BdEzEBQ9DPsLoECVZ6eUxftovY7olmjnnKCb7t5WoJE8
         6Fug==
X-Forwarded-Encrypted: i=1; AL+hErEwxyZgs7aed+Z8o5SBgTXFU4sTybW0LBcAEqS31++7N39S/nIC39xSpLeICtFFEONSw4Kql+n7653gun4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfvdJwFafs7r4lx1EErc9BqpxcVqQCKOxFUdJo7ttGYscrmRy2
	QsBahft8U0U+YfCUThibPRYb3rz0sRPbiY4ECpdFN4LS+3dL7f/0WZzs
X-Gm-Gg: AZFdTZeyjCrmMcJUhWW/Zk22VH/jzuzPPjPDCpSKh6wOMtMWSAgmCMypIoLTYyVLdDB
	xMKlTBZLaWk2NDrZqf5s0yF+ElUZIxANnd+0UE/0x2K9ce3605LcvnSbmOfo4Bxi/J8k4sN+2W3
	PmCYR1Gx8Hpj0G8nxSpTKPYdChC/W2XGUp2w6KC73xRRKX7z70Cte3p1Ez5azUl/SaqIWDR1q+D
	B5zDw4/LX4ySVANSPPUvlopaUiJbqc8pe4JKdV90d5t89kltbq4pIqElgLnwwpU/KviUmqWPOlr
	06lWjiWd7ChaNvbCdOO3c15gzs/y+CqGp7IpzDvml9mg8n2VHcU9E/5TeCiWP/Wsi2nU0j/Zagr
	By4sTC/4Yj76tEcMKFapIHjLWgGzVJaqUdrcpB4phgS/a6DPUVrcVh/EcyFDvyCMGIzGRScEu41
	SJBe5WANpqHc1GOCT5j1N0yTukXRi1h4iWIHuMW5z5tuajYx9kb3K4vBC2bNPZOxhxN0HRNyfxw
	sUfv9Usda4S6Ei8tVUrY0CL70RmjZOFh8llcAa1whqcGbg3p6nn5ycs13PW4PJIq4OlaEo82jNj
	CD/4ul4d2QSfXau9RN8EkPUTEJ2V55bTiRgdVQn7KcRg+SZO4+bYsj+7oPL/F98Oq5M+auG1DoS
	ry+BJA8b9aAkl4pzf/NAw
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr6423200eec.10.1797781275166;
        Sun, 20 Dec 2026 07:41:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Sun, 20 Dec 2026 15:40:52 +0000
Message-ID: <20261220154055.2545623-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the compatibles for the general register files of the Rockchip
RV1106: the main GRF, and the per-bank GPIO IOC blocks used by the pin
controller.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- Drop Vladislav's Tested-by, which was not given for this patch
  (Krzysztof)

Changes in v3:
- Use a separate compatible for each GPIO IOC block, since their
  register layouts differ

Changes in v2:
- Drop the grf-cru clock-controller child and use the syscon-only
  group for the main GRF, since the CRU now provides the MMC phase
  clocks
- Use a single gpio-ioc compatible for the per-bank IOC blocks in
  place of the ioc and pmuioc regions

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..e9009c219 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -65,6 +65,12 @@ properties:
               - rockchip,rk3588-vo1-grf
               - rockchip,rk3588-vop-grf
               - rockchip,rv1103b-ioc
+              - rockchip,rv1106-gpio0-ioc
+              - rockchip,rv1106-gpio1-ioc
+              - rockchip,rv1106-gpio2-ioc
+              - rockchip,rv1106-gpio3-ioc
+              - rockchip,rv1106-gpio4-ioc
+              - rockchip,rv1106-grf
               - rockchip,rv1108-usbgrf
           - const: syscon
       - items:
-- 
2.56.1

