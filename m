Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677575;
	b=PE2rxwl1pBbEdTes3hXLwU+pkpchCeUKvjY2/W1vCSjUp8ul4oc/B46ri0Pr8SnpTTiY
	 FeM89QOGWVDgfX00CNDbChJfXNlpxuXwaxG34Ytez45v41VDVdR/gSxvvDgXnzkjrCR9S
	 SRrmmcaMtdGn3kcErgG+lu8YJIRacP8sw+9NBEwRQvwEmg3kZhoWv7er2XaNrx+tI803B
	 hHJIRnANUDsDolNmNUxhh/BI8QbhmdAmK8P20Uhduf2sD4BtcpI9FPq3Q7sOB3y0Hb+VQ
	 tsDfMH2SVeWCPq7Ny5YYZEJ6OFN6WM/vyiCqPiS/mA6Jbge+oJZYIAMkV5jRkyH1Cvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
	b=MVxVfcTiPuLeRZFWqWYsftKW+tCvNQungRLk2fEoHGXd0WTuDBNBa1nG4y3W3HLxTUzk
	 7e1pC89bV7wgOynDTslslwOse8xQ0VJhZqx6bfds2AGP0kSRFClhDYP6i8/tE9OWX6KiW
	 ldqBYOGUkX85Kt0BJGMsecy5XwHvuWVlfHKJykzUb3MaT2HNcEfcytDHGLL10bLr2OHPj
	 9qs/aL7bTw5SxbvQdcZm6n9F9UAK1ILASbnXFKw1Krm/OmvXKrM/1sCmnVtKhxyC+bHZA
	 s7+wgXnXs6FQjc5mQOwhk+a+g3/Bu2X019aoYgLwC2XZfjsZB3OSUDMLKS0Uo3de+yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjUd6c4K;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B713606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B713606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjUd6c4K
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55d360ca878so28938461cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677573; x=1797282373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=EjUd6c4K5w/1C6nW1Js6DZslhgyCC+JNv6R3zszbYLzOAKfQDP5332FvsqWCOm7ppD
         bLHYSb3a2cwy9kXK84B8OeRblF1ffRhCS0/6jd29UL3vqR3Soi+h5agpL8mjaqyccq4a
         G8AswH3CDrajH6CF7jUjB8T5phXk0FipOlxyymf1RN69Mn+ykfUuYUxx81KS09MwirNg
         RKYRlclPmaeSxGAtUo54EB+No6ZwCbmgbNFDUylLkYtZPlcDirWwaiagvuJbdTMxykM2
         hOj2dvBkvH8jYOOs2kXhXzLWalvljUztwzIvvG8oxYP/+XtbnKg1sAZYIFlwlkKCTtjw
         Xbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677573; x=1797282373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=QjExkqdgHgQn1x7WooOj8AqJNrB9ZW5Q5vucjbIdhwOpD7YCXvaVZEIGfg6zcHvzFp
         M9UZly8ij7d61Zwe/OI8WIcqtapIFD6kpVZQ1jQztsF5lxheVEhZ5Tk3UwH3t20I+YYa
         1BKEuwVtcnjYWmXSEedU7FYERMG2pJiD3tYpwuKirl7wNc4zmjwnCDMxD9Bo6bT2y83/
         i1m9Jr69mmKN+GtKRJaxsmhPwgpINqJDgvHEge6l0Dg0AIdQSD6RmEjIWcjSCsarGAo6
         DS4b82pvgw8ngZuFrTexG3kBQQaHZJRIXcVUJQCx/2WEMJyUtT+Bd8hDGiZndzJ5VOYr
         VYhQ==
X-Forwarded-Encrypted: i=1; AL+hErHCMtdlTZN/dkTFXEVD6/mCwHT/SGhmZ+vQ0D2sghO068igJmmE8qO6ewFT7m/svozv7nU23Cr/nC+a1lw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OYXdPIE1iHImuY/nj+xkulOj65SvASDyzLHBgMR9eXJ37hz8E
	A2xsKRKJn+o5reQrKdVjxOqOibi9FjT8KjnR8ts1KoHY8qHmAgqZ9tR6
X-Gm-Gg: AZFdTZevJqFM9SWPG/F9wEW6j/eN/m/VodS5Xq0cFMeiuJPwYedhuZhL3c7p1JBqdC6
	3p3URGdlh5HWQnH3WkL+w07tbhgp0q7pxFbVyQVSqgcwQnX6LwqnCTgwljFFaOyMHZrnz9ND6vP
	SyIaO1aCLnlDQj6tSLBsYCfjWvKc0X2UG/psGovZ9IcxKsBpzt72p/jXLYjeyj1SF6KvVLFynkW
	XZn8eb+7gIUrrm3gdZbnOYc70Wiq2mIhHowFk1CPBvLTagy/wkUP8ib9iV2QGn6ZpI0VDMZ95fz
	Y6Dly1mJEwnMK9OBn2HSp3uvmIhWUqyzWh/0FoqFLt0wwE+H7tP0Xf6pidKxXZ+uYVkrDMvzFZg
	aGEHDdEgR/lfeRBcBIfVtakUBCJscsryE2jCEs+YL9SYGCqBy3z9dS4uGF9HGMMmsT9jmr2XFyo
	nz5udZc1mYY/xjPXCro+35ThbQFGCPGsrcsibM7uhsPAb5xYpGg+pSjTMrNLNAA3pXYeb1ga/Av
	n+1A1PmgkjG6XfBHcdz0r7uuZA/z1559GFjoTWNPTY1u9xcCrt4ao4eUJQOAhw0BIUD3kmRSr3F
	UtvPw5+OhMZeVvQkyR+MtBWeEZLzIJ79UNMU+hqwC3UOTq7uaa7SZWRiPWMXs29Y2e4g0pqNjGi
	pBeOitNQw91FqHTNTcugRs2D/yX5APKf0bs2zser46G56hdZEUil6lXu49qWx
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr163583701cf.35.1796677573430;
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 3/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 13:05:34 -0800
Message-Id: <20261207210534.47295-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

Fill the node in, add it to the list with __llist_add_ordered(), and
only then replace the return address.  An unwinder asks for the node
only when it finds the trampoline address, and by then the node is on
the list.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 kernel/trace/rethook.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 0ccb4b7c76d7..99649c9b4b3b 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,8 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	__llist_add_ordered(&node->llist, &current->rethooks);
 	arch_rethook_set_return(regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
-- 
2.39.3 (Apple Git-146)

