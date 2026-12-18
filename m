Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566809;
	b=n9xgWwbVfl5F/ffZ34KN5QK2YA/eAqLfiOFiZZc/hqxmvYkk1ElAw1zkb8ch3LF/g6eB
	 EjcPlNo0A7bsMiYcx3LvaW1ObfyqPN2bj9lqXJIGnamyD/7Dzs0fYjnRQTG92mrmn36HU
	 n+pyOV/OByRdqSr2uX6I84e2R20k/MBJDa5LFucLwhlV00ww9JPSb5yaMOST2htVsYa5z
	 zNrCwi3dXbYKYs35xRvkFi92uzmtVIHKEHVxfQQ9g9F00oz5HKDaJ3H3IeSLEifvlLHDb
	 bxLtEc3vpq1jsqvRogsDhlsPvyf2C7XgTtvTko53GRphqCi7d1KY1SlaHQi443dWBKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
	b=K4951P57XIe6RbfwBZeuIUeZgUvA7N7JE0ypyxCm/B2reKNUo21GKGBfJbohMj40+x24
	 ShgwKgAblfv9rCeGHH7Yx0wfqeYvResO3cPI7ITYuBpzbbiBRtay8Eu6izWo37n1XZKwJ
	 MRV15TQJRATR2rMkiv/klxz2ntdEp99KZ2stt8aNuA2MgenT+4ndNqR1DaMK7sC6SKn9q
	 lO76jUHTsyVDlD9Ka3vv7Q1Mvrz2D6C3o01a81fKvln8QtcbB6R8yjGum5bt4O7NGFhto
	 fj8I4IcuKbjBnavKY5IZeUql4+ifXJndr9IdJRZScAI+5wcHmua64hw+Hb+0+y4sLhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdRuEGwL;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896E6606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdRuEGwL
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2505661eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566808; x=1798171608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
        b=qdRuEGwLvfrgZ3Z4QpEczRxSCWooFjQkxCakGwdCVY0FX45e5TYsbEGzv2oWi/3LbZ
         1dMBQQoVJC6DNdmdYwPnIOBWDgirjKEBH7+MWkJwuHaJ4OYHHFCqKqz3QEUb5ZVPqlX4
         WD9qex3lpTQPD/UOOgLF+GVDI6eMRvuOvA0y3EzmXIJx75RHg5yv1qC8Ec8poSE9+xqj
         FickwbCs2xSKFLPxA5VUU6vF8a3jSnZAdWAj/LhJp2udU5ITn2PRrLaOfikdsEfYR9zD
         xJitOZUA4GmldfiAxTCqDRlyAR6MJANjEYb+Jxbmog49dppkpoN72lbaoZypOvdarL85
         yMtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566808; x=1798171608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
        b=dwq/pjwYfHPgl5ljKfohG14oijzg6UIbq7I6GFwN0YrZUgshqg7/19xJWntE/NHbkf
         K+F82J+mRBxAK41fUavgVfPAOo3F9JW651xRav6Ft69vKvnBQ3aThIEFjpaXwNJCl2Nm
         RWQfddisl6js6nkxaQ94TBDDbjpx2VGB3a/eX6W8HG8lanMdE+y4gDatXwzLnKm+ACBQ
         OXUpKmM/z5ToAI66WRPXO3iuQNZ8b0llxgKhpfGYDceqYyfrTlxwxKMl5Sjx9rjM/fSg
         s6Bek0W0/AGS2dyU5g8+uqFtB9MBpfI5FC7iU3Mi6Tbq0LVx8I2lKf3XsUawGiWJMkJX
         ti7Q==
X-Forwarded-Encrypted: i=1; AL+hErFLXNMcPa0r32/9d6EZsjeYt+pGfQuuEkzSde2YumD2XXqSTGlf1fZw5AcnTsAwpYjMIWc0cDv4/VcaKL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdH38NbHKLHSUbt9KRxrmf6i1Q79pNES9iGKS4lnpua0PHuQud
	6CPaHxktK6QZKiJC6k+K0+8kTQkR3AMtYEM+Mti2W1Hou2P5cDG5hrGI
