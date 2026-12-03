Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310001;
	b=W+h+pxdjFXsCXzM6Bj+et0G5/NhK/wfoBZ7bUfY+v+6ku3h7VPu+wj7eavLvEZTwv2pq
	 +hcF1JGg2NPPR2g8wzbdfapmkNMVwWQ123vyjMQztGWiwpByEt0f8K++ImNq4eysQHs0w
	 ud7LhEBjmugyHkF4nkcGUHo7HV7RZxDdYv9yJsIJLt0B3lw2SvI5NOyG5VaRwCn7Fvrck
	 vuBjop048HYvIw/rWZ21gERSZn2tJ5Wxy8AyxvJt9xG4ddXfJZUrLfQ92akdaTu94yFAP
	 xaa/kRRc4xe9F28MMPyE9qt3SfHe2OaSTtAlsWY/+GyXCpo5J+vbu/fdZW6TW3fORHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
	b=Gt4n2Boj9o/mLknc9Z9MFCfkVNhNyDvQBhNtcJ3vAsHxNXETChV5j8J1puChdk73GbzR
	 KDwg4epqx47ZWVZmQmqP88lqcNy3yOqt0w/jU2f8P0pbrbYpQvUqDqKARGCpeD0JKmbvJ
	 EIV5muJmT+9L1UH9w8prEehRcaBj3qewzoDhCzPAqkoSU709CqhtkwZ7g1Tvbvw6DG9Lx
	 YWVnYr4dFIBxrh2GiIXWfVPFj3uCO2uTDj2BG8jDxiLfQMbCNfVnQ+hRWv/T/ljMvnWmz
	 L1T0WtZKo5cmkrL78Rmf8BJnBtfTDrhaxvNgZ89rZauDseoSKxdvifmkOxRpZuJ5KDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m675/wXq";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C96606B38A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C96606B38A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m675/wXq
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded3aee68bso605937a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310001; x=1796914801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
        b=m675/wXq8DDb1k32NxPJ7oU4faziAzKwb+mun8gfwlH10f0T9ipzPQN+opBJmvXHtT
         6d6213bsS1ZqcAFOZSW35Kw0MKQH13oYu9WsnnTD8DyMqFcMYIdm6iiTkIG65r+CYfdb
         IaFIcBM+0aAz1V0zZYMS1wzIUGJCG/4Jcopczv7UtmlYZwGh6D4EptGtN1ENETGGdiqD
         vEhRpvb86FLiNFYlhNLm1eLyRgGn2C2O3lVUSoV23OgrSGRUsXVVlMz2bAgwjIONy1a6
         4m9D+1lvctdaVBodsB3NylV9YwN04NxKnN3PH2EnBSQfDcu7BW7m1BBjJhAw2htMtZ9P
         4VMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310001; x=1796914801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
        b=SSo7RKQYGxhY6Ngg94P4X4yWhGpdxP6kw00qAUOHiM3zKEdsquIrF4FLObV09noqx3
         iDIthAwjUpluZ28b9JJ/yzngRE0uLZQPGhNl9DXerOMDf3K/6L0Nz9rZyTFT8XunMOf2
         71aTmwVMdj3bIiBKIASqxYkadmdtRKUdtqnQ/zwUjDgCgcJiVAc41LTJC+6ha0Znc1HR
         VOC5ES7XldxKrAQywuUx5f456MRFrXR9l0xlXwHtxZDaR0/X1MWOkIgHh6iqMp6i+8qx
         BRL0pdRtVP37eydLuUo9+OQT1TprfqGh0I++Turl/wPJ4B1HVWmOEmm2grleh6YxAf1S
         bfyQ==
X-Forwarded-Encrypted: i=1; AL+hErGXmjqQsvC5YLpaB+GmJHGidt3xNL6Lq7bLAv3lcAEI8disAOtHqXOfiEfCerUxmnPmGM+KkVQJFqbsvSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+p2gOYOZjU6z+uBUJSUesUyMK6hD7Q2pYT47vlxU856AT9wPgH
	sIA9ca5dCaJotiB/JmPhofV2KLXGchnwXs4nj1Zu9p+xIU5+V2XEXYN+
X-Gm-Gg: AZFdTZf5ENJX2IZ8DfnP9Y91LctT/wtxlA9LjTvCgd5SBh0VlvHnHaUTd1fBfgjmEAK
	cqZfIuYaKya2SowKUy5HZpxiUBYA6IVJMH2KITasB9cxG01sQoamZQIre4hmFzB5rlxbOTdGfoz
	CtFT0CzvEhz0E4iD+CFeBtI8i3OtDlQ51KT299qAR+PF1CelV0fcO+IJK9AcM+ZpXsiTwmbbPlN
	89hFOlNM0gItbTOYN4+9Rw13Dn5n4vDWL8Od3Mjj9NkDOTKQQ+KYvl9jS1kO642xKdr/+A4/Hsw
	xRZXmyBHK6xl7ItJHpFud+gDI2+TaHbOzPBm+tk4AXw6E5CKPC5As54QocJnrSLXemFCX7yzqcx
	wbsaCoYVi5/nFOhmDF1FoxUK+8MTwB0SHppALgF6oCHy2AF6p3DuZo6+yvK7gnEXrSpPIhyXIQI
	N3mpqm2Ba/AHjVjKEmosnuKiMi5UGnWZrWH4Khnif5HWUIrAEaPalKBElWM3oh1p2aI1mnqwhIw
	/paWlXc9VljQLpxcTDcVpOm9drxPBwESgm54u0SJ1ytuJs01Ia/lO84u/mYP8OR2pr5EYUV53YA
	KCxsuyn8IJrFwzS73OCpGRqV+7ijL8GhYYUW7JBorldeRAAlAq2S2mn7MA==
X-Received: by 2002:a17:90b:2e8d:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5cb5f62d4mr1409743a91.4.1796310000643;
        Thu, 03 Dec 2026 07:00:00 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.06.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:00 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Set the peripheral ID of the Kaanapali DCC TPDM
Date: Thu,  3 Dec 2026 23:59:51 +0900
Message-ID: <20261203145953.1889-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

On the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with recent vendor
firmware, the kernel hangs early in boot when the AMBA bus reads the
CoreSight ID registers of the DCC TPDM at 0x10003000. The vendor
devicetree sets arm,primecell-periphid on this node; patch 2 does the
same, and patch 1 allows the property in the TPDM binding.

Patch 1 can go through the CoreSight tree and patch 2 through the
Qualcomm tree; patch 2 needs patch 1 for dtbs_check. The series is
based on next-20261202, since the TPDM node was added by f73959d86c15
and is not in a release yet.

With the vendor value the upstream TPDM driver no longer binds to this
TPDM. If you would prefer 0x001f0e00, or disabling the node instead, I
can ask the users with that firmware to test it.

The board devicetree for this tablet is not upstream yet. The change
goes into kaanapali.dtsi because the vendor sets the property in its
SoC devicetree, for all boards.

On this tablet with firmware 18.0.12.104, where the read works, the
board boots with this change and the TPDM reports the fixed ID. Users
with firmware 18.0.12.187 (global) and ZUXOS 2.0.12.043 (China)
reported that the same change fixes the boot.

Joonhoe Kim (2):
  dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
  arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM

 .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi                       | 1 +
 2 files changed, 5 insertions(+)


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0

