Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453758;
	b=Y+Fx7PhMrNEdd0C1vRp3k7qFwRM7996nHy93l/ZItTt/jWGjrklvx8VeB3Qdn02Ht2YH
	 ckLXiQhqdNZeXjinksqCT3Lb2wx6Qpf3PAYoLIC1BFzk4F7oTev2qdbkM2z6JlxV31D9z
	 iORZnG1PTNl0sENRPk/YII/8vKRF6HdH9QNHRd7APjGhjZPRfvnI2PGdFyu1MIOFPrEvq
	 QiN2HJhU0DYA+6HBsbibSZjke3dphl1TDkqfW1Sla7r/uXkHSNjNCX3TQ5f3AvOaUHJNK
	 /ohEusc8yAa1Qsiud6BoAciJQcWigkS1n/PqkLwomAVdEpt4jxWEjIXLYU6gUjTRH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tk9i2CLAzSg2UUu+xETPUZ2C/Xact7oPrQVZDIGDX68=;
	b=uAYPNoTiRqIbJBe5xNSkKcwRocPKJzfF5q5BCY64iQP8CXhz6SELy+iu4OvJje2ciQ47
	 dzJEEyd26E5jO8oTPTcADXu1c2wKMj10FR4kY06lDoRSuPzjdfmkM47qCT3C+ibaZ4gJ4
	 O75of9ZcCvWi8gMeLUWKnWI9yORcrvhzK6BknOPp7FIjZcNpaiWct0k3CNToNsjK0BcI3
	 7bKvSEtqQp+WG3Wvm0uzr+x8EazcxU4iIfrWsG3RTVzn/NLmX7Njb6bLpGL69IZYdimQj
	 fCHjDf1i4COdAULGFS/Mh2AHgN6pliYVnOntlwCfrwv6BNl/qZAFvs0kqzmT+whb3UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUW9JEWJ;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6366A606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6366A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUW9JEWJ
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so3080116eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796453757; x=1797058557; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tk9i2CLAzSg2UUu+xETPUZ2C/Xact7oPrQVZDIGDX68=;
        b=jUW9JEWJub1G2X0YXVPjidKSIZ/EroI8ym4ERJS/MM5ly0igVV8l2c1ZYMXZErllpV
         d9A8g6M7PJTtL6zeSgH3PXv+uESQAUN5QECkAvkDziDiS+FAADRoGqXu4bLbyr/CdiyO
         Leq9DKEx9E/cJcCm8lzhIKTz2MYCNIUNKimN4L8z3f787kOegje7rvLEDOaY6mYKiLEQ
         lb6pmg0ueSVGLx3gKH4UAnuxJyO1xYu7L/p8rnUqrTqi1eWPQDMl0lS5oi+1AoigNlgF
         yAzgHcLyyZJWRa89+PiT/lLGs1zhZSksydoJZ4QJL1vK23rX2oPyyCL+CdqvozxCiE+r
         /VBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453757; x=1797058557;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk9i2CLAzSg2UUu+xETPUZ2C/Xact7oPrQVZDIGDX68=;
        b=dEAxAFqebiL4aqo7V8oLisVz0VR4sREjJ67H/QNsxTGVJaCsQ78Vaxuz0G3jYUg5A3
         pztvIayCDr8Sj5CzG+Q/UIzQW/7tCy2lDzzfh0KZ0fzP7agY5ORp1TUphswRZt/HS/3s
         NL3ZMOK4K1UeuLjtceMIbuQ406kOfsKQqEEVQQOrO7y85NKp1Ac4Pu4OG9umdjBxz1o2
         HY05uBEoDjYYTuhkDBprDYFtOUOB9vWsrKp4hQimWH77jnMffpxlTqElKHpCH22GFNU3
         X0DKVyzPLWohgNcbvvS5z3+FYZhpAHzC+9PlUYiBFX+aD6bNN82acUM7JUSfXnT8ZJgN
         2Djg==
X-Forwarded-Encrypted: i=1; AL+hErHS7Y7W2Il9zhDdrXZu3cQH5xXf9VsyTjp9NA0dRQpJl3Wexs5HgHvF3JHJqrZm5tumE/5CwuJZceqyER4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wngk7Jt6TbJbqQB3XREWCgOZzRhjB73Oa14kr9Mc21UVg0Qrz
	ASRqx+cmF3DRrarhJkyfg+evGufWe+6EDQ20ZMPo2PfOeV9EADLBljXEb4WqQcVVtYOjnA2FeO+
	k2xMjEH+OUK0Hr2rP9zef0jghiiBubw==
X-Received: from dlbps10.prod.google.com ([2002:a05:7023:88a:b0:1a4:c892:b166])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b184:10b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b5d70fb6b8mr4030224c88.13.1796453757131;
 Fri, 04 Dec 2026 22:55:57 -0800 (PST)
Date: Sat,  5 Dec 2026 06:55:49 +0000
In-Reply-To: <20261205065552.2594113-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205065552.2594113-2-samagazaryan@google.com>
Subject: [PATCH v2 1/4] i3c: dw: Fix IBI slot leak on oversized payload
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

dw_i3c_master_handle_ibi_sir() takes a slot from the generic IBI pool
before it checks the payload length. When the payload is longer than
the device driver asked for, it drains the IBI and returns without
giving the slot back. Each such IBI leaks a slot. Once the pool is
empty, every later IBI from that device is dropped, and freeing the
IBI makes i3c_generic_ibi_free_pool() warn about the missing slots.

Return the slot to the pool before draining.

Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    New in v2. Patch 3 frees a pool only once all its slots are back, so
    without this fix the leaked slot would keep the pool allocated.

 drivers/i3c/master/dw-i3c-master.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 76875301b5ce..9434d1383033 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1486,6 +1486,7 @@ static void dw_i3c_master_handle_ibi_sir(struct dw_i3c_master *master,
 		dev_dbg_ratelimited(&master->base.dev,
 				    "IBI payload len %d greater than max %d\n",
 				    len, dev->ibi->max_payload_len);
+		i3c_generic_ibi_recycle_slot(data->ibi_pool, slot);
 		goto err_drain;
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog

