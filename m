Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798317138;
	b=Fv9bOt9IvPHKWEp04n2Lpy14r58iaupjH+FrjQUNc7KcOjYpwEijfJI6EX7r1kDfUsOu
	 4T7ixy5lReJPpL+BGb8XtfzjdrPtpy2q3x5mxbsJmcbRuIen2F9Ih5FFTsWmUe9Cs9sTu
	 o2NplSOfxGxxPLweT1wOYY5mnfoaEyi7t+RZY1Uy/irGFQsnV/Pt6JJDP8CxG2vP4d1Da
	 1+VFECkW74hHQK6Cp66GOicfTj2GTa0gzXpJEber8ivo++4NNigsg4IjtYZXBih1e/nIn
	 1xqNgmXD8WZjy7XMxf5im6oiaKhtwC/FLIT0FeghPyOL3E3Q4bj1D0X6KXg7u92cxGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317138;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KL1FTM2KEAN7uYZLE15AMFfaE5H358KqFzXxJunnA4I=;
	b=toULNTpEz+w5gSBdD7ob+MwuJsIhAeWAZK36PyZ7+x4/c1PuMeRod3qyhwYp7KzKgVeT
	 SlSrayCdjHPB98MJ6dqiuyIxSY53SqUmiWf4gHkfaBHoLRVZK6yZBI6mfsQwYh2sPon48
	 4oCICieQAf1ugpIYOrhqH9k+3TBgbHZW+/uS6C/aIm5/EkHx4n6JL9lC03aMRz78JiJyj
	 jB7TjxH3Ou5og2q9iyyjqP7Lxu05aBnC0D97PiOlgT/rheLt5W5RRSiaakwMvCeIBrabw
	 BjYybrTAQSqgODyc/6BbS9lIv1JSapynLEHV+aBIbxckTFIoW9bsXxkQgj7eH0evAEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9qBKKzO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33FA606A31A;
	Sat, 26 Dec 2026 20:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9qBKKzO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798317138;
	b=CS9YHl1fDZj9VworI+bEv6WDDu53K6FqYr8HmCXe/1D5BmGEWujb1sNV9gSaOpiA4FDn
	 DaqmB6QUw9GjUvgDapBDmSQAfgXoQDtUjXgb9QcMGXsZdDoUbDTFJVTRQd+CSQR1TgcFh
	 XJtaVLyvG1RYpfxb/FoMDcphFkskfYtlpyHpiR5EDvMMM4pj0fCUZLjQD1n1egAtSNgko
	 hWgWMZr5+xjlPWMeIQmyc9bZ2LGxBhJRGU3LVfBuD26/kCEgmIa13HciZxJ1wpzCEya07
	 s7zZ9CkZkAZPcM2Lrae04j40dVNLt4NI4K66WTCI/GeLZwG885EZww81JH6dYr8GzyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798317138;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KL1FTM2KEAN7uYZLE15AMFfaE5H358KqFzXxJunnA4I=;
	b=RaNqwCMc2/kOY8oid/273SYyMDVf2GhwwE8ipTbOGq/pX56Ai4+zevpCembECzpQlhQL
	 6KF0QDuJVPuUEkCE1C6ILdv9f3d+x0M5aYXjtxBtsefjcoVATMwYvdW93EqldN8lK5N7B
	 UwbAYASI0rhqDbsEtEsqT/FXzFBG6kZvuwe9IlalUO14YzWgTOEYgljQyl+VyfVMMunm7
	 +WJDv7/uAAh9YBLCtB0mngYDj99+86xjt4LFa300zCDdqNECbJ4UsYqiCpASD+UT/mQNd
	 FmEyCgKGbVEUbs4cdjJfyDPU0ND65MedgBeqi8TAeAORTK90l8DzD5ZPgDlPfG8mmoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E29C21F000D9;
	Sat, 26 Dec 2026 20:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317138;
	bh=KL1FTM2KEAN7uYZLE15AMFfaE5H358KqFzXxJunnA4I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=j9qBKKzOWlaHZmTqHNQiBLOpB8caMo8sH0rND4b6HeTiz6MjOzVcQwbBiBXzwXaqw
	 +kpJ273pSex4d76Aks6bqzDBLydWJ/0bHzrS6Z7f83jiryejoF1lI3SYlDXFCOjSHt
	 6ytQKnkbyCwQTjrISDtWpeHVnbRRMkmp8jBY9t61GC5RfUbAChyV3emhKpvuonyN92
	 OJCm76HFM0r9ckumVqycJLn9mtCtIZ+a2sosrOk3Ht7AOPKp+mqhKyX33VVg4dhTve
	 Y0PkfMU6gV4XfJCOYoCdgvcAKHEDhHSCQp+FBxKjXMFQlcQJ+Wu4uA/dzkeBc3QUjm
	 j2qxpsc2TcL1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B4B957E53;
	Sat, 26 Dec 2026 20:32:17 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Subject: [PATCH 0/3] arm64: dts: qcom: msm8996-oneplus3t: Boot and USB
 fixes
Date: Sat, 26 Dec 2026 20:32:05 +0000
Message-Id: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMz3fwC4xLdpPz8Et3S4iRdE0OTRBNzw0SLVAtzJaCegqLUtMwKsHn
 RsbW1ADotNWVfAAAA
X-Change-ID: 20261226-op3t-boot-usb-414a471a8e87
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Vladlen Grachev <webholt@gmail.com>, 
 Martin Lillepuu <martin@mlp.ee>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798317136; l=1558;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=cY5JS/akOEw1Hq9WcbmojWaX9hn1/gYd5+fB76YEAps=;
 b=bnmmtyUCa1SOAv52m6GFJ6w4LpaNdpKx9AciVuJGBTrkkbnLmqcu/eyZT6b87vanXnFa97GXo
 k/5vJLEAS6cA3XEPQeLSqtdWHZIqEEBpZ7X9pmaohsUXNVc0glU5Goz
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
Reply-To: webholt@gmail.com

The stock bootloader of the OnePlus 3T does not pick its upstream device
tree, and once booted, the phone does not show up as a USB device. This
series fixes that:

- add qcom,msm-id, without which the bootloader does not pick the dtb;
- set USB to peripheral mode, as there is no upstream driver for the
  Type-C controller to switch the role;
- disable USB2 LPM in gadget mode, which delays USB networking by up to
  a second.

The missing CPU OPPs of the 3T are not fixed here: the CPR3 series by
Dmitry Baryshkov already switches it to msm8996pro.dtsi [1]. These
patches do not depend on it, but patch 1 and that patch change
neighbouring lines of msm8996-oneplus3t.dts, so whichever is applied
second needs a three-way merge (git am -3).

Tested on a OnePlus 3T with next-20261204. The USB changes are in
msm8996-oneplus-common.dtsi, so they also apply to the OnePlus 3.

[1] https://lore.kernel.org/all/20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com/

---
Vladlen Grachev (3):
      arm64: dts: qcom: msm8996-oneplus3t: Add qcom,msm-id
      arm64: dts: qcom: msm8996-oneplus-common: Set USB to peripheral mode
      arm64: dts: qcom: msm8996-oneplus-common: Disable USB2 LPM in gadget mode

 arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi | 2 ++
 arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts       | 1 +
 2 files changed, 3 insertions(+)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261226-op3t-boot-usb-414a471a8e87

Best regards,
-- 
Vladlen Grachev <webholt@gmail.com>


