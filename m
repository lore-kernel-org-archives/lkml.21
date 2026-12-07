Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685058;
	b=BQZQwAd1n4iMSmZVKCa5S41AGAVq+HVeL8qT0KIX0XLpLq+neq6+K21x+1JZow4egNxH
	 ZsYwzbRILnLmFgKTd+2EIKzhcFYRf2gHbsTZ2/Okvt6rSfxJE3UNhTapmBE21orUaquOx
	 EKo+/k+rfJqQt7U39oSx28Mp+3YK0ZKuCUikM+P6XVA/y+0ZsCWFGM20HqyH7a734td5Q
	 TLYg6WR0nm960W3vp7+LU7b48s6u1jl9KoiGrtE7O8su09AXnaue8iaDVdkT717UKeUG5
	 2C9AMceMnWOHkAWi1KyQIv6JA/YHVghy6vchFmkDvwa4XWziQPn4ijwXxFFjyip4oVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
	b=taZD+TFwQlOioSmbLUZSApoiH9seR8t641rnsesuO+/C8GB/2yN0Ka7hAnwgwEnJ7QJF
	 8ynW+62ZeRcLxRw32mFcywre9ZD1oPC5TjsC8C8A/TUl8GaQcD72HLlJgJtlt11VKIBz1
	 FaS/dAXDLBNdtDrJAw9ct1/g+Q7UcFsrTCQ3sPRv5ZQ+iKhsEmovcgUX7w0QUkHPyaOUW
	 5vhdzcKReDtY/dz2x4riUyK19WDak49h+VktvUrEZNq4OWfe53iXEvHtBrru6IfCUNcIF
	 LkPOlIZGkPXsfhxIfDgGbz+VNsbRR5K0SgH6YCYXNvwNHNkq34394THVZW89kQyW7pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHpg2oOA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645EA606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHpg2oOA
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso633667a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:10:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685057; cv=none;
        d=google.com; s=arc-20260327;
        b=MQOnyzrZhFjOhrYOu50Aqjz6E/PsWe9vDfqTIUgF8jj6eZJCQlVgObdEl2MDiqnoON
         yNPHJfORA/0N7Cy4reBYfRUfeJvwcA5fQF0j22ovj8Cp+BnSl1zOMNsi84VkXqCUPcs/
         zGKlcQY5nbT8ti2WE7DB3Id5+svSeqnS4PKrTyGagCopuygFHUmM1tbR9l+yBiNuoVSo
         RA+/F0s9ZEbOgxYkO1Viu0+hEMKR3ddstjYyg8D0ZNfOvLCDAVN7VYHrDs00Gykf4aDi
         p/XalqjUSioWe8pBRFK8sryf11fPsCRP8XgPmQawq7uS26GmZ+FhqEwjYPWomgTUtQBt
         zK3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
        fh=icuGmF1iufAFewlbeo/HDKHYrASWk7Yp/Hg2ebZmpeE=;
        b=XSllUi8vo/aSEXM8KEAg8LkUIz9+ONEDxj5c+vdvv3Inn0ReX0QfAARyN+3WWRPhjx
         MDOZIB5J/nYGBCKA6Lbtw0DbhX0aH0Y62xRANTKG9IIlOhQwHuNIyYlfj1eYP20wHFwW
         W51Ek3cTbtz4GeyTof4PZKQ6PRsptSZTgwctA+oeCrtMUyCL3qBL5pMWkQ8TQPtrrT/J
         Ul5vrGwsmC+pgRsF6Qj8ewnOCDPhPtdGWMt0zGCexqyKlBRubaYFSA5e/fABExjs4YeZ
         2LUnxEBO6sALAolLvVapCyqYTZKYkI7lz4f+L1MyGU4AECUTIZp9nGbyDXgk5qF5lmmW
         +Q8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685057; x=1797289857; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
        b=xHpg2oOAD+n/mK+qfWrQI2OxJUNtWEVwTw4OZ69uZ4TKk8cd44UNPBUgWDXJ8MZmBo
         mcuyIBHJI1U/88aQLpUdLcUXDOwBrLf0NubnqAbjrOMwnBc7TVpZB44o5osfmdc0bjnR
         DN2XJBeDuPvmwSKjUMEjvONF2pd5B80JcrNdAnltKzau4QJ8aVFc4iq51dKXFWVkkc/T
         Tlt1rnSQ5Et1eagzw9+9VbWViKZ+zd6mdl1g6v5YSZsOeyk8D1AvGKUPu33N3jc604x9
         n7RGASbvLv/SCoOGjj4tpc4qealOgoeLpLXbeZHyXnSJ6HeHy8JZ3oJgWq2e/nkDCvOO
         HdJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685057; x=1797289857;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYNegzVhATwYZEVBo0wNi29l6G7Sqf6aJZBsYzkouz4=;
        b=rMSmCXBwJeAp7ks9ARcuxiMLNTmC0yYX73ZgwSiud/oKacgKwkX6yRvc1qN0scLG3X
         EvI7qsnD8P6Q9Xc0wSF7LHjBQ2CQ9efQVq1jszCzr+3G8Zx0R7vRm8Zl9Q8x053udUMW
         LcHJSMmbzm0NKA8qEhFy7arvKwtP3byDamy6VCAQG1fCbfFk6NEb6bEZ6HXsfVrDxU2E
         YUY7fm78cZNCWBnUKjtThH2Ru+Se1kywDTGuyE96f6/57eV7KBX2n9wykRzE0HiqS9Gj
         AEbYCzdXgEqlThlMrCrHD6N+LTOGhmEskxkKQyxyS7WgRd1+smg3cqFabJcw+uRK4CIp
         1v0Q==
