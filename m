Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529272;
	b=sOsNyNSAHTFALYP1UTbngC8/WB9g11Nc3VzkkETFgg7p/FpzxsrTXHfXtj1hv6NAbn43
	 O0K6+o3yrAuPemP3ASsPBAK33uSY98DFVhcSuse2ynUHAHZol4l9K6cga37jv7DfJFipd
	 KuX8NPGlRjVXwRZ/n2CmWuxpS5rdJH3Go+xgV1uTSOdFsow7B4owu3Tst97vjzEj6i+mp
	 9Pv1qn0qRlFo2awVoo+ACqBQQ8t+ZIcJIExujcAb7jj+KyLA0EMiVbJi0QaNQNof2YCEg
	 TiyMRHbtyFehqSXGIYEG6qNZKxRhebOrugAVq04jg2H1rhQO0STzaUEU96NX1aDHdEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
	b=QQjqci/bKP5Uit603j0izsGspCnxLrKJwjfuemzK/2J1YOSljsnmQqmgEIg7KjwKqqS/
	 rQCfea1QfUm8pSG+vgPnuzJvgHjfdvJxXF3QRxDZ+iV2Bdrly90hxdaVRRHwmWV5Vrt7b
	 s6iOjhvoFsSSSfJbncRi4AUXy+wbnehHW79usPEjb6lg7tEOBFdrJKO/kYLc6mz+kQ8ZM
	 EQuTd3gGQuhquwJMa1P8Bpn3lqt5H1PRWs2VBUu6bg5KteyGc912b5GiYdxtRoF2sNPOJ
	 fKjqzY1mBfq3FWWKRFXaj3+sPOIt3SMpWtiNb39GkcZz5SM8DMralBM7S9Lim7uKu9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="awnYMD/S";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A342606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A342606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=awnYMD/S
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c560b2eaa55so155116466b.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529269; x=1798134069; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
        b=awnYMD/SFmDEDO48Jw0f7ful5aION68gS4/5W8KLHoRY451nXfYrhOWsg3YcUKN8QF
         YpmPgO7RdrdsFSoLWZuRi5QGWJuAV8eabdONbsoOp/SfO3cmg571W6wlvhIcvUCeZq4h
         yLjVg72M8kXJWQfEIed85s1tV7dKLUqnW/Zm5d1CFFmhc1VuwwUQzi7h496viN0pMr6n
         3Y1OvA/rBkprvTVyuRCyghuZgvhX4dCtel1rW+kmTuoMA5sDWoIup+t9zgknG3eAgezZ
         CXNbtkYgnXzKk0mblS7bvVJ1rrgIfVKBAwwP+kKyggpOmN9VSGErH98FXhLBkZOoy6+0
         fibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529269; x=1798134069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
        b=JqP8bgv1itwm5LkHoydMyQygNOkTh7KUgmDbMEXf59UnViuDWtGtnQwf4e9NbBqaOu
         WNtSjdA/8TcZs8wuYxN3khhECCaAse9zY3yhA702DJYetvgBf47gi1koOe0XUqHDjkt2
         qaTX1gOdlyy7bSMQL0uw9vUvBIYOP6Tw3yc9m2AcbsTOPZ0h33rLNPtb/gY3UjzSABpx
         XDOogIr38HCQTae9sCY6oQnqOVabVeSF5SwYhgr7SjazHoxXUgLvBlimzlx+FABwZ24t
         pBS2AjKW+SrxbGsDYedKJzYvkyRg5kgyncHbcj0Cxnmf72R4PJOO39Wjyf+E5nVy8iux
         jEdw==
X-Forwarded-Encrypted: i=1; AL+hErFISMobFRkb9sx7DTVCiRQ3FauDyGGvGN26yeMY3Fy+oHrmZ56eIcNoZMjcIOtQDDAVcRhlC/wsdIWgIFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbUgl1olvAex3zq+rm4SQxHZZQdxk55vH1MusyE54XXwVLSKmO
	nSzyrO/1OXOmc/hXM9oaD+ydPOGsxJcN68FuIfa/idRkIl12VWXODwQLdJWeBy7iJ78=
X-Gm-Gg: AZFdTZfzxGxFoSJJtkbgcNBRfu2KfD0mbWIF+NtjKAYUERkHeL9+tn2l5QjmGIU0v6H
	5zP1Yet+0SBu38nNccFMXhPR5/dcM3X+x2IZJBco0otoaWYJF3NggKEiOeuw/LYiB6zyAI+6rGe
	8IQ8tbWDXmXH57blKFoKDNh3t32phvkPGOUliSVnOODgn7gufoKpCo7FJaxcJP6ND+yKFILcVJ9
	EB143aQDEZ8KAn0Dtn2tgNLxbrwYjV5/iQGn06+VXN2X+Kf8dvv/pzGjJWFKiT12GAyndBDN8SV
	QlxigPuzRuIaHGy8Qs/xKcBJA5htpXvr0LRulTIkdLRyWNTPPvP7asmPJbqeaj5KUO7Sh/pTIsd
	y+F8hTtfJ4tAIMVM1xblGQ+5sOfUmnSk5N427JbH0pJWGrSQU7PKjGC6i9MY1hgv1tItqQDMdyZ
	F3gKNpN11+0a2LJ6/W69SNbB2EQE0fJtLsnXtQqMTlHCrZgEfUcygIqyu6gS6PaYOjcYWRYLhKG
	MYUeLaXlzMXahl/gvAlpF4/cQ6Dtcu/P+IjNbPVmZ03KdD/o7RKd7VRXLw1/nXMD65IqiaGDYz1
	K2Vq/HHTeu/4eska9KuDPXUQPT2zCTFpgmRV1rY9uPAsng90QeureYGI2julZ5v5NKfAFCj8xFK
	LyDDTf7RNLnwaxiUzhgDDRzBvbgYfR0dSHJ8TO5I=
X-Received: by 2002:a17:907:8e87:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c56a35c5d66mr199249066b.30.1797529268620;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:41:06 +0000
Subject: [PATCH 2/2] power: supply: core: freeze deferred_register_work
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
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-2-bd9b8f95ec74@linaro.org>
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

power_supply_deferred_register_work() can fire during system suspend or
resume, contending with dpm_suspend()/dpm_resume() on
device_trylock(psy->dev.parent) and arming pm_stay_awake() via
power_supply_changed(), because __power_supply_register() queues
psy->deferred_register_work on the non-freezable
system_power_efficient_wq.

Queue psy->deferred_register_work on system_freezable_power_efficient_wq
instead so deferred registration stays paused across system sleep.

Fixes: 7f1a57fdd6cb ("power_supply: Fix possible NULL pointer dereference on early uevent")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index f0ddc799c5f1..c5dc2678c680 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1881,7 +1881,7 @@ __power_supply_register(struct device *parent,
 	atomic_inc(&psy->use_cnt);
 	psy->initialized = true;
 
-	queue_delayed_work(system_power_efficient_wq,
+	queue_delayed_work(system_freezable_power_efficient_wq,
 			   &psy->deferred_register_work,
 			   POWER_SUPPLY_DEFERRED_REGISTER_TIME);
 

-- 
2.98.0.rc1.299.g237ac43ce3-goog

