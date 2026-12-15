Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374435;
	b=xmpScnzIwKAXb0tP1sFpNzqmiW+creC33Lgs/mMj846gzUWGbeJbYlt6+MGa7FBRfFIT
	 5y6G+0Nr5eXmlSm8Iss4oEfggpERlz4/oJxlfALclTV5S0FGzjpbmIhmL+rbveZ8F4snO
	 cP4Zni0LfPfHeCIaCrsGlxF7YIhymgdKweZGzljNAWwvJmeP1SZsym9O1gJmXBuHDbA0Z
	 NN4R4Mt78LTUGbKey6dEtRr9vi54ioUKD0LcZ2K63/WJn/5h0QEspkBp2bNCvE2z6pwNP
	 wwX1OG64evy1xSanM8e9JHJgUeXbDiPkqbGUJLMYFECEl9HmljE4YG8/OGOhB79Sm8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=O2iBGpP5NYz7oEmxbMgKldkIsFw2na8o8z0a/sdGLD0=;
	b=3AR++CbbKAuHlZkDGXINRxs8/mq6omr4juTCipLNKR3vu/fVM+aj1CaFFJCHhH55/S/r
	 B48T78+FcqpZS5uJL1vVza158p4q7/WYN4pWzhMwISrxerC1YcWV1YA70sFkmLCk/OqQi
	 /vIAagD21wVSyiGZsUfQ3jLJbULYeZtMgRgpApMtSWDublg08x/1+x5fsKhk6YCcq0STt
	 /Ur8SOe/dYuM4P6DZ1kRmiQqS8BNMeFqfbL4+2XUcxasTyeLhMaX9T9p1Nkf3g+gQ72Ns
	 JODBN137bw0LW/tFtSFrbb0Su0QsN7fbQ9/fL4SEXGeDAwkpdwfKq6Mie5kelReZU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="In/AlB9q";
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A32606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=In/AlB9q
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3157837c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374433; x=1797979233; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2iBGpP5NYz7oEmxbMgKldkIsFw2na8o8z0a/sdGLD0=;
        b=In/AlB9qIEFS6g43F6JN2Iuwv+VaB7Nj4Yzy030sPqvPAqp2g/nnBXDS0K7cVyoSZy
         LPdHq3gS2uFtf+2Dd7MIhpqcRjOoeYCihPyn4kolsh7TEdZ1E2T4hxcFtkdHSO+W4zLh
         qMtJjHAa04pqjuMxBIgtGtbfjG8obIPezKaYQJVVGohk6V0PfzTmaBoOJfb2WLdDp1/u
         kPet7IL9y7PEC3lMHb7xab08JO/ieHm/DSA7o3y5Agt5bQzzzsCD0uMeAkVcAcy0SrQ8
         n16u/Nwr0ky1IqkaHe8FagweYZUU26ZVeB3nqXtDuWXkJ4ArL8t8ucgul3umueydoJYa
         Jq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374433; x=1797979233;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O2iBGpP5NYz7oEmxbMgKldkIsFw2na8o8z0a/sdGLD0=;
        b=Mbk/Ec5O3Q8dSuksMdswr+lqiIKKqZLY1hkd30l9NAZvePyttTgte53D6Vrztm9sSl
         GQJP0bPbbwBj/RVbfvUKzw+FDXAWBPjP7mMZJdA/9ituaQ9sV441PiKeQqbYyBviVSQ8
         mza26IPkaCmh5GzMZKd6qnlb3cpQsYvDEjHoxhuWvWXRR9lmNa/c05hORLoWHVcTERPn
         /U38nR1NMopax7Hoq2nbFcbRmcK75tn6TzoT9JyauGSqhe8jCOaWAFlZYSwquE71Fp8D
         6V59epwyh64JQBq7Bh6ABDOyU/IBP8MOj4i93xeNg2vU+ku7Xni6XTPusTrGuFu18dE9
         huuw==
X-Forwarded-Encrypted: i=1; AL+hErHRHnQXQbW0O+0FihGP5wD7/+zgol++XWFdEHI2e8EDseVppO8L9SlmhbyiQlUJsutegnqR8sGYNgg3Km8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrMTrHrW97td7nFplXYLHdy6vGPp7XMkjtwj4kp4eds68Fs0hT
	+1E3tMY/beb/dIyPnaq+17cZ1kqbiif8orS7i1ClbHd94VNuvRvkdXOKn3LWhVjtB24m3ywkP/6
	reMHpBM1+zA==
X-Received: from dyev5.prod.google.com ([2002:a05:7300:4305:b0:38a:4dc2:34f7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7315:b0:385:c28b:a4d5
 with SMTP id 5a478bee46e88-38a5769b3bfmr114955eec.17.1797374432628; Tue, 15
 Dec 2026 14:40:32 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:22 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224022.2177470-1-irogers@google.com>
Subject: [PATCH] mmc: sdricoh_cs: Set .owner = THIS_MODULE in sdricoh_driver
From: Ian Rogers <irogers@google.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Sascha Sommer <saschasommer@freenet.de>, Pierre Ossman <drzeus@drzeus.cx>, 
	Dominik Brodowski <linux@dominikbrodowski.net>, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pcmcia_register_driver() copies driver->owner to driver->drv.owner, and
pcmcia_device_probe() calls try_module_get(p_drv->owner) to pin the
driver module while a PCMCIA card is bound. Because sdricoh_driver
omits .owner, try_module_get(NULL) succeeds without taking a module
reference, allowing sdricoh_cs to be unloaded while a card is bound and
omitting the driver's sysfs module symlink.

Set .owner = THIS_MODULE in sdricoh_driver to match other PCMCIA
drivers.

Fixes: 6a36913a33cf ("mmc: host driver for Ricoh Bay1Controllers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/mmc/host/sdricoh_cs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdricoh_cs.c b/drivers/mmc/host/sdricoh_cs.c
index 481cb552c2b4..0108257c5060 100644
--- a/drivers/mmc/host/sdricoh_cs.c
+++ b/drivers/mmc/host/sdricoh_cs.c
@@ -505,6 +505,7 @@ static int sdricoh_pcmcia_resume(struct pcmcia_device *link)
 #endif
 
 static struct pcmcia_driver sdricoh_driver = {
+	.owner = THIS_MODULE,
 	.name = DRIVER_NAME,
 	.probe = sdricoh_pcmcia_probe,
 	.remove = sdricoh_pcmcia_detach,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