X-Forwarded-Encrypted: i=1; AL+hErFcLre07VuCEgL7qxkc0St+ctr5CS7IrEuUN+QTGGt57TXFV7VcrPHt+TQKn45k6a7Fg+XY+sPZgPf6zSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjB84T1EShWBVcIgtUsZPVyvhtKCPKW6S1MygDybawJMXiilgS
	WbswQpvMmLTkU6QH1D4MW1vVkTinlITN1twwTii/Xt1Y3nOE2aB7Qo8n6G2Q9+la/tH/6Azm5ec
	ZOH8s44gBStO417LYP9UcalMbMnmmj3w=
X-Gm-Gg: AZFdTZd+r1gkpa+ihCTQBg6xdP/3BvyWMDJBMu5qgGDen20/HM24rj+FDZnzFhOotRu
	aOAV9j7M7pReTWMVO2j0vHvjE/MFOzPEv5Q5unWZSnnErRLCWrhLJT45CG1BIc61LswL+ifNX77
	vlcY/ahR//hJadtHm60m8kUsA6+7CWv5/I7DRlAdm0KTlQzKjSWZrBoG218SicW+zSTN8xs9dJL
	eJ+GrS5WqdTInNdS2kbjPV4Swz5FnLU6kRj63set98chaEoLc+s2pjiOCR2JuoV6cfg0CB8RSoX
	NkUMrVqUBJ3tQQv4NEN01cthFd2wwMoMTXFA4SDRMNSAiOU/4VekMKxz+7Blc0Z0vlESNZIwFfG
	jqdz0JNToPaIz7FrJ4KEd3JMp/ZGs5utsOZOizofSskc2h9XQKEvCUGV+Pd2FbtllpjAZrriRNP
	B0Bq6y2eXKJJNG1Ixjmb9wA/oQd9UsCX4n/zQMvvp59FWky+ynYfRn5NtFn4f28XD6yhn4aA==
X-Received: by 2002:a05:6402:42c6:b0:6bc:9144:7918 with SMTP id
 4fb4d7f45d1cf-6bcc0c62846mr5963625a12.20.1796685056705; Mon, 07 Dec 2026
 15:10:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:11:20 +0300
X-Gm-Features: Aa3M54ojVu3U9mP_gNVWAzKkaT_8Ejs7wvPSywVc6QH1sIOKqQ7J2n5qZ6FAOMs
Message-ID: <CAMnMt5Zu15ChOVR78Xzhump=TOsjO8bj8vTpcpxVknahzRhDTQ@mail.gmail.com>
Subject: [PATCH v2 5/6] netxen_nic: only rearm IRQ when napi_complete_done()
 returns true
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 86e38265dc655fcb40a3a52419f381bae9f00ab2 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:20:54 +0300
Subject: [PATCH v2 5/6] netxen_nic: only rearm IRQ when napi_complete_done()
 returns true

Check the return value of napi_complete_done() before rearming
interrupts in netxen_nic_poll() so busy-polling does not trigger
spurious extra IRQs.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../net/ethernet/qlogic/netxen/netxen_nic_main.c    | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 03e20b0defd4..02119794329b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -2358,11 +2358,14 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  if (!tx_complete)
  work_done = budget;

- if (work_done < budget) {
- napi_complete_done(&sds_ring->napi, work_done);
- if (test_bit(__NX_DEV_UP, &adapter->state))
- netxen_nic_enable_int(sds_ring);
- }
+ /*
+ * napi_complete_done() returns false while busy-poll still owns
+ * the NAPI. Rearming the card in that case raises an extra IRQ.
+ */
+ if (work_done < budget &&
+    napi_complete_done(&sds_ring->napi, work_done) &&
+    test_bit(__NX_DEV_UP, &adapter->state))
+ netxen_nic_enable_int(sds_ring);

  return work_done;
 }
-- 
2.55.0
