Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417171;
	b=dbQjkNpYvwL1459nHij/RmL64nJhiokgTODpiTFBYEqC0S5MwrD/8ZE8f4XOYovx+jTS
	 WytAEc1MuKaHNaS4puwm2gPuv82R2s767BjHUpSMEULLUZHvGI8qELVKrHYKZ0QsFNuzn
	 aEkjlUNwLfcFx98Itm4vtGZUHh8jTdV6QfXLNKV+sGesAQi+xUnbFyj38IywxeWsPhVUM
	 jTXzSWSE/KvLJrRsgPVTQz7O0cFACOwwgQUobYLRnEozZwWvNU+m54CLqRK12/ueRODZT
	 /R/xs3zoFJZa+Y/qaxR6nYzEOXM6L4g+TmWa1aLakAMSUZE5xCFWTOmzEfN1DrxNNFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
	b=iCRpCEiQ/TCTUiPjQYHRfhKH1LEfMWRARK74ody8msiVNEK6wfxu5haGw2so7syxmt1q
	 jeJDNy73mCnT/Z/ik2RFeGTz5gw5EIjUZHcCsVS9HFSvdnpRyun2Wa1598xG/sTKqtvfZ
	 JzyV/vw1aW16N4pUMOcG5UtNLzVEKwUOI4rfhS5xpR2oExDvb5MZcJ+FBBVSwqNK5Kc2h
	 HxBFSb2IlmOoPMm5MeI1qVo2dcDqKPbaRzsrC8zGm0+1bR+Rx3Q/B45GTdw6k/4bhdISU
	 L3aaDlgoWa+VxPioPdVXS89aX84kOPflo/3h/uEalasntBeq+myvPycx1sVshR/1sYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CfLoQpAA;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7721A606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7721A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CfLoQpAA
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2051599a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417169; x=1798021969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
        b=CfLoQpAABnMpquWXnhjjtZrXTqOwSjWS8gIkzUlQ3jXM0l2Ku2mwifpwtR5+mVp7Zj
         /mT2DQ7JR90GNoSpnavzMAraOHPgIj8van/Ld22P2FcQAznRem8tCxvQDU72sygNw8Vq
         b7xZR006a7W9sjQIaotOPuufysBimAdTgARC/IyDO8Tw/I8Orlz5p1ch8czRamK96sUR
         xE0G6yEM6eDamjb413c46qo1d23bQbr8aWN+Wtkubr8UFuBKtCyQnH6nwgbs/qm53ObO
         6uijxrW1Em5WWCUQCEkVYCc4YY+RJ+DzR6XP/PmIm5fbW9og4pvHi5p0abBwUPOX+TTj
         f+jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417169; x=1798021969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
        b=Tgz3g7kwvEf+Lbr0FfWLUOcal1QOsnH2iliHWHS+S/xIWAs8AwFcbBy8XHucVwKOi6
         8vTNazaZosJWtgJ0xXx4pL5F67MsyV4Gj+jtg0u5X/hIENpvVdFGfub373y7h+bA0d7e
         LlnJ6LMgAmSe7zgFnJ8+xqYXFhj7vfdrxZ0In49PED27uxqc/765N0fCnX/5MAlcflZT
         mrNK1YZyy+CENZdqiE4i0S6QVxKGs0VR2mzlwO3Y1ST65kbVv26fpYLP3fmxUYEp9wHL
         yCyuFp39tVfnYDo98fkUxa+pVGvFp5P7M4UJiskBXQ2oBxnmVck8RxixKtrB9VXWqjH6
         elQA==
X-Forwarded-Encrypted: i=1; AL+hErE68uy3ku0CurLauoTcyXY/473THZYXhicF8UhceepfjATnh021B/RHUrJvtz6VvnpjqfmAu3OKsEZyV+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYBjkUIyewI2i7POwFL8FK9BsQfO4En2jv2CnOWv5SZ9Li9v8K
	jG4yjxC8u0sKhOUtb2UuaEyqbvy4R1H5ZCoid0jkrRlZO7VUJdJ801HnrxlzxIU7rBk=
