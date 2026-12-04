Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397298;
	b=EKJqiDq8SyQxwKjk77FJZhmd24RSyCSldswiIdvsc+A4DoK8VERBZZ+Fz0JCutBPiIW3
	 dGUPpYIA1MPnlkv+XziPgnVv3ni9RRSsBrPBdzUS/hhnLI4e6mOAol/zjEzsS1ICxme9U
	 iWi9QOuYb2f8If6xo8wHxKJV6VV9gg0eFBn+ZpgZiJrZLy3aLAzuNg/M0vDE8Jxcqizra
	 uN9aPbyz4xp2RMEMit2Mr+Jz+otxrpdZkKq2TNxSVGR9aHcNYIxUTnazTMU+EmdzttbRT
	 Du0d8NDcNRePm3VbEam3FfSOAUbKFsWJhZ5MN9bUyMkh+KpaWJ+gj2tnp+AJo+A2IHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
	b=DPhjy9xTiMqCkzmpegvVZm3I4P3kDdpkL2yTvq5eAQskrQN7N9WXJk5Dz2kXQ0X0VtKs
	 /7YhFKT9w0nQ0M3wqKf1SsOOFuJbjr219kbqsoZPcRf/8t6vmXBVfkEnpzvO9JnwqScX2
	 nXNGafn3apuRH7trVgxAnDHqfw82gdd0EeE4ykU99p60niMHtKbcw2F7exRFplrr4I7uX
	 Ku2jLcLD0Zh7TyIxWUdvIQZu4XryLrou5T8Z944L0mGiDTSzapql9OVSIIv32qpTkdBrU
	 pJHlOsRUvbhjTruC/SEHpbhqK8+kKqHPVCg4O+d/+vCDjDHRc8IxDkW4MVUSHW9iGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=GsBBUHom;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD984606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD984606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=GsBBUHom
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0481b35c9so7987185ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796397297; x=1797002097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
        b=GsBBUHomvhjPII3rakfNR4xezWvrlZwRozp+LoaKIijGfBKTNsjPE/kO8ATWGd5YDs
         WfO4CKnW/9QZvAboXaV1N12L+WL3DUCAC5AtyJHRfUmXHBctvuzsHFLJfG+suMFfA8YD
         CiQVzAFYw7KjcCVyFeUBJY+uxzxFXJCg4Jk7E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397297; x=1797002097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
        b=Zb/z3r02+sUtLaPhfQEFzl6roiB/nyob5h/KWAXnABg4VRpUUVSgxZV3+c4RLI+MMA
         VifvyYk9nCojhjbKa4F9a3BNUC+4KtsZEI3O+KLyhTBQz7h6dZx7GN2rm4Eem+/Bb9zb
         3M8OVU00VoF7wBBgOwgDovf4/06Sx8++5bNAgnlhtUR0GbwvKmhRtNeh/BbauScW/F81
         AWdqGmsgkphmsI5UCPVkqAatFfKhuRjNnp2Yw5lwzS+a5CNHOSLg+zhZhWs0GHn6Xi/f
         MIqFCM7iBs+prlsSTktiCDFyyXraRqOHO3jX+U7w2xBGSQCTJx2Uvc5rVGfk6bVixpCa
         3aCQ==
X-Forwarded-Encrypted: i=1; AL+hErFaB5HPUZXt7pSiydFCv4IiVZ70xD/QGp+rSp31Ag7h/xulJZZ1zI7WZxSZsW13AYOwsQaEe6KcuNVWr2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUHzAbRmcZYWy72KZluduvhBwpANCiyzynpd3vuH0KDDMWT3u7
	qgob4yGlIvcyKGAjk7W8/wPjQZSQptnJv/OksHDbW994hP6d3qUXMUKctgaNJD878lE=
X-Gm-Gg: AZFdTZf7dnGlogDJyzp9rWp4eBt1OUHatMpjoFwoh2b7L6jyzI3+j5ewd70wL9DFrdI
	BjRUEfPEGRET0zrVBhbWXzgMH1m8WjuHggrxQMeWr65OIlzp4QuGbfXIuFmzi7gaiop3wV90y2D
	d0hRJ6rrZJo5VpaC1gsaBbTDZ3C72loxx9gZ1qqAbFru7QZXKN9jVy79gqSq+E+EEDbyuPz3O9y
	LT0KCZwxltlbg+png8N89lBcyS88i/O+pyN4YzUjM+L4YXi77NplKTDG37RS5QH52i//3Vq5eXE
	JhGVlu7QLcNgGGV19ENxSNSyyFM4Tsyrxlsyn5Uv4mdk/0VmA60Kuay0rtad91UQcInePt0zo3B
	PA+r1SCBmSuYb9ZADUOZDMsa/XddU0NJhV/OQ4n+Trse4obHpF8GZ2gZmWByivlqIzLlg8Of11N
	/jFX2a630JwwbnM25QH0b2W4gPjzqTT00QdmOHUU/VpxZpY/QyJyFoZk2tDWY1Eq40UW3BZR7Hz
	1cKIK+2+Bw0lqTSluzMHlFHzD2dOuG/Fl9PTpG+xriZb2Ba1V9oY5CXH7KyafW9E1FVL/LCgocr
	G3i6aeQ/tkmt7+u7ZviASQ8gMtRj2jUvNr2zbmhmJKlKSs6gtXFnhzlwWTRxl0+NWvitH8EsNnF
	O5kxZY70Z6tb3ULqy5BlZjJZ6DkYtPnR+zO1rK6rhsSXmXN3T571QSMtfTaV83ajD
