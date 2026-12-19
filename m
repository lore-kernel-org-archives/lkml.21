Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719578;
	b=q7Ql4MySyiTA6eSTp5p7mVrivmGM84oHJQYdkZSm0dtMtGUhS1qXY2iHGk1JHCPiRIk2
	 MLIw1tgLZOqIEXEhFD4txk3a/zMRWa0Y2EHwxlpWf5ZEjtebMMtk5L4ZXlfJO943WIf4c
	 p/YHwMuxP6oeWlMAALn5Qt6N8VPEZorHyaLrdSKy2F31h9AdC+sDFVamh1Wf7gYJXxRSy
	 D+B2u1Jzdy5TYzSu21haxp0d5ozE83IvXoB2cycT4+DsBvLFf4hLcNBrC6zcPeh3Paqo1
	 9b7hOPuY/hOY32J4KFIF78ouQ6fuIpxXZS5SNV46FGLrfIpjyBE/xrpC5dqjAHlVhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
	b=px2nLN+X+tQOLm0MI/QVGVyQyK+kPPEXueJiw14w/ZR1YPQXTpgkvtjo5yPkgNgtZdDT
	 sRlaNNgfNpnslMdwDdejO/vC1ONgwZbygr0VQD7Bx9p4FZ2ZSLt1R2w9srp55kdJpMkxZ
	 vhrBUZFHdQVjkn+BaoClF7/KXCRxYAbBxYVdytDgH0pAaue/bJS6imthM8y2AfIzHpGET
	 5LtmdUWyiPDRDYRU/6Vuy1Dz/oGwleqBZwQN2QyPSCV2tJ12jLxkpuhBqTgyKSxyPdSeR
	 5zUDUfmItsdulxafK+pbL5f8lCS66io+gaCHxhvFVUggLcOkmtL6EWrvFwx8amnXeXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHj1NDq;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F97E606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F97E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHj1NDq
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5473001eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719577; x=1798324377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
        b=ZGHj1NDqdAlcOeQIMD0o502n4noYjXIaqKkLoi3bw7roCdGe5QZV4ZbIEer01ZzExN
         ETCjFHzYYBzPi8TH4EJx9KNDNwPDNEtJLAxXXTxJQE99c58zYgukVGUCpOul6pIcO9pl
         GJyesakVozJr/T2iMnK4ReU61wBC2UVo1ULPhCQoAjb8PUkuEBlhTI8H/jLQ3h/EJKC8
         TGFCsjh7zUaGZv3srm1VBcrssvyVtiie9wG3DcmD/D5626S4qInngoswRiI77RDaGfUj
         KEfQLZBfohHAjUbwCmqHkX/PQD4/TvSXTYG9TTP7+fi4mlLO1xO/2YOLRHnjI3vnSYLg
         lxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719577; x=1798324377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
        b=Mo+Qmx+b6Ke/5GSaRoGg1fbVlMRYR+Am7LGZzyebOtgXjbVwOLi/hxCxay0hjZXjjq
         oFLCZL329pBm8Gb/TA9H00gT2MkZCkQpfjnDP6cQkLYOmjjssL2cxOZ/P5X8bXWXoTgc
         qjXEoGR+F8cvn2sGtRJTCTToOpo93KZ+fPy8blYnrVE+awrMVkdyMsgcZPeb8bXCcBbu
         0SSvX+uD4TT+KUAY4tT9JlXJQ3sS8qb29zRO1cbcS/qr0Y4JvbDxJjp3pBPFumiztpJ6
         cPFfAtGmXyWuj8eYsPOVPBSib6Nyt0PiBL/u+6vs/fHr2HnU3uWW/1YbSrp4vnipAn0O
         xOlQ==
X-Forwarded-Encrypted: i=1; AL+hErHclPGoBD9iagE2mPiU/D4yUPPjW/bepAhQQCuTlzyGEu0ZMr9C72kFn93gAeXOGn7Ayjo/eA20PqpoIZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9aLPku0I6o3IOFhEOW1YuhNbarMGecg/EcQ9k2SO2oU28pMvf
	5sLd2/Go9AwrbOtDVruWskDa1WwQfG33cekGsIMSeY2J4xMdXCu4G1QJ
X-Gm-Gg: AZFdTZfuT0v1ukcVLL1XoPe3g37pFtSqK/cH8taIelGA0cpwN0uEQ3wv41G2onqgFK6
	Sq7ypGPUgeub0+QB2cpi7Q7uJ4qU/i3N3xUbIA/P2Ium7cUxpX1rScQjBrPFt7NOcRYP+MLbbRV
	jgtQP/1E9MT4qLS+5xbOBZbg3COdwarJdy0FYQIJLM0M0qB3rJLcwCJRbPHfj0GFARUCol0++58
	9CP+1rtFNnmyDMZ1/FOQUvd0zxh46TYMu1FXQPytDLJFeGfYZ8FhtnMB3Wd30Rg0zt8EMEhw1lU
	ogEzsVmluP2lH6U2Dvp+dtRajSPTs1PMkiOHVkaD1uWfzkAZ0nBN2R6XOHilFotWm8977vT0cSG
	c3kz4q9ktQd6w90JkrNQpkyqLOkIjW/nwZhWy87xvTy8RJJxc0Wb1Ud+7krTwTrttZJQMw0J+rG
	ME47qptThVvGMfqyrhLqRUsi5J5xFO9X3KL1g/nY6I+NGywN4QEYuZrEFYgncOw8lFwBu0n+1I/
	oEEDZxhEsLwgPd9LFwO3a3JPvqOTbx/J1j9qhB9Qf1rbUljwh8AJT/vfnhFwNFu5BN9cZuKqghr
	uCD5jQNT2XLcpsYSt5vKpSN8FFHj4JPnHQ0L4kOOIiDPMFK0eu0=
X-Received: by 2002:a05:7023:e4e:20b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1c1c3fb7567mr2408183c88.28.1797719577458;
        Sat, 19 Dec 2026 14:32:57 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:32:57 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable UFS
Date: Sun, 20 Dec 2026 07:32:33 +0900
Message-ID: <20261219223238.1640076-2-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219223238.1640076-1-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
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

Enable the UFS host and PHY so that Linux can access the internal
storage of the Xperia 1 V. Connect the active-low reset to GPIO 210
and describe the supplies, including L3G for the reference clock as
on the SM8550 QRD.

The Sony device tree on the XQ-DQ72 limits both RX and TX to HS-G4.
Use the common gear limit to match that configuration.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 .../qcom/sm8550-sony-xperia-yodo-pdx234.dts   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index a23ebd3cd..78e7cc390 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -751,6 +751,25 @@ &uart7 {
 	status = "okay";
 };
 
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+	limit-hs-gear = <4>;
+	vcc-supply = <&pm8550_l17>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&pm8550vs_3_l1>;
+	vccq-max-microamp = <1200000>;
+	vdd-hba-supply = <&pm8550vs_3_l3>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&pm8550vs_1_l1>;
+	vdda-pll-supply = <&pm8550vs_2_l3>;
+
+	status = "okay";
+};
+
 &usb_1 {
 	status = "okay";
 };
