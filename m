Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529274;
	b=rzOx+QpejYLjXXGcYqPBMOK1EnTP5CIy/d1TDfcAxdsNgdlddGnBUZDXrIQZLmPXTUCp
	 TddHmFrH09UEYc4jgvjGWLJr2OB3gZtmdctlfYS1K2TUHhDLlJwFbmZIn1iPLSTeNGwMD
	 2dGlon8ddJ3PcoUPrt0T0coZ2JRuf5X1MjRQwSIg8NQYGN9sZUX/A7kqeMZsBzl0jZFWW
	 0xfT/H7C0JZNut9BO30oP8lgs5y4hxfrjWLA+w4FaCpvmssCeelAIKNTzzq5upj6C+db8
	 GisINwtBE98eJMwxsl3z7GH/AJCNoagWC/9QNaxh+lj4rCENMTa5o4R/UHPKofHXZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
	b=pMNJy7KJsStUVU4ELFr6Yns/k3Haslry+s9yJMaqf/x6Cc6/nsioUzSffcoJOxB9hMSw
	 XTnjwj28SILXHnBDi7gzFGSLnIlMLq80uYqwKgP4P2fcXCJjteViK0qrUUm96u42guRHU
	 i7YEtecG2ddUQCFAB2JRZv9lDn5WcxPY5ChTKTcCdzo5plie8Jv3jJlSpmrjpGtYTEuXd
	 Jp0Ap8vttsWm6Neq0uMhcXV0fmujbkke9F2EjgruYyjeClrLmjN1AwaeTfzr2A+VanQnh
	 HBPb46amUbbs/HMiaUfbjgxXIt8VJ36BNp0g6W2rUFRlU6BrvSqalgN+nIvipRxTHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XL+XxoCQ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A638B606A692
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A638B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XL+XxoCQ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55410acdb0so142179866b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529268; x=1798134068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
        b=XL+XxoCQGgG1xTY9y1RU9Xvi7ozHNcaxLeEBhk1l1ThGY86wtkUVeOuqhzLyWxNoUD
         tx5vfZg/RYk6PsSOHM0maLuhE/BtHWLEj5gLbxYp+/bVq0WIVyQ0rEKnx6Em7Mb5x5q+
         GISPJgb7wwevdSf+MFDYKXRrhP4zi2vBoNDeN5WfYRcebt0vbgi3pWJy/Ygc7rS6VNe0
         H0kS+1T56o/h1WiFO/Scwo627YK0H69uFKTB/Cmw09AXvrCza2SeGkTmR2iabVDmqqBz
         b9Ki7hb4hJBSJF0HrkmA3PQ1pYPJcMFtxtQyMs8RKHI5gNenXDlQKJKQ2bz9pSUai95n
         BVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529268; x=1798134068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
        b=ay4EG5BkUasilCcPSz8DZoTEsh5mY5NZf4WLFbnixxXNYAmUyJq+pc/A9GHaHGZ2hb
         B3KZiRXU90qs8BUzRnryy9PlV8F3+bUCqTcMs17u3KYqbushH8oQAN/F2GBlAUaOb8eC
         4YCy8o0ZHoVQqyEqR49mZyh73q1sR9MaYCKnARNignopBR+16BiE+tskRa5TKRVqIx9/
         kCuA4xgAGAooD5EogONCtTF5xiYtsGc0PGd7pGlYDon9udA9bkke17TdVjXNtEpulZJD
         OfaE4xtSRKO8S1vBL7YnUM5DMw2Oua4DYMGuRo2U5rsaoiFP7XMj4e+v4m33OEjvmglv
         99hQ==
X-Forwarded-Encrypted: i=1; AL+hErFgLOGbJUZBRZ7eEtd0SBdndBqpdlAP9n04Mgyi87epoU9Ozv7Y0VCXkle1N3wFJwVNK5Wx/xQ+LaIN+30=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCIAiIzb54bYWmYOPmYMjgRDkF4X/fcfmX/rEhENTLfDNZ5D/z
	cF2UNFbVYXMf78aajApZLCr5Z17JHpUbi/PBLRXEH4mrMeBsczZraEfK81GUuGrPkIs=
