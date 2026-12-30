Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635046;
	b=NoqrZdvHSLRABhFK2ELJwyprgqfD25d4prbuj9KDXNpxsu6kEzY/O2jiNFxXPRgCEE3w
	 cFLxHlC+AVkft+aMfUGa6HG/JRKeKpisha+uZxdkTPnJuQ7fk8zCBvbXGD1EEtVNAN8jt
	 aIn0tNtx+SKyxn4rBsUYHilchQr4EZjYWi2Zvckz00ZJ04cnoCPEk8S14F3HVuCAKOUY6
	 +BwagRVsKhssuI63rx6ttP2f5NWs/fnC8N5Z+dbuv1xl1ij/vCTeOkB7GX7uaTMoIICbB
	 si3/PusKc+z3nCP2+GQEhEbI96XUTJVKeikJdNsvGQdM/8UE63AsNveoPTljWK/5Jjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=3YFl2mWxQn5Xs4/YRA4JDFwBD7mqMziqsw6w6szCmuE=;
	b=zEyZPqFXYdyX1qtufCOWlj9/gPSjCOVbLdKMmWYOj7PyMeJ0J94edgr4pfTGikY8+YNa
	 b60gEulIJOaErjb+XZoRnN0ZCU/7PLLZhnSmfUoEMbiFNeZhoRKy59/PhUhsBj8Q7I3S1
	 fou9hrptRTG2Rqa9ncneM4oh5njP+9ytejkLeA6/oxKlxUkhgCARH9JVuaNz7Iqb3GY9G
	 s6qmbOQU5ZV3XezHLpDmbx6Y5i1ri+9shNyrXT4zNA5q0d1a3x2fUWsrLdab4n41EzbuD
	 LLz8n1cyl8RLhV6scnjRdr/IM+0O/bawyL2FAF2gUeE7jcLg5+EXwb5fUl7Qn9mQ1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MztT10fi;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672B9606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672B9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MztT10fi
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4541833f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635045; x=1799239845; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YFl2mWxQn5Xs4/YRA4JDFwBD7mqMziqsw6w6szCmuE=;
        b=MztT10fiU1+KpOlEe7SdVqZV9Jii+sxQgY7IlA1nil4gvl0FJgVVkyb+dx2p1GypNo
         p2YJL2+Q2nRyzLH63bgu51nn4imAol/l7UREZZRQh5gRpLjnPVURVMffFqH0dVveHlKK
         Qtr9n2ejYDQvfHQKsxvfEGVJGG72wZ7l5kN41mC7PAvAtxUqMRQijMLwyptBNXGry6CI
         7OIN/stGPUBDmoBnBTKxKJrc0HKRrsIn68ggVjEE77HgPIi3unrwEdWShx0X6QeaMQvN
         5/9ywtPS0fYPtNteA0fIsgNGwB2xWJlQd57q/Gcy5W2vKymS0GLIkCEdX7yzljbbmrTO
         MrhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635045; x=1799239845;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YFl2mWxQn5Xs4/YRA4JDFwBD7mqMziqsw6w6szCmuE=;
        b=WHKlFfQgbGZElNaBHEH3NQhtliK074ivVZyhw4tSioBueqZrxY9aFtFcZN3mMhUoJw
         IalPmWEc6HseL89+vAoK66mZrGF/lO6wLpIfhQJYAMCw8Hg6G35bjLMVxMnVyESOcwDb
         ms+Y7tGrojqFt9umlq/oGewjh6jxWYBRyBDwiUCq7akDYK8NGJ4/kJLCfZifI5s2+Hxk
         bdVFOMzSjA7r5LTFgjuh/uT0P9bnqiB6MGp30Bfo6KtiDAeGteVhG9Vt3HmmlU0cvn5e
         2iAOt88E80G8APCbZvl8bSPj66QHAwXXV+bIS5C2y9N/dEbO4UXSWjzcVwdGuj6aqx7o
         jnFw==
