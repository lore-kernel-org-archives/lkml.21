Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097727;
	b=Du7oReWvhsdmJJH3wGWNDbOpskEMNX9BAHCHnqvvXG9QGf3EyhxrrWtYcHSRiGf4JOh/
	 WcbXAqXlEpUdzDpTWOGRjZ8wm1Kkoov7wxy/krtUP+UehjtaOyCxECfhmHDYasZpjTPx6
	 DoNeFXqrP/vEYeLonaMqMvZjUkqGfm+28hEama8JH0ZGI4lViYPddkpEQmbD9oWMSH8JO
	 P9SrkBeYB3OdlkO6OoXHa88ZCTU9wz3keOe6ghkrJvWIChQYHD5MYM333F/Wua0+ys4HA
	 uE996In8D6Z9vUg4IDQLfoSHiI1VZizZZ+Ux6swI40EN2C6u/0mxpayyLvfxzf9yqZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QmC1OmUtEaxnZqk7MsVAuPEi4EKjbobFzfaYjEmlVvg=;
	b=krlqSneOCQ288U8a8ow08Q10t8klnKJhXs1mhnMe8uJkgn/+LnKFiFD2l37JZjfqGjBt
	 o/xPAFtFNF7k8ze3O9wxt0JCc+OEw938dOLTimQnbP3N9oIvUQeO0ewpUOGOenw2m7/qj
	 hfxZeYgtgYDE9zs/5TdGjXmEt0rKsbP28Omr3zAP2aPnRZAFknVVSXGopUNU7a1LauGat
	 l2iEugLZZ68d9QZJevulZALwBV+izJoW242I5pTyIUt4MjuoxRYCKAmbhm+SDg0os7+HZ
	 plfadD4lMakgAVQgqkuTQCJhxrphRFA9h9MShA+zaNlJjrIrMhIa+xRUacRZAOLj+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YV+Q1nYq;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8196606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8196606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YV+Q1nYq
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4b190cdc9feso1216590b6e.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097726; x=1797702526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmC1OmUtEaxnZqk7MsVAuPEi4EKjbobFzfaYjEmlVvg=;
        b=YV+Q1nYqXT7XvXqMijfWz4c4MCYonFIFOo1f1OwOL4fvOb65oWIfGKazmC7VNeLcC2
         cfSNiL+TjTGfQV0m9PmFEtvIh8LQvMzv1jd6hpU6eeAzwcNZTkkjVkCoLb7rAZt2qcWw
         eUncp6UXhKwXHP4yxkqNn/SuaerS3W+Ux3VJQHEIH/lhGSR0pXCE0KqIXJN+aIe1zODy
         FWVPiyD3W1VkFMHUW/3AM4cgA160opostJP03rAWSsStXs+qjXJIoB+3I0uCLxagf3fd
         G+E1cGtis7HlnGIPYF7+rjlFANbVK1Fm821OxmwLuzyM1ZZOsBypolruA/l9ZYnMf2wa
         6idw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097726; x=1797702526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmC1OmUtEaxnZqk7MsVAuPEi4EKjbobFzfaYjEmlVvg=;
        b=tribqAi80iH2ktk+EI58BBtsziIliw1sUltiJ5ZQzsClkWCiut//JZy6w2cpK0xLV3
         EH9n54FamHgW+lB4r9TtxYJCAmV1kbGsIJ+4IT3esv97bXo0iooxVt6xKuo/7hwdak5y
         /w/Ev2OJ23RL5EaDYVY3/pBuIRF+9+5CWJxHWA6hjIAMspNbRKL1hl3xrXUAebcKnsQI
         8+43ih7rdda74px95idFXRN4PLBi0UY90knp0ueSvZA7rEextaxpNxsKH20Zu1mk/VE1
         LqM+7GTlpXQp1SHBwTyCqi7DDHCDJ/rDZ895m+XEGO7MM+TGLHA/K90ZnesWOsjOrke2
         25Pg==
X-Forwarded-Encrypted: i=1; AL+hErHp0nNj8/xdDzdSItASSmvzWFgCAZizGvapfpeJEtlEaOP+LZvoIG5MH/j5An6wRj+ZGjisPE7fyFlJCDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z82DgxtOGIOI6Bo614BVEZCZC02rxp6otHAWn+5SrDD/2qvMjJg
	KcVxEwnS1ESuFzBVDtN9gnbD7sziRgtK74Yr7R3N2xMS87BER32kxCSo
