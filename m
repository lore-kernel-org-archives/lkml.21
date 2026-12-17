Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531532;
	b=AI0Pgb6ngFKYHuC7+uXAddD77FTMtq4up1LSR8AscHrYkYDmkmd6T9Wqj0JdtZbA0epP
	 ILaS8iFCYYIh6ItBd9C3N+gEJvuCExEa+dLL5A4N/fsJoEId88BhlFuNIxxbD0/KE6KDw
	 jOZMTMJXGKV4OUhNzKeBAQ47NiksFT2yI/oaD3VoLtNerOqQ6gsrBXUDzNl2OfG21Cfi/
	 I6f7mG3eynzu0iXx9Bz6+mK3NgvSXVtnCtXgeMeIn7BAFahUQ5fQV82ORRTompxsRKsLx
	 RU6FQ44gzNTCoJuAgAjpce+tDzxYdNscnUes4ZD2HqVpgf6m2bNAisZeJVYzrpmDq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5iRV/apt8s9NetcwAo89i/AjEig3MAnfpyvHCotrbRI=;
	b=kX3LULo1jFh5JzU8bAp6iOTSDV8R0C/PgM4/RqNQE+Q3Gwlf8igFjqWKsDJZTbhBbmgM
	 2vNBcv+PI0ZCITn+Y9Jmea3o9LpRgrRM7f6TwCTr39YLryQMEwGi+zHDPwKsFsTnZR85j
	 w/7Be3NhrflPDq/ILop2Hsvp2oyeXMsLfaPGNA1mR5sBJUzSymoHflW4kN4Yzt/BvTCaP
	 UxGtPsnLC6zFEkN2OORfnfZAgIywwEzOmAybeegwLQrbCOSGmmuWAR5Pm3PMJ6dEQ41e+
	 z7BfkHVnP1F8JUlrC79feWIRt7YDpoJAkN3Yqv/2RAq17Srbdbc7Gb1p+gr/miTWXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLFM3qSk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Er+qE12j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498B2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLFM3qSk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Er+qE12j
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8fhb891395
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:18:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5iRV/apt8s9NetcwAo89i/
	AjEig3MAnfpyvHCotrbRI=; b=iLFM3qSkea07eF2oeOFWn7fmzOxiK6BrRGIKeG
	cVZ9yj7AYvLKqTMcF2D40/robi3CLGCb6Q2jXUriL+J5ODE242Fhsa3+2RbDmE2X
	fo+h0Ik/wi2XKBOu4XsHEiOwfK13CNLCfuRWztm2a6cB7UK0LAX3aFU8jY4HRDev
	6geXv3/VaO4yvQe6ZbiOg4ZQJWzw9eCf6qQs3v2vkqpX7rSZDMrKmS3DaMKQPzH1
	da9zo7ubCea9OCrgHMOy1KqzedMnt4vC35GvA1ybss3tzEaGr95bm2FDjybC6DvB
	64KDuF3J5fa7YTuqgaR5gX90OEEsUJGb4bHCeqWQMsk2fnlw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1vh3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:18:51 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a137c61bccso162708241.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797531530; x=1798136330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5iRV/apt8s9NetcwAo89i/AjEig3MAnfpyvHCotrbRI=;
        b=Er+qE12jOqdEmLjZKz6jFQRIkI1+o/2dqGEmjcI3h4roQkxoh78lWFHl4/YInWAnE3
         hR8VmsgfqSx61FcvGHgbwC0FhgSXkV4eAn04C7VxoHZAe/t5U3MzwAqyFK25Ucff9yLY
         PjyxbgcDS0iqaQ3DyV+DaWHoBK7q6dvZVgqi67vlklTuRBB7uoxGNoaD6ULL310u5yul
         JHFHm3zMJoaswEla8FZCttQtqJmYjep9PiD3TsjEeL0VkhUbyHeV89Y/bwTmym+EsZtE
         rgLeCG2JsgndhhRt/5m6RR6DOdOLLjYQp8fO8hZaFy4NjtSNYnWpl/JSvyHUEu1aUHUI
         iUoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531530; x=1798136330;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iRV/apt8s9NetcwAo89i/AjEig3MAnfpyvHCotrbRI=;
        b=j0CL50zo1Bw2L1xmcdF2d0zmqS3CEh9sLCnATSKyEg/Ym7w2VeKzJjqyhDx4GmUylW
         DrFbKh6W4J65WrwAFpfF65uA/mjVe/5Lh8as7XKUMu1338fonvapZsPf54k4mL+tCaz/
         ABwxICgQIfDixoTBWZORpQjjuoV/9X2kIIG8N0D1O5ThjKpj48haB+1T8Uo0XZ9nsPUO
         w1wdj/8/Kl1vq1p08JoBDprdH0DsGF/smF4aEoklLUYX+DxiEhUYNHq3o8t556T31qdC
         jlpYQA1kxz72YpOwBvqmi3UPBAlcTAiIElQQrBazDcq9DnyN/EBdaUHxz4MnbSSO4qrv
         tSQQ==
