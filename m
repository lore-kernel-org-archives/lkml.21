Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984198;
	b=vZSpTQc5r2Ikj52Hyrfvn7RNImc8ZjESUlbDY1gX7BYgUXtty3x0ePQOrhfj1wr4eFiC
	 smeFINU/wKBoPoPtUKTGANry1B04lkZpZDe2mdlhvmdIMKY7zibXPbuCKgnMLVp9Bi4Wf
	 fSmpLDgz0diK97OVRms/d+kwfNMD2Ex+MrYaJkkxPSV4d8zTjtC5EPdZA05KvGbgHYf3I
	 s5Dwt8+GuSBwk8xzjQYyTHodKT4alDjLdw9PINGbYPTF3Hf4G+GprU6YKN0d9pVrc78ju
	 ylJG13HRiNyxCn/sYYUBo2wHJqwQ1/KJaF7xiL03xmVMJXpd8uHe2ea8yc0L4TcXe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
	b=bhVZghRnOdweLCeLmg5XnYCVz9DDsanTc+6rvjRC+kXr3uoKCMiMME60QsoLWa2F+HoS
	 6TR2b7elFCEG9EBeAJQ6Ag3xaYkv+7YXc6/Uc2vU7e8QQckfdyJ+hCrXE4OaPUuZotN1P
	 UpEg68f1WYapOvwouJeIVu2ni2WATf/fOkm1DH5A2GXgqS3vha5DL/rBnABff77lMqESV
	 QHc5ZqdMuimhjg9ogTDsNsZIT9dvqnM8Pa8g11xVO6lwHVI7nvliJKKHl2upvl2as+0uy
	 u0dZezr9bMuIySY4TMbbaNS645QUyJGSX0zSQEcbirpjyWIBsNiV2fnB7z5VDEnuNwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pqMEuZ8A;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBED4606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBED4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pqMEuZ8A
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so3705895e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984196; x=1797588996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=pqMEuZ8AOoLWbmMZs+5tpxqQ4JFihjcXgHUQ427JplySXD3nzMoCkiaWR+1ocoTZXi
         ceOz4rzu/RvgqdIAgrVV3ul5Vz5P0A4I7p8q6y4Ve56yRxb1/igOIa/JojoI4TGsKCmR
         LPyjDjG70J4yNJQ7KMudvY7sgZnaOAvVfuLBM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984196; x=1797588996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=cg+S2kTHhm6sxUxFnd0hYiwZMdcl7IsJ6mFQBtJc+imgWWn3/a+2txR5v2AE7ID9+h
         ICRrzQ0+oDlO9S568PBkDLHvntmSzGufdKEmIUJmusgyNuib3dNJP5sK+Fnffv7KlCxm
         qJS2tHMrJlTlsT9MaxNDICczUoFk+qKgP8RtY0AzolwSRCGOS1k/RHajmNbpmWq88dyW
         sw8/7OmKsPI9ozCes7WZRA0GPsxb9Yy/kkW9T8NKr77r3YhGJR+v2iPMxuEucBdAE9rZ
         VOPJlfuXz5d/9sW6Hk7b+KHcrpqKPY9D9F+j4vQCMa8t7SYSDBYIPbTCo56va17BgMga
         XRYw==
X-Forwarded-Encrypted: i=1; AL+hErGNIiuPhrWW5SEUvRl/JHdIzfx5LSjzLFCPeoruBtPimRP811kowct8Q7xWmktySriuaPJtGp7ayiR/N94=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+mGzvTShepg9/Rgl9FbzvWG670F1miVBtZIdQrXYbh7PfMjOs
	gGAU6DwXbzdqWgFhvbuABOzh9WiDId7ERMbLpnqCBysFIn4HY6vsjit8lxE9CwIX3TI=
X-Gm-Gg: AZFdTZfvyiq6rJnt3JuGNQKrYRhTws+8FivBA9i5Q11dJnjlOrRs/59S94YNB7NZMil
	YbQg4tyxLtSiboQFpWg4NLismyMIqA6EJZHX6l9v6M2qpSmvEbv9T2GlHMp26zXBK1J1GjW/lDT
	I/GZzetSGd2YXStdipuGUrgXwIQ7G2fB9ZJYhlTePliP1AzRznpLC5fBceZyM5sDeMF0xAM24Ej
	6fbPaZEY32+TOsS/UpWJNf0BVeaem9aTUIwempkrijxwC3VMjdHSk8JSUKREmze0PwDTPCzWriq
	WShlrBYkXPvRJBBsCpffdCPLM0UFdiFAV6DjBjjUa7IZHWsVyP/eFbi+Di7j2YvNgzYwBngcmMV
	zb286fXvVNh4t2tCJlviFl0b7FnEpxhasWu+ErtM2jC1KTptvW9QVUmzIG+1WzzNOWSBX2gKqO1
	vPhJBLjUCT/KGt7KyM6OozIMWeqocNI4W08U0ER3Zy6XFNmzo1jGwKE/MfVmz/nSmHyhJsGlMnX
	7gZ9mN18suofZO1QFcvKiif4RfebxxYEFH+ve4bbaBmGe7CwzwFX9EThCWL5KVYpX4/Sq0EIAqq
	vWQAAxRwxzElQETSb3dQtMIkOOtXZNuEOnJZ6mOV69mPP8npsG5a/kRQDqvajlqDwnyvgw35HZT
	O/xL8pgb7AYT/uqrjIF5ZKCN4cYQ0yldyffdFWJxgpmbuSyQI0TBxxAMfRwfW5/RdiyqIHrLQ
X-Received: by 2002:a05:600c:e54d:20b0:4bb:71c1:3ca6 with SMTP id 5b1f17b1804b1-4bc27a253b8mr23335215e9.21.1796984196239;
        Fri, 11 Dec 2026 02:16:36 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:35 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 11:16:15 +0100
Message-ID: <20261211101618.1473593-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the panel is active low. Fix it.

Fixes: 33f1be2df81a ("arm64: dts: imx8mn-bsh-smm-s2/pro: add display setup")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
index 98dec3c42060..5e4c3f00412f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
@@ -96,7 +96,7 @@ panel@0 {
 		backlight = <&backlight>;
 		dvdd-supply = <&reg_3v3_dvdd>;
 		avdd-supply = <&reg_v3v3_avdd>;
-		reset-gpios = <&gpio4 29 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpio4 29 GPIO_ACTIVE_LOW>;
 
 		port {
 			panel_in: endpoint {
-- 
2.43.0

