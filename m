Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364172;
	b=kstvzOPaqXzhnRuXjhZlA1uxGvZKXL0s4HnDvkkF3hCPkKPcwhWjObkP4gb4aoy1rT7G
	 t5JikIW8WqO7DdpL0qPN2EA1MTBWb3NkheaM0dPS4ILj0eMyQ3rNrr92ZkXTyvICRUTk8
	 qSErp1RmByAY5Eo5vag/mv8p/vjaRQFW8ETNtrQSP1vfSSJFixMxFX6vUZ6VBmMzQb4Na
	 a1puhVOOY682VPJvHf6mI2Hfzig8nrYp/yta89d0kNDHPl3vX5r17aKUABFJdLVs67dxS
	 Gj8Mev6Yb949ofNJKqQKCqp6sUPTc43w2RiyLC+BC8l2H0fXV8JiT0SrTWt+3zoy4tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nTLo6rOtTs/64e8kZw9SoCa8rr2TIzP0M72U2366pnA=;
	b=NBbyAQy6nR31m2pPibEKgjfQM0JIl9dQuoPU9c+0bj1LtTlNDmhEqcL2tXyPc47fRfPk
	 cO6obbfh/4c0v54lorU6HSLIU1uxtTXGqTCwUx7fvM2gxWrwskJZqrbpEB5R5Y+BsRT2i
	 EgalFzsDluR3pX3D0ChMUf0l4MYPhNVGPQwdCvdpU/6zcXPaddVuNVXfGHCXXIyKPkNm1
	 cJKFcU+mTqeee7g5cRf3RFfrpzy1F/sbp2d0BWhq7nKLq7G99wFzfkAv3CokRHGA3ejDm
	 IXiVmzrEJcOW01e506X9VHgLZ4vA3Tni+nlcOmuKGZFhfyuFkLx9xy7BMqZknD1HTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU91J87k;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DD1606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DD1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU91J87k
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7309e15a4so38041425ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364171; x=1798968971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTLo6rOtTs/64e8kZw9SoCa8rr2TIzP0M72U2366pnA=;
        b=sU91J87kjp//Oi2n4w7jCry/svvMelsABHf8WfQPFw+CmnrNpig6cZH/+TVxTNGgM/
         RLs3o8noeyOejXo8CbQwaGPOb1Na3h4MFJHKg6BhUKL4DPF34lCcld985VITU60adn08
         cZ1u/+RMflk6eN54i46Hwm+7SxDYx1DnMCk93zNQLLNg6aBrpqfmZwbgjcoM9UaBym8w
         Kq3ANgZm7WMuoiNDNs57d0BNoSOKUnhbzbT5GVKAtLPp7wzcnx1HYBbtRIK0HenDHxzq
         XlXYOPzoBfIT7lS2oVvqdq3+qt/0qOH05Pdk/OqBN4IFi0Se00m2uzQgXle6MjkIAIgH
         gAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364171; x=1798968971;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nTLo6rOtTs/64e8kZw9SoCa8rr2TIzP0M72U2366pnA=;
        b=FN1gSGsZD1P87q9MhagXadxVrC6sKlDwMNbwkwR3zJT5pzlnoI9U5bIN26Y2zu566w
         N39PGmryaggh9+6bHBOjwJhnm8vmG0M2+XtgK9dPSUYZMOw49Z2uXhzx3M2pD6FFeEYa
         N1S+i9cJJDwTo3OO9gPH+DSe+pSM+IG7EqZc6Mr6RpzOqyDbdL4k7IKmvWAbj2Y7W5e0
         9wyGP8F8V0roWP4CVVzVeDCTKajMfvOStZoIVrJA5U1SujBw+CAivmD4GSFo8ggOJekr
         Vxe3bdtoXZc6/dlW6nnqjL/tRrbNNwFxHUqAAz+OC+M1qTYrW7Bf2YXKYTYVovURE1Jm
         EA4g==
X-Forwarded-Encrypted: i=1; AL+hErG/5MYIyljpgqyrK4fcLedAjgjzAs1gtQKnTqViOqy6SV3xrA6sO972uXb4Jd2vFITQGFM5brplMBLADbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkSTVP3OOvDSRy8DNJJCRBnGR8eXOOs8wE6Nlx0JwfKtF+yfW3
	y/1DDbnelHgeJc1UOcBTls+VD/S2yBhm9WpwqJxY6FBqq7bqJqXA7iog
