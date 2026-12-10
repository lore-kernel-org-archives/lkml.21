Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906635;
	b=Zp6FunfkS9mbquwKhPhE3z67rTR4LkAWkwO9d5UODdJlgMWMsuZG1q4wifFJL33+XqeE
	 I7ApFtxc3rpnRCHexBxWG4F5T79Y9Ta5LMLEXzidJG2qNCEoDacrrDdLvczjxpeQV+JYu
	 fhjpW85TcxCfVN2LOCPDoMzC3xsJrvXlVwZKTy0dQ+wAN+bSnKfvs+qoTiV/DX5pCcbLV
	 z2f+4pARU5On8+CI1UVO/KL3ebjQ43fpUokoJp3hhf9Swjhh6xa6E4OB1jygwJggQqGdZ
	 jWqUP46f07zNxjExA3BCvbwDrqxxq1v0aLmwtbYEujzW/FqbKVgP3tg//HYVv4kzhDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Content-Language:To:
	 Cc:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5f0gfeqVCwMNLOJ+s4nJE2npplEYJFZrWyqbN2t7A80=;
	b=qpn3VIQUibgYkUrDBoHvDdNkRNioC1hmEDprZfDZ83HJcOZSWBM5g7KD+zv4tHHLl9xI
	 bEyyv39Tpf2BNUcWJOzXKT1CF9FAZ/9M0hGOWpB12LAP1opIHIXcZjpeeq6QaUtAQwncm
	 c5YrgwaOKW0P30qfEi7TV9E3inL4Xk4TH8spLaJJabky4hzd3lztbyzy+zm4AAvFbqpPN
	 LPd4PHHnKpI7XkWSpYeCHYVijM+dhTi5H3YF5a+nGAJWqwMHMkwIRX5nrKUihmHaHfMmv
	 CDfU/niv/W6lD0F7fjKMefd7iBuLO4ZxiGBKbbbm/8/fmkoo8Qy2Wi0X2q8Dmr334tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2GPh3x;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94E7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2GPh3x
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d86f5328so18190937b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906634; x=1797511434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:reply-to:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5f0gfeqVCwMNLOJ+s4nJE2npplEYJFZrWyqbN2t7A80=;
        b=fH2GPh3xFGT2Xrxt8C9U1zAtVclg0ueNHNGuBKAp+lXX+pD66HiOx2pF6aqYjt2KDb
         aj5O1PlYb5KA3XdfPo1yQUKErQ9Bo1juN1fMIvrnv+fuYicaYth59D6a6Jy9eCQhdi+6
         2f/wj1qceSciT3h32cg49kKRogdUR4ikDoKlrKV70lL99EsQHE3gURjvHRrk4XSfSYa3
         fQRH+ncGT/lXLVvDLqqC7o/3C+kZyaT2Yoknes7HDgqNr0pQdsW/8RLRptjyXFuMbI1e
         5suH7iBTvw6orByEJvqpI/skYCllD6r8kOkbJf9jZCLEbr/6QT38xuxtY8r33+va6GeT
         PpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906634; x=1797511434;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:reply-to:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5f0gfeqVCwMNLOJ+s4nJE2npplEYJFZrWyqbN2t7A80=;
        b=Fttw+EsVgEo8NX4XmvsBAZ97uYX3mRU+QQhqa/LAKoH2mCKc4vd+sClTkDX+qDQAx8
         NH0it5pz/HLNUpNjV48xVdiAiJ0JUn9SQFX+EZCWQQlf0jp+GJ1i2IhYPULSFiN30dAD
         9CDZw5FY7qDA7nYoCNmdGhSQUwTaqgJu3/bQ6BF/2nNHe3wmYhvXKXbM38iLdw4j+ZoR
         K5jMj0onu8onabqOxkbrXyCk6OsERSvS7fvX8pNg2REndHKqmkkdVfGTz+UuwgIKZd1b
         Fy9EDX78SeGTcwG10x34m2adcgs5IuR83Ma9Kw6343GJ2OuTytunAjF+R4SN72vh7axB
         PMyw==
