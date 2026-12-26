Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798317139;
	b=hb23D0I9wutffiU9rEYZPCDZ9lXmlDG61xTnLmgosAbaCBR5XwG09BF6BaHk9zcU6gxu
	 1Kq/s71YTucxuWzeGEAoImmLMZ6jyepNkALEeKADJdtzIejhNaMciuICHBTQvvp5ym9+y
	 LlrTCWyGH7CCA1Una6Y+m11dQKArwD3Lt3iUMLaPcWAyj7akciYa46O+hzukV4Dn40cq8
	 /F7m8Fz1Vk55nigiauC35RXup46nIzVx/D0pzvht3xzsDeYeEJho4zpFQXERU6/83mrJi
	 VXFCTnDzbOBscoJUodDCsvkVf99sbatmpwRS5jPvJDoIbrPRYedqCWq+7ZsX7ua4NYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317139;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kDK3qp1Tj8nOkZd+NFhL4QBZqDV2GGZVmCqQepyUiig=;
	b=ijuUUY99FoDcLbQVBQ40ioeFFaqtfiLtvaI0prx2i4uesbuam1jb033ykLfD5AXYjRSA
	 k0qQxqxSnyZVZBGJJwtgYHXiPtJrlGE9yB1rZLR1cFMWWkax0H6k4c5CVrP4GyXO+MOZh
	 z7urLjAPzemL68ZrNDjIy+/ECkx2CUDyK+uD+QALjyezAI/mimRkVA5ldotHzShf8D7XD
	 mJqPUfhXK6waoqE2urJUOPTHU7KazsqiD9ky1sKSh1eupD/+CehAIcJAjCPdNrM9v8Ez0
	 ZEwmEF+lxpeGSDfwz0WSk3/zF+BZTvd8YVYYvSLoT8nz4RVXhi22dyq3yCynQhXQx2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=StoETrrd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E6E606A333;
	Sat, 26 Dec 2026 20:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=StoETrrd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798317139;
	b=yv9a9sbb6NXotAve+SfOA4o9DFficVtT9E8DpOCKw+7ni2EsSTQjGWF6fxfK85nF3G+6
	 qB3n+5PHVoYvgsT3F/QHw9JMeaXF1n+rCIsBTxX17FG/BcbNvSPusMp92S6eK/c9M23b/
	 B1AlaBgFUstq81hdsAnfA6f1+BRNkkvPSgcHnXb6abqS7iPEgWTiD9ZulsrHClH1x0btC
	 mbbphhhYehpi782WkW/4bLlJL8R47bQeSYG+4Jh2yFc3N9YKAIAkEkSGtq7HO4JyeaUdi
	 Nx3W+ZeKBCs9eLi8QwbdhKDuye+Lmf5Cu79XoZq43CXjoyMj1V/MbM+rxCkwMPpDr0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798317139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kDK3qp1Tj8nOkZd+NFhL4QBZqDV2GGZVmCqQepyUiig=;
	b=SFJ96iFJxiTlxW/S2XaXqsWEWPRhVLTy6DDbAAiKXQq9l7g2YkhwEChf17hEzO4Om+97
	 3S6Y8nRqFoZyU8iblsqzEr+BMSN9l3/40d3Yh4UqVr9QpumOk+SLAYc2xnSw7X3+L1UC1
	 qtERytq/6RP1rSGuL49NGmcQD9tIcrWh65U/JzwXLHaITQVy2ptHGmH+GCytTSjVU6naV
	 vbRoE5D7Tt9HCYKPYEp1jkn79krYohuCvGbYXwn2Dly585M2YUZWYFU85vNZtXbSpBdSH
	 GYrm0g5bhQzYMs9nUul+7RnwzcHNcbEvUZG7zf2yU81QgPkAd1m6njD6MEuu2MbUARQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE0E51F000D9;
	Sat, 26 Dec 2026 20:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317139;
	bh=kDK3qp1Tj8nOkZd+NFhL4QBZqDV2GGZVmCqQepyUiig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=StoETrrdZC0BkoMfIbNdpohY0kaQnq/HeGZby64T5PvlJHjaUQ8Z7iH5wYGlKnf34
	 2pbfPKCwlbzMl3Ke6FcPxR5ADCKi0pVOX/DimKjpMXEj9vH8NiO35nZkubHQBerSup
	 NMg3BSclkrvZavZRjRTOCaiGb93zTx1fkiwJt5g6J/vV1OnWz/Z11/PZnXLRLkZh4Y
	 2oNmziHwvDwb7f9Rg05cp1xvtdC+IWhMKJzUf2iT6ZCNXJZIOFmVtKOI66yVK7QuKq
	 ZF0U5kgrLTDHSB8MVS5F7nUo6ixP3Ngc2MsL2Ayx1j7x6UxJLnq8YD3f16eGvs84RO
	 2Grx0KgRQTXdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A51257E5D;
	Sat, 26 Dec 2026 20:32:18 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 20:32:08 +0000
Subject: [PATCH 3/3] arm64: dts: qcom: msm8996-oneplus-common: Disable USB2
 LPM in gadget mode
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
Message-Id: <20261226-op3t-boot-usb-v1-3-e1592444dcf2@gmail.com>
References: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
In-Reply-To: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Martin Lillepuu <martin@mlp.ee>, 
 Vladlen Grachev <webholt@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798317136; l=1015;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=PjzbxAfpYnHUlkU3WhLYo0SqVdB0JjTQArh90o0AR3s=;
 b=aqVSDzI/evQhp7DlFRk6K6ivhyNNYqDlYNbVudcy8IaVVDvzX5spzD+mOimJtQwSiloRP7TZK
 SPzR/FIxdQcDLxXVeuG4BhDHsuIW8EB+ktJCReSFiUqW8r98BNLy7Qt
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
Reply-To: webholt@gmail.com
Content-Transfer-Encoding: 7bit

From: Vladlen Grachev <webholt@gmail.com>

With USB in peripheral mode, USB networking to the phone answers pings
after up to a second instead of a couple of milliseconds, which makes
ssh over USB almost unusable:

  before: rtt min/avg/max = 2.364/714.877/1052.416 ms
  after:  rtt min/avg/max = 2.242/2.347/2.569 ms

Disable USB2 Link Power Management in gadget mode, as
msm8996-xiaomi-common.dtsi already does.

Suggested-by: Martin Lillepuu <martin@mlp.ee>
Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
index d6613cce5a50..81da8c0de162 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
@@ -796,4 +796,5 @@ &usb3_dwc3 {
 	phy-names = "usb2-phy";
 
 	maximum-speed = "high-speed";
+	snps,usb2-gadget-lpm-disable;
 };

-- 
2.56.1


