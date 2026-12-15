Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349472;
	b=nXYyDeFub+MpJctGeEBSEv+04qm+T06j2NaVg3EJ2k4Wd2h03Cp8KLq4wpe1hqYWGYeE
	 dEB5fTT+6gC7PAbRyp++SoZ0Pytaam6f/zqe9gHGhwFek8YViL7yzaoSxpX+MEU6252Tx
	 St5b1Q5Qjq/ZbyUqZ+FZvOW6ALrvxrS84wOxct8Xmwgoq7ndbQLY2phCwrgPG6GzolAvs
	 oYaO1xxHQkO6t9ahiAjFw76aBRSNFNY+Sv4wbQbZJF1/Mhb4l+3dQnD3ct85m6xIEhaRS
	 MwiH+sKC8XrzHDDcEUwMHduZpicy8zpMgEZrCWKqVpwwgpNNv2TiGls1pJlN+4T3UEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
	b=MDhqctagUxuKcSrbeOcjt4EFRc7A+J/RWwdbt6Ly1JlzeRgHti12TB8jnlle1XMpec32
	 F09nHU2t1QH5a9FFydETCLLHIj4rgslvGu5I2alCtz+gwCDeqFQ0ThTRmBHmSFWMurmuv
	 AdxTxiWXXU7WGuBECZj7RDfV0rBJCrBHZp+WA/9RE/+Sy9OhE5+GklQfX5rZVPYuJbHj9
	 GLRFlaxiRW0MvCYCp0Vca8ayy4+Lr4ZrB5AncmCJ8aveulnjSI/ahiPFWicmxQiVTi8sT
	 SPp8w2iYqSTPKZ7JnHt85CNekx8oPNgI0zo2N/v+jDw5FgyheeOz9CqAXZqcfoh80mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D264E60A2631
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D264E60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c52640e8b95so158685466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349470; x=1797954270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=drE+YMrP0jHkebLavZMdmCretn7ws7g4tHixT9jfpuHxDid+hJTdeObaGS2dT3+GdR
         3gurcecky81kdaPIX1c5/dwdkGIw7yyJyXtO679ef8OOqdYn2pEWiijbH0mcwgAybeZu
         /inyVW6/qw+Sjgr754iJGDHm+O+w82s287R92unNLKgyvkSyZvbHDw/KCTQWkA3/TnGD
         HepOfg2CBSnGf3qynrGjcvAX5gXJrvMcZGyyFwIPNn7AIrlOKaYblcQ1zA2VJtxEy2AS
         HI8/A8cEL8BOJfPfu4sbt089ivaPRbUqXKDa8p7hcL8/8VE4N5/Ymz4tT53C6TufZDfh
         iodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349470; x=1797954270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=2cYnNaCezJqJ9kSjS5P0YJir0Ich+FqPqQpejUZbb8FQMviyIyE55sAQSwvZ05lF5u
         NWGrH7EGbHM2hvMGB0xVcPUkiRw1voBIJu4tXUexm8lqWRWxjNvMTPry7cgxi+XhzNyv
         ho7LtaRVD2+QKh48FOMWsZ+coMewWQ0AI12j8HbgTxSgvtiM117hDFwJ66AKml37vFFN
         1QIwEKJJ7z/FPPLntd8ibg9XF6DbuewH33gJAFxBmXS4O64oI9JudhwjGmDY5hUFIbgj
         jEQtMAIDwCr54ntYgapy6Dq1y+3cQG30DB+zwLxBwZV/Y4TpQ6Wx9avNB0p17dawjrXu
         +OVg==
X-Forwarded-Encrypted: i=1; AL+hErHfUe+zkM6fOFwI5SFdktqYkINDbFphfuQHdf10sushw+Xbuw0ty5qCHRlksN5OQEkJLN4t+aOuusacExU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjeV5BSI5lI04JenhGX3KZL8VLHi1Vn4N2Yik3FORr5OoPyY9p
	K6v0eUcrEZNTfEJcNjGbs+n+mduUicfRGd9GNOxhV5AtCChiYRatX7ZXW6xnvnxEIq0=
X-Gm-Gg: AZFdTZcM5lirXQalAWWyFd+J6zoMAMlig891rigjQlTkT8YXsrrKG4JwV1Tat2KmJ5A
	Sfd1Gw62plYKcXDQTxVcJwRUAS9V5/ybhZotC/EWBHaAzbPP/74NtTjGjim172N4VQsk5JP+3MU
	d1CThlHi4etoQRjG6lpbNadYhAWpMVgyYdjL0mLkhzYu6oYFJvB8WZuEDTb5r4ZUsQCo8xaZBAy
	bBsdTEWTaqr8o0x9Z1a87sQ8zoJQlMPYgWKo4fNJw8sxYWuUpBi/rCGWp10fHCcMk1vyuxd0Vjn
	HGD1yNB6eLo20JdHRWyIi+lQRSOXwT9ZjLDteXh2XvCTTn0+Ll4l9jJGqnEnVcLkAttSwuaCJ/l
	mgBmp9x3Ig9kCyyP1XrZdyS+WclvwSUgrID2qFmfFA7YaH/ipn7nZTxJf8QUb3VaujwEWyQgyVZ
	fNSXLo3Joy0FCKSNh/TMU56Nyx9rU8cWDysekyNpFHOdAdWQuf8aeqkjbDaENhQMIdI1KhIkn4G
	QrksKKWdRDaducU1ihAtLWkn9SdKqfXCzRslB+2Im/edZPUmpmvbsJr9IE/4xkqh8zSsLk12qP6
	AW6Jl6XidMgOcdG3paxmSkCTeUE3gvGTEJP46c3LTz1me8bcXQVR1D7WqLvC5SJY/h8Zd+hlX5L
	3FUo9Twj/ekbLXjnbUJLeG64l9d48+KhkHvUR8QQ=
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr725601766b.28.1797349470223;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:19 +0000
Subject: [PATCH 09/11] arm64: dts: exynos: gs101-pixel-common: add s2mpg10
 power hwmon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-9-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.56.1.987.g2ec0ab4260-goog