X-Gm-Gg: AZFdTZf/fCH5vwCGxnGCscdJKXxkK4PADRt5QIbHjGc6SRHDsDfQ6wo9bmgdPBTid12
	rsYwIyEMwrOwZU1O4N2tOq1+1ZRgfnkNGk5zRdJ5atrVmJ9nQSU/yYCsF1Cu9M9z66Oeevh/cnB
	pQheeCTOZVh7JccVn+0CTo+o0krF5tW01YVTGg5zyUspB5oLJDdOOBxB5hfaUGj1q8OkgvhuWrT
	ekIgr0dmRJFE0BGfbfM5aYC7lgSBEAr3qjqQZzRgmDTUg/H+2VoBu7QH0y3cERV3oBvnK3KTPaK
	7yk/QI7qRIvsTiCv7tCXwiJu0rDNDjXoy50aRVxB+kjm5kVIAGjThH77qfFX4vwPIbnTeaeO5S8
	4ulqNKearfh1Tv06WT14+GzTYWx+DkAsybRr83xTQYuJLM8b5RuZoGPe9Pciu7fqydT9pOXvlDg
	6QHNc6THzjJ22y2i/N6a6RDeW5OejuLPa/hDwtpucHQAetDtnfbQDS1sZ/ObtKalma3HICtv0K1
	cwf16ozQG6cNF4IzDXiZk/+kg55Ws7nDLuL4F15RJSMw4vpW12M+sFmyWTXiFYsu+/FzjiVyv7R
	ZB/qHf7VJQJ16xhQUEEsV3RkaUrflz1Pd82aJTmIv1dCNNlcVn8yxU6y/PH1TZPxX5+r938yywj
	dbUTH3uQ4V0+0Scc+bsma+nrDTPAy8KVvOBQVCJQ=
X-Received: by 2002:a17:907:d489:b0:c50:e9b4:3c9f with SMTP id a640c23a62f3a-c56a36dec34mr192202966b.14.1797529268111;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:41:05 +0000
Subject: [PATCH 1/2] power: supply: core: use freezable wq for changed_work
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
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-1-bd9b8f95ec74@linaro.org>
References: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
In-Reply-To: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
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

During system suspend, power_supply_changed_work() can access suspended
buses and fail with -ESHUTDOWN, e.g. on Pixel 6 (Oriole):

    i2c i2c-1: Transfer while suspended
    WARNING: drivers/i2c/i2c-core.h:57 at __i2c_transfer
    Workqueue: events power_supply_changed_work
    Call trace:
     __i2c_transfer
     i2c_transfer
     regmap_read
     max77759_charger_get_property [max77759_charger]
     power_supply_get_property
     power_supply_uevent
     kobject_uevent
     power_supply_changed_work

power_supply_changed() queues psy->changed_work on the non-freezable
system_wq, so work triggered before suspend_device_irqs(), cascaded to a
supplicant via external_power_changed(), or queued from .resume() can
run while a bus controller or supplicant is suspended.

Queue psy->changed_work on system_freezable_wq instead, so in-flight
work drains before devices suspend and new notifications wait until
thaw_processes() after all devices have resumed, while keeping
pm_stay_awake() abort semantics intact.

Fixes: 4a11b59d8283 ("[BATTERY] Universal power supply class (was: battery class)")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..f0ddc799c5f1 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -157,7 +157,7 @@ void power_supply_changed(struct power_supply *psy)
 	psy->changed = true;
 	pm_stay_awake(&psy->dev);
 	spin_unlock_irqrestore(&psy->changed_lock, flags);
-	schedule_work(&psy->changed_work);
+	queue_work(system_freezable_wq, &psy->changed_work);
 }
 EXPORT_SYMBOL_GPL(power_supply_changed);
 

-- 
2.98.0.rc1.299.g237ac43ce3-goog

