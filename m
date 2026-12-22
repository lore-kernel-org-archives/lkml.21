Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930460;
	b=lm3bndbnyMbUotcfouiXJEci2CYYtxJQbzKN+IQYGOOEGNwEnTC9k7nDDBtJTRs51/Fn
	 L7oqlXlDyUNs1wTNdIV4kUPK4M5qJN5SCgAt/npOapYWQ0xWO/Yc1Hkz94HbYCwS3kFbf
	 0xbWqEG39bLdLee+sUbLtWBKPHpsLiMBfbbK60ePygvdG6FPzxTnqE3r6SjhWyh3FoTlY
	 y+A5cKRFEUcOcfBA4al2IzMSV5E66idlgwleITrMZI903Uihgqg41YWIM7/RIf1kKyqFt
	 sOUxzAmwqUqEiWxVVvbKVpWnwQRyVfGK5tz7tVhR8RG9AnEAt0O/E+XhuKkRjBg0A4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930460;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ULHx7jatuDb+S75yCNKxPdwBP7S+rN+MW/GsOdVrAo4=;
	b=djRTMPTepaI164DXVdZPm7FHIqMKi94f43AjqG2cSU0E5lolV/VZCYaX7af4ZtP89cKj
	 Tcyn5CaFmyaSjoovmmmycdfHUHoR/ciAIKy2DIBL30amtLjHqvPupaa2CgykV4KTjj15E
	 zX+ome7/hU/4zSILBe0oYoK71T69w/8A3WZeZGJJTtqlP1kIgKL/1o5rd2C+etOECiY9/
	 eNzU2UnIhLTZwowKsaedzqsfhmF5NJKxCZA5kxMELQQiGY2vgGv/yXV73e7+xaXXa+FvY
	 Wzcv4KVZfC5iqQvbl3endbMaW79gS50LA4kiV+1tSCoMQvEuz8/O19gjGbaGiBzLUwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/buT4eH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E99606A33D;
	Tue, 22 Dec 2026 09:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/buT4eH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930460;
	b=hRiHDKXdfRS8/MpwV9Ko8m4qC6EgdFEfPwQKR5ZjtxAOYAeBzMlhUFjdxgLLJDTXwySp
	 vqIGd/QyM/MrXcT9dXmbyjREVi79MvvzUKLxAcmCEl4SIpjYLbutEiPPlzN4mPTsAocfQ
	 ux/EY7TQYYDk9SemA3dat0UKfauxhZ9RMXGLHYfU2h6sczwdJccwhE+v8T5vc/PUDV2sr
	 xCCMbYAZssJ2P2Ij268FLvxTS/ugvLfHMbvAqf6pnB2WHGxnIVx8M9O3lOY39Fj6EGZJ2
	 TbxW5qm6My1lLR5EUuOHFuChREVJZRqpiGJ7Nj5ktNfZZh85WOihjOibxgmwAqjtY3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ULHx7jatuDb+S75yCNKxPdwBP7S+rN+MW/GsOdVrAo4=;
	b=dFs8pNdTnANK3q2vNkvgDq8h2KnGhkm5NYsHmKGa4bBIFdQMuTBPZtMex2pkJ4/sky7Q
	 FAUhl0Igym00fTvhg5VFBvUm2X2sRzNDT1IFO5yvaWsM6zWmEwzYKaKcodfFxPUxeve3R
	 pdXBrMd9Qe7bFsg6zhUMHQaPYk5Cq+4e2l25CW2hYdQoGnr8pFWyJd+rLFJGpMdr8WsNe
	 EXG97dpKsXWTv2QxSUMDUwRVPlt7+GuMVQIXmlmgydYKJhB+sU3WeELN/jc+0zOqTWsD7
	 BiUV1aadKMTqc2Gmo+rjopVSPJuyH8OZmii7nkta4Tu+rZnxjrJoJNBd22hkLHvuTQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 269B01F000E8;
	Tue, 22 Dec 2026 09:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930460;
	bh=ULHx7jatuDb+S75yCNKxPdwBP7S+rN+MW/GsOdVrAo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M/buT4eH+oj6gA8vpqYFt7LWrQLE6C8lQZ1iXIzyxyFOvtBETMqwbkR6yU3McRG9K
	 jQq7Dg0HUPeXZGKytBmDUo+W/ck8BMREjWyJZHSdY6M9Dp9ZCaNU8i9VXFIK3zHQdD
	 qTk9IXoOGjIUDL+XWLjsXK7zi3sc4/Ouc+exhytxhxP0c5NNaTx9RcOXVfZ6+LwzsT
	 +96ny5ZmjvdR4+zZEcxsQ86vEOFGLz4fPJXlSkLW0nxMKyEdJkMuaabBTryfjBJ+D3
	 RSUoX8iUSRllKMacLHVQq0zPJXno8FPL68BFsDNu3ETQT+U2T4oyP9OTLlFLvsEFLh
	 781lFrqZfxz4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2A9A566D8;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:39 +0000
Subject: [PATCH v2 2/2] irqchip/meson-gpio: Add support for Amlogic SC2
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
Message-Id: <20261222-sc2-irqchip-v2-2-7e272c4024ac@gmail.com>
References: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
In-Reply-To: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930459; l=1306;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=Rmhx9xkKHLLdNt9yOjxPaYp+R0jkUiniWlEx8/m6pJE=;
 b=kUm2hYl9iuO+MEBWpx2Xh36pPDCVkPAQSbjLqaRo1dp7FwU2QioFWoiDOLrb1ZiaiEE/wEPaa
 0Bhy1MBAaknA9ODgYAQGxJa+TD8MmonptG3K9c2uupHOzoKmricsTeM
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The SC2 (S905X4) GPIO interrupt controller uses the S4 register layout
with 87 GPIO lines (S4: 82), matching the SC2 pin controller.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/irqchip/irq-meson-gpio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/irqchip/irq-meson-gpio.c b/drivers/irqchip/irq-meson-gpio.c
index e0329ef5e4a2..0c48e58a1dda 100644
--- a/drivers/irqchip/irq-meson-gpio.c
+++ b/drivers/irqchip/irq-meson-gpio.c
@@ -200,6 +200,10 @@ static const struct meson_gpio_irq_params s4_params = {
 	INIT_MESON_S4_COMMON_DATA(82)
 };
 
+static const struct meson_gpio_irq_params sc2_params = {
+	INIT_MESON_S4_COMMON_DATA(87)
+};
+
 static const struct meson_gpio_irq_params s6_params = {
 	INIT_MESON_S4_COMMON_DATA(100)
 };
@@ -234,6 +238,7 @@ static const struct of_device_id meson_irq_gpio_matches[] __maybe_unused = {
 	{ .compatible = "amlogic,s6-gpio-intc", .data = &s6_params },
 	{ .compatible = "amlogic,s7-gpio-intc", .data = &s7_params },
 	{ .compatible = "amlogic,s7d-gpio-intc", .data = &s7_params },
+	{ .compatible = "amlogic,sc2-gpio-intc", .data = &sc2_params },
 	{ .compatible = "amlogic,c3-gpio-intc", .data = &c3_params },
 	{ .compatible = "amlogic,t7-gpio-intc", .data = &t7_params },
 	{ }

-- 
2.43.0


