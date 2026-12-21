Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887484;
	b=RvmNtKcePrZIkeJ8d2mGDwxE+HLfMIAn4Dn7fPvyak0NH2prscH15bOSUiKv7nzqwXv9
	 mi0VVLJaTlOydwHlAhUN619zVRl3a+AiaNFeHGPxXrw5MYhBfMqQqvINeQifrb0V3JiPM
	 /Cv3EkmLvyTjuNNBdPvQxSfAFwmREjmEqVfcMcvWwQe55AZTrEA/fDwQmvvmFGUc5YhgO
	 npxdYqfHddQ+wYYieL6Xlwuva0KjvwqHDej9V9iB28Vo0gU5Q+hq6wtA2HUh59kHdu1sz
	 VhbsuZbFhXvtiNtuwx4kB3HoiSuLV3rhyoR70/6hdt9D7QCbKEkNHA/HHIpN/qXqRmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fVHHo5aFoV/R9u1GDIAYhVvwaAdNBqcee6jVWXUxvZg=;
	b=s0/K4BBuv04TkRmPcWOmejXvv3cMWjgkclwluRIQWhvwvWzK5N9Q4ZcA6fUZt/qWN3RP
	 UXpKS37wGZ2NNq4HU6Uy7qnVYVbwvUjL6mYLMPlKFJcsutcr3+Az7ry5gZcwZa6eUbTjR
	 ALK92DW4UBn/UL/qhOo90lipKK//YyywesovojBR5h+KUAtRxo6n84zrZO/D3voI/WlhV
	 /ghbpRsNOE/hgTdLhn19ReQv2zNUKhq1SYdEn/fnPL5MRKN+ek2xd2gWe0563+xp4cOLo
	 gnqMFkkrf0SJtZYC6w/xhECRBHIoKyqpv5f+l8D6Q8hiRvi4ycDb7RRMIaZ/Hz8OiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aH4Lomnz;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574AB606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574AB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aH4Lomnz
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38abcd4209eso190522eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887483; x=1798492283; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVHHo5aFoV/R9u1GDIAYhVvwaAdNBqcee6jVWXUxvZg=;
        b=aH4Lomnz7G0g3yIsJCcT+mlbSp5Cu0FC3Xnu3gkjYx+uQ75Pkee20p7A9oAag86i1X
         vEvCs4HMLTiRJRo18FNUqQgjCBvD56SJmHToe9IES0pxR3mV4Lla8f3u1+XSqxGR9EP2
         rY3zOELHsMChyH8HumynAm2Xxp8pDAxgHrWUB1Xld5pPj/xekYQ+OdmYaY0fxwRUuy7v
         oq1GHcbzuE8oVO8+7w6vLAUryT03h3BsMzO5p7TBXUBV9+9QaH8O/KV1Q4durmXlOpr9
         HJCqEDdiQTFWqqgvmPs4H6IJ/+A3F5qqOJG/kULOTheCKroTIjax+YHK+wCfywnGy3mw
         3XWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887483; x=1798492283;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVHHo5aFoV/R9u1GDIAYhVvwaAdNBqcee6jVWXUxvZg=;
        b=hd+yjcesmo14fsjKnSLzsiGEoqgXS7ybM/fDb69MwiNKBo5bBsQ3WGMoUpEf3opvX6
         S29WQlOLRyPQhOhK0OxonSW2Z0a0g49sY87I1JudFyTRzzGiNAaLQZH5YdWBJtcGO53t
         l8LkubPNn1an8oedrRqxXtoKrz+K7Bkf1Z0abbJVDF/+4IO8M97LPgu2tInVAci+fvv1
         oYsbD9z7Tx7JET9zlRoKIMXBMq9qzDgqBPojYY88t5Pyqb6/LA1CtoQBZLlL9IouBwzw
         WOmMGmRUhaJxcoB/VP/Qy5iUq3WhbfQA2gLqF+dwLu2QgosmnCnr4TciQp82gr4PiQTD
         7NbQ==
X-Forwarded-Encrypted: i=1; AL+hErFh7AkohGJmyhK3thlxK74bNRofGIm6EjxPZ4oWdzUSJVFaNjlREYJ+hKv5hur+ksl2CJo2vJpwnidGrGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtG7ZCPxE9ZLxjqMrqcVJR0IHp3htbtk/EXpTM+rhLdCjo4tUX
	Senx3NlPD1yXKmwg5vG5NSnpr6ozYXEU1P0INoqUs9oMZF1z4KFj1rRL5yTViKPmqkyiYcBwRWU
	LVucb++/+9pPvR+wdMR0gwAgPy0HcWw==
X-Received: from dybtr3.prod.google.com ([2002:a05:7300:f543:b0:387:6d09:a4ae])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6145:b0:386:959c:11ac with SMTP id 5a478bee46e88-38a9cf5b122mr12404963eec.6.1797887483108;
 Mon, 21 Dec 2026 13:11:23 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:17 +0000
In-Reply-To: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-2-samagazaryan@google.com>
Subject: [PATCH v3 1/4] i3c: dw: Fix IBI slot leak on oversized payload
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

dw_i3c_master_handle_ibi_sir() takes a slot from the generic IBI pool
before it checks the payload length. When the payload is longer than
the device driver asked for, it drains the IBI and returns without
giving the slot back. Each such IBI leaks a slot. Once the pool is
empty, every later IBI from that device is dropped, and freeing the
IBI makes i3c_generic_ibi_free_pool() warn about the missing slots.

Check the payload length before taking a slot, so this path never holds
one. An oversized IBI is then also reported as such when the pool is
empty, instead of as "No IBI slots available".

Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    Changes in v3:
    - Check the payload length before taking the slot instead of returning
      the slot afterwards, as suggested by Sashiko and Frank.
    
    New in v2. Patch 3 frees a pool only once all its slots are back, so
    without this fix the leaked slot would keep the pool allocated.

 drivers/i3c/master/dw-i3c-master.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 9e65268948af..835cd36422a2 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1474,18 +1474,18 @@ static void dw_i3c_master_handle_ibi_sir(struct dw_i3c_master *master,
 		goto err_drain;
 	}
 
-	data = i3c_dev_get_master_data(dev);
-	slot = i3c_generic_ibi_get_free_slot(data->ibi_pool);
-	if (!slot) {
+	if (dev->ibi->max_payload_len < len) {
 		dev_dbg_ratelimited(&master->base.dev,
-				    "No IBI slots available\n");
+				    "IBI payload len %d greater than max %d\n",
+				    len, dev->ibi->max_payload_len);
 		goto err_drain;
 	}
 
-	if (dev->ibi->max_payload_len < len) {
+	data = i3c_dev_get_master_data(dev);
+	slot = i3c_generic_ibi_get_free_slot(data->ibi_pool);
+	if (!slot) {
 		dev_dbg_ratelimited(&master->base.dev,
-				    "IBI payload len %d greater than max %d\n",
-				    len, dev->ibi->max_payload_len);
+				    "No IBI slots available\n");
 		goto err_drain;
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

