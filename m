Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125023;
	b=VQVQ84oDWx6QvaJEbFTn3LWIRhr/YpnlXHJ1L/tznoZBxWUa9UJrPYqZDvOnERr3uGNp
	 xtNNRMHXLoy/5nrCH5CUcM9GBT1E2kBSISGK8No45IbsOXATBamPZ8Ylex034UflvgYjw
	 jSBUWKkNWHTxN5Hk8OWeGLMR0GPuD04f23nVT/EJ7F5lFFZg/Klurg86u3WvS1MbmxgJC
	 PVMocuH5Sj/jnMvge1HyN5LTycR4ciCG3pDoHBNKwRDAmf9VCJ9Ux9LOHmjQzlNv0v+xC
	 Ab/Yhp2S/ZoIzZPehXIjbtAPXRXDnRzYCsNhT7sQu11/AoZc625jFPnmkm3HxbIiVNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125023;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Sk8tPSsbn/DNlpkO+SIT/GYa+4bIXPY4FUFYC+veZjo=;
	b=PNLFlU2gD7vvbpoP7lnCMvvNEw/1FWuzGRkFdoqn6ibDFDznCszBAutZhWSL38qX7gAp
	 daG94sAYKBCq3CdKPEHqrjOQAfVpKAiu0neBCpVRKUoIuLFZj9KKBsk9/VelZRQagz3EO
	 f0U1bO12WiKWH5Ux193aieARxMFPAObtd4rA+NABn5kOF0uiWX5vpve+5IAzsYhnjmtln
	 x/iPr46x2QxDgKrbK0SYEo00xxLfzyvoUpwSkv87iKqnq4okxJnYu8JYhmkR/kPojCf9y
	 bddf2gIex73tXSgEtMHoYJ2MJOtR+Z74goyFnrehQlSVhdhWdUGU9Y1rqREQ6Rq7kAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fwx/2CaY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23FB606A69D;
	Tue,  1 Dec 2026 11:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fwx/2CaY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125023;
	b=MLwv0ttu2p1yqf00tsBAhFvo+XBn2YGGiOtyjLdoMGM6gfjbX9xuJS6u14tIiUDCL4sy
	 ZgRt0U5VsYoro6UNcEe46qfCB6+cJ4XyNB19ohwasf/DnvmV/mSx6t1Yd9ZgHPDTkLFjs
	 Jtn39aC/8UiXHvpdjpJBKe5384AcRY411h6p+0HiJUYygVEEZegvWtYuSJqZ4II/OYKSa
	 yr2r1FiuUeu4F4Ov1gzIo8AYB6ToaWcPf5nmb9XkZZwt9WpNcZN4EHbfL9RbZKYw9/QFP
	 4JUOJlmWKNvcuIl6JCDpi5cYz0AbHdkz2Z3m4eO8VNzY7myQaQ+5i7CYd7EUsYRpeRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125023;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Sk8tPSsbn/DNlpkO+SIT/GYa+4bIXPY4FUFYC+veZjo=;
	b=nebbkIn06Tagd3srBblXJaGFypWhH1CacplRwTuxr8GSk7Mf8T0g8/yfm6igHd3NWvtP
	 rTbGWsElukrWO/KQx9KyD8EUdGPpA4rJpbZ3YA63CSxvD7Emxl1ICc7f9m5pqIjj55ztZ
	 vqpNyrRDHMd/UkOJiobjYp+AVd18Qrq+md8WqlFjNsfhdB7UEJV9to7ULOMSlZBHaACIo
	 NQgf70d97mNMc1lkpibDvSiliGzH/kJZ6MJurKc9kZjwSXzKNwqGqIqOGc+8K5vaiGMDo
	 0DfR6YxXPSJDxFLroMA7yoh7K739vC1fW7vda3mssb/llfCLtn3/AdIEViNetuyIjyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00BC81F00919;
	Tue,  1 Dec 2026 11:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125023;
	bh=Sk8tPSsbn/DNlpkO+SIT/GYa+4bIXPY4FUFYC+veZjo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Fwx/2CaY6eUGTyOv9SDm2EKrjBgU9L+L5UPWDNvETyWBMU1G7eEP+T9l7jg2FN0MT
	 36h/wpJGRhhVw+N4MTWe/ZGj87nxblinK4QMr8mpeQBKRtVyJh7tw3XigDIpMnpMRZ
	 sMVrefi+b8GWBXgr0iBWTjltin+esPMfr6ZmuAmeUTl8/bNLxNVL36Jg4zeVaU1wVM
	 f87g+j27xSFbmrw0AtahFmod8lU4PDOdewj/JRl7R9t+jyC6wyYtyCkLLtjZpWjFbJ
	 Zb3jw3dCYa5fri7Hz+t8jXqiebW81ykJQK5OFS621WH8Aoqr+R8IwNah+FRNWRLhzo
	 ZDt0q6wYGb8hQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BCA64ED57;
	Tue,  1 Dec 2026 11:36:41 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Subject: [PATCH 0/3] arm64: dts: qcom: Add the Acer Aspire 14 AI and 16 AI