X-Gm-Gg: AZFdTZch5FgQTTsNC7wtnUPkhymtPLSzORBZqhAv4ILiKvQsH2ImMzapRrLiXkY20EI
	WkjDCI+LKI1RzDzyruMW0PvBzjPyExULy78E8bm49SXuNeZexurhVBnZS+/ywOJ+52f2E4CUF0p
	2qOxGlMt+yjibV81qend7QbME0AHD2ECGu1ngv5iOZd/0yq9/ocXH3RBwJy3pvEvbDCTwbUu0Vg
	mvJ9Epq/f0cCAW1+Cpu8pK7SdwRLIgh9v9bIyBYUQvtju+r0sc2Oz8rt6VMjg0U/PCN1GZ73D2S
	gCZTXld8wVlQFi3MR1eI5cIPPuyjLfZGdWfAGoMtQa/itigOccb7Dw4Y5RsQc3hIMwdLX0wyh1h
	W6mzMncAPstM+gh/QnnftvvmK0dzL9Dc13a0OHNfIQ07IeyljvGOyPcxz2ruJZgNlmmcz9XrJjD
	oPXqYbebAZfFJdziYzv4Onp5o+oW4oEd2JmwLBziLCLQXpqky+7bW8l4kfKWJnG4RrW37dzSNcd
	9F6yabY7wcHX1xpx37Thk1Wu/mkDR4F0OcY6QNkDNC9ma6lbKGRxrU0+Vi/Ap6ton/nJCUpZTqt
	JTq+4yzHGP2QFg4fB7bFTK45wNIzWa+wXMCdxBmZgkDCPCQe3FE2bkfHYIv7b2lFFozaCLrlKoC
	cXVEF
X-Received: by 2002:a05:7022:b043:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1bc09c58837mr4224153c88.27.1797566807064;
        Thu, 17 Dec 2026 20:06:47 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm22422942c88.5.2026.12.17.20.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:06:46 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ntb: avoid deadlock canceling link_work under link_event_lock
Date: Fri, 18 Dec 2026 12:06:40 +0800
Message-Id: <20261218040640.7029-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ntb_transport_link_cleanup_work() acquires nt->link_event_lock and calls
ntb_transport_link_cleanup(), which invokes
cancel_delayed_work_sync(&nt->link_work) when !nt->link_is_up. Because
ntb_transport_link_work() also acquires nt->link_event_lock, waiting
synchronously for link_work while holding link_event_lock triggers a
lockdep circular dependency and can deadlock:

  WARNING: possible circular locking dependency detected
  kworker/0:2/32 is trying to acquire lock:
  ((work_completion)(&(&nt->link_work)->work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560
  but task is already holding lock:
  (&nt->link_event_lock){+.+.}-{4:4}, at: ntb_transport_link_cleanup_work+0x1b/0x30 [ntb_transport]
   -> #1 (&nt->link_event_lock){+.+.}-{4:4}:
          ntb_transport_link_work+0x46/0xa20 [ntb_transport]
   -> #0 ((work_completion)(&(&nt->link_work)->work)){+.+.}-{0:0}:
          cancel_delayed_work_sync+0x69/0x80
          ntb_transport_link_cleanup+0xf3/0x100 [ntb_transport]
          ntb_transport_link_cleanup_work+0x23/0x30 [ntb_transport]

Use non-blocking cancel_delayed_work() in ntb_transport_link_cleanup().
Teardown in ntb_transport_free() already calls cancel_delayed_work_sync()
outside nt->link_event_lock.

Fixes: 3db835dd8f9a ("ntb: Add mutex to make link_event_callback executed linearly.")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/ntb/ntb_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 111111111111..222222222222 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -973,7 +973,7 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 		}
 
 	if (!nt->link_is_up)
-		cancel_delayed_work_sync(&nt->link_work);
+		cancel_delayed_work(&nt->link_work);
 
 	for (i = 0; i < nt->mw_count; i++)
 		ntb_free_mw(nt, i);
-- 
2.34.1

