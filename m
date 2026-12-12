Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073211;
	b=cvK/JHjDGO7apDc9XOvYDpr4egdnvDLmXf5T9LZZMdmgQ6L2tMsz6RZqcV+BDUSTNKo6
	 Y2kZxvf5WAG0JcnE0cJAHy5UTrm6EMsVFrf9wlvTD+NEPJUp9JVrFT6YBDw4poBq3RgCM
	 ns02p4epoq3wDnT/TRyVF+PGTSSLLvWoSTQUput8qPN23fwng994VWDNHFW8QCaLr4Dj/
	 pGQiTB/uoZZCI8Jbk8XDhZk3yfTZCHIWq9fWBahQQnPW6gEgchKT1aPT7ae6e0a3qoe8T
	 3z81B1dCe2fTTqKmNQyQkSfL50QUTte+9wO5uLBgIiJyEQ9XQTNY5dl5rfT5ykfNHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073211;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=hlfKDm5GOSFF2lkAF4onIpZ7r27RIsdvbVWUr+XxbKc=;
	b=5culYCx4sksneyeOVhqq5uyg9S+7VBDr+ortTq/DNv+4g2V8v2BnxZyIcFrjHfQJqhoC
	 BuOp9RSnkMbumIRgR49s7jgipYATQ4yCpk3wDBpDwZcSdkjar9pox4JZ9PeZZ/ZbYowae
	 EWNuORZRzttl72LA0L9UcwK3pqcJBudE/41CyHWuZsjcS6eVyWg1df7fu9eakvFGYuReN
	 akkK1V/ZN10kc9UO+x5fCFmMeqm95NFW5U2+jUxS2KWhBUCh17jtXYBihiWIW2me1Co8r
	 oITIMGT3wLcuxwmB6NLDOoFDGzw4NOhrox8RXoV5jEy0VCJV58OTV5TLbBVsqMtcG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=HreUBG30;
	arc=none smtp.remote-ip=57.103.70.69