X-Forwarded-Encrypted: i=1; AL+hErE9RKX0+EolnbLWU/enGOmszXQ2EVs2s85Y2CXsbBdvWXTS7gWYhf8HJvRafp64pDRijcW4OXknKT4pC+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiAqqTxNnEsh4Zue1lxcHb9McI/9vDTRCsL9MY8OOjU/FTLm9X
	kHOSOMkhZj9OI1WbI+QfAIOWhpnqAfGmMn4+zfb4afhHY2aeot1ittnI1vhAFEOkoFebTRIPE3v
	1eqZIvBv9aPlqtssD+y9dt5kT83RAygpRvALJvdJ12lFaSVhg9hfl5g3KrtpoasOZSHY=
X-Gm-Gg: AZFdTZe37P4kOIuyRNZLdQd3rXXxu3teoN+WoVP4Zj+VnNUytJGQf/frRbuRp4tZsRY
	7qfwFGENettorKIhLc4mTJ9QcP2qmMLR1NaBa103n3aGmuMonaZFREu+aVX2vZCgaLGUlcxX2Ad
	h95DqIfVJvBENcAHkAaS4hFrsgpPpNGEDvh46yJcGpsGqHluQk0PwPT8U0gQGJB8AmSM+fnTN3B
	DECq0qa2q3ocQ7/5LODnxKeGAg3aMFotZ3buu5g3Sjsuyei4gSVLR2f4mmQvl89dvHbv2AgsPYx
	aoW4yjrYCjlu8Ri6oW0yz2u5ySZAgzhSiLsGcjS1cJk0idZ2Gq5aJf51NRGBHsOA692aRx8gs8X
	XREysKxeebA03KSB7Pn0yxpsK8+HfjasMu70JW/Ey9xZlH8EIFtR0+5ffjCwM1IZ4yD6hxQfeZH
	a7BkUYz9DVUwl6ZXMouscexizpDZMqQTNMJVtwjtM6Mdph6Q==
X-Received: by 2002:a05:6122:e46e:b0:5f0:1bea:339a with SMTP id 71dfb90a1353d-5f1bfb6c7aemr1354469e0c.7.1797531530341;
        Thu, 17 Dec 2026 10:18:50 -0800 (PST)
