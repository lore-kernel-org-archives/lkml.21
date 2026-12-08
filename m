Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763966;
	b=pkiHNralYRJvDQplHhFhgrya9tpeeKpax4gTKqg9oNw6v5FM2aLgmo5qys3XN6BuY2cP
	 +doBVGoBpNS1FH1WqhZDNHwqKm49n6G/Q2XRe4O8tGehbGvyEqA6ym27/vWS+mFG1GsDl
	 fAUQtJl5WNiPT7LS8JSYl28DIpwvhnRvDy5BOD/PBIACtDrseifNvY8bud8ilhi3tlAi1
	 MKIr3YDVLN7QUeKgvDVtmMpKVUl2ajlvsF5wTTpcoT0U1ipvtc0OQmdPRXcP8Vbp28cKj
	 yF3ablS7L35GT76Jv/b2qDpllU6gNeEuiKVrerqVAykHpAcw4z1/82Uc/DlO5+XBmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
	b=rGChiPKk8noEKFmgXDzcx8nEvGqore66bF5DKh76g3SoNXa9YetsijiInKJerN65W4lf
	 qqogvYu0ia5OPsnRpVs2eG+j6ALQGI7SeSWLSiswhb1M/bumSe09Wm6VLBHNRXE7GIhgJ
	 FlaPdEUYnloVDhtmGxj/bO3tqMskqj91IoirHTZ5DEmOqsyoV3qi119/HzH7NkX7XC9AL
	 xT5cCtx068syo2Tz6YVqdeUzyWzuOK7Bjanac6uuv+932E5KHyNKcLWdOjaV9JEgtI9+Z
	 n6VVTEtWu7OGez8MAExlvrgyZDIBJFEGyXvF6yVKHZq1kw97Sub98nX+r32t7enl6wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="d/J3KZB7";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E347B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E347B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d/J3KZB7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso2118995e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796763963; x=1797368763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
        b=d/J3KZB7pS31AfY6x/R0t/kPzRFwp8WuZ5WCQzcuUxHiRY2ZHckqh/a2IuUk3lgflg
         p//Zm19I1X1CGUCq37b+Lk0H372Wazx+MbxpvzfC/Rbw3FR06cuOZ0JvUQaQQLICgeUj
         czs1qn+sRV0l66/OA0ZtFuihicVea3/mYnhswl03uf3GSxOsa+JEtgnq+VzYO5ToSAuA
         B0tRVu5rqvZ4q6jtrO5mIX1i1XEt7f18WI/iagasiBfkVoy8NB0HiF7qQzsixWdcFQTc
         rLursBvtJUww1ByZdyss5q4Sz4P8xMUk4ccIMKEyIaauQHTjELLWbCAmujxvQbPPfWcJ
         ayTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763963; x=1797368763;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
        b=Ukw3jj7AVUX1dU0lIHgT0XEByas2A4CM0XV315iD6UJWgeUEHCy8SOCeALLo2uUJzI
         ZraN9LXHdT0Mn9W00y+rNsavfYRcwO5ynXPPcwsuROxhMQnc8azhpA9OkzL/jsYiqBPh
         CCQ1vHVrdiNO0EDVLsp/euYsMkhUb8MRIK5eP+PIOG5gjGyd1ZB0l/O5XDWOLlZqEw6e
         YslKknlYHoZEpWAyxOs2kjAjFsnbRzKYUogn2WoSGASN4alUo16dIVRUvOWbgkP5w0oz
         hfR6kYpKuedwhdhLJct/5jinOQTKeWFkRSB1FulumKCYbsjz5hAwvr9+0jH/7/DZn6qP
         pMug==
X-Forwarded-Encrypted: i=1; AL+hErHZxpa4foz3N++WQ/dEURxLv8VpPuWxj0ZGW+6Fc68bYhqc7509XZsJF+Rk0TWhyBia5BSyF4sBHWkr5Cw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+46L35aKhcpNviztX+sJgfDnwNbCxpA1FfivOr8WY83dT1Ey6I
	kgSkEelcgNpGL4jb7wcM2q9v2KAgC02AvH/hyYXv14hXW5JAjoH6j05kWhvmL52utfQ=
X-Gm-Gg: AZFdTZeP4yH2WAfjQAQJFiddAtl0K3S2yBcPJIEJAPkE7FbRknDB/Sk/2nnqMW1yXHF
	KQaxbGKISfIN01NEGoblBwEXTpck/MNW9MZup7u+sYdYTnBuwPM3XYoMnYfkiAOl0whRCrm1H43
	mST5OQ/bXI9VvGMuECIbax/ggd3GG294hjjF4AzugUJwbe+5MMPgXfmH1uSHSc3R7XdQAAs6hoe
	uOCwd16GMPT5uZAg1+M6+IpkKrUkPItwI6bWIwKZIoNo5IlAhrTNsDpV9yR3ac5o5xDW8f5+c+P
	Lo0jVF7g4X6kiGSM6JmDZzOqoYZTbp4ZY+UR4X89R7v4BKxzZUwdbsUDE8eyVaLmJCDMkLh3fDJ
	sTbHXlMOVEbC0tC4ZDyFK/iYo5H+4ThYJZr3a3khRStChiEdKt4MCtpmVxIi+lYGsU3TidB8tw7
	ymXS/GmI2D74c3v+rL2T8IdAQNRAhtnWT1A0FEEhQjb4YxRPudNNR2+fREmbF3t4xhjfQKMxy5X
	vDyxSBj1RJW1doTuqAA2h2Ztnv6qZvmC8gPrpcBJM69Za+smnzPCG0hKXbuxUCFHBrsDJNA/PVt
	ZIEzhC1cB0qxg5ih5/VCj6tiyLs0aP3mrg==
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr15313845e9.4.1796763963230;
        Tue, 08 Dec 2026 13:06:03 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02a338d12sm1456068f8f.56.2026.12.08.13.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:06:02 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>,
	Tapio Reijonen <tapio.reijonen@vaisala.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Frank Li <Frank.Li@nxp.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH] serial: Drop __maybe_unused for device_id array
