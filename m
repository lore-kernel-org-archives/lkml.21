Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677956;
	b=Nz0TeSZlNuKTdmdshRA/fpCmratFzmSucyw1MvX4+lyz9vLlZrwE77uR1TmkN9OPAfx1
	 R25Wg5dSR+L/H//nIVTaWaz9pXEC+F08r202QEj/q4oHUMxuPuXVcxWDNJhJbk7qsk+Pj
	 lVNiIA8Koqr71ns3SyuhJwpugDCkpNFd98FkgdW8G2f+boOY5Y94NFMVK12PXlEwA/1l7
	 EbsTgPLS7aeY0dFS7NZ3ZSAIM2CKb4u3o8X9zAb5pxCIy8tDCbuGWfQ/a9gnjr+xssbfS
	 V/Y3DZEoCADYloajibvb0Xt43Yaaz8+L4VFZf/+gbkzi40bgJj9iC6mzZS+YTYixkPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677956;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RWSrzN4Gz5CDUOe89XvsbsFK9+12AmTdL90hQWV8v3U=;
	b=j+rf7yqAoPQFYgW6blD+yKRqY1rMLbduss/QOCT9UXMEndTaxg8jPZfRcScgXc3tCzgu
	 PX01iKD55viDekgN5T2x0jyDJot2Q3uWbt1WLWPSTUEGogt0AS3RWHVD86a4cIGjnVF8/
	 tufCn5nnH9PLT8Ppd/qvGxJd7nkG/BfzlO4fD0Wk5HpaS2pVnCpAREzLmzkANaJiGAqFo
	 aHS+xhWP1qa9v51+g504De9nixAfomuc2ndRJ2iki8veEkC1sADam9Q1NHZNjC4NVPYWt
	 WuqU4dxyZ7c8y5jP6el2HWE93EM5LhafkRGIKSOwECLCqKpcNqPXP8foaSFIGMvAf3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4x4o0F4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530B7606A32F;
	Sat, 19 Dec 2026 10:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4x4o0F4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677956;
	b=LYCxUyaXBkD+6wX7hbdrd7i70mSiAIKoVypwfiv/2jsrGYZYC8hF+WKGSo6uaaZZhiQ/
	 3bWU5zOxxzIbAkv6AqDgGjX07h0AM4VZRzF8joeqqSLygNrdj+CBZGJvhkQBRvbuORl0d
	 OfMHJx4P1LObQ43uI4U/8hY+dSHumgkvJH0D4edafuw/KYDLfJdndwMnM5d73Ejf6P/Bp
	 IHNE7u9yEK9fULBhSb9bGkCO79y4kMTG2F0LAwTUoBINXvV3Gsh2dYO2w8XOlXitP50bK
	 E4O7R7C8lNfdHlvTC20xfLMR/Mbtp9CIRaJmesZeRLv9faaf52Cjnhf0Yv9anovleZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677956;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RWSrzN4Gz5CDUOe89XvsbsFK9+12AmTdL90hQWV8v3U=;
	b=X1WtSvKFWJZMoh3Xf96g2Z51xUHiKoNqYFDuWQ1MfF50N9qurJh8VN3mBMia8gZuiczL
	 mOumttlTaWfMzUOUDqznQkwlj+uErYAiusyppRvPyMgO2PAOmXrP+A4W041NNFHiDHZYe
	 yAlDLvnpeWE1AKiujlbK3ynOuDAUz52tShV6hxIySES0/rCPNbaUWZ2DRw58OfAe+biK/
	 Wd9ffr6aP0QdvYYRHoG7girFgedblLjtL3O1VnsZqSEjxOGDvOPG9u0LH0a89nF2t2YQi
	 4d4KroXbymBCiQAV7UDfN9U3qzgX6JVK9BrK2+KJuTJ0jlQrMRqJD0vcrZu/mU95/tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 730F91F000D9;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677955;
	bh=RWSrzN4Gz5CDUOe89XvsbsFK9+12AmTdL90hQWV8v3U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=e4x4o0F4Xk62FEGwGiYndN7y52qG1pAYnY5ZXJxsgrcN1UGtq+mQIl9sqP0C5n25Q
	 do6B/wMXvLabJNkA4+8mDwKWEp97UyPfmVXJa2OcrXLJGHE+vXherpMwsFSQ3gKoUs
	 H3r9vnPZMS/FbrqHP2MJm/cooRQVusYcgrLyVk1JSVSc5yOwgalmEgDrZCdqN13xlJ
	 r1cgTh3gKj65XIWAjVCCt0q6WmCXNxvKSwf4UNwt6a9Meull4i4PexxyS30C6Sph5x
	 BhLjV82UicgZwYO4+zGcwJZM8Y1ZTmzfu0/TRAugN2woDcvGHGgFrLVUvENYtqfxhS
	 KCcBhtPi/GNng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C9B0955804;
	Sat, 19 Dec 2026 10:59:14 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] reset: amlogic: Add Amlogic SC2 support
Date: Sat, 19 Dec 2026 10:59:08 +0000
Message-Id: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAHxjJmsC/y3MQQrCMBCF4auUWTvQBBvRq4iLzHRqx0WUTJRC6
 d1NrMv/8fhWMMkqBpduhSwfNX2mGu7QAc8x3QV1rA2+98F5d0Zjj1lMCnIcXeCBqQ8T1P8ry6T
 Lz7re9rY3PYRLA9qDoglSjonnNjWKjphkKfj3T7BtX3ibNm2UAAAA
X-Change-ID: 20261219-sc2-reset-cad16c5cb06f
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677955; l=1102;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=q6KWkwDRX7XSDYmCvbQF5wcJIEJprdt10pWyu4Cougw=;
 b=d+t9UkRV8z1J2nE7DNxZ4N8Yq17GKSElikSiA27cTGDV3Gjl5IE+xnVC98TEQ/AHCq5cTcCj8
 L/RCB352+E4CwRqRCRlpwEiXNBjt+Za5YEYO5vpiHJVii9jiCCJd4xy
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com

The Amlogic SC2 (S905X4) reset controller uses the S4 register layout
and the same indices for the reset lines common to both SoCs. Add the
SC2 compatible and reuse the S4 reset controller parameters.

These two patches apply independently of the other SC2 series.

Testing: Booted next-20261217 with the combined SC2 and thermal patches
on a Jio JMSC200A (S905X4) into Debian 13. The reset controller probed
and SSH worked over the USB gadget link. I did not test each reset
line individually.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: reset: amlogic,meson-reset: Add SC2
      reset: amlogic: Add SC2 reset controller

 Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml | 1 +
 drivers/reset/amlogic/reset-meson.c                              | 1 +
 2 files changed, 2 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-reset-cad16c5cb06f

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