X-Forwarded-Encrypted: i=1; AL+hErE5GV/beQ1A2rZinF16Y9Z8sL8dGTn56AarL6oJtmQu+3ZMEM1V65FvIvtEa58UQG8nZtep//FNszj9Xfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fNlnvN+QhWmKAroQa9nee+e6hcGkRewvph5MqNYn6bOAfH+Qy
	QunSstveUL9IUvNfkwRmI691Tm7+Mz7Um7MD/mBSx9Pd3LrsQPmchkcU
X-Gm-Gg: AZFdTZcUVtMW+4YtXhaaaJZ1THUAk7hGInhS6THpm1ZkEoDYKMVXdC/1/bYUwVrgcSn
	restG/rGrS4ttDdd3pR9i9ASDXSbRMY70vI52IEy8kdR+wJNQxB7zPoI34HReFUskN8vdcPvIkO
	Hq04rbYgc3LtZ13fRi4JCHi5beIwdeklUtPtV0X879AVKADzDeD0mAu8pR46TEbGrd65CGi35kC
	54t5vJbbIQWtVHwqGa7iLe/QRN3BrqKlW4C81CVaT/J7EhZBvVUnXzHF3aOzA534TF2aaSKFe+I
	v32UHhh7Wt4X2pBWKLmx0hYTtqUh+JGlEv/Q1krs/quCrygt2qnwIrfWXU7WguWwult3NKk9GxU
	V+00DT79u443xGyPNj8kTg+KNDTPD9ibmU1LKMM4s9O7/wXfrAJ/hsKLAPXo2gnjFqh3Y718+Yn
	v+WYlQO1T3y31b9Pr2JvPhZCC0FcCGYNz+1Eag4+VsAXzRzwGXMAu2uJ380PlOrNyBD2sobkb/y
	W+/a64KcNpKcmKBiCMSnEBPkLQ0JGom8dZyxjUtuoR8OGxRUknB/fnAYk/mB5T6jixAYk82kvwe
	33DirQcaWI9Qy6++4VB5Hv7qoulf/YZZLgLO/pLolE/0/7zz/ajBxSz21ARPpxZbb/PO
X-Received: by 2002:a05:690c:28b:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b735ba75acmr32229147b3.55.1796906633838;
        Thu, 10 Dec 2026 04:43:53 -0800 (PST)
Received: from [192.168.35.163] ([218.50.238.131])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bf82csm23676537b3.30.2026.12.10.04.43.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:43:53 -0800 (PST)
Message-ID: <9b41acfd-7e41-4327-b7b3-62c9db484feb@gmail.com>
Date: Thu, 10 Dec 2026 21:43:50 +0900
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
Reply-To: chanwoo@kernel.org
Content-Language: ko
To: rafael@kernel.org
Cc: "open list:MEMORY FREQUENCY SCALING DRIVERS FOR NVIDIA TEGRA"
 <linux-pm@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>,
 Chanwoo Choi <cw00.choi@samsung.com>, Chanwoo Choi <cw00.choi@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>
From: Chanwoo Choi <cwchoi00@gmail.com>
Subject: [GIT PULL] devfreq next for 7.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Dear Rafael,

This is devfreq-next pull request. I add detailed description of
this pull request on the following tag. Please pull devfreq with
following updates.

Best Regards,
Chanwoo Choi


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chanwoo/linux.git tags/devfreq-next-for-7.5

for you to fetch changes up to e7c25197980f6edcf38a8167996eb4626a0a5c0d:

  PM / devfreq: Add more details to the get_cur_freq() comment (2026-11-27 16:57:22 +0900)


----------------------------------------------------------------
Update devfreq next for v7.5

Detailed description for this pull request:
- Fix governor handling when the device has no current governor on devfreq.c
 : Fix NULL pointer dereference in devfreq_add_governor() when a governor
   is registered again after the governor used by a device was removed
 : Fix available_governors_show() and governor_store() which returned
   -EINVAL when the device has no current governor
 : Return -ENOENT instead of -EINVAL on governor_show() when no governor
   is set

- Fix frequency handling on devfreq.c
 : Keep the frequency from before the suspend transition as resume_freq
   so that the device resumes at the frequency from before suspend
 : Fall back to previous_freq when ->get_cur_freq() fails on
   devfreq_set_target() so that an uninitialized value isn't passed
   to the transition notifiers
 : Add more details (unit, return value and @freq_table) to the comment
   of ->get_cur_freq() on devfreq.h