Received: from outbound.mr.icloud.com (mr-2006a-snip4-6.eps.apple.com [57.103.70.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A455606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A455606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=HreUBG30
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id EA6E018001A4;
	Sat, 12 Dec 2026 11:00:09 +0000 (UTC)
X-ICL-RepId: 01a269e9-0a4f-780c-b8b1-d358b3d71a0b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073210; x=1828609210; bh=hlfKDm5GOSFF2lkAF4onIpZ7r27RIsdvbVWUr+XxbKc=; h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:x-icloud-hme; b=HreUBG30f3poFBTTvLWIPH/ny6qkw41vHpZN+iDo5Fag0FNrpMPxPr+XR2roEZGpxx8ZN+JfYYFVjUP8ADfSvE/BrjPgfqIatMAK8QLabbikaWYfbyP32w7suGKRjGk+dWCA+XixK0Sn4HXcq6FM8UgoQf6D/ruArzaFEl9ieuQ/5nexa2c7DWsWPN5Qe8TU5pNuSO/1/9ucuAie9jRVpR5FL8JiEv1deDojKHFoCuBpda4SjvxUqP8PFVNgKJKH5zl/hmZczsgG2vfAd8m9v0a5Iyf7ff6ZWQJKQnNM+Zr1o4jfJGl8wWfpqw012T4KysEr2SI23WgrK8w7m+33yw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id A862818001D0;
	Sat, 12 Dec 2026 11:00:07 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Subject: [PATCH 0/9] arm64: dts: apple: A18 Pro and M5 laptop fixes and
 jack codecs
Date: Sat, 12 Dec 2026 22:00:03 +1100
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WNyw7CIBBFf6Vh7cRC+jD+inExwFTwQcmApknTf
 xc0ce9uzuTmnFUkYk9JHJtVML188nMoIHeNMA7DhcDbwkK1apBKKoiYjbM8R0B+DB3YnABjvBO
 YmZlMhuwI8kF2LWCw5QLqw22BceinsdOExSOKPjJNfvmkT+cvp6e+FkPt1YXGRKAZg3H19Svv/
 yxXj9i2N6N0p7jsAAAA
X-Change-ID: 20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-765f74bea612
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX/AkCGwiVnAKW
 0vKTulOEMJ5pm8jbc9KFaGyWEonm7aI13QgRL00XOCBcTf8QQWAvfs6MYwNfBfNdwRaRfoqVJk0
 OcMfCY71amsao2QeXDnmQ8+e34IdlIMrioEZTJV+5D8R7JeU++8PeND2T4+NXM5kevCEA8clAQT
 P2ztxBl2lwNB7lcGjlJF5TSbsg5VJtg0iOIIw0r4Gd0cJlMMcY9NmL7oU3r9ImzhFvDQ0shwTem
 5ZssMqYdLwBE+E6bR8tj2HC9uz5jQ19aO1rUhSLCwn92g5caG59WHFdGPA1rp4WkhoJZl6S+HqQ
 OFSufzMdyR8663FYeemF68PotXVhVV8Xpu5pit0vFyzUKfBCb1pNIs/eJ2b7rE=
X-Proofpoint-GUID: 4wwnQnwLmsL3pCjt-laQhwTdR-vQ5JpL
X-Proofpoint-ORIG-GUID: 4wwnQnwLmsL3pCjt-laQhwTdR-vQ5JpL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX9wqpgp+qgRh+
 W/wPE4Z9CbbVrK1aJlUNnaIpB8+lXsvYnadUtKTfWA+HY2ELyXXUVKTON2ZH92w1Uqwb5fc9Re2
 NDLDudQTtuQ1nuHJVQPtax+FKl79tas=
X-Authority-Info-Out: v=2.4 cv=RJImjIi+ c=1 sm=1 tr=0 ts=6b1d293a
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22 a=nt9yOg7Ld-NCdoK0S7LV:22
 a=VwQbUJbxAAAA:8 a=CKCxWeCRAAAA:8 a=OUI-hNURwiezPclB_iwA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAAB51QgBq/RaVT5750Rj5GDnmdx5K6nqnM2UL+IsPXr4fcSKmssGAKAMrAsnt1FTw
 0sDBQW7gyiFV0t8YPCCyaKkT0OKFGUFUHUmbdlXFEqoLdgM0VAJbIorftr1/orW46z+DV4
 lMEzqlmwuAblbJm9BxiCBeTJJYT5SNw5nWZriUy5knHnimiazngAKj4z1qEpB9DK/9pZ7m
 u2F5PJbPRMDMRc8IErigHgVQuh+ZjRvrH/nZKxR/vVpELa1tqJNol7X4fr9yB6niKBTT2E
 OJf1WIgDbvVthbeAN1CzhlrTF66OMlbrGypV8752SCXqoltrJ/nQoOR9uB/14GFtROyReV
 vQ4yKtQrf5tByxB8yWLIauY90m+gtY0HBJvL8pEeF047/D/zDDpNmH6zxz4Y1TAnrDGri5
 ojX5U0K84/GlURTQG4okEASYcZb6G1YjWvZRk/NQK56oBeKCCPqFYgoMUqWYr3/ea5ge5q
 Okm/X0YlHIBQ7MiAU2wZuK2ynue0XSJA3YJqywtqy7Pl4pBPc+DYv018d/lpNCet0llcj9
 2nADb1zK8VJ7RoHp9SXAsxcvo9D+0Shb2S8wxl+K6xZ6UmaddIP6ivaCyHju+uT2IbqCNa
 zKgLqNHRH8XfLsviTsPjTnpmrAAbjbq8VHTRN/e+tMdDzyDLwlRDZB8r/rx5QxXtIvBxhF
 L0n8GLvigwRWNsebxvNyX1GepEyAbu2o69hPGU5R05q+FXSxYdtNfDur6yPpJayQ1lgIsS
 7hz1WRTZ6NPaMAGDumLD9tIktTwJlhz0gLNyPx4j2L+iwFXjH+kgM6ctyAejquGBmzqJSS
 bs3urN0ALqPffLlSWegd4d5zW48USO0sYbqQwSBqelAD4HuFTKT2kg7Nm42Bs8WJWIMzE3
 TlefSXFlP1x1Mwgo2WE0ox71fKk9nTd4SxyCT5Qr3N/QtZZhFsrkOLYFF2BBVA3N5CW7xq
 kPyW07ennWxZRGNivGSReiFUaTjGEXjtTX8K92K8Fimq3KYxfcCnXvFlbIbaTlk/rK9pO7
 b3R6Xng/i57ptVKyHyLQymGN1GVj0I5kkePCOUIRELGxHjiIjv0GlHuo3crLjfwvG1SXxF
 LHnGEQAbMx2FhVkCf46aylVuxY6eYDUEmeBYWI+UL64pm/O4ObhuTJcWBUiqn2hsE+4O1q
 um9/MJGs4UzGtox39o6SjDaIg0Z4f433HTb1bet6ziVZNT8rPmiNJ8cC7ajg47ovJLOa2o
 /mEWTRSQkSLawVk0RHAstrygdNtAN35w6QLgBBNksOCSErmoDZC6Nur9OmPvkSR1JwbgYq
 35MokYaYqgmfKER6kYyt+De5gJa9aUHT1JtJeOQ4hrSEZi45xGp+CEqUuNOKiv9G4htP+o
 jt7fx8skhKyJMuP7qCedVwHKII5g5Kwo

The T8140 and T8142 device trees in apple-soc/dt-7.5 describe the
controllers needed to bring up the first I2C peripherals on these
laptops. This series builds on Yureka Lilian's MacBook Neo, pinctrl,
I2C and M5 work.

Patches 1-5 correct the watchdog and I2C interrupts, DRAM addresses,
UART resource sizes and the J704 model year. In particular, the M5
I2C controllers use interrupts 1247-1251. Enabling the buses with the
old numbers would request unrelated interrupts.

Patches 6-8 describe the Neo display front end dependency, the receive
lines from the two radios and the headphone codec. The CS42L83 uses
fixed supplies following James Calligeros's M1 example [1]. The board
data does not establish which supply inputs share a rail.

Patch 9 adds the CS42L84 headphone codec on the three M5 laptops.
Leave the speaker bus off. The amplifier driver can expose a
temperature reader before a sound card releases shutdown. The
audio transport and machine support needed for playback remain
separate work.

Thanks to Nick and termg for their work on the M5 laptop descriptions
and to Diljit Singh for documenting the J700 codec bus period. The
NVMe work by Yureka Lilian [2] and the A18 Pro PMU work by Myria
Sarvay [3] are independent of this series.

Tool use

LLM coding assistants helped prepare these patches and their commit
messages, and review the series. I have reviewed the changes.

[1] https://patchwork.kernel.org/series/1199888/
[2] https://patchwork.kernel.org/series/1204546/
[3] https://patchwork.kernel.org/series/1204842/

Testing:
Booted on a MacBook Neo (J700) with a downstream kernel carrying the
J700 changes. The CS42L83 interrupt reported headset removal and
reinsertion correctly with normal tip sense.

The M5 laptop (T8142) parts of patches 1-5 and patch 9 were not
tested on hardware, and the series was not booted on the dt-7.5
base itself.

All four DTBs build with arm64 defconfig and W=1. On the dt-7.5
base, dtbs_check reports the same diagnostics as before the series;
the branch lacks the M5 pinctrl and watchdog binding updates. With
those two bindings from next-20261211, W=1 dtbs_check and
dt-validate -m report no diagnostics.

---
Ryan Murray (9):
      arm64: dts: apple: Correct the T8140 and T8142 watchdog interrupts
      arm64: dts: apple: t8142: Fix the I2C interrupt numbers
      arm64: dts: apple: Use the T8140 and T8142 DRAM base for the memory node
      arm64: dts: apple: Describe the full UART0 window on T8140 and T8142
      arm64: dts: apple: t8142-j704: Correct the MacBook Pro model year
      arm64: dts: apple: t8140-j700: Describe the framebuffer power domain
      arm64: dts: apple: t8140: Add the two radio debug UARTs on MacBook Neo
      arm64: dts: apple: t8140-j700: Describe the CS42L83 headphone codec
      arm64: dts: apple: t8142: Add the CS42L84 headphone codec on M5 laptops

 arch/arm64/boot/dts/apple/t8140-j700.dts  | 85 ++++++++++++++++++++++++++++++-
 arch/arm64/boot/dts/apple/t8140.dtsi      | 30 ++++++++++-
 arch/arm64/boot/dts/apple/t8142-j704.dts  |  4 +-
 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi | 22 ++++++--
 arch/arm64/boot/dts/apple/t8142.dtsi      | 14 ++---
 5 files changed, 139 insertions(+), 16 deletions(-)
---
base-commit: ec881cf8b4bbf8b82d08cd8417e5657ed5bf8ee7
change-id: 20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-765f74bea612

Best regards,
--  
Ryan Murray <ryan@aurorasilicon.org>

