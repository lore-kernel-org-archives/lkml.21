Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975010;
	b=gw88UHGIj8CltZUX+DIuzSYl2afYZ+QhRol45gF17N3lslRvhEnlOk0EcRAolqzVYJpo
	 1ItWgD8uFpTkkMTaoqXEYASC/VdtIxMWAGNLSOzOABRfVRiRNU4RoL4GSY9kBCu7pzhh/
	 8ON7wRxmB+Qid5IVFpRoNfuEaFDnlit68euC1EvioXLfNqpRLTeBdZIJx26IaZJdxpWdF
	 KqcqoDesPtJZoSOlQA+xrJHOWgvMMrB1Oh/xx5vdf+bjCkMuuSlknKgwcPOMxOAxRJV6R
	 wINJecHO6Ft2cfdg+5n2sd7e02zsUN3tRb8xo9hs3d/y9PZ/pN/LJ+UYZZiOk7c3ciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
	b=UMWmMcaLivlzyAY5WTh1MLMddXip8R2956tTu2ieZBca6+ini0OA81yu3SEHcY0+3dFY
	 lxVQv05kb2dchiNHOIza6D+mj3PzNZHv/R6kTfymgjbi1ziQYH5+Q3tMwKfZQXrP6vXZc
	 DyjpD/8Nh5voqj+o9qBf3QBjd8Gdp3h9B1JfOvYujmxhuhpn3zmUYgOIPQN1OM6E78Z9T
	 gZ6fFSRBYWdEbxa48KZRtvT47ZsLhPGs+lBTcVtLwz+H4EJuzPhA89FDC7pEf4pYmpxLY
	 lgs+ho+NPoZaRiN6wbvjy+Z2d/wjIVkAZQMQJbTkEDMtzxdC1JI4XXYclIl+VExv1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03790606A686
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03790606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so1344043a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975008; x=1798579808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=laceGLcxqcHiZbN6RBUxbOXBlBN42qqHXZqS6iBBtA03cvm5sIIX3hV/B0SLoYTMgH
         /PBxyWZ8NOwpJTugwYKWDo1PBuAnjl4MYd3zrrk8/meFOTx4Dis0gQE8Ho9oi+dgqufF
         OCQEnC2P/0D8KOtymg8ImepSkcRkyoy16MEUhsv28Zww0EFpm8ejgv0SKQdNTwhpW7Ug
         vEuX20ftuscpvpKlg8C/lBqIPUdxS/AkEoedXB49Qr+PABv8sedk5XIi3VUfH6oROelK
         XL6GkKJXOsmXyST7px19/eVqdrzdGc7LnKN6/FIoUxOpOEv21Y7XpedTlViI+8BAgXjs
         Rbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975008; x=1798579808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=quWnzigCCiqIt/zkj6m9E9LFnHJMqT+KihBJDpDttAyCvxANfcDoILALJl+FINg4aw
         nL5BvEn94W3ZwO9gC9XUe+JED9rYAuLsD3w7bDgZSZXCjn8nOtKjIjpBUyANXziROY+c
         HX2eVJ6hrP1qzUPTvHpW9vBfywEkwCwJr0cu1gBAi2pUWWYYnYyHyPieCIHUbqFbOPIm
         EyV90xOydlFJn8jqN2qGsfv43PaQ3ez7VCgygZxyqL2HJUJF/DJr5mj/ixxy1R5G3mm7
         YoaEPjS/DGNuh+PIdDmYDU6jwYhwSzlm+gCX0xOIqdIIaxdfcLoKGoGlfvCCiYx+BPqE
         WfoQ==
X-Forwarded-Encrypted: i=1; AL+hErGtpeWX/0h9SX8KDhRatD7ERrmtzBXxY5DYlE5kcO7LiC2G29kmIGWrmI5ZBRrGgIvb0eb9Z/VkPWSA+lU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsYeHx9hTV250Hu/ojBcDrKljbkAU0JyqdWtReTc3sZchF6cM6
	1cgQPLpgQeCSqN+onXoIV6JoCkRpD0W0A8+P0FJp12J1lpcNnalX/kzXLkuWDGdjwQ==