Date: Tue,  8 Dec 2026 22:05:49 +0100
Message-ID: <20261208210550.4155398-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=3410; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=4gQDpWxOurdm1G2J+znLkLmjPXIJBzipYN8PL+jKka0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHEu7n/PiiNf+xt3PE3K4mkKqncgVTpyVxyyj ny7pQH0LlOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxhxLgAKCRCPgPtYfRL+ TmRCCACBGbVF9E6aEiL8Y5/0b7608DkYPOn/LZmXoEYJSilyth/cgj+k+PPDdAjddcmln9mCYsR v/1MJ/8ZdqU7bXGPVeEUZrILSQN75KNI0AsquYZF7bKTo+jFKx9KZ1IBiEF6gJdaN0+lNvvjnpJ 55/tmSAWUTHJPSwRn2lbPP10rbvJPsxzA0xuKp9bWfmX9546ixUakme+xCXHx+34QlWqRvtsJMy cUfPHBgNwth6eGdxgPuX2tPBnbonKuuR2eRbaPHNFn8DH8WhmFOSHk6FN82SUIG18vvxzDsqQLy jL12LASznEYiIWzlKlcS+8BB3YU8ryo/eQhO+hO9A2wzIkmm
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin
modules") MODULE_DEVICE_TABLE uses the 2nd parameter unconditionally. So
a __maybe_unused marking of the respective arrays has no effect and can
be dropped. Drop these markings for four serial drivers.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
Hello,

there is another driver that has such a __maybe_unused, there is a patch
for that driver already on the list (see
https://lore.kernel.org/linux-serial/e9ebc84efca3b347bde38e6134669259edddfbbe.1795601260.git.u.kleine-koenig@baylibre.com).

In reply to that Hugo pointed out that there are a few other drivers
where this fix applies. I found another one, that Hugo missed, probably
because the array has a different type (struct acpi_device_id[] instead
of struct of_device_id[]); the situation for that is the same however.

Best regards
Uwe

 drivers/tty/serial/8250/8250_tegra.c | 2 +-
 drivers/tty/serial/clps711x.c        | 2 +-
 drivers/tty/serial/max310x.c         | 2 +-
 drivers/tty/serial/sh-sci.c          | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_tegra.c b/drivers/tty/serial/8250/8250_tegra.c
index 1e616b6d1a1a..6657375c19c2 100644
--- a/drivers/tty/serial/8250/8250_tegra.c
+++ b/drivers/tty/serial/8250/8250_tegra.c
@@ -170,7 +170,7 @@ static const struct of_device_id tegra_uart_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, tegra_uart_of_match);
 
-static const struct acpi_device_id tegra_uart_acpi_match[] __maybe_unused = {
+static const struct acpi_device_id tegra_uart_acpi_match[] = {
 	{ "NVDA0100", 0 },
 	{ },
 };
diff --git a/drivers/tty/serial/clps711x.c b/drivers/tty/serial/clps711x.c
index f0f19481ce1e..a3f3b304d736 100644
--- a/drivers/tty/serial/clps711x.c
+++ b/drivers/tty/serial/clps711x.c
@@ -517,7 +517,7 @@ static void uart_clps711x_remove(struct platform_device *pdev)
 	uart_remove_one_port(&clps711x_uart, &s->port);
 }
 
-static const struct of_device_id __maybe_unused clps711x_uart_dt_ids[] = {
+static const struct of_device_id clps711x_uart_dt_ids[] = {
 	{ .compatible = "cirrus,ep7209-uart", },
 	{ }
 };
diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index de8a1f05cf30..ef60d296f7f4 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -2109,7 +2109,7 @@ static void max310x_remove(struct device *dev)
 	clk_disable_unprepare(s->clk);
 }
 
-static const struct of_device_id __maybe_unused max310x_dt_ids[] = {
+static const struct of_device_id max310x_dt_ids[] = {
 	{ .compatible = "maxim,max3107",	.data = &max3107_devtype, },
 	{ .compatible = "maxim,max3108",	.data = &max3108_devtype, },
 	{ .compatible = "maxim,max3109",	.data = &max3109_devtype, },
diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index abaab62971b0..352aaaa43070 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3648,7 +3648,7 @@ static const struct sci_of_data of_sci_sci = {
 	.params = &sci_port_params[SCIx_SCI_REGTYPE],
 };
 
-static const struct of_device_id of_sci_match[] __maybe_unused = {
+static const struct of_device_id of_sci_match[] = {
 	/* SoC-specific types */
 	{
 		.compatible = "renesas,scif-r7s72100",

base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.0.rc1

