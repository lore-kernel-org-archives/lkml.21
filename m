Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620729;
	b=WuLaoVTP6x0LTqWWXfguHFmTOAcW75Y2pmGDsIGrqhjeQCBP2/npjvwoB0gwGBvPhuPE
	 pp8n2wMYUl2gOZ06Tc0Pfko7FftUMHrnRw686TQTOzhLIivNnd4uxUaKYMSe2reD5IWOv
	 HIhQjZeZcvpGnsQsgC9bCuX1ZpmlBAfph1rfN+z6OyOKuVGSG0HQDWdriJNKwEoM5gw2E
	 0kd1SHZxFoiznaAG4TTJZCSDoeHxUlCleZboXNVPimdP5Iad3iyalGpnoobkaR+Klj6e+
	 ceAJXOGUojB0Ss2g8ptYTuIkvI979cRau4Ism3raNxSkjfslVx0+SY70cPBUQ7mKJDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
	b=TW3PwyQzE4d3F35iEl89iKvvcdaPVipk27Grkrf1WsBd4dJh865ZN7Z1j3jP269lssqi
	 MYWwjX0XRBfZjx+l7a6mPRhrfZ0mHTvorFLXnIKhdIK5Y6s7FXBrTlMUse9t8migtnzYt
	 GaZCny+bX2X1yzqG0EIMtD3ZhnD+powjxKXOvfqCABNhgJYBL9ucGvgqEafAOW/+xxoJA
	 PqkOIbpbVEu+kwDmyJ16DNq2f0dWSwHmM4nde635PlkOYWPgZ20DCbJnQGLsU+2UgUWbL
	 15abwEKjrVJ0wYJrM6oPkkB4VH599BC52/n+udrH2mwumLeUd8tmTDd+veRHakUKwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOIzcqHZ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64265606A696
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64265606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOIzcqHZ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so738982f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620727; x=1798225527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=pOIzcqHZo5e0I3uvQh3LEuEDpxZI7cucM83/AHQP7PE5gnr/qxij00mMQJxasTVS8C
         n9dEJPQyoW/7mmAbd6/BOwn3AECnP+cnU4L6Nvz0zDMeSRr5pg7tl5g9oMXgXY9Ktt9n
         FzkZ0rC73XZUIAFJC6uOXiCJBkc3qHCtziSb1lxtTg8gVrcsVFkcwhOEDbn+fgmu1Det
         KSDO8VPMqCbwgL9lTVGk4GwsJzJQnUjyziUq37qn+LluuwIiNPXsltdPw8D2tYS+qXdz
         vCp5vqjy1tkSMMDPJgIi7kfuNLOP9TG9FgZrIJv8UUCuWjV/b3bh0CNCcsO1j9FxCrjf
         VrlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620727; x=1798225527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=tAt6I8TJtC6cnVesFFuGDtfmTh2MfNxXiekITVj+pyl57Hhs+MKgaFgshjrRgQ6dGt
         ABARSzQmkE6NwuxiHimbPVBBbI0SxbydgpO3ZQRn/Mdp9w5W7pSQd5LxDc7/TvDXpej9
         QC7NnrsiO5B0BW1qmF1LWTPF2AYMQOIpDSpdzeJK/V3XjXkSxHWNJ7/+2qdAfkP/Lfbz
         faIf2hVDC+C34DGWj4qXvui8ait8dgHMxoLhIhwLLO5hHtNgjcB1SXU315dOYzwntxVF
         63obInaNm3FNn07/L5yaYXw4y/ZLqs4fVU0+FWALA2v3J23EtUlIBn/GyMB7epxUgw7e
         zubw==
X-Forwarded-Encrypted: i=1; AL+hErHjXA6OrsOafkJL7+8982wuTJebs1ZMR0D0lRjzZ5c+2eQYxZSjWBzOPh5hNmSGiQBcfrBdYzkRPK/7cXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9OmABvM9KOBAyToid0BJ4dl5vDgP/rNXGehz6LQyfcL3sarZ4
	ZeV9bUFUTpUes2Q0FoA4prmwi+J2iHFOoWZ/jAhUlpx2SwcJB7SfL9xTwYMmk8GTHko=
X-Gm-Gg: AZFdTZdISWtiJU0U2o6U9exV2gsdZYWEo7GCrR+GFo+N6KqdkQHnxdztYH4bjpFQEKN
	YAqPxk9DC3Nkc5v9SWQhLfCdizcc7ymHqmlcau2nCLMbSeEdJtUcj1yzYKMLBJhZyo+YNY+yprL
	RfnC7AaY2CpeZplFVaA/pF1toVda5C1E8Ev3yq6gnlW0r/SBnj2Awhgf+4rI3wAAB/KqW1wIRnV
	qmXenYHm03zFr/7YYt+FKij8Oo0Zr9Xh2PxaZ9tPdMwZI/570NMxqHfwsc7b2vjHmqg+lU5/vlt
	AAwVu93IGFyfzRFKPXCM4UXfQ2TUoeRfr3jq/n2lEHP0gPgf4Y65lRXLNn8nfDMmyXcD+TTpv9H
	H/P8k+kj9uhkYHNH7x0VYnMnejaBpqHUiwQsniVg3LjQVsxexVCCJcrM4VirHCTf4pgJ7FPZMpI
	33TKczS6BJt7sWbRuNoRY5Z/IV1xQ68XlzWSJEtgZTSH1EzFwsDtE4EYnCi82iLSjTl+L0trWD4
	6YG10CKQR83z56v51vjnPeZTMw1VMVgbZNOaH/CBy1FL3wzBrRcEkUMJU22yPpMowHpzcumOxTc
	/eGWeeBD6IKc9b+EpSRypMvmpo/g/EmC8TmQrNO9U+e+Gvb5NmBS+Y9RlMwY4dSgY+tnxQ==
X-Received: by 2002:a05:6000:1841:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ee5041dc40mr1801336f8f.4.1797620727500;
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm20254818f8f.11.2026.12.18.11.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:12 +0100
Subject: [PATCH 6/9] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-6-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Kr7H2H0WQ3BIo5cYWOBUFJUMzEfW6d+1eWrpPHFVNrw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8aUl5dDeztef3n06eVDaILXyfFbba/ZLl+d03Wu
 sdaUsrlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImwAjw82DexTvm2mH/Knz
 ZJjmYMeUlyjA09oaZvkp7IB8VYXmV0aGe3ziKerZkTkMmx5/eptSkrrlwlKj7V6SE0RuzggJEdF
 mBgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The peripheral clocks have CLK_SET_RATE_PARENT and no determine_rate().
The framework handles such clocks as pass-through clocks. This is
correct only if they run at the rate of their parent.

The recalc_rate() of these clocks returns the parent rate, but the
framework cannot know this. A clock without recalc_rate() runs at the
rate of its parent. Thus, remove the callback.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0