Date: Tue, 01 Dec 2026 12:36:40 +0100
Message-Id: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm3CdBQSr2JcjMMvlETAVo0J4
 e6OuvwW763kMIXTsVrJ8FLXeSoIu4rykKYerF0xSS1NkDrwPc83ThnGyRc1cFKO7T5Kh9jKQai
 Ui+Gq79/1dP7bn5cR+fFd0bZ9AEIYhUZ3AAAA
X-Change-ID: 20261201-qcom-acer-aspire-ai-37432de37252
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796125000; l=1429;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=fUnpStjDWDNgu3wYkYeDZA5DK24TJ2C4Ipj9tuWcMMQ=;
 b=wZ4uDnYI28jRJsFXlvAPHUoIUlbERAsbgR8DXuasg2d+V/4J0d4fIFYSmTDc/M3lxkiDA7X5l
 7Qb50m2rCqiBuUvnehswtMP4/58s52iCufKBqpbH4Eb36AG8nG73k3Y
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me

This series adds device tree bindings, QSEECOM allowlist entries, and
device trees (including -el2 overlays) for the Acer Aspire 14 AI
(A14-11M) and Aspire 16 AI (A16-11M), built on the Snapdragon X
(Purwa) platform.

Hardware testing confirmed boot, eDP display, keyboard, Wi-Fi, audio,
and Iris H.264/HEVC video decoding on owner machines.

Verified with make dt_binding_check DT_SCHEMA_FILES=arm/qcom.yaml,
make W=1 on drivers/firmware/qcom/qcom_scm.o and all four DTBs/overlays,
and make CHECK_DTBS=y (zero warnings on both board DTBs).

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
Birk Skyum (3):
      dt-bindings: arm: qcom: Add the Acer Aspire 14 AI and 16 AI
      firmware: qcom: scm: Allow QSEECOM on the Acer Aspire 14 AI and 16 AI
      arm64: dts: qcom: Add the Acer Aspire 14 AI and 16 AI

 Documentation/devicetree/bindings/arm/qcom.yaml    |    2 +
 arch/arm64/boot/dts/qcom/Makefile                  |    4 +
 .../boot/dts/qcom/x1p42100-acer-aspire-14-ai.dts   |   31 +
 .../boot/dts/qcom/x1p42100-acer-aspire-16-ai.dts   |  273 ++++
 .../boot/dts/qcom/x1p42100-acer-aspire-ai.dtsi     | 1621 ++++++++++++++++++++
 drivers/firmware/qcom/qcom_scm.c                   |    2 +
 6 files changed, 1933 insertions(+)
---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261201-qcom-acer-aspire-ai-37432de37252

Best regards,
--  
Birk Skyum <birk.skyum@pm.me>


