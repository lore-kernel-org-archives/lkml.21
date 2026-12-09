Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849740;
	b=2sJQygGQFSvIxpByQjimmkAP/T6i/6hawL9796GIbc+T4ocv/df7Ltl6Dg2cXiE+WxSH
	 +GJUUFZ+NR7m3TsclgPUfdyLRid/3ZOByCVpQkYSE1Ia6S6VcX5lj89vASqZcTtjwKiAE
	 p8S02WUs8QR+YzVira2VGkjYX+3G8q/C7hBB+DRYzH0NFPUWsy9SHfV+ilVhTyia4xbcW
	 ulRbVKrUcgkqlii+knWvbsAarJMW9sEEINtVvzUiAhnCbYFei+x394mKuK89V4Qf9O1Kr
	 3GEhb7zTsWAW77TVgtD28ptxIhehaAcgNWft5bQlsncHs3nhORKD8EnCQCzIjl+J/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849740;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4lhqCV5xivBDzIbGTmrdRAhTvczNojv9sI//qHGL/5A=;
	b=FsLlAGQsBYrOBHztRa78v56McLPrgbgTApFUF3lQBWTcZblRMipKTJXwh2cEDNmUpT5r
	 BJM7k6CFh6OaG0PMdq54U7ucvvXj7j0eAgCHLMThk6h3zD5PU3Xu0RqQP1jXTtyJChHwt
	 57mylKoKGD3ZLIRNKbkUKI3FIOJiwiPgRzuhV4ns1SWkbgl5Z43KTB7mok8uStFjtOjMx
	 94Q0HuNTMuiKbEcFgf3HWw6sca7STHD4ctH7jO2X2HoFNNQ+XQpkFDMUiSXVrUpmvIBx8
	 PN9WDCD+nUNf0bllMMOtLZgyxWbruzwJlfT2cOVrZTrOOlPCc+Z58gK8gGhXrqmSGFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=6jxibBH8;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D59E606A32F;
	Wed,  9 Dec 2026 20:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D59E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=6jxibBH8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=4lhqCV5xivBDzIbGTmrdRAhTvczNojv9sI//qHGL/5A=; t=1796849740; x=1798059340; 
	b=6jxibBH8AGNpuvAcYpInZCkv0IZ03WoykbsH2LJkH785aQB2SMgsIr5khqXC+PWEO0Rraehu/yP
	87+bi7hH7lBsn85+oW8p2Dqy2gvYH0ghi9gRxOm31ELzC2kmBpwI7PI6gDD2HCiO4xvKqpvTyQ7Tf
	YgEkzkcHnvOzqy4EyqHITi5yMswhKA45RiU9SVf3RD9GS7ShwU3nsPcPvD79Qq7ZZs0D66vNEOtnN
	dyg5+HYdDh3tCgtknLXsVe2JwxdeViAoHLkkb/8hT7zpBvKeRF8RbgaYJJpVpCKJa1Fb942QSLFYI
	e0s3HXOb/2lTtUprKSY3jFvS3qD6QJStkCBw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:51 +0100
Subject: [PATCH v3 5/5] ARM: dts: imx: kobo-clarahd: Use 32K clock for the
 timer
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
Message-Id: <20261209-imx6-idlestop-v3-5-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=930; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=ZCMkkcv7W15uH/C2go8d7KjpE8/v8VYZpa3j7zYurCI=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcA3ZQG0rg45sW/V3yukUd8NfathO1qx88WqO
 YqRicxnkNyJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnANwAKCRCEYUX6QCjc
 8bmJD/9KVeOQi8LBgWxov0H0lgpP0e9xnmmS4bwwmkeJImJQcamQbpAUHRkysp9yaVtN/9U5fjN
 PwO3kv2q8BgJuibtN+4riN/pgIK2jo4KO8rus6T8qbd5Zho1+C9vu/rUAblcewnCUlnJUQZFUmj
 Mry5ilpOlROjviDXNkd84zsr8otrudrVqA6g0+aImSbTaYiB6KF8QGPtZWzTJi9qzTpnDGeXXzt
 TF9huTDkHWEliYVsK0j1Hfl2n6oKxmkF19qx9PTjSrs5XXcIkHI2fJbRQnUcosQe4AVOLAHNRc8
 qKTPB92daSkXoToWoOG28XL5MFJHj0NP2x8jYuF9LUZh7KmSPHqfEG9WJC9azKbr9TvpN3ir2lC
 LdUTbEj8kHeTu7lfkp/3GnQYqLSnkkVI4XDTfPH4udEPydkt3r1lN9rQ1TOrCM/J3x3guWPeVZ3
 mKrTqcMX5DKXXebTGk0pPmKje1Y5f2cmW7s8fGEJ4tvOa9kTBiIPJ8clf6JrlEywOC4q0Xhe9FY
 MZAQy9glOMzWeP0zPtpUxcDqgNwfC968W2B/SA118kIYUzeOtHdRpEDD7phh/N55nC2U7jqmnJp
 VTZ4JAgKNeXpPlRtgJUn2FRlvEWufg3RhkvuaSLpzd+w7G8vm5EIr+ZHZHbA/02TcxE8XSLH40f
 kPT6PSxhZ03Sixg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To avoid depending on PLL infrastructure for timekeeping, use 32K clock
for the timer. Avoid changing the clock globally since other boards
might not profit from a slower clock in the same way.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
index 1000ee8b807aa..8baa58f914b85 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
@@ -46,6 +46,12 @@ &gpio_keys {
 	pinctrl-0 = <&pinctrl_gpio_keys>;
 };
 
+&gpt1 {
+	clock-names = "ipg", "32k";
+	clocks = <&clks IMX6SLL_CLK_GPT_BUS>,
+		 <&clks IMX6SLL_CLK_CKIL>;
+};
+
 &i2c1 {
 	pinctrl-names = "default","sleep";
 	pinctrl-0 = <&pinctrl_i2c1>;

-- 
2.47.3

