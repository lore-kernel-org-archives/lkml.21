Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486511;
	b=0HdBlxZ251PjvoYaj4eE2q9DsHsNw2A9q7aguL8q0Jlo+lo9TmbAZ1Pdvp8K8LubtGMA
	 C3FqSrEvBzoT9Ew0IXfFM2RW8Ze1J6E1HRKPNAD+kxLAAGuhX7ns+Zi+3O6KM9lAQsg/8
	 ar6+ylmEom2OZFJOknYt1+j4rr7Pa4OL0BnhPdF1i1Gcc8lct89tNR8Gz/1LO7cmhUC3a
	 dAIZmvALZerAifUWhVTme4AcQ8XZQL7JzZNVibqCfxKp2mE8/pKnLOoLnnZQ6OYHJjiQp
	 4tVvLZEhX7fiizy/CYEmKKJPWgvXM9UwyNSR3FRPZym0X4npFut4fFTCI2LC0l8h1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CF4enEHAnkJKIBUxufaYC1nmjPVW+geokbSpm9LUiiw=;
	b=bhQ3F4M5H1wa/SDAEzKfPqDjLjZe0zjtxtwYIuzYbAfLK9KZDyWeglALe5EltxQlSL+S
	 vex3VtEMxlqoVfp7QDybLCsYpfs5kdZVNgRWtf3aKHOljFUk65V5FiUOD9EGeIxew2Pq2
	 MmN4q3bd2kmm6jFVhzYwMiGIafSPeTckmqDIaKrspz4iMutgSf7Os/FDVa51J4bImwwyt
	 R7MkNDTSAMU+XEkSRX9zUfydGmXeqZ5Gflp1aIpIVh3Hun9xZ1ObKy3QXbySoG65tMpGJ
	 kBhpi9f5P3Qlz9vExX76Sy2rmz9vhi5Crb6r488OG1m/vN18CUMWSwRrclLdIwJXM8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SjC5luzH;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01CC606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SjC5luzH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1225682f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796486509; x=1797091309; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CF4enEHAnkJKIBUxufaYC1nmjPVW+geokbSpm9LUiiw=;
        b=SjC5luzHFeLUdx04nozwh3sPleIsMCst1/UOhTtSsAtuuEo2rc9UATXGpD7nxrmVzN
         MAtIssP6w6TivsIAlLZDIXpaoLEnxktP9/KVkRWk/5pwvn2OhsW65pcoV4P368oUZklL
         4EmdHr3NkqqRKG6gegVkYk0tI+UqCCJSQB+TXBgF4CE/M4nYLH/9y2REgl1PeL556Zj1
         1mYPQVatHIVM55CVqRdyT/Tw03QbFyFk9lup9eOaoSIDV7zPG92W6OmJH3UKDo+tniLj
         8Gn1s6Z6J2Zik2q5m9HjsRXh5AX808NqONowYypqNveJAZ918Drl+iZ8gDBQlT1CzrMx
         +eXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796486509; x=1797091309;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CF4enEHAnkJKIBUxufaYC1nmjPVW+geokbSpm9LUiiw=;
        b=yEC12eBFYxle1DXq3KdFsjRl+6fIOOtrz0/EVKJnMOdTd8uBsY8CgnANFZX2Pz+wEa
         yXoTGHD3KdrLHCTu2AB5tWgCbNYc1J/olzb1ucCpu7S5kZNFz13jS18Rd3zSAq8w/nki
         ks6Wq6qkExVX97+qRHFAZpC+XpqgWKPKO11ct4KVZxqiQp6FLeTLg37Km3+hEfb2fwX+
         xUX60jUalwBmHtpqKrKsN0DOu18rG15m540LKZRbtzgDUYheiDZfgAq5kcy06sgqA0rw
         1L3CTndaPmdx95jftlGnQ5Yl1g6MyGorfj3lyRWo+sOZYVqpIQq9c6AvS5Nibqfxnl24
         9+qg==
X-Forwarded-Encrypted: i=1; AL+hErFNswC17tZbn4epP/d3n/2siPuqodA6TAwE/uv6LdEqoq8si3K21br9RxVnrBdE/OmFnitBJS1QTKb58Uc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmuUhJGux6Dre9s6bmn/zPnXH5kJ/3BKfgwTy09s8MkIkfbIAz
	EP8cYmjp8f/zRsyPBxF7MbRFwdiedk0FSLa5OSzEe23n5GyOG8V3vyBuW01L
