Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529275;
	b=nLbXMk8VMlczHAtCs3nBbbOODXH51CCzUxBi9Ee+Jx5n4rmU13mtzwhwv/paxJ0zjNoG
	 c/g2qsZr08vXu+GB9zri0csFlc9phHirbFQDKp7qezEASUj/Buk+w2Awryvxdg1pViKSW
	 Gg+6tjZs8ysLm5E4u5wVh9OLHUMA2NDliglNrCVJZQ3cGN+twzcC2xSDOzOLDMlx5bk6X
	 2rbe0dqne7VMaAKfcmAlYmUCQrpAGEDI3YZr6dtnM8K5nMFKbtcGGsV2wFMmJSPKagRV2
	 fWrSeGQM5w/JPcTx3XLtyrAwee1Tp8fEGvn7DAEWt1DVfr9CPadLTJAZUn8OLUFPS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
	b=kjzW6CDHdGrWQiiJzDsaZd/AYqxdI2u1tzO/Ez0G4dGMot0qWYSjfFTdEQepz3FOKQHy
	 xHQQ+tfnTB/rNkd+pGqSPgWGQp5SyWnTSOYf9FOMbpkxHTpNVOqQ4I3PbQRyTvzTzUjrj
	 4LXevXgL9cqttDmPs5oGPQOstUG82W+i7dFw1QuDGgsLhl1yngWjfuf9umg1j/vYu3e2/
	 kjxpIXQyx8/YGW7/DkOpAu+RiapJXZcuRMxCr1+0yGBSKTg9jcozprewB+Ep4Ds2ll74A
	 XJmoxCMJ2GuFM8ozgIAFKEpQEcS7JyPsOWGN/mbX5O0JIMd108UYaNcb+/QIvQOtuSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QL7WuEDa;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D71606A685
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D71606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QL7WuEDa
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55410acdb0so142177866b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529267; x=1798134067; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
        b=QL7WuEDakftZYHt9MKNMO+aKoUxAipE3CJNjakae8rpxOZ5IuxkNNFy53fQRwY+21u
         D7zmOzJj2dsh01Jn+FgwykNMwvpOTFpTOdOto7+ZAsZPrTDtUA5yFvAsNQ4zvsHlX9Bo
         eLCBMCDUkPU6xmQ8lZ+mC9LDN+UJq8iW5vVl6/BvQ1cqk28YW6HDA7dPppXTagFn/Gw8
         ApTKBJkPz3BqoDcxtFnRg3nyCjWdFnBOTMYHQV9wvzvm7UyInjtqH3Rntc4Rg+0kpQux
         skCMHS/LTV5Vh9LcNc+O8CQIFnldf1xjHLukVodED4xufrvom5zTr2YnRl3zxuhbDsZ0
         +GOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529267; x=1798134067;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
        b=rQtp7hvTslWbmJWHeTkoN/9CSUUNOyBYPYvrsu8HtKJEyq6SbxTpwrek4kO0Y1PRfp
         r9dWuRdoz7e4tPloqxMfN5Y2HhC7ygUwg0lyOJoTADaoWEeJuYFfC5NhrOn41wq5SxyK
         j4VDCxswr6ur6gfoyEUSB6wbSl9ZlffBms10xYG7Owixnxo6/h5FfKoq5lF+LXy/nT1c
         ckd2VPDV46JoOxyvdW+iNF8LhfH2Jyk7YWOBJ9VK0hXhvXYhpsOky74LeS0sRfgcBsiz
         1slumAvRJvmFd2kbuHoKHnAnfuBqDEXm0OKr7fB3p00dvmYhsECe0ryVrQ6Ey8EI1Yf3
         3Bjw==
X-Forwarded-Encrypted: i=1; AL+hErHVaIcGQ/074kztbb1f6VlcGjR8NtasDYrFe5AmCsesuGCw5Km5N+rjGtOXhqfBJpEYWlN5vhYNu5L988A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiamrJQ+ZNlb5kchxXBv1244Xdf+v5NZrRaLkAuaiOKMbDlVvE
	czQLmSInlXuEYlAXfCljacbdTad8DLV3bJiK7QMArNofHaZiH7PmCbNUIvTdoawdOqQ=
