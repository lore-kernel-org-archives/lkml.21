Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380082;
	b=3SJIfH6P9Ul1DzX4//POH6jiJYHhYxQvw6SUsaSjISGqWJS4hKX0ZQj9xGiSvXhXOwyx
	 /4BrOPb/sMdZwazJD5I0G2SD289E9DaTvtjNJSv9DxgY95XAcbdniJ3opB0rhn7zczIgJ
	 VdihTWmjaIOjp8QAXBOOOPNzKsn3UZ0LKBsdgts17BZC0Ub5QB6rfnzSpLx+lEOMeKGD+
	 Gy2umpGocgAG+N5SGRmMkG1SC8XXDcVwbuSyr0efU+jadBa1DtIUnYFDVQg7kPXulPY6z
	 e645LYPd3ovIHUKIhBBisdO+iUPnd/odMYRkjX9NJ9AKcJu4qBPEZr1K+u5M1fBTXAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380082;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bhCCbxywzNJ+ebnpXGCGlPUDEsAJe6VQYTQFCIXBzRE=;
	b=cWtMjgL9vIHh6j2FUF8TEZrovv+TRwj3xrvAvYWoQ6i3Vj2miqec2Cf7lGT6Gw/a2Igk
	 RcwZq6kK3B8rG2xLTaL60qZOobp9Dhj+FmviAKTxPd9/VYkWVSgn+Qd6rzv1qgUC1TpA7
	 2qA64t7oC2qlmfGT3WFB8NIFnZ25522ZS+O1ycMGD4NaJliWBeBJK4x8si0js8psRroBF
	 xCeKe9utlsKJ7smgveNe2WxwP7xIKYCH11rLHF7OML677vMMCEmL6ElkJWkF089vMngjR
	 WCDRPlUh7rGSZNiNkOEQQonsO4P/IPhhi/8+dmDz/Bsr4hMjdID8iOpjC6kD5bG25KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y413v5L0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC9D606A322;
	Fri,  4 Dec 2026 10:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y413v5L0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796380082;
	b=xUDhMrEdetvn+3FMk7x+Tp8FnK7g374UPohgAa0jt5YMZ3xsfDle+micdnc/0yoCFpfQ
	 c8z2CTPryBu3KfEgYFMiWAtYbbBeeqLQh/U9d7299W653Dr3hljgphlsuowur/JYtS9um
	 1RP3rUqExX+lzpBTMLNoCxD+V9S1OArNJjwmVvR+pyHR9DQtMMSzDg8k6Y2G6JfKP1RUc
	 zYwtvX8pzkGdQ9qrIIN4QJum/otD8/xx/iP9iInHgu/WxmUUV4sD5eWDB7xQ0JXk1JCg4
	 JKMx1AsxNJzsqkP8iX2IHUMUAt/9BTqHH12bqh+8p8msRAXfLsKBDrEZJjBJB/Ob30Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796380082;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bhCCbxywzNJ+ebnpXGCGlPUDEsAJe6VQYTQFCIXBzRE=;
	b=s9lS8GrSIShY7NaduKbJ5sU3JguULMUsYQomxnyb4cR7fZjXylLh6/adRWuRCvHa+4j9
	 e4e8s9rUCc+CkW7bbqxKZBjHIXlgj3iEvABrFSqXGHaJFhzokku+uGzBhf+cj3+ypi7Ye
	 11k7Twt9B7G/pRoGzEKhB318uoed8vHGkblqtUYX6V/Ob09X79HY9/yb4mkKOj0hq6W+5
	 NwKVSnDZI+Ot1E07i03GHAgJ3AEyQ4SokxjT47jLw5hNI61X56QxBmx66mlDnZpXfAUx5
	 fmhJ5u5IgbDXEjmDZgWdvXjM+y0WTVvEMa8qQ31KmigGAYO+bS9o5PEuST63oKg0e2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D4C2D1F000C2;
	Fri,  4 Dec 2026 10:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380082;
	bh=bhCCbxywzNJ+ebnpXGCGlPUDEsAJe6VQYTQFCIXBzRE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Y413v5L0qaMfKZcJEJY+aJRSJz021rIReSiaGYCT36IjTC6BjJ63cJaBKlA88FJHI
	 uXMr+A0B3coI4zbr13Jcv/Rs0iG5jYdHgRMJy3fX3mFkwowHa2j7HwfP3TtriHt5ep
	 YEpVquMa/HyWQVr5RuUw1gvjU2q3Cphskg33GFMts96l8irkMrbLgTf36heOOYHh4j
	 FrTBfxeLzggnr7puqx1woXW+iCWfuQYoTEINDQbIrm80rsSd/07nqOIT+rP/dSjP5b
	 3ajcDy7gqWip9yf5IdyAeW4oER2mLryaMY6ih8vQLjoVix0uBtd7QSEhlCA4MxYlJN
	 olF+l+YmwN/Zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 605E24DA20;
	Fri,  4 Dec 2026 10:28:01 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8550: Add Xiaomi 13 Ultra
