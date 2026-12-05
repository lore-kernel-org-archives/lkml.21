Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477223;
	b=5m0eZfi37+9v4303l7WDjzHP/ehK03oskV47h/j3jhiRBUUKYEQfSQBn6w+kKtPWb2qb
	 BhGubmp3cbSVfl2PnHosqH/BL3TgpN4os5OJPoYnGcYqa9srya4+4RxlKACzvMFQjCH1X
	 aPxKa6DV97STPn4C04qlapshvZFb5SdnmhjQjLnuBpgiV7O5y7RagirAFAvWv3qFe+rI1
	 wUhYfRxvTxsjVA9gBRHM6bZW9Gi8PLprJvLlHgQwV4Nk/r/yP03U8dZqXNzcfB+EC8NKK
	 eH1yhS6s0PTP31uNs8VEigxHGb04yq/TjZPvaf2JOY0JUdO6/hqv6H2Mw/0Vml9Qzng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4R58PJhJxBX4qZijDsNQGlM2QMci1qJ1LRZtbZw0WwY=;
	b=feRcX0DI3SwUMlFnnzPabgj8XTSI5opjd84hd1SC5frjznA7cHid0gQtWVDnUCKSTown
	 YQVGulprZ3V71VcrtomIVjniUVRvHKGLvWUwrNSUXCmuO+Rr4hOHJOuaDpNnF8C6QTDVI
	 wDvOJfE9neA7SiYWumgR7UV198AZQsSOYd5fsJcK9A5XebQu6scgcY2T3ultAT/n5lX7N
	 0KFcd8w3FuhFQIn751i0vDgxutE0P75AHlZRwIfStBRX/NX/7RxJEogisT8+f1SpqAg/B
	 4lBq/mrV+h9PLMJBvO1xesJ4ZpwSSfbj8Zkzs0cVh6gTNGzKT/t3Qot1EjNCJmETp3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BwKMcam/";
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FD4606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FD4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BwKMcam/
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-83edc5c5ae9so2325048a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796477222; x=1797082022; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4R58PJhJxBX4qZijDsNQGlM2QMci1qJ1LRZtbZw0WwY=;
        b=BwKMcam/iriJWHYmGekHsB0jqof1d2nwh/9WX2F5v0tusDgn3rAu3Z2RIEcf/1R0qt
         E57kNdfSgh9GidUiUA9tL9f5MlDgkaCdMOa8SSylcAAYFJczph9WNn5sGA6NfNJ+drsz
         0Husxa1uUx6uZUMnU0V3JvWfxcrm2EKYyWE+R1pq+fNICd/GNCfGJY8KkJrYS8cR+++y
         F/7xLbAALOnGCdtXpfrI2v0cF5iMii2EYczikETMX2iB4Vo5z6tRqaAlRV4TtYsKIbJ1
         flwztYwbQmvb4f/EOwZvzuMqYX4BktxhSQrRRQMb3gj8atL5rmdBlKdK7Rt8oqiFacxQ
         DDyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796477222; x=1797082022;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4R58PJhJxBX4qZijDsNQGlM2QMci1qJ1LRZtbZw0WwY=;
        b=aqV6ZlNZOQW2K4XelFQa1mNP8vl2TQuQgT0Z87o8jZn8WGZ6NCKQ5xK3q+D7TW4Dn0
         vpR0QpWkyRv91HjHtGej8HXt0ez1xFs2A7Kra/5lRA8DbumTvC6v4V3knLZl7Hp+aRWa
         SksnaMNrGajsz8Ox+2MGS93KIk/u5syrDZATGraV0KhK7JPodPrITTfa3Hz7zjvXGShV
         UoazAO22AgUCacNV/FfBrqTu2u34vegkYWYysSHKAQow4hwLtaSB7xJBUmh1MX2hWjWs
         4V+BO6NJpCZQruDMp1ZOz+kq5JsycBDCGEDc8Qjpkd7A4+dm/MEO8GulsxF3woLgG8So
         9zKQ==
X-Forwarded-Encrypted: i=1; AL+hErFL1E17qAOxIAQNtv6Q4jz3gDwgEChusOxmhsVCpd6NDzyOSSiZsUEKHIQnuqNy4clbpntWzqo/bLfdqok=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1p9jthXWWy0RMwg0iroJagMwREewZOpKnH7/4ciVpXqQfYqP2
	pQwL96twkh/u6sURoaTG+FJjZRcaKlgoBXKl5MLZtAcFdEV0k5LC7sqRhLgkaHzpaleNdTFhEk9
	bGhkPzDyS6BerLM80MLGKspn/wsfOLg==
X-Received: from ilbdx28-n2.prod.google.com ([2002:a05:6e02:421c:20b0:522:f1fe:e456])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:615:b0:6f8:a519:d930 with SMTP id 006d021491bc7-71bf2049532mr4750781eaf.34.1796477221706;
 Sat, 05 Dec 2026 05:27:01 -0800 (PST)
Date: Sat,  5 Dec 2026 13:27:00 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205132700.3482493-1-zhenwenliang@google.com>
Subject: [PATCH] fs: order the i_readcount increment before the break_lease() check
From: Zhenwen Liang <zhenwenliang@google.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Mateusz Guzik <mjguzik@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A read-only open increments i_readcount and then calls break_lease(),
which returns before its smp_mb() when the inode has no lock context;
that check is an acquire load, which orders only later accesses, not the
earlier increment. So on weakly ordered CPUs a racing
generic_add_lease() can miss the new reader while the opener misses the
new context: a write lease is granted although a read-only open is in
progress. The lease side is already ordered by its smp_mb().

The window is narrow: the first lease or lock on the inode, a read-only
open on a built-in filesystem, and no barrier from LSM or fanotify hooks
(not audited). Add smp_mb__after_atomic() after the increment.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in the common case")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64, W=1). smp_mb__after_atomic() emits no code
on x86, so only weakly ordered architectures pay for the barrier.

 fs/open.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/open.c b/fs/open.c
index bb484b0..f3a7596 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
 
 	if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) == FMODE_READ) {
 		i_readcount_inc(inode);
+		/* Order before break_lease(); pairs with generic_add_lease() */
+		smp_mb__after_atomic();
 	} else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode)) {
 		error = file_get_write_access(f);
 		if (unlikely(error))
