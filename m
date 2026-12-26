Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798317140;
	b=d/K2qWQ9sKTRGt45mLKJoCrB0YmUgSDi7QvGNUchNlR0rKJaugWYA1wtBpiIfEgRsVHC
	 FN+XafcvmI1gHZwmp+nF130vhcgUNlfDC2N0RyLIsQibzuaZffEn09IHnkxvijgLJsInw
	 p/y2QvzZGlW13FdNlejPw5yBbKLR3G8lqUnDx4sVXPyxYU8kQjBpMU8bZ8/nrpb8ko0BP
	 a5yAWYWNehUTESKOOzBTULHR8ZdBN/CXAfFI66/XvvhF/dRjcJzzjAcZq+t4+yIB4pMDA
	 SCN37CVTkjN206/QcwCB5TWr8g9iyBmcYARwmYGDjXuXZdz2ohrPyCgCAyugY2p/vSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317140;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R/6coEBlixuXWQjgsvG+1DqlYDHLTF+Oj/2/cCUNJ7w=;
	b=CIVnC63nUgYgBipbBcXAl5SoYAWpk6E2P5wXMM8vhurIzuBM8y0AQ5U1yyuyJM7UJ+IR
	 XBeaNpXacaeKOXn8JIjCWMJasil8SIg5ifNZTQafw4nElvJnl0IrJWEwZz9m1Xh6Yr1eH
	 4GdNCGRT5PGTqZk19yQUPHGOoG2LfJKYE6DCPP+BBBBwX/qJ5DUDtg6e3Gb8zb/UsN4u4
	 iHJXex2ZuwcHOnB9mNUW1qf6ilog9g9IqtKdoyG/s1lvJDb2oaPLTRgIpnkbfyE3PHCLB
	 3hxIqGtlg1Lha/MEkPOKeXBsimih67cOxe6hMEk2IL+a0i2xE4CdGT+KpvJ9IXT/5cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+2uj3uR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB835606A33B;
	Sat, 26 Dec 2026 20:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+2uj3uR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798317139;
	b=HL7quOSgztlAiEIXOKPFy/s2UyV7Uf/D3/MVriV2mUYsxZbKPjcSfeAsNDH0kFSot5Pg
	 0cltpN8htngWWGQux7gEEEuSAsGbAbnFKwDwlzNp2Q2panfI/nHH7xAIInZEf6FWkKxrY
	 nlU0OC5HvHyHrdYn8C16w3OErF4zqMCfLUNcIJZTg8RBusRGbEmon4U7LD0XhUJrmv4HI
	 FpNpPwm+h9bOZTCwB8ih5DtIt+YgthZgKdKV1Pwr7R8jQDfUHZ8AqjJjsSliQ1bcaAw7J
	 Kvpwd3pSct5fP39+sszVDUSH//HwHty/uVdHR6+OQAga/FUrqlBHp2lkitqc/POZBaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798317139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R/6coEBlixuXWQjgsvG+1DqlYDHLTF+Oj/2/cCUNJ7w=;
	b=LjphpYsRYS8PrTxml6hqk+QOcqdu17UMPHLRd/0dH4iZFSuZi9LDyDS86o2/VdpTNoFb
	 01+HfqZQiULYR9utsyXh4W4ea6OdmpqjNmfbEyQ70dISaIgtnb1Xfaj+IpFiYzp/ZW8fY
	 4+hPYmfDsUI+/AS03LoVY3A++yvp+KrqOfZrxv5v4jt6NFFt1St5ueM6WfJKGvIIZzdDT
	 BCGSDoS/Lxu9mUEa75GMOjQcyXoDBHxonmMEg9Cr3Z0QFztR1SvZJUBFc6EC84vhwfyxp
	 kOQ7d/D4DD9tFBnK8ZJMkz66Uc9YtvsRZxHSeGtJc12W6OMpVOCls0uD2jr4E3EZ8Gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F01A1F000DA;
	Sat, 26 Dec 2026 20:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317139;
	bh=R/6coEBlixuXWQjgsvG+1DqlYDHLTF+Oj/2/cCUNJ7w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M+2uj3uReiKG0jqDquQQm9sPdRwhAMGBlYEGkAx/5Y3cXM81lTLtEE3sOPQdN36hZ
	 odkLqz4N1KzC6ALIlj4CpGzvrbMTPzZBrf6A1+PZ7TQdhtmzLaXZuRSpru2hBsGF8W
	 NWJRs91RmW94t2tJxxGrMUcaygi2pqzy084ezcE4jk3y2dOWXfYa48LvwgqhyuYefO
	 XmwMryu8A+6G2VN1VnaO7Pd5ozzrzEj9GwUyFURsE8cc2eODenVo2WqEzdQ+Wu0jct
	 wBBoRWcCJmAZYGIUzsJjFjyqBxb5oV8cVyL1JwcUjfHPgwv7wKNqWHOTGNK8brutB/
	 eWfsnjMvjyqPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B559557E3C;
	Sat, 26 Dec 2026 20:32:17 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 20:32:06 +0000
Subject: [PATCH 1/3] arm64: dts: qcom: msm8996-oneplus3t: Add qcom,msm-id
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
Message-Id: <20261226-op3t-boot-usb-v1-1-e1592444dcf2@gmail.com>
References: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
In-Reply-To: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Vladlen Grachev <webholt@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798317136; l=936;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=OtOocOALpQYElyNc9hrGiFFNTA86WCVh8r1A+O9flzI=;
 b=gTPRd4mtgvBkeru8jON/zOqSl1myQ3sbSuLjrJXZMpRMzE1xWmMSmZwtPe4WGPSuPtCQZ0TcG
 CQRQJL6QDvHBhvTbQGbDf7Txb5N0b7EuYkMjgqpR+HBetmenXjI2NuG
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
Reply-To: webholt@gmail.com
Content-Transfer-Encoding: 7bit

From: Vladlen Grachev <webholt@gmail.com>

The stock bootloader (LK) of the OnePlus 3T picks the appended device tree
by qcom,msm-id and qcom,board-id. Without qcom,msm-id it refuses to boot
with "dtb not found".

The 3T has the MSM8996 Pro (MSM8996SG, id 305) v1.0; the vendor device
tree uses the same value.

Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
index 1d7b27c5aff6..7864fe9ded69 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
@@ -11,6 +11,7 @@ / {
 	model = "OnePlus 3T";
 	compatible = "oneplus,oneplus3t", "qcom,msm8996";
 	chassis-type = "handset";
+	qcom,msm-id = <305 0x10000>;
 	qcom,board-id = <8 0 15811 26>,
 			<8 0 15811 27>,
 			<8 0 15811 28>;

-- 
2.56.1


