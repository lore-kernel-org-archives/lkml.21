Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617377;
	b=Uk498yvd6abUv6sUSWyf+dnN5OnrABuwXrodUUKs1ntmLnoK6Gm3b9FIoh1iHRhJna7H
	 FYLWFaOvB6+vg0Xq/61gbE7sJSFvzH+ePABrJp+sjjNgOx3f+fAjG8vhxE6qlfNgdN5CV
	 87Abyf7gyON/teDFx6RRO7Un0c9fmVTkhBEPmyaiCa+QjfUnihVkUcQm8mzWUi7dpcFWH
	 JHshlJ9oBS5GVv2PKMMY6lGPTbFdcKtb8XmNvMR3arvWLEGCj1at5tsaNbycuzYJG4+TN
	 xlLDlmFU75OiPWHbE34QYlY+1ZQmYFSFEAYZjWXcP8IkJnC7T7NgEvlRzjMxlnkNxpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
	b=UIiX76I4U5tAKpGJnUCXITrZYDRLGwFJzX+G56qy+28V/pMkfok6Qlf2sqE5vGJmEcnk
	 nyKBH3dvoLqijX7FVDlfx9eKBtqoj6VlCXxc58BTt9A2lE/nFybafeUFdS91qyY5+T/xP
	 blFcHkhNmTuZn/FdV3wvO5aozbdU4PnqKJoJfEs5sWSvqAeBcJTLjUAHrZGvuzPPaUTrS
	 iir4W4xz7gsKXD3OKUG37cmsozqUAZ7pEYP9kiscNGZ898TpTFJLrLExRIFWhF1Joi9P9
	 F1zmj0mQbzaIphUnvRHmSpcxw3qnkT8KyBN1o8Kij4NvrDS8tMPEh0BSz4n2zOmvZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNdy0kaL;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A41606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A41606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNdy0kaL
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so2865052a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617376; x=1799222176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
        b=kNdy0kaLE5lGx3Yu704lYYKkRrfJe/5QOszv6wGYLtZFt9PeJF+A9oQsl8qn4F7sX3
         aJ9kTkTu2tAzbAk0LUiwykjUBi18LbwAuQQgj7b6KIcTrDF4a4ZPDgNsf6YHzsD0ZlAk
         Sbzyqk0C1oF8+jL978fzQSVGwtW5mC8M7VTTetGGuOdZ3QWVZ3lXu3wl0b/2/i+m6S50
         J6ErR/cn5w9xj2AC5Ooyy0CB31fePuw8uI05Ybow05+xsJ3Q6HyXi6VN+dS6u5Mzo9+3
         kzhv0Ii8cim4aCJ0w4SCZBNzrVeGP3sOQFux1xHL731LUnWYs8vcYfKENHIo5zBDC3oC
         J9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617376; x=1799222176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
        b=YP50axAkrbJMpigJFfSxs8n9dK+NHApC1NnTgt5tUdCa7sbS6Gr7TwG2j45nEnT79o
         98n+0wbJk0ENZyYi3ROjVw0keb9Pulq2luxDIogr9bRPvKOSehilV+qB3fx1QXParpe9
         kbdA4WE3RmAhzMVXGVidOFl3bJCfItpLtX8e/U4021LFT+t3F4eBiRWi7gjCEH1aB83c
         EI951uDL+eMFSJuWUbjaAGY7ERQgJ0xV33Yr19YJ13q8RG2jl1eDixwouYPZiNJOibpA
         Ge9nQ9BbnlwQnHqJaYo+NciurmMvd9Pwv3EU+6LCkacjOGNhpPlrtdGPAAP2XduFSgk7
         NaiQ==
X-Forwarded-Encrypted: i=1; AL+hErFEn0b8t7G1oA83NvoGXBrB7bL2WnH6QXmX19/+bAo1nFZEHtRD12f+hUbQ5B6NX8MAcscYFjHpeCvyC7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0tBl7QMTBv7KY9UhRJpa7nM/ERsqpxU0ahDstO+XSZTifaM90
	PamzJAmfTk3/SKO4bqdoCQV6dOtq18IrGItektG6nvLVlJpFo69STK+fehJfnQ==
X-Gm-Gg: AZFdTZf2cz/ye8u262Y8QsnpkLW8vuFmhegfbZ5oJ469TUvmho4ozawWqag9qvfBQIy
	+VjB7BgrZ4PbFkQvTzrg+slgHozW05teflUE9QKPwQ+f2N9MojOMKCprA42YwrD60orDdBNk+rz
	n+4pCBm+kemkKuN547dImPrVV7jKH0yE6pHFLoXpM7iqnfvAxvKcATGranTgpWvk9yPRPEQO+sc
	k73rSEiZ4MAH9J2ZryS7UZSuSjEBtkLAXSnlLQAVZBc1EZp20gqT0jmiVdM6FGEmj5T2U+iRX+i
	aMwGUxG5XY1JJ6k8VIKHhqBpg5KIM7v7FeZ3CcLq58GLY9C4tLeprisENFyDolueINvqShmkVgz
	ENTAWIVgqsmNLegmbli3u7OTrlM8ylYzUHncIx8R09Getve85GCnkK6kvMnXaJEzogWOOX4s/By
	C12pPDchwzNI6vuhF/1rZjeqit5KELRgajM1bRklsC8hNq7WEhTPVkoHzabPAR9AaarQr1YyI3K
	Mqdj/cSs9ga2PKLNHITzIFTB+sAZTdveIU93cVegJBS1813BUpbsE50qSyZn8DtCzCqj5Lzl6Bj
	YcdaHMwyzh1OQGFBpA1XBs219/frm49II9ll4PN4JiThzPrHIDNoB1tXxv0=
X-Received: by 2002:a17:90b:384d:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3bbbbbce3d8mr19386316a91.63.1798617375705;
        Tue, 29 Dec 2026 23:56:15 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm52549369a91.5.2026.12.29.23.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:56:15 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] gfs2: Fix double put in the glockfd iterator
Date: Wed, 30 Dec 2026 15:56:06 +0800
Message-Id: <20261230075606.274038-1-xyangxi5@gmail.com>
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

seq_read_iter() can stop filling its buffer with the glockfd iterator
already pointing at the next file. gfs2_glockfd_seq_stop() drops the
file and task references but leaves both pointers in the iterator.

On a subsequent read, gfs2_glockfd_seq_start() returns NULL for a
nonzero position. seq_read_iter() still calls ->stop(), dropping
the same references a second time. This can lead to a use-after-free.

Clear i->file and i->task after dropping their references.

Fixes: 4480c27ca3ea ("gfs2: Add glockfd debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 fs/gfs2/glock.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
index 21b71fe286b7..44bd37c5be8c 100644
--- a/fs/gfs2/glock.c
+++ b/fs/gfs2/glock.c
@@ -2575,10 +2575,14 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
 {
 	struct gfs2_glockfd_iter *i = seq->private;
 
-	if (i->file)
+	if (i->file) {
 		fput(i->file);
-	if (i->task)
+		i->file = NULL;
+	}
+	if (i->task) {
 		put_task_struct(i->task);
+		i->task = NULL;
+	}
 }
 
 static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
-- 
2.34.1

