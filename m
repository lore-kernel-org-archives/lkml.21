Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675414;
	b=qka0jkInA4KY3091q6eGoQvc+RWFa5l+W0PvUrL26OI2naQeRMFObX2kuPIpDWLbOn4K
	 Y4pv9kNNwb9zrAMvYc/q33FOlNvmzGdygN0sP77anW7gQclpWeLcnj5zENCvj1y7omps7
	 AVY/6iTjZ66Qla0DLdVzxyVzflrKBKKXgIG8N6LPRB86DBHwQjWeGUqRQohVCN+OHhfdk
	 mWTe6eRHHFgzs1RL/QLqjqkSCodfZFDMXAYqj9+OtepllaNRTpbusqQqTCMtVLSKHqO0H
	 Y4rRcnIkBtZ1L2com+KumiU8WApWGNxfbHzwtp3zJxspDfnB2LHmrfNx/9f074H3+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YlI5Zl3ySXA5WCxepP5byVL9+dVljuVKJ3mE43Qyq6A=;
	b=IZBJLLFr6+18JAEus0GHqcvPFWNkURvdKw+BglImaPZo7CnNKDgew9VbA3XMOi2UjNFZ
	 wSRqFHbdGn7yLGaqnhcvK7hz3ERR06nhrOabzsl/3jEUY7zJNcUeqys4XI2gFLqvhZZdc
	 8x4RWJp9fQq2KyNpbRfosePAL7CYDlohqh+zAc5jXyCrhmXAOW9nzYp8wA/8lFkHFjGzu
	 jXXFe2MPZt/VD3N2cmByIIfmeZXsiMcClqim2zbeehoahCLSqmT4uV5YE+9M4tUZREIfY
	 tKSrEUsCWLQryjNKpanr7Q/vQOt5TMKO5d7rBhnBO/3BcxupOCVjYmpW1CdjW1S+JIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UOtf8ERC;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B166606A68F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B166606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UOtf8ERC
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so3836075eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675413; x=1797280213; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlI5Zl3ySXA5WCxepP5byVL9+dVljuVKJ3mE43Qyq6A=;
        b=UOtf8ERCpTwGFE9Zxje/uc4/ZEzc+AaG4/QOBiOsFrr0B4pkmaf00Xw4tTrAPWhLpL
         9oWexM9x0A//tmscU3pkLEal+Cd+GsT7xiXYMwotvM8EBxf7FDtdgjkQn3CPAjumB1tL
         A/ZgAWaqXH/gRTIqKxi1H3qj7gFLiMgWufqfKehz6yu8tmaGMVqSghfY/hBBocZqYH8z
         bz+yPOjYk/R074Hh1/+hCJI4Th8Y8jUkyV7FOmilcjt+GzyohS9Z/HaLUPsFbcm5uy6S
         DLgMHHJmp/wT62tryLD3lyXsbcioy2ImLWPdOPQzhGnHTxRTVUks2U4SmLWpANpH3kf3
         bmOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675413; x=1797280213;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YlI5Zl3ySXA5WCxepP5byVL9+dVljuVKJ3mE43Qyq6A=;
        b=GF/MNUUA4ryi/eTIhT86ok4KyuGAlQxAScphfANTByLc58EcEfrZtKnZK40GhrOCPg
         uSr+z1koIAej/WXqFFBOv423NfArwaU43zL3221ygMfGxoR4vdAeWBwJiyZ9fMcOJEXo
         P1jA0eLrf5RL0Oik6YyqruEbJH0wWzmW6FLXRcnqOf/4ze7/y+2YPPnMRJxG9EJjJJjN
         skCCmaN1gkAjNOlIpvJyrj2RTHgdfRaLZmRmJXIF5uHfViIxrtbS28YFw8GNWTF+db6k
         OCFk6HPVaKVT99IKZ8o5V++1GhC+M9pGE2uWuNxU4zSVqPcIUpiXPv1//EgwyCGQVkyO
         6IEQ==
X-Forwarded-Encrypted: i=1; AL+hErED1eT1oiznvbRwiS0mBQMriy6rTGmxb41G4tuglG+1QixaVSQV598FqIdKR1YQfNxnjZjZq33NSPgFzxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOEqRQ365k5pIGSvQIK/7rLJy3kt92HyKigWTIbua3OmliPok+
	EFq7s696lbBQQkCqNdpOGY9hd9h89LhHyq1xgYf4FLqM6h/kAbmpr6Kf4r/p8cm6TA29Nq3RDdY
	NGbCuUJLoSQ==
X-Received: from dycnn11.prod.google.com ([2002:a05:7301:140b:b0:386:33c7:a7cb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d0b0:b0:387:5482:9e1d
 with SMTP id 5a478bee46e88-3875482a737mr10839533eec.36.1796675412735; Mon, 07
 Dec 2026 12:30:12 -0800 (PST)
Date: Mon,  7 Dec 2026 12:30:04 -0800
In-Reply-To: <20261207203004.1294373-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207203004.1294373-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207203004.1294373-3-irogers@google.com>
Subject: [PATCH v2 2/2] auxdisplay: charlcd: Set .owner = THIS_MODULE in charlcd_fops
From: Ian Rogers <irogers@google.com>
To: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>, 
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

/dev/lcd is registered via misc_register(), which pins the owning module
on open through fops->owner. Because charlcd_fops leaves .owner NULL,
charlcd.ko can be unloaded once a frontend driver detaches even while
userspace still holds /dev/lcd open, leaving later write() or release()
calls to execute freed module text.

Set .owner = THIS_MODULE so misc_open() pins charlcd.ko for the lifetime
of any open /dev/lcd file descriptor.

Fixes: 39f8ea46724e ("auxdisplay: charlcd: Extract character LCD core from misc/panel")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/auxdisplay/charlcd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/auxdisplay/charlcd.c b/drivers/auxdisplay/charlcd.c
index ae2692ec3963..19302c3cd02b 100644
--- a/drivers/auxdisplay/charlcd.c
+++ b/drivers/auxdisplay/charlcd.c
@@ -523,6 +523,7 @@ static int charlcd_release(struct inode *inode, struct file *file)
 }
 
 static const struct file_operations charlcd_fops = {
+	.owner   = THIS_MODULE,
 	.write   = charlcd_write,
 	.open    = charlcd_open,
 	.release = charlcd_release,
-- 
2.56.1.987.g2ec0ab4260-goog

