Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392226;
	b=zxpjLyjqr8f40o8V/qPThBcNyNNRuFrOJTDoPAgyc4aeJWm83Lb8G2IeXJ6OL4yhU+Ft
	 XpxrUGwY+XRXFNS75OUKrDvqyJzkoLmo8BFrIOoy4D5Jma3wAPjv2Whl1yL6urxsYPMU2
	 60I8UJjnnGDW4DEeEMNJT+VyZv62SpjnR/2SK/s+izVVOAXBeaELutu9nEcHeNHKHpevc
	 NNOhODvii3npietNHuXtuP8JvUbaQhmamCn54y2rJKy/WKY//Tza7eFvJBRaULJ/Eh5f0
	 5U/zEU0MCMvE8y0WavOuxNBrofk+s63iMlILF1esJEpgsAnDo94zdg9zAu2wZChzOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
	b=xzUivPNT+Qevnwf2pumj2C90BIrHRDUAjc4QymLdwV8WTBW+wJw+gJ/QZQ71QeBpkmxa
	 tnoNe7WeKCAhPnZ7QaMtDhH4MUmlooKw0nkuAVfMzDCgeIGt0CIrZF5QdvVnb5ZNqJHkj
	 bbig81SVm6CW4IheKQ3EfdprOHHbf3b3Rd6Zn9wWxE/x2e0eCyN4TmyrhizB6wS6mUY9l
	 ut2/dahnXcQktn6u9hsiAFajBMTrwUsp946U37GkKZC7Jt9NQS1fDXkoOHPA39Ww6W3wi
	 oic67Js0URTtknObaEhWv2Vu4QDJu8aNnIR87PlVBMstesLOAXOpUHOT1MljPA8wvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFA1606A685
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFA1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGLBy0K+
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d1aec63541so451936b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392224; x=1796997024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=GGLBy0K+sLUDRo9mRHXffL7WupoSqL74XBDYUi/SGiW2iHzDGzYAMZpP9IsMw3ECA0
         1e2nz30oA0P6pJohMDK9s9fVHLApMLAN1ZSi69bJfC6wYqa4lHB168p5LObtnhi4v+Un
         e/nAMbmaVvCpKM3kGdTQhmIYcEcg8xUP7Yx7ExRHGOv6FaGZ0iZvN9Coi5gKD0M/DoTM
         K+UnEobvy3O4pe60nsJG8FKSztSqelGxx7RQaayRrcJVtkQec+MZq26ZfiVi6wby10kg
         7zAY1SXZovQF8ZJnFqxfMoA8MOHqlzFbR/cPaiyVRRvbNXCgKvZ+Siu6ftcYxgLp7OTZ
         k0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392224; x=1796997024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LYhrgWg5Uvrfd1BPhTtnO5rtsHm3Mjc9XbrCznNXDg=;
        b=VuMJUuRs8wFPEYMxngtDr4fyKyqD5YOADMImlegMBxMrHaU/52LZ2fdcpEyxTDg0Qm
         s6lSGCPnHyCNtq60QrPCtzoKwAFTOEuDZzdF4RJUY+gvoeZ7YsUHjwd0yWJOx2HUnQln
         RMu6rr7nWCaxN/Q5mKiW0ah6mCIOQglQ14PMf6YWU110w03uDsyZvnBBlyfatm1Zadcc
         j9xJL9ACoyd75N0onakkzsDf0H17vKsOmel4GOFwIoQ55Cmn6YV47QAvikgXY5wknfdX
         OSdlNfCEbqmYnXvo2CTUnEpkn8h8fRd/rfuazm6r8aYAIIkwiyyVr51tOPXxW+5w1SZa
         b3nQ==
X-Forwarded-Encrypted: i=1; AL+hErF1/l/mCfhsu98EUXoZDIsSjZU6gxYPJT4ZgUhNiQ8KE0KfOp/o6QYvQNKxL/4EmGdlSNQg0BB2j6+2gH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSrpJqxq6D6LoQ9AJYrFv/Z9/qOgPUOPZHvcY62Ud0eUJJHvA1
	asZZlKYerH6PreTQLBtC0lRqz8P5a72xGSFIqMc/6X+VKSiXReHwq/o5
X-Gm-Gg: AZFdTZcNem5ykd9t4WlZYwIyFkv5MIarfSCi9RUStmgjz84cRU6FxDDI+5MQxiNXTTE
	QvYnXLyFBcZqXlK24uBCTrwO9aj5XA+n1cgCfSqoGCc4wjofpR70i3khJF9IFQns3HBbXqVONGG
	zKdpuy97x4YhuLk9pKGJ8gVcTbsQ7uCXyps9iFCHsYRUfxC3UltV/d/nSpMj27R6j6N4SY2hk3F
	f5PMscSdTxQ1HdFviW23ontIILJPURzmSIlJkGCkI1jpsZjstQpP57RR+LLCpLnW/7vi1dkggyp
	uhK61OH0jbO4OqBp8dK9TwcWMYN33UPkvr7iL+Y559OAmNW8+zMqUfoO4+9yWbmowlWTTqIRMvz
	qYAu5pKITWa0RUIobYzOj/FJQOEoGBN9yxb4GrvVpSP1rtVCo503VokSAD9DxRzFtglFA7mlGs2
	eRd9g5s0sqyBxnPQM/98RC5UEN3K15k3zkPsUhIrgYcI2A8zy0m7RKqPfP2bk0lxk0BDfFDb3ZW
	jMuHOVPnmcpgb06BrLemc/zjwJYmxc/h89C02iFIhu7ZF85oGaNJNnwhrrAEaNoM14ciYmgm8l3
	4Mk+6hvYijBRhcNfoOZ9HZbuwBncdAG+DXPcL9yrxWJtlNNPe1P2CGc=
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1783297a91.63.1796392223731;
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:23 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:53 +0700
Subject: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
MSM8953 platforms.

Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
100 MHz), matching the downstream MSM8953 GCC clock table and verified
on MSM8953 hardware with CAMSS CSIPHY enabled.

Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 drivers/clk/qcom/gcc-msm8953.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
--- a/drivers/clk/qcom/gcc-msm8953.c
+++ b/drivers/clk/qcom/gcc-msm8953.c
@@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
 };
 
 static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
-	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
+	F(100000000, P_GPLL0, 8, 0, 0),
 	F(200000000, P_GPLL0, 4, 0, 0),
 	F(266670000, P_GPLL0, 3, 0, 0),
 	{ }

-- 
2.47.3