X-Gm-Gg: AZFdTZcUvVZ53VuZOmvRmHhHnPgwW9o7VS/bYDel9XGLyR/eNWLuYF3r5+4m3oumLT5
	iQjNsFyMhQayqpB9Weaf24ykDokyuKOZ5IGrnFfAh6htAumXiXgsZtWSmRsyfg9+Jtm/+3Rg2cn
	Vwzbhs3eX6thz/GBJMbeX47ymoz1PmjkBeafhiBp6XOpNztsrQFRk2RAmAAcW9aXF3jy7gSvbwr
	Gv6METGLMIejITnMEHxjfPR0V4/LO3JB3t9ZqTzWzRK6G1Ln+TSmqSRrExjEqyb3p9vunQ2KJsG
	nkEWkPdJV+PH/ltF5q6Tg1u2bjaIY88/V51GFuxSnGdkR3Y16AiqsNCzsohe89HCgKCJnMrfA+N
	P0QhGsYvYFo5Dsp0Hue1tn7CsmmSfH5m7MYvu0IjkA4xeDeI4mfgtRg0D9IFFMraG3F4bVbLfRv
	QZNSgoJL6L+JWwDdTDMeElZQ8+fm8JBrcn/f2nIBS6tSUN4COTnhN7en8pDdykFmv0Aw+fRM7VL
	u7HwiJmuN5GTFc829v+lapXLr6pmHedfIO1zwepBJbuq4wnw0IoaaIfLPuOLsoRPffcGM9QD2rQ
	+/CeDkLI2o1/MWl1XNLtufeMo62dHqHz58oJhY40+3uSABA/P5HmtiKGEA==
X-Received: by 2002:a17:902:e747:b0:2f7:6f9a:34e3 with SMTP id d9443c01a7336-2f77210db16mr169262575ad.5.1798364171212;
        Sun, 27 Dec 2026 01:36:11 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm58617225ad.27.2026.12.27.01.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:36:10 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Chas Williams <3chas3@gmail.com>, David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Subject: [PATCH net] atm: copy device type name in __alloc_atm_dev()
Date: Sun, 27 Dec 2026 17:35:50 +0800
Message-ID: <179836415049.27068.6011191152364476713@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__alloc_atm_dev() stores the caller-provided type pointer directly into
dev->type without copying it. However, usbatm_atm_init() passes
instance->driver_name, which is embedded inside the heap-allocated
struct usbatm_data.

When instance->driver->atm_start() fails, usbatm_atm_init() calls
atm_dev_deregister() and returns an error. If a concurrent
atm_dev_ioctl() caller already obtained a reference via
atm_dev_lookup(), atm_dev_deregister() drops only the registration
reference and returns while struct atm_dev is still alive.
usbatm_usb_probe() then frees instance, leaving dev->type dangling.
A subsequent ATM_GETTYPE ioctl reads the freed buffer in strlen(),
triggering a KASAN slab-use-after-free.

Copy type with kstrdup(type, GFP_KERNEL) in __alloc_atm_dev() and free
dev->type on the registration failure paths in atm_dev_register() and
in atm_release(), ensuring dev->type shares the lifetime of struct
atm_dev.

Fixes: c59bba75fa50 ("[PATCH] USB ATM: new usbatm core")
Reported-by: syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/5ddbf1c8-c76d-4d30-a26d-abef7e2201f7@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KASAN slab-use-after-free in QEMU x86_64 with
usb_raw_gadget, dummy_hcd, and cxacru using the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 net/atm/atm_sysfs.c | 1 +
 net/atm/resources.c | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/atm/atm_sysfs.c b/net/atm/atm_sysfs.c
index 0676a9c33..088240a1b 100644
--- a/net/atm/atm_sysfs.c
+++ b/net/atm/atm_sysfs.c
@@ -102,6 +102,7 @@ static void atm_release(struct device *cdev)
 {
 	struct atm_dev *adev = to_atm_dev(cdev);
 
+	kfree(adev->type);
 	kfree(adev);
 }
 
diff --git a/net/atm/resources.c b/net/atm/resources.c
index d94dc8221..49526c33c 100644
--- a/net/atm/resources.c
+++ b/net/atm/resources.c
@@ -37,7 +37,11 @@ static struct atm_dev *__alloc_atm_dev(const char *type)
 	dev = kzalloc_obj(*dev);
 	if (!dev)
 		return NULL;
-	dev->type = type;
+	dev->type = kstrdup(type, GFP_KERNEL);
+	if (!dev->type) {
+		kfree(dev);
+		return NULL;
+	}
 	dev->signal = ATM_PHY_SIG_UNKNOWN;
 	dev->link_rate = ATM_OC3_PCR;
 
@@ -85,6 +89,7 @@ struct atm_dev *atm_dev_register(const char *type, struct device *parent,
 		if (inuse) {
 			atm_dev_put(inuse);
 			mutex_unlock(&atm_dev_mutex);
+			kfree(dev->type);
 			kfree(dev);
 			return NULL;
 		}
@@ -108,6 +113,7 @@ struct atm_dev *atm_dev_register(const char *type, struct device *parent,
 	if (atm_proc_dev_register(dev) < 0) {
 		pr_err("atm_proc_dev_register failed for dev %s\n", type);
 		mutex_unlock(&atm_dev_mutex);
+		kfree(dev->type);
 		kfree(dev);
 		return NULL;
 	}

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

