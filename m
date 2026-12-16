Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411191;
	b=Cf5HQVJlxop6oq2syrse95G6fQRl8PHbMLDcCr6pe7fGwkjbk6vDguaZz1BjZ0kH/uQx
	 uvyfo8Ysmso1rsJxUrt/zuDefSNs/1oJ5x0asa2z7ci5FDGl5HbQK8ESY+jsAW6Osn92L
	 KQd2ZdMWO4Qh0ZiggTC7xSPrLkd27oxo9HH1CJOjWaqbNMRLW99m5TdJMwpWuZV3O9SLc
	 ABRfZ5k85UXkhme4KglT+Slx5op+yKUqej4k3kucDRWfST2XFed5hk0jQbOG4k9IBk7Pt
	 Miq0aOtuCLDOW3kpUkh5OsqUp9Zw5wkd4VToqIMnlGJMxtKqWGOipOUcAz5Dv5yACHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411191;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=SPs1WoMjFfFB92aSrg0tbRIo/WYfZxCUREQGIea25JQ=;
	b=YcEHa1EbpmMb8pP5Xcwa0dCGiP+2Wg3L9BgkFdBzhdM7DfVahx2D6fUhNwL4iv6P3CaW
	 Bn+AoVBb2oOQFgLesF963CL679DYIV8WB+Za3n/NyOfHVRxi5cuJsd36zQn80nka2VPwL
	 LM6v8lFs6gx/O1TufkpfMQ1TKnLhIE2Nf1RcDf27u8K2sVsWO2W1hXCBrEqMXev2BrGYe
	 8x8mYeMzW2uZQac9RumvrkLlK1IlpRiX/vqfMlF4ZcKRyhJxKdxkD+Czreat1q/Q5A4/F
	 f+Mw8pDfiYYG23aYoT9uo1cs6fbFQNa3Zhks62fa3wC7/xLcUsBLNRthpFwKB0qxsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=OKUivbSl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VTWw1Ozo;
	arc=none smtp.remote-ip=54.240.11.37
Received: from a11-37.smtp-out.amazonses.com (a11-37.smtp-out.amazonses.com [54.240.11.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B6B606A31F;
	Wed, 16 Dec 2026 08:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=OKUivbSl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VTWw1Ozo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797411190;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=ooP8KxEzmY+8KmFeC8OoaeeGaQ84xma6UR8dzT/Sq/I=;
	b=OKUivbSlwTys1tfTJSEf+/vJXQwhSzeijyOtsv32lPvOPKGiudTPU3s/psliiYqJ
	qvZYKsv7WrsX2fz4bEyHBadB0ILJtShBXtuKgwi2WcbTn3A81YyWL6ICZfrJ7WIUfDt
	kr7dOJGtbYU7DaB6lgEdcLwhMybiCNTm1mv3R/84=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797411190;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=ooP8KxEzmY+8KmFeC8OoaeeGaQ84xma6UR8dzT/Sq/I=;
	b=VTWw1OzoxG6B0ZpOE3D/yqvn4LiotgiLoOjtnsAj+48fRzsuUiwL9eROxiMnGSL/
	SFetPGBUlq33aQqqsn1tUdDarfoaclMNToVGWEjXXQOtLSiB726O/EMLbnChZnMyMVJ
	xZZ+FNIjTgeal/GAnlY1cOnVbQ3JmZs9jQ5eCJhA=
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 08:53:09 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.11.37

This series adds support for the NLnet XiGuaPi V3, an RK3568 board
with eMMC, microSD, two RTL8211F Gigabit Ethernet PHYs, HDMI, USB,
a PWM fan and PCIe expansion slots. The first two patches document
the vendor prefix and board compatible. The third adapts KCrO's
board support for mainline.

Changes in v3:
- Use my real name as requested=
 by Heiko. Patch 3 retains the original
  author's name and the sign-offs =
from the linked commit.
- Address Shawn Lin's review in patch 3:
  - Model the PI6C557-05BLE as a shared 100 MHz reference clock for
    both PCIe 3.0 controllers. GPIO0_D4 controls its supply via the
    regulator, while the output enable is pulled high on the board.
  - Let SDHCI detect HS200 support from its capability registers.
  - Drop sdmmc0_det from pinctrl and keep the pull-up on the active-low
    card-detect GPIO.
- No changes to the binding diffs.

Changes in v2 following Sashiko's review:
- Keep all three regulators =
sharing GPIO0_D4 enabled at boot and
  during runtime.
- Enable I2S0 for HDMI audio.
- Allow the MMC core to power-cycle the =
microSD card supply.

The bindings and DTB passed schema validation. The =
board booted
Linux v7.4-rc6 with the v3 DTB from microSD into an initramfs.
Removing and reinserting the card triggered both detection events.
The DTB read back from the card matched the build before and after
reinsertion. The eMMC negotiated 8-bit HS200 at 200 MHz and 1.8 V,
and a 4 KiB read succeeded with the block device set read-only.

Both PCIe 3.0 root ports initialized and the clock framework reported
100 MHz for the shared reference clock. The two slots had no endpoints
to test link training. The PCIe 2.0 MT7925 bound to mt7925e and the
USB modem bound to rndis_host.

I used Codex to help adapt the DTS, prepare=
 the bindings and patch
text, and collect and compare the test logs.

  dt-bindings: vendor-prefixes: Add NLnet
  dt-bindings: arm: rockchip: Add=
 NLnet XiGuaPi V3
  arm64: dts: rockchip: Add NLnet XiGuaPi V3

Shawn's review: https://lore.kernel.org/r/7c930aa5-6111-4f04-98d9-1a0de8e2b=
b8e@rock-chips.com
Heiko's review: https://lore.kernel.=
org/r/PfgBS3E0SBGJN_FiGOv9zA@sntech.de
v2: https://lore.kernel.=
org/r/010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.=
amazonses.com
v1: https://lore.kernel.org/r/010001a2635f1257-8c41961d-106e-=
416b-ad92-44090471db29-000000@email.amazonses.com
base-commit: =
07aa4b02beee4a457f4d96b3a26d1a51faa2538f
