Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132182;
	b=EnVCq8B8sftqlgJ7h9c5ob/aFgxxvbABz9zWa4olCTyBOSt4mxXyxp0gU0KhtWhFcKns
	 Y5dRvo8zq0kztguIUYdSXPpQf+jE3UEpz5Q8RZZoqrFdAMm05HA0QIOXcvlft+xahm3s7
	 SHeBg+NJl1dZnV2so5zGTCN+q+LZ5SfKgJIl5PdoN9r7780+09Be4umd19dKVjm8735dE
	 DqGWEvqQ5Tq079qtqhlBFsD3aYjjcc89BP+8qybtak6cpZafVYPRW2Dwz1xpPV41U9gGU
	 Rlni91kuWjj5UtIA88xKaSNEuT2QA4KyUGy3P/7uGPciSESkOT4/biZySahDfJ+KGCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
	b=SvrSpz7iMBpsOqGQrZ00XEK0sH1yoie5hvYxTd3NZtRX81b1R7RayQbjIwlWsBOgARiK
	 g2BJxRfRza0dkNRS1JW/Xf+fx3j6WkK6oFeKmgjmXB91j+9WrzAcoBYyDcAerLcNXp5Zb
	 OV8Pp2QGHhxWEKeAOW6uJmaDJQd6oNoAMkK2D/2l71ktvpIKy6w/zRnWhMzEwVaeCc7F4
	 ZNFggISPO/MIYxkyHSnoWmpVJXJCp3Vyxogml4EIo5+lxq32Ni/rcbPbtsJUTeGxMHph7
	 X851dxQELWB53G0oh5R+zBdQ+QnxOXfjflswgDSkE93+ShjJ83xlKDOBti+aUI6VlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L93EyAr6;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57589606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57589606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L93EyAr6
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38af265f23cso5983921eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132181; x=1798736981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
        b=L93EyAr6hkswb2cm7rdCE4gRCt5qEsWLz0ioN2t0TxAx9ySgngwlN+elem338T+zMJ
         zCIF37aXKVoTDIsNYn4RYWAiLPH8MYKVGwEPA/FIdbZAE52AF/+YaxS0p5IfgJmZs8A1
         xFd+8biwWRsigwAcjckcddZq1y5kI79D0DRl0DCdfnYKxQt5u2EcL02ndB5UEigJWaTS
         cIaeqIWSmL73+nyNozvmCOZCy10QFjx/LlwW/e9/2O4WIIRtEMYEc3NvEHiRdTPYQpdZ
         9etEk5QIluTpU9oQI+CrNK88QT9S3zrvqRTJ1IysOQLgFUujW5E08DGd85Bzqsl6dHe4
         l29Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132181; x=1798736981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
        b=zoXBWpDr/oiAsa3L5yL30aUZImZdZZXvxjQx6T1vjNyM9QDMFqhbYsuAWE3T6eZmRB
         SGlLeqsHYywrJmgdc4OKTQ/xuJen9UAWCcFOuSe759m3qHmpOEooZWbW1WN4k74rhsiC
         7PTrabJNSAw+D4amsBSV1RD70zsjGg1H4UfKdCF/vxUoW7go8Gqb+jpZtYU6jV7Av4K1
         G1LT0Ww9N0wtaS8jzJvAgkVol1o9Gm3zyzFGARh4+3GW7z9auSskJu6+aHM+9kkWGxde
         q7F/ZQ4a22Q30VtIPFfGTz7WtIYaybVfn6rEZwGoMxveUsOky2Nu5RBsogCDfWWKBCML
         XaUQ==
X-Forwarded-Encrypted: i=1; AL+hErG5ED/Qiby1zzQpC9qOMBHMhruEnq7gormHkUWIj+NqwLeHdMLs81f0ZOxoQkR7RPOHuOPuwb5jOugJxj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiOZn77TXrrf8l0ptpgpFYVNENXqRTGmGYYqKoq/6HbbgusYDR
	JTeSObQGA63aH7hyN/LuvcBl2CNtu/+3/ZUkOHRoN8lRjHw1OsCmAZiw
X-Gm-Gg: AZFdTZdITJNyWSrg1IP6E3ROcuNOUzAM5aKxM2gbpZtgDzUJJgbghWqUxnO1B/H63f8
	j4RgatquXb8GIYWWs+ah5MLY5VTWM/FfFqnseeEaOAAT0odrCBWQ7XErs3uFN56UG07s/JoQ5Jd
	uJWCU+jJnE8/bXuYJD6cKbFbaOG8n6DfIBNByDf2qxcxPWvaPy/dCX7VgvaiIZNZoiFWcMZHORA
	CSn5hMv7NrZtJyJPakALbcNi/x2tmg8Y9cUyp1IH0dXpGMsnwS28tj2jjo6+POpByaWcV7q0HyV
	406fg7IL/LrdBNPFP8TqmCkBfx2v2L3HO4unUqk3F+n+C9210dFLIHP2D8H+JygNYBqGfwc1jIK
	LH8Loe/DHDWZKg9Enqle4IDGIWqV4ihJeHFZ2zt6Kb1I445rlbCwhuQZDYGtDdWqzmZJdeVCxa9
	Mh5RMP8xi0lY1w8J3aDyi8pJdCF2p2PJ01tbkXooh5ck1AumtYtRbpHa+TnOMpPs0JB89BSnJT5
	ZRqNMdRKQ6/qEUNtF8HM2gCp0Tgc8uQMwNf9LJU7IqwZLcPvYivhIXM5htn/DG5kiGHcCmN9svJ
	lXrztdS7u2WwOv4PVASKVfDji5pHOqItnG362dpQwQufZw==
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr13984812eec.20.1798132181262;
        Thu, 24 Dec 2026 09:09:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm52872410eec.10.2026.12.24.09.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:09:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/imx91: resume device before devm clock teardown
Date: Fri, 25 Dec 2026 00:09:34 +0700
Message-Id: <20261224170934.1874273-1-congnt264@gmail.com>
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

imx91_tmu_probe() enables tmu->clk with devm_clk_get_enabled(), while
imx91_tmu_runtime_suspend() disables and unprepares it. On unbind, the
device is runtime suspended before imx91_tmu_action_remove() and the
devm clock cleanup run, writing TMU registers with the clock off and
disabling an already-disabled clock.

Add a devm action right after devm_pm_runtime_enable() to resume the
device before runtime PM is disabled and the clock is cleaned up.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/imx91_thermal.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..4f14c1b9685d 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -172,6 +172,18 @@ static void imx91_tmu_action_remove(void *data)
 	imx91_tmu_enable(tmu, false);
 }
 
+static void imx91_tmu_pm_runtime_resume(void *data)
+{
+	struct device *dev = data;
+	int ret;
+
+	ret = pm_runtime_get_sync(dev);
+	if (ret < 0)
+		dev_err(dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_put_noidle(dev);
+}
+
 static irqreturn_t imx91_tmu_alarm_irq(int irq, void *data)
 {
 	struct imx91_tmu *tmu = data;
@@ -315,6 +327,10 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(dev, imx91_tmu_pm_runtime_resume, dev);
+	if (ret)
+		return ret;
+
 	tmu->tzd = devm_thermal_of_zone_register(dev, 0, tmu, &tmu_tz_ops);
 	if (IS_ERR(tmu->tzd))
 		return dev_err_probe(dev, PTR_ERR(tmu->tzd),
-- 
2.25.1

