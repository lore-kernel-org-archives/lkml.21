Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125025;
	b=RaW9gJpw1bkqjES/uG2sBsuiwa2xJ5iiDR1tcW62MpFppKTjYLkaIWNlxobdzO4WWkpy
	 /Tnb5+M/V6criMipnVmr0Fj2baSgBTO8f2Inqu6VJ+y+b32dBQKQVbjC/HfLIMdJ+pIHh
	 1AIK8KzBkC70QH0ec4VQgH5kAz2442heaOxRtFnAn0gFBrT8ye5/3K1T0tiw8LR7n1FrO
	 9n9z39eT0KvXPIAn+ekpXZ5qX76SHIdk6MV1TlvTP65b8vqC+A5YaiimAgXNadwyszE6i
	 +LRW0Pw9r61IdYIyzspIeMqJskG3W/bijZx5dECvj0jkyJkUrS+ZrJA6fNpv5N7ffCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125025;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FmMDqFawZTIJD0P0uoxfEp+C7YfI2lKd82JZoOca0kk=;
	b=2APZStWt4zzcdmGs2vcEZXt3/CJnu86n8q/BsG5QktfiluXb5sal+UKQvg0dxiFrbSGQ
	 9Kqq7Nq4WtvPuC9f/UCEhItDMmpB9CyN9/CQ29Qk/4vskbGAMIk01tuF7VREgiCTOOKPI
	 iNUZ1EPGtPSNmPQDFst2ZQOfWfJNndE62QvHIzJXjCw+1Kq6qnIh+jnHfssnIGmeCX3uJ
	 Su50RDLLBdmyM2LMUjfXVtwSQXqSUADUDMRLfBC7f/VMqJ+TQ7r/bIQOUsCGHoG080+sc
	 vlybKPZKzooVQXqumBHi7AdtO1u/eoo/wICSRTZAuPjTFSqWQQhy4lhwEC3UyB0BZwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCp9rb7Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68FE606A68D;
	Tue,  1 Dec 2026 11:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCp9rb7Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125025;
	b=Q4JgxzrKRMiruq4Z45Rr5TBe5+LXFH9ougceGWiDp13s5kvroRR/PT0NSUW8WKrejXNa
	 vUGx62V10DUaN/zD13IFPQvq/ou9dqZtMqfpEVxqlPjQp9SMwpU3oNr7urqhtT/UbHj94
	 RJVC1DKRrGmOKixLenOJW3n0amvMj/KbT4LoE7FbFuP/nPCi/LKy7irrxDu9+XoODNxJM
	 D/cQHiHPEMQb8k8ljFRjXUJUenWVlmpidIW1E+SbmvR24SSKEewwj4RUOYtfPKdyOqYac
	 RupjW5DXddNq8wF2OO0KBJIsPpW3epDEMfi3y8FyuwGEEah4vicgpxzuX5GRLdVA6SA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125025;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FmMDqFawZTIJD0P0uoxfEp+C7YfI2lKd82JZoOca0kk=;
	b=z/+2vrHbUVEmmukbVEmmA3mlS34ahKoTlp96TZbRNPjTAWhkRt+a4lUKXV+gU/+MO5U6
	 y7wDCbr8IouOCHbCwR2iaKr3E/KOfF/XlZTaPD2Z/3kKimP0ABsXn8jzbmAPLhvOE7FWW
	 kcpdSuqFJgBI3tULLqhtIy2uxjlYH5fgVcYEMDzefgriAFkpVOdf8P+5i+p6dqdoc8JQD
	 O4/HkhabSqEN4aD9NH5UvRyyLdNqWMHArOuT5RbhbTBAn53jbLup/Geiolq6pw0vnvU8j
	 pVp8SBKsgm3zlYYnGUuNFHQ0nXXuGPGIjrB/zkBKAuJK+vaItYC+XXf4XXxRv+kIy3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6529E1F00A25;
	Tue,  1 Dec 2026 11:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125025;
	bh=FmMDqFawZTIJD0P0uoxfEp+C7YfI2lKd82JZoOca0kk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SCp9rb7Q/F8EorxgWN3Uv4oy3Sw2R9U8JAo5VOjKmzdtJog3mjxqTG6TLBB7fp3d5
	 BTQnW9O4bkXPaiV5mkuRn8H3T3q83tWTKBKJUC2O7aOQ+srW7eTKhubSqhoKDWe2Xq
	 PWFKICsSvINF6snHHC6Y6FZMCezq6Ss4nHp+tMkgYqMrphclerrUEV3++/eVNTXw3J
	 6EnCxsq4OaKW1rKhCMuDFaEoSK3rs/81j6W9m1d7yu042iixqN5Wb4vjetPs7tMpgw
	 gjNbYTx5Bk6Nan3viteyLcCg1Koj7m+0w8a6nD7nGvYobAJ112WC+Fmo8Bef7To4L8
	 Ok3eX3JU5DMSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7C6C4ED84;
	Tue,  1 Dec 2026 11:36:44 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: Add the ASUS ProArt PZ14 (HT7407NA)
Date: Tue, 01 Dec 2026 12:36:43 +0100
Message-Id: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm3CDCDRqxgWdSxSE5mxBWMk3
 J1Rlm/x/wLGKmxwLhZQfotJHDPcoYAw0HhnlFs2+NIfnS8dvkJ8ItlsmDSSTpi+rsaTb9qK6ra
 piCG3SbmXz/976XbbfH1wmH4zWNcNx8Jd1XkAAAA=
X-Change-ID: 20261201-qcom-asus-proart-pz14-92573a4753ae
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796125004; l=1193;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=Kfkfhwyr5++en/LKD7u93GK0URzVMetGNNshlKsIce0=;
 b=CcPoeAISIjka7DtsG0fv+fMMN10Tq7uSfLfXU9iLjekjiG9c+Ec2gp9k0tlwkyDC0oz5v3iAv
 4YT8VLuOurTDjecMOo2n1Gg50EOsHPm1aJNCX1wq2ZEb0dUD1vNYj9V
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me

This series adds the device tree binding and device tree for the ASUS
ProArt PZ14 (HT7407NA), a 14-inch OLED tablet with a detachable USB
keyboard cover built on the Snapdragon X2 Elite (Glymur, X2E-88-100).

Hardware testing confirmed installation and daily operation with the
2880x1800 @ 144 Hz OLED panel, Adreno GPU compositing, USB keyboard
cover, NVMe storage, and Wi-Fi.

Verified with make dt_binding_check DT_SCHEMA_FILES=arm/qcom.yaml,
make W=1, and make CHECK_DTBS=y (zero new warnings beyond the
pre-existing glymur.dtsi fastrpc compute-cb schema notices).

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
Birk Skyum (2):
      dt-bindings: arm: qcom: Add the ASUS ProArt PZ14 (HT7407NA)
      arm64: dts: qcom: Add the ASUS ProArt PZ14 (HT7407NA)

 Documentation/devicetree/bindings/arm/qcom.yaml    |    1 +
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 .../dts/qcom/glymur-asus-proart-pz14-ht7407na.dts  | 1017 ++++++++++++++++++++
 3 files changed, 1019 insertions(+)
---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261201-qcom-asus-proart-pz14-92573a4753ae

Best regards,
--  
Birk Skyum <birk.skyum@pm.me>