X-Gm-Gg: AZFdTZfkMwSwSofDc0YXQvNAx49anLj3eOVxzcxgF2B7K03aMRJE/+tTyK67doDY7tR
	1qa6yxkG/HDCJlCa/Jp01+XIJ+uS1BBTN43XMoij7DrNa/jTVSG86At0MmZSJWq4FlRQdCqToym
	9a1aWQJSBFS/IxBIJERPxfZ8g1W4xxjK9lcx6NlsMnvkJVMqNRH9hN9D1HUWpV5/F3E4QMVHViF
	9pHgG3dwlA3+RSazouFrQ288ll9eXII5u4GOpxLFPeZmcOirGILloKpOU42xoBLx0HmpQok3eKl
	hgPjiM4tKuWB2rrqWRUdKO5/VYwd9r5Y+BIW84nU+qOSpkknmRqWkdRC1aLvdDLosd0neHWmSTt
	NnhhvdzdZtbXDfW892l9EswViY6RIjEJHjyVcIzte5oPkdK0waa3UChiYUqAeAdxpjKMBMt/qZ9
	FXqiqJkX4ZaSnpLuMNT/R3F5+2Ircz6NcfQj0MA+DIMsJPPtb+IYARERUhpKPHkygStys/15JNc
	Qb4XV07bRu36Wi1LOqODNOt5TGk5akN3IYPRFczUxwmeGEFVGSxFXVCxrW9c3kIn+jJyWjAWpDm
	PxwiKXFFEKumGDLoLws3cEXZUkCMvlCVHIpkRmo9ixGiZgRpw3gnBf1sZOkoRJ8dkJ6+U9D4/oR
	y3rgkFTvqHw4GJhOP93uLIZUbW9KXkhbrIu6DjZY6feySKnj+CEd8UvE4LF6sDh/af8Yc
X-Received: by 2002:a05:6808:16a6:b0:57f:5bae:3ca0 with SMTP id 5614622812f47-57fe99b7532mr2365142b6e.21.1797097725680;
        Sat, 12 Dec 2026 09:48:45 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe70ba26esm1732314b6e.5.2026.12.12.09.48.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:48:45 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/pvcalls: end the ring grants when create_active() fails
Date: Sat, 12 Dec 2026 17:48:36 +0000
Message-ID: <20261212174841.1056612-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

create_active() grants the 16 data pages and the interface page to the
backend before it sets up the event channel. If that fails, it frees
only the event channel, and the callers then free the pages with all 17
grants still active: the refs leak, and the backend can still map the
pages after they are reused. End the grants as
pvcalls_front_destroy_active() does.

Fixes: cb1c7d9bbc87 ("xen/pvcalls: implement connect command")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write this patch and the reproduction test, and run
the test.

This applies with or without my earlier patch for this file [1].

Tested on xen/tip for-linus-7.4a 2b66f2cc7532, as an HVM guest under
QEMU's KVM Xen emulation with a local, test-only pvcalls backend. A test
module took all free event channels, so pvcalls_front_connect() failed
in create_active() with -ENOSPC. Two seconds later the backend could map
17 refs it had never been given, and wrote into them. Without this patch
(3/3), page_poison=1 then reported "pagealloc: memory corruption" 10
times. With it (3/3), no new ref could be mapped and nothing was reported.

[1] https://lore.kernel.org/r/20261212155943.905304-2-oss.patchbox@gmail.com

 drivers/xen/pvcalls-front.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
index 3e7aa807c317..4c2471f6cb00 100644
--- a/drivers/xen/pvcalls-front.c
+++ b/drivers/xen/pvcalls-front.c
@@ -455,6 +455,9 @@ static int create_active(struct sock_mapping *map, evtchn_port_t *evtchn)
 out_error:
 	if (*evtchn > 0)
 		xenbus_free_evtchn(pvcalls_front_dev, *evtchn);
+	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
+		gnttab_end_foreign_access(map->active.ring->ref[i], NULL);
+	gnttab_end_foreign_access(map->active.ref, NULL);
 	return ret;
 }
 

base-commit: 2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9
-- 
2.56.1