X-Gm-Gg: AZFdTZdto5fp6OGyQAYnjmUiR5YF6vDKa01KmFWFF39vtH9RcRbLXjtRHbjrc5xoif4
	wPqkV90/jEflD08PHE8nlRnEcrKWxJ2aAwOSJurKVnOyLGUk71ouPD95UByBJGGM3Zl1w1lH7XK
	LrKqfSyyPyHyR0kVa/Vt7ShaZLs+T+9pS9V5vivUN4QHpgp9aGHxrxDbFUCHh4/Pfk2G8oRGhdh
	zUzwyBooA9Jy/X+02wE8KL+ZZcBLSngsfSguTy98CRdWiGfolOFKBH1u+WSCQ2BvNmeOLB5EO7s
	KSya1cJ/kNbDuROeBqennl4C34p+WAImnk/i14og4TF/Bp8e2eVHr5kyio+CF2UHSr1yDZ0Q33N
	492TFmuno2j+khtcdDr4OVACfU+QUXo46WEk8nEYZ1ZYokUxJQudRJHwUxcbtxs22kox2057iBf
	hPU2NyMmimYbFaTzNosuqXkgEJOsf5hy+R1pBipjhSFDkIQmS+ChM4olokLOhKwrEzBtZB/drQW
	lD+Z1vMn33K1yQ3eRn/smyq5nTW3eAkDm2CVTzB3uI13YBwkoFuDrVuoh0ytXWbBgocB9+DsE4s
	qk5lb3cRSWmYcwIs2y5es+7eipNK1Uz9l1rxgw==
X-Received: by 2002:a05:6402:3646:b0:6c9:11c2:3baa with SMTP id 4fb4d7f45d1cf-6c9616da309mr1148114a12.23.1797417167654;
        Wed, 16 Dec 2026 02:32:47 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:46 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 0/3] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Wed, 16 Dec 2026 13:32:40 +0300
Message-ID: <20261216103243.345527-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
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

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel showed noise. The downstream
SDMshrike device tree describes both PHYs as v4.0. Switching from the
v4.1 settings to the SM8150 v4.0 settings restored readable output.

I know of no working SC8180X DSI user of the old compatible. The two
in-tree boards, Qualcomm Primus and Lenovo Flex 5G, use eDP and leave
both DSI PHYs disabled. The series does not change driver matching
for old DTBs. A board using DSI needs an updated DTB to get the fix.

Patch 1 documents the SC8180X PHY with an SM8150 fallback. Patch 2
requires the SC8180X compatible in the MDSS binding. Patch 3 updates
both PHYs without enabling them. Can the series go through the
Qualcomm tree after PHY, DT and DRM/MSM review?

On the tablet, the visual comparison used a local board DT on v7.4-rc3
at 1600x2560, 60 Hz. A probe-time PLL warning remained. A separate
boot on linux-qclaptops b46f2b89ca3d confirmed the live DT and active
DRM mode with the board PHY overrides removed. Both runs used
qcom,dsi-phy-7nm-8150 alone for the working case.

In an arm64 QEMU guest running linux-qclaptops b46f2b89ca3d, the MSM
driver selected the same v4.0 configuration for both PHYs with the v3
pair as with the SM8150 compatible alone. This checked matching on
detached device trees, not PHY programming or panel output. The v3
pair has not been booted on the tablet.

An OpenAI coding assistant compared the sources and trial records,
ran the earlier automated follow-up boot, prepared this revision from
the review comments and ran the QEMU test. Host checks covered both
bindings and the Primus, Flex 5G and local gaokun2 DTBs.

Changes in v3:
- Add a PHY binding patch for the SC8180X compatible with an SM8150
  fallback, as suggested by Krzysztof Kozlowski.
- Use that pair in the MDSS examples and DTSI. Drop the deprecated
  alternative and explain the impact on existing DTS users.
- Link to v2 here rather than threading the series under it.

Changes in v2:
- Lead with the PHY revision in the DTS commit message and move the
  tool disclosures below the separators. No diff changes.

v2: https://lore.kernel.org/r/20261215115827.1302369-1-admin@mswin.me
v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

Roman Linev (3):
  dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
  dt-bindings: display/msm: Fix SC8180X DSI PHY selection
  arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml  | 4 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi                        | 6 ++++--
 3 files changed, 14 insertions(+), 5 deletions(-)

base-commit: 457855803966543b2fa0d6407e87df50820ec572
