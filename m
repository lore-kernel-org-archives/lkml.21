Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719585;
	b=i3f4f/2/Ar9UnmpMVf8tGpO5ruMzNfgFvrAJ7LGg3XQAIrkwnxhgckrIHdXmtGg5tOUC
	 SbYy2a8TBjwphcvbXLSHtzo0o8NfaycZPXdGhmP2VcoQ/cItyxSMZdugfRvKhJLlGLkik
	 ClIx8C4+atUUggz4SxD/naliRw5En8yDP/pDuQRxY3LuqwC3s0ej1J9eRx886uKROVpfA
	 iPhbceme9Oh6+oZ3Ji72rcuPdy4V7c1Anggf03AEr1TdS9ID4MASaUuTmc1H990uqg8an
	 NSgFeNv2STwb2GahdRG/nK0vQnA+dRTTMYGdNjyNknBmQFiYJDXWla6YhQuUVfcwrTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
	b=C5mJAfuKirnS8M3smsqk1V7mNlPCZOFdn8Mnoxg/kNIqITw20T/R7sIBg3Ax9Zs8NF5j
	 Cl3XwIE3w0XYusbzWoeUPZxR3Hx2KQAYM6JEhMDTUbrEebvTNw15F9B/CC4etc2sICCZE
	 XXkHQS3cnNApy3JRTU1xUTBLABfIUKfT0Jn3fkzJ77MOw7yvtKkPeIodDDw4Oqpp1xCZh
	 0giNBT/r7ughtAoP/HnyNGJ8eS+4q7XLwVbL4rpjGsEIF/AyNpro/VT1DwxVnxZbY93Xt
	 dLUzJdWBOgtZtiattru96e8a1WpGhfGtU7T943STu6syjn3GjmBXbZsbfmhk2y4Fq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ct21/9+i";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C065E606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C065E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ct21/9+i
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so5913324eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719584; x=1798324384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
        b=Ct21/9+iAsdOk0h75YxCskTMNtCFbCMs4WJKOX7njGOQ9E/JDaEPXkXMdxemV0teVD
         R32aX8NMTPUbHJlkFI718ONhHQjbesD5N0G0kKpmP3YFsgJfR0JqZcyfZtVvrjWvFzRj
         EVURWoZmnLFqclIN8/m88673KdwYaCPBJj/HuMnxA8MRF7D8ewIFlY6/XBA3TbHW06XK
         Gg1GcHFC9gbMNnB++8zv4t5bR/+HKQdzDJibzVFtZ1sBtauUV6ncQ18Vw2q0Sw4aKPZ6
         LPGRUyakOjMaCJMaQJ/mTSQ992Bm7maqinigXUutMzX+s30dxTNSaqkm8y68dtmzDgmZ
         gQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719584; x=1798324384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
        b=yk6H15ymQY5PvCF3CXvA53skhB2UBtKkPE7rKFXS9x/w8Jum0AyiEes127FceOpa+I
         oaAdo2EIktGDSXPU63qeSiZD3VbZtfSzJ5zs3TmnHmM56sqz5T5ckQRFdgl8Ae1SO95b
         PwLnJjgZwfs253MdlGnN8swh8Aa3wRF3sO4vb8NuyJqH0Y2x684pyunwR7R8JTMAkDFn
         N5yKKd6UmvrJL7uIjme6bNO72AlAi8NfHIEyhd9ioynEpZS1lZGD19oxk1RXTPURTANn
         TTLxYLA1b0M6ANH8xue6lrFBCqO+zG7ThWuShsMNZl+l1OYwJijhm3N61MugeP3oja7J
         Xxbg==
X-Forwarded-Encrypted: i=1; AL+hErEmy6ANAAyOkYmSW9CmnMcv5doHSqcYuwoAKKegUWQ+n9zV2ZEcLvaVh55APrHrif2FWbK7my0h21fCzjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr4sp9BIugER4+gvk7/SsCOdMl4bxIlBR0JSShXbSaYAKGTD3K
	ZSd4sFqtAnANfHKDmjDh53meSV2/VSkyXo95x94N5Ykq1gToVob6BIKT
X-Gm-Gg: AZFdTZdu1Cn3Um09fsyA1+f2EHj5aA2NfsQr7CLg49azUtrK9I+h/PhQQ8jGX/zKx1o
	rXCtXIbARirWVJ4SOA4lLMvheImT3ddBuY18mpdJ1rbdQOG2nJnZj1xWHwjstJP3Z17Z6nzM2wZ
	4DDzf/hxamdS01dBCiMrBN2y/Mk3DDT4QXdmqVq3vhzAt5QfqnGHtbuiZQ/OFtys8/k/LclGFP9
	bqVB+vZLJGwgZ+j6pgOGjrbLhVQbEKa+QYB877SKRTa0855b6Iymfb3C1CMwBmdMK5VZo4Pp9lw
	qSN+BtBhQmCL9nkJaz3f6f/0Yb/JHJ2iPm0J4K/LIGw3CfkJudQ6sD8n1Nxwr8F6fu6353Fg4TM
	v+9aROsWujIVewcZfGfVWTvpCbz07iAEpkAQsWyFX1wlx+8+GSa2/q1xDljDOy+2Y6nuYFPtqdk
	kwy0XznRyQW/iRBo6P7iDd0q7aZbLoUZezsa0TABtPsHpkW+WXmgMfpdCcahFUMIW+EN2DabTwy
	5YmL2V88gQS7V0WHsRZg/ofm1pYhSVouNBjJjiqv8PZSjdtUFlo4BUslmnmbKtlEDeul2zFbW2u
	DUfhOzdpHqUwR6BrPoxXCg5mZa/6VK4KD1Z+z3XJ4d3RxodWPIGD9OUxKdtc84AmplPBfkY=
X-Received: by 2002:a05:7300:220a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-38a9a33f097mr4517809eec.5.1797719583757;
        Sat, 19 Dec 2026 14:33:03 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:33:03 -0800 (PST)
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
Subject: [PATCH 2/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable the GPU
Date: Sun, 20 Dec 2026 07:32:34 +0900
Message-ID: <20261219223238.1640076-3-isenasakujp@gmail.com>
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

Enable the Adreno 740 and point its zap shader at the image shipped
with the Xperia 1 V. Use the Sony/yodo firmware directory already used
by the DSPs on this board.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 .../boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index 78e7cc390..37747a72b 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -469,6 +469,14 @@ &gpi_dma2 {
 	status = "okay";
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/sm8550/Sony/yodo/a740_zap.mbn";
+};
+
 &i2c_hub_2 {
 	clock-frequency = <400000>;
 	status = "okay";