Date: Fri, 04 Dec 2026 11:27:58 +0100
Message-Id: <20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1JmbTANWqJXEReTdDQjNJaZVAqld
 zfR5fv89zZQEiaFa7eB0IeV37lCf+ggJsxPMjxWBmfd0Dt7MsusRQgnw5oKihmLmsF538fzxfl
 ooZqz0IPXX/V2/7Mu4UWxtFR7BFQyQTDH1KZMazlOqIUE9v0LoI3otpUAAAA=
X-Change-ID: 20261204-upstream-ishtar-dts-62881c5928c0
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796380080; l=2444;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=QHrGhSLYTZGDewsIAuMo/8JncSBrpz/wbsytmoigl4c=;
 b=RUjj9myJ5M258sJ545jUt08RKmvfrZmbRHTOBvaz0qEqI9xFJOu4yWV5d07m4WQUZYBqXygmn
 0FsI6cq0dW6C5i0Lhx/6CGTFVyfDj4qNy8ijwCQZZu5BazH2nniampl
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com

This series adds a device tree for the Xiaomi 13 Ultra (codename
ishtar), a phone based on the Snapdragon 8 Gen 2 (SM8550).

It describes the hardware that works with drivers already upstream:
UFS, USB-C through pmic_glink, the keys, the ADSP, the GPU, Wi-Fi and
Bluetooth (WCN7850), and the bootloader framebuffer. The display panel,
touchscreen and audio need drivers or bindings that are not upstream
yet and will follow separately.

Wi-Fi also needs a one-line ath12k change: the WCN7850 hardware rfkill
input reads as "radio off" on this phone, as on the Surface machines
already handled in ath12k_core_broken_rfkill_table. I will send it to
linux-wireless after this series, with a link to it.

Testing: next-20261203 with only these two patches, default kernel
command line, booted from RAM with the stock bootloader (fastboot boot
of an Android boot image that carries a small chainloader, which starts
the kernel with this DTB plus the memory node and command line a
bootloader would add). The tested functions are listed in patch 2.

Notes:
- The USB link re-enumerates once, about 11 s after boot, when the
  ADSP's UCSI service comes up; it works normally afterwards.
- The bootloader does not provision a Bluetooth address, so user space
  has to set one (e.g. btmgmt public-addr).
- The framebuffer console shows a tear line while it scrolls; the
  bootloader keeps refreshing the command-mode panel.

Tool use (Documentation/process/generated-content.rst): I prepared these
patches with an AI coding assistant, Claude (claude-opus-5-5), credited
in the Assisted-by: tags. It wrote the device tree from the device tree
of the phone's own firmware and the existing SM8550 board files, ran
the checks (dtbs_check W=1, dt_binding_check, checkpatch,
dt-check-style) and ran the tests on the phone. I reviewed the patches
and take responsibility for them.

---
Zhongyuan Zhang (2):
      dt-bindings: arm: qcom: Add Xiaomi 13 Ultra
      arm64: dts: qcom: Add Xiaomi 13 Ultra

 Documentation/devicetree/bindings/arm/qcom.yaml   |   1 +
 arch/arm64/boot/dts/qcom/Makefile                 |   1 +
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 816 ++++++++++++++++++++++
 3 files changed, 818 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-upstream-ishtar-dts-62881c5928c0

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