- Fix memory leak in userspace_init() when sysfs_create_group() fails
  on governor_userspace.c

- Use trace_call__##name() at guarded tracepoint call site on devfreq.c

- Add RK3576 support and fix issues on rockchip-dfi devfreq-event driver
 : Add RK3576 support which uses the newer DDRMON controller (v0x40)
 : Move the variant constants and register offsets to per-variant
   const structs and prepare support for v4 DDRMON
 : Use bulk clock APIs and make RK3588 use its per-channel pclks
   with keeping the old device trees working
 : Fix missing clk_disable_unprepare() on error path, drop the incorrect
   double shift of LP5 bank mode and initialize dmc_count structs
 : Add PERF_PMU_CAP_NO_INTERRUPT capability to the perf pmu

- Update rockchip,dfi dt-binding document
 : Add rk3576 compatible and add the per-channel clocks to rk3588

- Clean up devfreq drivers
 : Convert rk3399_dmc.c and sun8i-a33-mbus.c to DEFINE_SIMPLE_DEV_PM_OPS()
 : Use %pe to print error pointers on imx-bus.c and imx8m-ddrc.c
 : Remove redundant dev_err() after devm_request_threaded_irq()
   on tegra30-devfreq.c

----------------------------------------------------------------
Anas Iqbal (1):
      PM / devfreq: event: rockchip-dfi: Fix missing clk_disable_unprepare() on error

Arun Iyengar (1):
      PM / devfreq: Resume at the frequency from before suspend

Bean Huo (2):
      PM / devfreq: Fall back to previous_freq when get_cur_freq() fails
      PM / devfreq: Add more details to the get_cur_freq() comment

Malaya Kumar Rout (1):
      PM / devfreq: userspace: Fix memory leak in userspace_init()

Nicolas Frattaroli (6):
      dt-bindings: devfreq: event: rockchip,dfi: add clocks to rk3588
      dt-bindings: devfreq: event: rockchip,dfi: add rk3576
      PM / devfreq: rockchip-dfi: move to per-variant const structs
      PM / devfreq: rockchip-dfi: add NO_INTERRUPT perf capability
      PM / devfreq: rockchip-dfi: use bulk clock APIs
      PM / devfreq: rockchip-dfi: make RK3588 use its clocks

Pan Chuang (1):
      PM / devfreq: tegra30: Remove redundant dev_err()

Sebastian Reichel (5):
      PM / devfreq: rockchip-dfi: drop incorrect shift of LP5 bank mode
      PM / devfreq: rockchip-dfi: initialize dmc_count structs
      PM / devfreq: rockchip-dfi: move register offsets to variant struct
      PM / devfreq: rockchip-dfi: prepare support for v4 DDRMON
      PM / devfreq: rockchip-dfi: add RK3576 support

Sumeet Pawnikar (1):
      PM / devfreq: Use %pe to print error pointers symbolically

Triet Hoang (1):
      PM / devfreq: Convert to DEFINE_SIMPLE_DEV_PM_OPS()

Vineeth Pillai (1):
      PM / devfreq: Use trace_call__##name() at guarded tracepoint call sites

Yaxiong Tian (4):
      PM / devfreq: Fix possible null pointer issue in devfreq_add_governor()
      PM / devfreq: Fix available_governors_show() when no governor is set
      PM / devfreq: Optimize error return value of governor_show()
      PM / devfreq: Fix governor_store() failing when device has no current governor

 .../bindings/devfreq/event/rockchip,dfi.yaml       |  89 +++++-
 drivers/devfreq/devfreq.c                          |  68 ++---
 drivers/devfreq/event/rockchip-dfi.c               | 299 +++++++++++++++------
 drivers/devfreq/governor_userspace.c               |  13 +-
 drivers/devfreq/imx-bus.c                          |   4 +-
 drivers/devfreq/imx8m-ddrc.c                       |   3 +-
 drivers/devfreq/rk3399_dmc.c                       |   8 +-
 drivers/devfreq/sun8i-a33-mbus.c                   |   8 +-
 drivers/devfreq/tegra30-devfreq.c                  |   4 +-
 include/linux/devfreq.h                            |   7 +-
 10 files changed, 338 insertions(+), 165 deletions(-)
