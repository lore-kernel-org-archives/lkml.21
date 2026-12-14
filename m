Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261287;
	b=Tq4okA9bVOTziIwPmy2PhAIQlpr+sc8dmse1dR5rOpgNhi4K9he65r4x+tp9uncmnYXp
	 p206rXDRUWNNhU0u30/yNe3w6hNxub/pHtpjhZSWahAWfBs8NalaU6DdVUUgnHkYJwBwJ
	 nF8jPzkA3A4W4Ng8ishIui97kXTlrq695ThAPqTaUJ+kKIWtg7cXes/BM+OnuKg2sN3Aa
	 ca9u9dG4IuoQWIjCZoa9licN7GCwedU8GarSsemSn4sggV/4Y9lLQqVavhy6dufrPwAIj
	 EwZNcvctw95VFjn26QVKK/vm4I9dZh53QEChyuibyDS40IZnvHqWxvXxh5YXlDK26yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cPRY1zgxhbHCMlXCEz6MZ7JTTsRSpLmhlJBTHyEMruE=;
	b=smtzuiqOm0hfOcWNW3TicaTg8LeglFscWuMvzhHQ4TldxrHQSBD1jJ07DM/WzXFYedmC
	 dfMChfabXuVsma+GWjg4kA5NfzT/Xbn9llsJUv4PfF/Q09RhrVjBL0x6ZkefaXC4vl5Iv
	 3pIS2QMTgyDPJQmqUJOiQeNCvnu/xc7JTzf30mdJ6TmtdbVGYjmqMlBC8ZxRvnFdg5J8V
	 poro+zaE+Qu8VZ7HOIodp8BH3VT5TNMb6KF7gE22Y6hsJ0fwd2+Jj6iQljC2Uf3YaPqhN
	 qdMqNdCo7/JUXv0bsZh31G+uGGiWRvn0ibfGQSb+XxYes2yoEEVioorM4QU87Ez2nDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhiGHTPp;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2638A606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2638A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhiGHTPp
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so516510266b.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261285; x=1797866085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cPRY1zgxhbHCMlXCEz6MZ7JTTsRSpLmhlJBTHyEMruE=;
        b=fhiGHTPpRnNrjKOFIxIqtgjaK47EwWCic8vTOyjx3ulQgGqD+ftuE3fIUluXd6Jd/u
         /o68nrxw9oWsXwy6PAA1jXssQe1YbYl50fHl94ZewwshKCaYU3HpIWd8EJzgMwF93UfN
         L672eXQO3O6avOp0XrlDi/BAS6GWfhFIsXFjB09wwQWSu79ddL7wajKCimBsnkGn3Yj6
         PNJr7lvvZYbgZce/T6vHm//Ny1KE1LTjA4hcY3EWo6JLkq9TxcuePvwIwSdxVhUlp+SZ
         6NuZBItjYa6TjuNK3p9ZsgsYKGDnLHpjZSF4PJzIp33W3YkHjqPSMJwL397KH1Dosg4Z
         OiZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261285; x=1797866085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPRY1zgxhbHCMlXCEz6MZ7JTTsRSpLmhlJBTHyEMruE=;
        b=cvYhjOvvG7RzeNKC4o7e2CNtyzai+rYVDhrgpm3eEUAmtPLKlkJRplOC72+c9TINSa
         3kTjXfX478TVI53oJsTHtDuMj4cCQWJUK5Mby3Yf262tXKCsyZOAKYD3UBq65dDbfsjH
         15N3yYTaLvhXiCFrrdw/X8Blg4JLDW7Y9Uvnyq8oxxuGT4Rpn43zn2MolrGJhWj3e874
         gLEb2mdtM+9+FGMTY7nhiVbV7wbGbyAeMHwtFQMr+PnjObk+9TPgzZj5p137C9TIPo3X
         gHwceCyYeKFokH8sCHToFZDViC3WTbJ/RKmPx2dsoVlOg2hQKmpjHpjEfNFtdzo3Owvl
         MyXQ==