X-Received: by 2002:a17:902:f706:b0:2f0:4f8a:c166 with SMTP id d9443c01a7336-2f1ba181c8emr19257125ad.56.1796397296863;
        Fri, 04 Dec 2026 07:14:56 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c2110sm1756325b3a.27.2026.12.04.07.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:14:56 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ksmbd: compare the passkey lengths in ksmbd_compare_user()
Date: Fri,  4 Dec 2026 20:44:51 +0530
Message-Id: <20261204151451.3533017-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
References: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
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

ksmbd_compare_user() compares the passkeys of two users over the
length of the first one:

	if (memcmp(u1->passkey, u2->passkey, u1->passkey_sz))

Each passkey is allocated by ksmbd_alloc_user() at the hash_sz of its
own login response from the user-space daemon, so the second one can
be shorter.  ntlm_authenticate() makes this comparison when a session
is re-authenticated, valid or expired, between the session's user and
the user just logged in, and when the later login response carried a
smaller hash_sz, memcmp() reads past the end of the new passkey:

  BUG: KASAN: slab-out-of-bounds in memcmp+0x8b/0xb0
  Read of size 8 at addr ffff88805834a120 by task kworker/1:0/26
  Workqueue: ksmbd-io handle_ksmbd_work
   memcmp+0x8b/0xb0 lib/string.c:665
   ksmbd_compare_user+0x82/0xb0 fs/smb/server/mgmt/user_config.c:108
   smb2_sess_setup+0x222d/0x3610 fs/smb/server/smb2pdu.c:2402
   handle_ksmbd_work+0x4d7/0x13d0 fs/smb/server/server.c:223
   process_one_work+0x6f7/0x11a0 kernel/workqueue.c:3497
   worker_thread+0x417/0x7b0 kernel/workqueue.c:3580

  Allocated by task 26:
   __kmalloc_noprof+0x357/0x810 mm/slub.c:5556
   ksmbd_alloc_user+0x122/0x2f0 fs/smb/server/mgmt/user_config.c:60
   ksmbd_login_user+0x7d/0xd0 fs/smb/server/mgmt/user_config.c:28
   smb2_sess_setup+0x2172/0x3610 fs/smb/server/smb2pdu.c:2375

  The buggy address belongs to the object at ffff88805834a120
   which belongs to the cache kmalloc-8 of size 8
  The buggy address is located 0 bytes inside of
   allocated 1-byte region [ffff88805834a120, ffff88805834a121)

Users whose passkeys differ in length are not the same user, so
compare the lengths before the bytes.

The lengths come from the daemon's login responses, so this takes a
daemon that reports a different hash size for the same account on a
later login.  Like the upper bound on hash_sz in ksmbd_alloc_user(),
the check keeps such a response from becoming an out-of-bounds read.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: a58b45a4dbfd ("ksmbd: set RSS capable in FSCTL_QUERY_NETWORK_INTERFACE_INFO")
Closes: https://lore.kernel.org/linux-cifs/ksmbd-compare-user-passkey.20261204@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003) with KASAN, the same config and
image before and after, only this change between the two builds.  The
reproducer plays the user-space daemon over the ksmbd genetlink family,
answers the two LOGIN_REQUESTs for one account with hash_sz 18 and then
1, and re-authenticates an NTLMSSP session over TCP:

  before   KASAN slab-out-of-bounds read in memcmp, from the call at
           smb2pdu.c:2402 (on 7.4-rc5 the same read came from the
           valid-session call, then at smb2pdu.c:2344)
  after    the same program runs to the end, the re-authentication is
           rejected (STATUS_ACCESS_DENIED, as before), no report, twice

 fs/smb/server/mgmt/user_config.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/mgmt/user_config.c b/fs/smb/server/mgmt/user_config.c
index 5efc3d7455b9..2bebf1ca0d80 100644
--- a/fs/smb/server/mgmt/user_config.c
+++ b/fs/smb/server/mgmt/user_config.c
@@ -105,7 +105,8 @@ bool ksmbd_compare_user(struct ksmbd_user *u1, struct ksmbd_user *u2)
 {
 	if (strcmp(u1->name, u2->name))
 		return false;
-	if (memcmp(u1->passkey, u2->passkey, u1->passkey_sz))
+	if (u1->passkey_sz != u2->passkey_sz ||
+	    memcmp(u1->passkey, u2->passkey, u1->passkey_sz))
 		return false;
 
 	return true;
-- 
2.34.1

