Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908317;
	b=5SM8qdgMB8pWid0Pa2++joWhbqDAYDXSPZ4+0koQlC9Xtu2QCEbbhLC69yK5nsaDjPIk
	 N7adNSedCy8p9zw9KEphxyOdeoXqEWAAPWhV5UBuwYf24V5OTkCRjc4AOsag4YAA1VwtQ
	 wRhk6/z55DioIeoL9OZ6lVZjF2TrdVN7pLpsW7Kdy0gXVeBlqZgEWt6JBktUhW1LBlMbf
	 WzY4lHkPlJcR8qEXeM9UxAc5ganRdhcqxE+/f9Z80RwF5RzaHJ92p5oeGk1YLEbVsIaGy
	 W/NKCy9vP73Tl8C15QJj4+YDsB5LTN5aDhCb8zPEJKz9yyPQA9BiSKsSxZJuW5H6VQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qFw9nXzCN0LOX4vwA5ilf3p8v+oEkBPxJYorz2W+DV4=;
	b=SyOW2Yd0iZj0kWL29UJz+zFDewNPyKZUJjfT2mABAal8XekytgqvdY8vkgZvRyWEs1mv
	 bOLoquo4IzoNrPKQu+6IACX5p5qqrGj9xSlXdROJNaEvH4TvoNuNRTp//DvcFdzV4jxpp
	 oNsZszZyrGrSgWIfiPboWYsqNWY/oxDb6BEupGsfwCR2GypWkX4ZfL0QpixI3UgmBnl1z
	 4j4dpLthAWGUDZzo8aU40PYFYyHKAvJ/NtYcRt8AcqoEMgpz8Utpy67UpryyJvQlBuZuI
	 OcdQJ9vPg6kAk8/UdIY1hg3BeZ7AsLFPDEMvpOEy7wIwcerwoJiDU+i2O0BXrSg1B1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8W3fEaS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E92606A31A;
	Thu, 10 Dec 2026 13:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8W3fEaS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796908317;
	b=Er4G/lt38jj5R0TlbQrqpZbgHBh31fFlv7WHP5yw1zQgLJqd3rT2RVokFnhTnHV6//aj
	 QUTBDMlImGoIS6pfAlDOa6xg4nLmP11A0RVoONkCI3+oRngd5aLxxxpSoyQslBf0bEesV
	 TBcSPq2wj+xTOKdLe5hqP39FQALrU4u1aBexonFh3t7d2lgoybQTy/Kdsjzb5alQqqHKc
	 mlTcdOcUPiM7Z7/MmRLfxKuT8OZVH9scpfM84FRsfNts+LPuSfnXjw8nTRY5U9idgXoKF
	 ZfnqgYZzwUZirsC3anAsGACpyI8wKLGz6CzkVE+m9rZtimKBywqnbNEyHmqfjjog/5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796908317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qFw9nXzCN0LOX4vwA5ilf3p8v+oEkBPxJYorz2W+DV4=;
	b=DZWYw94KcWM7MTvmey5DqSw3P1cTQSee+w5BPHc1h4tfc6usLwzryRgHLE737wMvtmK1
	 V+EWV3scK3WGLLcgWGD03aS8Evg4tWTOqokDrDkIFpQN5v8sM+6Se+HOcJcrI8LAtJ3Eo
	 pplxRk144Cs61ufo+/iD2ZBcnrzgdB0es9yYtCSgTde9SUxyHjYwWNJI76zQ595bcGcRn
	 xBlPaqDYKkwQo7aHEYvOBdsc3+4R/2omvY35pMLnH38uy6pvzEwwsjrOhnfAi6rJ/qU4f
	 UiAKaPHUX/gKGza1SRPn9dPlzOtw1fbARwVvFUSsaIlzsO8g18bXw/c+oViopB4hVcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B279C1F00936;
	Thu, 10 Dec 2026 13:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908317;
	bh=qFw9nXzCN0LOX4vwA5ilf3p8v+oEkBPxJYorz2W+DV4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=N8W3fEaS1Tt0Gshm6QnZ8Rn/3zGwwEFF8XSOvCMAdE8Jr8zIjv6oT4xNbwjlvS3sF
	 x9ODZ1++1jmQJn75sFm6677/oBItxGp9LblkD8PpwzadJWaGGZaBtJWv4PM4cNoGv+
	 cHXqWWAHOyGEZfeRxBwo2oNL5FrQVyQcukk1vw/HKAkapVDg4Xt58080hnuikOW34c
	 6Dp+D4INftmkFwnNen8BqjU7QmDuU+2aK5KqhWwUET8nZdPNiQ7HM35xys8MUi+uBz
	 yXWBRuH35Wg6hErhv/a0CpskNirInwM5bKwjvytxuSLpVa4ecLNYWP2siAUcNWNk3V
	 WajTsg/USWjQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E58451E2C;
	Thu, 10 Dec 2026 13:11:56 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Thu, 10 Dec 2026 14:11:48 +0100
Subject: [PATCH] arm64: dts: qcom: sm8250-xiaomi-elish: add BT swctrl-gpios
 to qca6390 PMU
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
Message-Id: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NXQqDMAwA4KuEPBto46a2V5E9OI0asCrNfgTx7
 oN9F/hONMkqhhFOzPJR023FCL4A7OdunYR0wAjIjivP3pGlhu+ODu22pCSL2kx7epN9+1deaCh
 vwYW6CU8usQDcs4x6/IP2cV0//fC9bnAAAAA=
X-Change-ID: 20261210-sm8250-xiaomi-elish-pmu-swctrl-d34909789b23
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jianhua Lu <lujianhua000@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=982; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=smtawJfFkLsklh9ua2GfU5uQkUa2dqN1/cppiiopcNg=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWRLLZXe+8/w99tT2UnJTiH/eTnjhUwk5t+X/jJ72gfLr
 9c/J70/3VHKwiDGxSArpsiilxa0xyr45fd3L36Hw8xhZQIZwsDFKQATObeR4Z9+yMJDhw7aMusr
 H4hal3Jwz8GkT29Pn//688h1lY+tCx4dZPhfKvnwwt7L1yq3+8lpXbfbXZl9YrGcw0lX75NHfQu
 /hLxgBAA=
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

Add the swctrl GPIO used by the qca6390 power management unit, following
the vendor device tree.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc82..fdf95f0e7fa9 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -119,6 +119,7 @@ qca6390-pmu {
 
 		wlan-enable-gpios = <&tlmm 20 GPIO_ACTIVE_HIGH>;
 		bt-enable-gpios = <&tlmm 21 GPIO_ACTIVE_HIGH>;
+		swctrl-gpios = <&tlmm 124 GPIO_ACTIVE_HIGH>;
 
 		regulators {
 			vreg_pmu_rfa_cmn: ldo0 {

---
base-commit: 1745cacf888d9be5893e00692bbca6259cc46fca
change-id: 20261210-sm8250-xiaomi-elish-pmu-swctrl-d34909789b23

Best regards,
-- 
Dawid Wróbel <me@dawidwrobel.com>