X-Gm-Gg: AZFdTZdqoNoYc6TkweyMQBTCx+2+hM9FX05AVPqxckv9VUAajLWhwj0B9BeG7TCGDKf
	W8TU42DmL2u2Ap3Nj+8QCASUVHEJNDUstpehDza46wtWq53kaB+c/vCzewmfJeKwqDG7cy2MBjX
	LkqpyA7FFO4sjcWAI4Xom0D79bBtpc0MqyJ7ai6OfkVM2xM8qFaTcgio0uq49K2u3OpFY+91ctZ
	8+NwdaUct+CPYAD9lZkHnXp4ys9sErLDIYc/l4rf2JsqjfEUEgyqd2aD6+BuDy2f6iQSViMeg7k
	zV0AL1ZbDdQ9DVLfatVkSxvyG7EfuujdS78x2CqGX4ekFXs9qmPM1N9yGl18FvW0buNNX95GSFg
	Hm9pvjer34aJhOEIBh0593xPaBSY8q+JV77+PF06/obUrmR+kIVsKyNaaNLuoHSsluasiTv+k9t
	PPIpL9JT3XDaNDgWAP3RJ7CKRKeschjUdn2vQaRC2fd6JiahHbI90UMCY+TDP2G7ICkk82TOf+n
	osQ+J7h06321PN+jioVWEZihqIpXyxQYHmqpQK6zmY1tEAkITxuAE80sSZiZ33x1bzY+h50B5YE
	GyUqCcuWVaaafE29VYUREb6yD5sDV52HY4GTeXiy4SdYaA==
X-Received: by 2002:a05:6000:299c:10b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4d1e909af42mr7824546f8f.35.1796486508941;
        Sat, 05 Dec 2026 08:01:48 -0800 (PST)
Received: from [192.168.1.67] ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm7811920f8f.1.2026.12.05.08.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:01:48 -0800 (PST)
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
Subject: [PATCH v4 0/2] Make hang check aware of preemption
Date: Sat, 05 Dec 2026 17:01:45 +0100
Message-Id: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NywrCMBAF0F+RrI3MpK/Elf8hImmctkH7IJWql
 P67U0EUF8XNwB0u546ip+CpF9vVKAINvvdtwyFer4SrbFOS9CfOQoFKwCDKLhDV3ZVrR3uzgY5
 zy1XkzlLnJo8y0FQ4JxjgauHvL3x/4Fz5/tqGx2trwPn7FzugBGmyWKPRWcp3V9bWXzaurcXMD
 upNpQjKLFJKoswJIEkJC1CnXyr6UAjpIhUxpRNlXZEp3nXf1DRNT+L+z71aAQAA
X-Change-ID: 20250911-preemption_aware_hangcheck-8b9b3708efcc
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Anna Maniscalco <anna.maniscalco2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796486507; l=2303;
 i=anna.maniscalco2000@gmail.com; s=20240815; h=from:subject:message-id;
 bh=Gke8mZfgde6UHR+gRcqbvzpfmeTogrkvwUKON/hIO6U=;
 b=GB5DMnbLYe92eAcIxZMTKNs60WMQZN1m7hgvTAbIdmPCCmUlKMKZyAtDScCOQAB7C8zZ3zBxI
 rpw5YAJPqxsCooyjrPsI7kkT+CgP6LQsQvGqPRKGeH2i4F2vmQ52/2J
X-Developer-Key: i=anna.maniscalco2000@gmail.com; a=ed25519;
 pk=0zicFb38tVla+iHRo4kWpOMsmtUrpGBEa7LkFF81lyY=

depends on https://lore.kernel.org/linux-arm-msm/20261102190010.720443-1-robin.clark@oss.qualcomm.com

Signed-off-by: Anna Maniscalco <anna.maniscalco2000@gmail.com>
---
Changes in v4:
- Move text from cover letter to commit message
- Address review feedback
- Link to v3: https://patch.msgid.link/20261106-preemption_aware_hangcheck-v3-1-852acf72102c@gmail.com

Changes in v3:
- Addressed sashiko's feedback
- Rebased on reworked IFPC disable series
- Link to v2: https://patch.msgid.link/20261029-preemption_aware_hangcheck-v2-1-be0056e1f02d@gmail.com

Changes in v2:
- Various fixes
- Fix interaction with IFPC by using OOB vote
- Link to v1: https://lore.kernel.org/r/20250911-preemption_aware_hangcheck-v1-0-974819876819@gmail.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Sean Paul <sean@poorly.run>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Anna Maniscalco (2):
      drm/msm: Add an helper to trigger recovery
      drm/msm: preemption aware hangcheck

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c     |  5 +--
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  6 +---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 50 +++++++++++++++++++++------
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  1 +
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 32 +++++++++++++-----
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c     | 12 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c   |  3 +-
 drivers/gpu/drm/msm/msm_gpu.c             | 56 ++++++++++++++++++++++++-------
 drivers/gpu/drm/msm/msm_gpu.h             | 11 ++++++
 drivers/gpu/drm/msm/msm_ringbuffer.h      | 10 ++++++
 10 files changed, 136 insertions(+), 50 deletions(-)
---
base-commit: 446a86f7c96426b3f9f7d23d239c95cf9dd95ffe
change-id: 20250911-preemption_aware_hangcheck-8b9b3708efcc

Best regards,
--  
Anna Maniscalco <anna.maniscalco2000@gmail.com>