X-Forwarded-Encrypted: i=1; AL+hErGJWLqEPY1sNuB59iVrGWXFQ1gtGUBcz1GeHGAuscmNGxsIUps75AHgAZ7FtcDhPIgiTReGPsQ2VM4HQAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTUm1eZd2c235H/UDXmNh98xsTJS+bSTPh/okUAk93FuKQ18Fw
	JaVBs9gtXtD9hrmzARAXUYpSaabwVJ1FJvge7K0qbdhkXGQGmRR2XjPAFkt0O2ygpDmO0C+F6WM
	FZbwbwt0=
X-Gm-Gg: AZFdTZeSAbR/D33DmuUL4IzztoWeK4zSUrdy+JVe4NoNUq13+nGR1nwKJmCqNHptO2k
	VuD/OZ7mHXyxi0+VkmjjJNDIQvI5w0rbRqB6gKtamE59ebo887IRseBGEfl9seby8u3nAQ6CMyM
	nAI8KnOsSY0MJmxX1Szr+YSl/CpVRFBk624bfTnukBV7TEtI1pUC6eJW2ZXVlb3ntQPVrH2va2k
	rDwwlatbQOkNZlnUaUwh/TD7TwTHCvurA9qhkFR+d/mUE5mK8In6iZwZM659JomAGoG7Eq5iBEJ
	BvuYHAowHidh5FZmNZUSlB77CvCAimj5cC4VWqLnsYTzU/oKhSiCqQUUISYLsGwUOauj+UmeZ1d
	CSl8LzRMkmNdmA7toWMjCrpaaQiWIQoO5+Dx7yTJAc7AL1V4kJRfZZW1uqikZ70pZ+/z635peO4
	t5D+8W6ZPQFCBkW9LKv+nVFhNiETJCIrNn80IKJTkHMwNjDwO+eOQ6WG+Mw5exqXqA8SU68GuoP
	juYKUACMCgf5csge0Ok73yKxLMK0V7mwWFn8qrXti/tjSQuPSKXejGu7BYIESz1Z/IadcJgiHxA
	OXDWDA/0pl4MZPm9iB2vTS8fJOUP2KQCQkEvDDL4
X-Received: by 2002:a05:6000:420a:b0:4f1:580e:4506 with SMTP id ffacd0b85a97d-4f1580e487fmr22925636f8f.20.1798635044659;
        Wed, 30 Dec 2026 04:50:44 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm48367199f8f.55.2026.12.30.04.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:44 -0800 (PST)
Date: Wed, 30 Dec 2026 15:50:41 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>, linux-kernel@vger.kernel.org
Subject: [PATCH] genirq/cpuhotplug: Check for a NULL chip before using it
Message-ID: <azT-IS34w4t93tr-@stanley.mountain>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The irq_can_move_pcntxt() function dereferences d->chip, but
migrate_one_irq() calls it before checking whether the chip is NULL.
The comment says the chip might already be torn down.  Move the
maskchip assignment after the check.

Fixes: f94a18249b7f ("genirq: Remove IRQ_MOVE_PCNTXT and related code")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 kernel/irq/cpuhotplug.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
index 6669e4547d8b2..938a6ac0bb4be 100644
--- a/kernel/irq/cpuhotplug.c
+++ b/kernel/irq/cpuhotplug.c
@@ -54,7 +54,7 @@ static bool migrate_one_irq(struct irq_desc *desc)
 {
 	struct irq_data *d = irq_desc_get_irq_data(desc);
 	struct irq_chip *chip = irq_data_get_irq_chip(d);
-	bool maskchip = !irq_can_move_pcntxt(d) && !irqd_irq_masked(d);
+	bool maskchip;
 	const struct cpumask *affinity;
 	bool brokeaff = false;
 	int err;
@@ -69,6 +69,8 @@ static bool migrate_one_irq(struct irq_desc *desc)
 		return false;
 	}
 
+	maskchip = !irq_can_move_pcntxt(d) && !irqd_irq_masked(d);
+
 	/*
 	 * Complete an eventually pending irq move cleanup. If this
 	 * interrupt was moved in hard irq context, then the vectors need
-- 
2.55.0