X-Gm-Gg: AZFdTZdNIxMkYkFXUz7OrHULQ3Z9UbQdQm05IUGF6i97Pt45JzlPRfzOl03vWJrc3KZ
	fqplr3RzSMWMEGbtRMJtIJdWa0a1xZWZPA7F+fQJtpz46DPmKAzC/kZBIBHiHOORdh5R40x4oqp
	E43Mu4Bcs7ASL5pp+/OSkX113d8A68hXe2oLcwFilX3Ho+j58CT5fA3b1VxFd7erYDwuWxHM2Do
	R2KOTOEX2zkHyAqIxdXd/yaCufVln/n+L1KXEw4CI1swy1m5w6vSVx2nv76++JRyCalgpqzzbpo
	PGYg1xnk2dnVKwXkq/mj0jEGv1aoUeHJXCh6zXqRFbzfVOcEEIzfMIcDkyQArVNJP0HZKkYZiEB
	c6vO3OMOOLW+uzCImVcXciO3dPegOdixjUzhQVw4ZmV4Oafn5KzRVpZv6pdvJVn/iLBgRa+roIG
	P+4gq5EaRkiIQiI+Ox++JrGvSyqH2V2vNoK07Ae+kTdoNJD6e9pTtFMo6UzWRWICQCzfYo1jg9T
	Bwb2vxRXni39HgQohmWr1k3KX2naonoefwPEij+GY8JiIt3liQpTHlZ3bOki+Xb8n/ynP6xZe0x
	If2yuqAKgEc56A025NSNk2f5COLSjwMxPbLYRt9Zpm/wHTgfNNbrZ6adXZIYWHvGw5P9jrrVCm9
	PTlR/gChaTQryhOXT8ck8a34bEGbJiNo7u4+zoYA=
X-Received: by 2002:a17:907:3d0e:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c56a3758d24mr194144466b.27.1797529267543;
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/2] power: supply: core: freeze async work during system
 sleep
Date: Thu, 17 Dec 2026 17:41:04 +0000
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIALAeJGsC/yXMQQ7CIBAF0Ks0s3YSwaKJVzEuAD86pmmRsVZte
 ndRl2/zZlIUgdK+mangISpDX2FWDcWL789gOVWTXdutsWbHoeU8TCisY87di1MB3j504OnG3nl
 noott2jiqRS5I8vz1h+PfOoYr4v170rJ8AAuL+E+AAAAA
X-Change-ID: 20261217-b4-power-supply-freezable-wq-a5a51c5c4f35
To: Sebastian Reichel <sre@kernel.org>, Anton Vorontsov <cbou@mail.ru>, 
 David Woodhouse <dwmw2@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Both patches switch power_supply core work items to freezable
workqueues so they do not run while devices and buses are suspended;
both carry Fixes: and Cc: stable@vger.kernel.org.

  * Patch 1 stops power_supply_changed_work() from running while bus
    controllers or supplicants are suspended.
  * Patch 2 prevents deferred registration from contending with PM
    suspend/resume locks or arming wakeup sources during sleep entry.

Problem
-------
power_supply_changed() queues psy->changed_work on the non-freezable
system_wq, and power_supply_class has no PM callbacks. Any event raised
before suspend_device_irqs() (or cascaded into a supplicant via
external_power_changed()) can run into dpm_suspend_noirq() and hit a
suspended bus ("i2c: Transfer while suspended" / -ESHUTDOWN). The
reverse happens on resume when drivers call power_supply_changed() in
.resume() before supplicants or their buses have resumed. Per-driver
disable_irq() cannot close this race because synchronize_irq() does not
wait for psy->changed_work and drivers cannot synchronize against a
supplier's changed_work.

Edge cases checked
------------------
  * Wakeup sources: pm_stay_awake() still aborts suspend when
    wakeup_count/autosleep checks are active, then relaxes on thaw; on
    manual suspend, changed_work runs and relaxes after
    thaw_processes().
  * Cascading & unregistration: freeze_workqueues_busy() drains
    in-flight changed_work before dpm_suspend(); any work queued once
    frozen stays inactive until thaw, so cancel_work_sync() in
    power_supply_unregister() removes it without deadlocking.
  * PM callers: no in-tree driver calls power_supply_changed() in
    .suspend(); the six drivers calling it in .resume() benefit from
    waiting until all devices and buses have resumed.
  * Hibernation & CONFIG_FREEZER: hibernation freezes/thaws kernel
    threads around dpm_suspend()/dpm_complete() identically, and
    system_freezable_wq is always defined.

Tested on Pixel 6 (Oriole) with max77759-charger and max170xx_battery
on i2c-1: a brief CPU load before rtcwake -m freeze reproduces the I2C
warning on iteration 1 unpatched; 20 consecutive cycles (+40 charger
IRQs) plus a /sys/power/wakeup_count cycle pass with zero warnings and
all wakeup sources relaxed.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (2):
      power: supply: core: use freezable wq for changed_work
      power: supply: core: freeze deferred_register_work

 drivers/power/supply/power_supply_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-b4-power-supply-freezable-wq-a5a51c5c4f35

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