X-Gm-Gg: AZFdTZcw5Q1I17iY7/vJuwsWOGVqDPednjWCf4wtUdKsczvb+Saj6YIta6mAJ0ZYLQK
	5GVwgsLa5FnV+1+O411eVX4SzrDIBnk1M+ynmTbVvU3YAVDJJNKS1R9FtLQFTtZX3LO5g2rdFdE
	IqWHbh/1GgJ0Lffu9hi0S76NT74HAw2h9yeHWBqpa0SAMmQ2sls2y4cTmBcoYJd9czUinUfcy83
	o/dnfWNrRMpnr2AM43YEXDtYVwkLTLLSbHlwNuJIU9xHjwZVXOZ/4uIjOkfBGkJCJ/8rrXQ3yah
	I4It9WXhvQ1EpsGUKmPWaaQlvQzcnDbBY1AHKTmD+XsU8/VX85rzOuZnUJQ2dYs43WSfJRRaS1o
	mQxLtsJMp9+3Ll8uEm1OuPa2r9Q2DSGLFFRlPKX64NvETacCXIIEdiLA9H43GNExjB0knwIOoMh
	vUrCcsFKgaMF1TQ/P1mmOn8fPP1cm4ak4v0uH9qv95GB1yzkRJw4uRZ0p1jGaY2IpsadteufSb2
	VjcyTpTQ7JmJqZm+ZeOM3V3RnhLrUI525XvtHJ4HUVKcM5MdBt5akGMXEVUgdeWJrvdW1RFuXFU
	3VuOaDqCXZDoOaf8n+/+rwotX8/tAqJZITWg9UAIwnKTzzTW5ZJRjfjfdHDkSpp33PjiXG094nh
	mNF2Y43tgCwKsA2zhDAx+fgbM8d4YwIlyuzWwo/L59pHMM4C7bQzZ2NO9m1q1jf84pbYWwkXmAk
	E/kulzTOjUbJzW/U9WyDXsNVSNrfrFdN6vWxjQnQ3j2K7Ah5bkXqlMIpovD220NC1Wevevtsptr
	XTehzoRLvYVWiAgl6rGNiGZ/fCS2fxrVKM9ZMaC4S1HNqvnS0RmcMgd9m1YB6Slt9lDVhwBHTLT
	w1rug6sUyORQruuRkMCssbdK3q5KYcLSt3YhcyC1RKCmJjfTT06X
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr1877054a12.18.1797975008479;
        Tue, 22 Dec 2026 13:30:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
Date: Tue, 22 Dec 2026 22:30:00 +0100
Message-ID: <20261222213001.1600696-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

The binding names the USB3 PHY PIPE inputs usb0_pipe and usb1_pipe. Use
those names as fw_name, so that GCC resolves the clocks through its DT
references.

No device tree passes these clocks under the old names. Keep the global
names as fallback for device trees without the optional inputs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/clk/qcom/gcc-ipq8074.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/gcc-ipq8074.c b/drivers/clk/qcom/gcc-ipq8074.c
index 68c080d49154f..d8f3c87b2a80f 100644
--- a/drivers/clk/qcom/gcc-ipq8074.c
+++ b/drivers/clk/qcom/gcc-ipq8074.c
@@ -929,7 +929,7 @@ static struct clk_rcg2 usb0_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_0_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_0_cc_pipe_clk", .name = "usb3phy_0_cc_pipe_clk" },
+	{ .fw_name = "usb0_pipe", .name = "usb3phy_0_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
@@ -997,7 +997,7 @@ static struct clk_rcg2 usb1_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_1_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_1_cc_pipe_clk", .name = "usb3phy_1_cc_pipe_clk" },
+	{ .fw_name = "usb1_pipe", .name = "usb3phy_1_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
-- 
2.53.0