X-Forwarded-Encrypted: i=1; AL+hErGp4ewpQuxupqjBJV4bWb6VZipTkjIqwXcS17ZhU4J+jIsZ8BbWuy0NJJgRQ0Eiuf9N9RkAcVDHtSP0LNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL/tJX6lQSa0P1awHFpQE89kbV1GERKXqsMU3GG7YEEEVr1/O2
	VJLs2KvFqmokqe13gOxr9royIR4NIN1ejHCPx9KXOJv3g0rrQhamt5TI
X-Gm-Gg: AZFdTZco++K3mvR7w86/MhcWeBDHr5TYd4THmnd+KXTyQdqGyq3BvYCST/tsilf7IZn
	LkDZYFLMII3qdvX6LAUsLqMkHeheQtZrc4s53pOis2uSHISB3s7eai2pOokqKp65M642J6xoGou
	d1e+4SeTjAkLMJ8aJ2IWC0U6ZoQDJbxnmzhjXxB/UrgilYcM22hpOZDqaw7eXSD31G5019SPtWb
	HkHuOgrgfC0/HXOKEHWOjpu51FyVI+vP8oAO/LVYwgSiiHUJ6zpbIqU5Y4fqujudSvNitc4qtaq
	kxPJC5oB7Cs5iEaxJj4Nf2TvMvzEGYN4etPzAYaVQH6DzOpdixVobcayoObAfBQhq1BEaLdFjIO
	a2h1HsGcWJQQQsbw42xJPnHht2t18OdoVbRQNIGcoigsHaXFQcG8zUFj/OcGrwkCNjay2rUk8qm
	gtag5gRh1Kh2+/LKlOI5QuQq2CbzhU34mO2wlmt8zZUQYcSiK3uhnjKfqiXDUlSM43hdS9FOaZx
	U+RlbvBBzOajphUr0tLxdM2YvN1rAGCEFmjNT/77oRo7mckmqlUAIvx8VaPrAZMxoLSFUWm1I/o
	C/ghYsPyxgsvYtvQb0WYonPdd+M/C/j0NmBdgq+dISmAzixsSQllFnKCobbJUWD5eoSER0eyeSU
	dtQqz8pAXcw==
X-Received: by 2002:a17:907:5189:b0:c31:c767:adfb with SMTP id a640c23a62f3a-c55f3535fa9mr414150366b.0.1797261285146;
        Mon, 14 Dec 2026 07:14:45 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b7413sm192069766b.59.2026.12.14.07.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:14:44 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] leds: lm3533: cleanups and support getting LED sources from DT
Date: Mon, 14 Dec 2026 17:14:30 +0200
Message-ID: <20261214151432.57753-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Refactor probe and switch do managed helpers, add support for configuring
LED sources from DT.

This patchset was derived from
https://lore.kernel.org/lkml/20261112081941.41363-1-clamor95@gmail.com/

---
Changes in v2:
- lm3533_ctrlbank_enable() placed before devm_led_classdev_register() and
  added devm_add_action_or_reset() to auto disable
- dropped remove() callback from platform_driver
- "led-sources" configuration consolidated in lm3533_led_setup()

Changes in v3:
- remaining &pdev->dev in probe switched to dev
- assigning led->cdev.dev to led->cb.dev removed, &pdev->dev is used
  instead
- error message for devm_led_classdev_register() removed and output
  is returned directly
- updated commit messages
- pass device pointer to lm3533_led_setup()
---

Svyatoslav Ryhel (2):
  leds: lm3533: Clean up probe and use managed helpers
  leds: lm3533: Support getting LED sources from DT

 drivers/leds/leds-lm3533.c | 126 ++++++++++++++++++++++++-------------
 1 file changed, 83 insertions(+), 43 deletions(-)

-- 
2.53.0