X-Received: by 2002:a05:6122:e46e:b0:5f0:1bea:339a with SMTP id 71dfb90a1353d-5f1bfb6c7aemr1354448e0c.7.1797531529787;
        Thu, 17 Dec 2026 10:18:49 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:1b69:b1d6:184c:685f? ([2a05:6e02:1041:c10:1b69:b1d6:184c:685f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm14809805f8f.8.2026.12.17.10.18.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:18:49 -0800 (PST)
Message-ID: <fcb8091b-7755-4b69-8cb6-39971e93bb30@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:18:48 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Thomas Gleixner <tglx@kernel.org>
Cc: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
        Christian Loehle <christian.loehle@arm.com>,
        Christopher Hoover <ch@murgatroid.com>, Cunhao Lu <1579567540@qq.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Ilia Snezhkov <iasnezhkov@gmail.com>,
        Julian Braha <julianbraha@gmail.com>,
        Julius Bairaktaris <julius@bairaktaris.de>, Lee Jones <lee@kernel.org>,
        Patrick Fischer <admin@tsv-stahl-riesa.de>,
        Pengpeng Hou <hppiscas@163.com>,
        Sreeshankar K <sreeshankar0910@gmail.com>,
        Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Svyatoslav Ryhel <clamor95@gmail.com>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
        Xianwei Zhao <xianwei.zhao@amlogic.com>,
        Yaohan Li
 <shunsheng1218@gmail.com>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Subject: [GIT PULL] timer drivers for v7.5-rc1
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: fxYfV7wwrdv0-FjUL7N1GrIa0mxx8R5I
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24278b cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=o4wGJvneB8a_RNSrq7oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: fxYfV7wwrdv0-FjUL7N1GrIa0mxx8R5I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfXz3OINw7O6as0
 PIu9ZleJH7XQ2pvOoQJCM/206Hk0pIoAjLJqEPEcGViCeunWDUROO0sbreL3Z8bQe7sP7baSKzW
 MmsR6Aw6cFFmth4LwVdO2T/ZVEA76PRZ/2r+0F+JPj5xb46cQj/OWOU/yizN03ZJLJfpeVdBj+8
 qbkcZx0EwSl1iEdCKhLi+b26K+afFlXj3PRx47rZ7EYaE3wTRgTd6yX0VjzHmVKSMAycmuKLMaX
 nswhym+3uYG3qFVnUAbjUrj6dJnEE9ar6PM+jj++I8tTx+jmIRD2W8xO9f1grSo9X0CRd41TlEP
 pqzT3nk7pxNGETOz42Er2/Be9iU+8hzi1k77UNQ71F2HF30jiT6ywtxh2DQtmnys8L9gRQj436E
 ikcNmnGT+6PomB9CdlCV4BEOCobcUyafYw7V0H1Hjyj2nr/xXw2vmAKWe4wGb1nQX1jwz44pUYZ
 EZQ5Oh7PCbQhd6XBrPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfXwiS/3zpt8pTK
 UpHjcpFooLhnUzPBMz4KUwOazgm1Bn06siBBTse2T0QLC+GDk9OuRB+RFBF93dii2Fz8NgsvN0c
 kjRMveqCcV/u9nr/H8ugAh31IM4eOjw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170072


Hi Thomas,

please consider the following changes since commit 
aebb7274476403040d582c61478df8f4a7bf9cd3:

   Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/daniel.lezcano/linux 
tags/timers-v7.5-rc1

for you to fetch changes up to f9cff208a8a7337d5627f14b907f30e76a845aef:

   clocksource/drivers/timer-npcm7xx: Register timer1 as sched_clock 
(2026-12-17 11:37:57 +0100)

----------------------------------------------------------------
- Reject a malformed samsung,local-timers property instead of silently
   ignoring it in the Exynos MCT driver (Zhiqi Zhang)

- Use NOIRQ suspend/resume in the Tegra186 timer driver to keep the
   watchdog active during the normal and late suspend/resume phases
   (Pohsun Su)

- Register the MediaTek GPT as sched_clock only when the ARM architected
   timer is absent, as the late platform driver probing made it replace
   the arch timer sched_clock (Chen-Yu Tsai)

- Check the match data in the MediaTek timer probe function, fixing a
   "no-cfi indirect call" objtool warning (Luca Leonardo Scorcia)

- Enable the GPT interrupt before registering the clockevent in the
   MediaTek timer driver, fixing a boot hang when idle CPUs are waiting
   for the broadcast timer to wake them up (Ryan Brue)

- Convert the sh_cmt, sh_tmu, sh_mtu2 and em_sti drivers to the
   subsys_platform_driver() macro (Brian Masney)

- Fix the size of the IRQ name buffer in the sh_mtu2 driver to silence
   a format-overflow warning (xujiahao)

- Register sched_clock only once in the NXP STM driver, preventing the
   timestamps from jumping forward when several instances are probed
   (Juhee Kang)

- Fix the max_delta overflow on 64-bit platforms and the overshoot
   detection in set_next_event(), and arm the compare channel from the
   state callbacks to prevent missed events in the NXP STM driver
   (Enric Balletbo i Serra)

- Fix a clock refcount leak in the clps711x driver (Alexander A. Klimov)

- Allow power domains in the ARM TWD timer DT bindings (Linus Walleij)

- Remove the remaining CONFIG_GENERIC_GETTIMEOFDAY ifdeffery in the
   MIPS GIC timer driver (Thomas Weißschuh)

- Add the SH7305 compatible string to the Renesas TMU DT bindings
   (Artem Novak)

- Fix a spurious warning when the optional timer1 clock is missing and
   register timer1 as sched_clock in the NPCM7xx timer driver to get
   fine-grained scheduler timestamps (William A. Kennington III)

----------------------------------------------------------------
Alexander A. Klimov (1):
       clocksource/drivers/clps711x: Fix clk refcount leak

Artem Novak (1):
       dt-bindings: timer: renesas,tmu: Add SH7305 support

Brian Masney (1):
       clocksource/drivers: Convert to subsys_platform_driver() sh_cmt, 
sh_tmu, sh_mtu2 and em_sti

Chen-Yu Tsai (1):
       clocksource/drivers/timer-mediatek: Don't override the arch timer 
sched_clock

Enric Balletbo i Serra (3):
       clocksource/drivers/nxp-stm: Fix max_delta overflow on 64-bit 
platforms
       clocksource/drivers/nxp-stm: Fix overshoot detection in 
set_next_event
       clocksource/drivers/nxp-stm: Arm the compare channel from the 
state callbacks

Juhee Kang (1):
       clocksource/drivers/nxp-stm: Register sched_clock once

Linus Walleij (1):
       dt-bindings: timer: arm,twd-timer: Allow power domains

Luca Leonardo Scorcia (1):
       clocksource/drivers/timer-mediatek: Fix "no-cfi indirect call" 
warning

Pohsun Su (1):
       clocksource/drivers/timer-tegra186: Use NOIRQ suspend/resume

Ryan Brue (1):
       clocksource/drivers/timer-mediatek: Enable the GPT irq before 
registering

Thomas Weißschuh (1):
       clocksource/drivers/mips-gic-timer: Remove remaining 
CONFIG_GENERIC_GETTIMEOFDAY ifdeffery

William A. Kennington III (2):
       clocksource/drivers/timer-npcm7xx: Fix spurious timer1 clock warning
       clocksource/drivers/timer-npcm7xx: Register timer1 as sched_clock

Zhiqi Zhang (1):
       clocksource/drivers/exynos_mct: Reject malformed local-timers 
property

xujiahao (1):
       clocksource/drivers/sh_mtu2: Fix the size for the irq name buffer

  .../devicetree/bindings/timer/arm,twd-timer.yaml   |   3 +
  .../devicetree/bindings/timer/renesas,tmu.yaml     |   2 +
  drivers/clocksource/clps711x-timer.c               |   5 +-
  drivers/clocksource/em_sti.c                       |  13 +--
  drivers/clocksource/exynos_mct.c                   |  11 +-
  drivers/clocksource/mips-gic-timer.c               |   3 -
  drivers/clocksource/sh_cmt.c                       |  13 +--
  drivers/clocksource/sh_mtu2.c                      |  15 +--
  drivers/clocksource/sh_tmu.c                       |  13 +--
  drivers/clocksource/timer-mediatek.c               |  24 ++++-
  drivers/clocksource/timer-npcm7xx.c                |  23 ++++-
  drivers/clocksource/timer-nxp-stm.c                | 114 
+++++++++++++--------
  drivers/clocksource/timer-tegra186.c               |   5 +-
  13 files changed, 137 insertions(+), 107 deletions(-)
