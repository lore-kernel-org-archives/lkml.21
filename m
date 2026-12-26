Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302581;
	b=QAy7V55ogGaiqKkwn5csk3KOrhzaf0Pb9kca9pqSAf9bAi1SarBDLbmEZiZwT785U+2z
	 +JJThM/Rs8tpxl2Gf3nEySNTA44OUBtoKXEsy1RuiZ6JTSKOcwN8cIWVf257G3UfvTlO2
	 GJTxnHtUqn/KK97OXJVHFEkGJAQfz2EKEJBR3hTMOQ4/BTZZKv1Gw2uoNj8uqJDYL3dVH
	 n/PHB7foBDV2MOkd8UV6bI1wfyNDLznAe3kdLY8zEFWaYeudvkdVt7TOIYWHRjI3J3nt6
	 QhzQ1g9/QpodiB1OKABACYdOnCJXQoNlHu+9fMqqtYYuavP/x4ZCnvMivxwKSDhxlkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
	b=IUmEymYLePzpPTM+ZwR2r+LW8f6jdcaNk1TXAEEzwyu+H2biRi0xr14Y6C4vhn2Ng0KG
	 9IdsYWOIQUZiByHXMb4qyt98oFcVTlC+qtWukgveGRxgjUaQ72Z+AlVgtr357DaYjPBST
	 MsbO0Zs0sS72Rz3jBEHieihaa0ZC9VEqKJjUhQepMztp8jn8oIaa9bgF11k9Z3ccCrjt3
	 96XsGKAZQHTlIk3yinlX640p6Gu3OVrnkKAInYDxYzb7Lb6b18zepjrIso4VkS1RjbEm8
	 NVJmsjkwpJzJvhDRF3YWcWa5uiw8YTQI1ZROLeGripfno9Oa9dlomoScu2JOZGSySqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+th+W8m;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F98606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F98606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+th+W8m
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6920585eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302580; x=1798907380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
        b=z+th+W8m65e9PjJOgodJbEorkljcYM9UzpSfjcTZfcgo3FCz6v/mmL8xDyb1AsLtww
         /WJd3lid95OuR3d6c+mgVQkZ44y+SbN5VHox7E1bmr4SXnwCF+ojWV1xQhWTU7fHarrU
         IdUVkProztYA9viQGebeXgcAdjviEUEM+G7aTj/YgaxXP+rT50dVhHcEW//LvXbHOhZR
         UtrMSGZDHb4fzPK2tnNr5IV76303RjM+fdaC4wyc5VXo4i+9y3If1+48s+nkFhqn7Ipw
         VdAUodMGJC8iwrHVI3QgXHbflBGo3IFnxOspIipTIjMtQMQCHLwn51tQiUgfSevKp7mq
         RYng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302580; x=1798907380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
        b=F1f9L+9+5/T4Ga/i0+UAplzVX3vaUO1iIHEfmng7OQYhLfQgBA4DanXBf1RVhs2CP4
         2QnQWTW0hWWuhERwtaqpPeUZKzOSjDOPfYsIfbOOEY2ebXs40T3OQg+SAlC7klrVkmt6
         ZykZfCvOVqZre1NHwVF/hco5tHq2SaxJhEEPI4kMslKcgKi8UFQYyVpa3Oj5m0tRwSg4
         DdpHZ2bG7WmLau6+J2otCUJpXrZ9ZVC6Tn5DPTifjf/qF4HslGv9JsSaDCZKQqA8Ol9a
         Rr5X5GeWkbPfxfDZ1cKTJbRt1Ham69vtRL9ECqBYdLPCCVnNayK4e/ApZMT7N4eTTGLr
         5diQ==
X-Forwarded-Encrypted: i=1; AL+hErFKEipUBWpRxq9yDydLS2gnd5W2ESPn7ReUFV4p52zFrDxVgNxyp49sqZ45eTzbTvzRrShyBx7D/bsZaXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNs83KEWMmbHof2g3mxKEpK1IMkBxFm1BJyDsa9B/G8Z4Wgz/a
	YPsGT3/0noniwnOqEmjGTDKwiyeV8cOPfF89DcPo0d1Y7ZTiAMASJPy+
X-Gm-Gg: AZFdTZdsEBoL6D4JlCdvZ48sa2JMHA7hybNB63glluA0hNsvWtlQr2BPPmrLFltoKU/
	g2vk8ZkPYF2OEk98Vu5mL6VI0Pb0/OgRkD011UKE0+n8WrJb2Yf4/AwhQTQkXc/9LcI7AN17vgR
	6VFrGv+1b+myN54+UpO4Y/IzJad6vSsTpjXB2jFipCplh10A0+CGIvM7qJD96J9vyJ+gGCSk4ys
	OwaQ2bDB6+YOcO6GUYT8Gi+v4PH7QsyVqH/VFgfZR9yVC9sH6Mjo+3ZoSaSQVMxJg2bVSR+WOhY
	+p7CrbgQDXo1/L4Kxtv+cdRvswOovzAId4RP/MY9K0rP6KmtjB07wTLQhqS1S1gwptC3Feiwwsx
	qjALZUE0BvHui4ShEDr+9WM/Ql09pjBv4eiC7w9LD5NbPGbJSsUCjhPYwYRSXD5ou/Lk8HJ7nDH
	eEuKHvv8M88ZGh8IEQZUoLlS56UYQXKv+uUhonQYs6gs3MCrdv5VnJfn4ShhwWYYG7nsse+WqcN
	b7RhK+E+p5beJzt2/oeOYLOXmGdw2VMpOjcD5i7NAB3eSOiwI/OwFFMi/PiqWG7/QbsgEHQ03H2
	JVYC+1sAhbaoHw1XhFHWlryEiycqiMM=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr20402222eec.10.1798302579927;
        Sat, 26 Dec 2026 08:29:39 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm23380839eec.22.2026.12.26.08.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:29:39 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	theo.lebrun@bootlin.com,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Manuel Lauss <manuel.lauss@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	linux-rt-devel@lists.linux.dev (open list:Real-time Linux (PREEMPT_RT):Keyword:PREEMPT_RT)
Subject: [PATCH] MIPS: Alchemy: Serialize USB block control with a mutex
Date: Sat, 26 Dec 2026 08:29:32 -0800
Message-ID: <20261226162935.2673378-1-f.fainelli@gmail.com>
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

During OHCI probe on an MTX-1, alchemy_usb_control() takes a
spinlock before calling __au1xx0_ohci_control(). clk_get() then
takes a mutex in clk_find_hw(). The clock prepare and unprepare
operations may sleep too.

Use a mutex to serialize USB block control. The platform power
callbacks run in sleepable context. The syscore suspend and resume
paths access the registers separately and do not take this lock.

OpenAI Codex reproduced the lockdep report with and without
PREEMPT_RT, prepared the change and tested OHCI probe on the MTX-1.

Fixes: 3feae78416ae ("MIPS: Alchemy: usb: use clk framework")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/alchemy/common/usb.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/mips/alchemy/common/usb.c b/arch/mips/alchemy/common/usb.c
index a55f32bf517c..4b74e60619eb 100644
--- a/arch/mips/alchemy/common/usb.c
+++ b/arch/mips/alchemy/common/usb.c
@@ -14,7 +14,7 @@
 #include <linux/export.h>
 #include <linux/init.h>
 #include <linux/io.h>
-#include <linux/spinlock.h>
+#include <linux/mutex.h>
 #include <linux/syscore_ops.h>
 #include <asm/cpu.h>
 #include <asm/mach-au1x00/au1000.h>
@@ -93,7 +93,7 @@
 #define USB_INTEN_OHCI1			0x02
 #define USB_INTEN_OHCI0			0x01
 
-static DEFINE_SPINLOCK(alchemy_usb_lock);
+static DEFINE_MUTEX(alchemy_usb_lock);
 
 static inline void __au1300_usb_phyctl(void __iomem *base, int enable)
 {
@@ -477,10 +477,9 @@ static inline int au1000_usb_control(int block, int enable, unsigned long rb,
  */
 int alchemy_usb_control(int block, int enable)
 {
-	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&alchemy_usb_lock, flags);
+	guard(mutex)(&alchemy_usb_lock);
 	switch (alchemy_get_cputype()) {
 	case ALCHEMY_CPU_AU1000:
 	case ALCHEMY_CPU_AU1500:
@@ -501,7 +500,6 @@ int alchemy_usb_control(int block, int enable)
 	default:
 		ret = -ENODEV;
 	}
-	spin_unlock_irqrestore(&alchemy_usb_lock, flags);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(alchemy_usb_control);
-- 
2.53.0

