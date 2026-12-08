Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694458;
	b=RUKrh2siyWYLxsJafZ0U1keReCYfnYaxkH+UBXn3NjHNQKVy1uNorQPCXZ+jveZnEox9
	 QSB4AHpI+gu3QC95/2EGaVdU0wVDCkvFeZRdEOyi606C+nzU5qxoLBA9S2FZ9DfM2og9m
	 X07eknVNBzUIhOqQZE14xCXezlXYcqLifaEDanzCGS9CsQIUbnafpZf3Ku0G95o7/GhFu
	 BBBpamXtwNtIPy1uxNvV1bqBNfscyyFvLsJXPo4Xm1lEKT8RigbKKLVDWr8wPB691xr/G
	 r0j9rpf4APIl/T6B1bdEy9UfL2TvmdwMwyl1ybe7UQydTgXfLP6uDRmyeZad7T/wMYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1GvKnE1N3yU029w0u9/Ylpj6/4oNb+jtxBb3SvZaCag=;
	b=fdeSMo0NwHiLNDKi+CEqMa3aS1SJqg9zSXXgx3QijlkXcZTNJYNthUxSyc5Bm9JHRhnw
	 nRmWK+4rQQ9KZ60B88Bv6iY+/jvr86ZXGNWypDk30soqWE89ZxBBBf9u85EzWoMsVv6oi
	 hlP4bG44uyWSGTdhBJr0h/IgK286zQivNbXteypMaKbp1rGl7Zxwc/4UnV/jYTAy7ZkzD
	 rDn8gPSIivehzddW318zJ5Stsw8IyG5OnloxHk92GXSkvqP1W29JdI5Uj66gv+0memYym
	 CX3fLdj8rIxdUPWcRNY5lLRwi7v22nsxbXEYG5+P86SpK16D+OErcnq0MWBCt4Cuezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsb2kx4j;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E4D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsb2kx4j
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so934414a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796694458; x=1797299258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GvKnE1N3yU029w0u9/Ylpj6/4oNb+jtxBb3SvZaCag=;
        b=gsb2kx4j5wgzdqZkUVz2l1bk93uiZf9875Cf1PA+3MSjZdBdWRun9WaOU7wPY/Quix
         t15CoI48V+adBC0yqYiHDG3qRu33PrQL4SLI77jkp9V9r1VsaTXEMm911n1zi76PiA0W
         QyxAfakGhAeS2nPmmwu3wbTxda9bjXeDleGm5QfIVeZy+adB7RDk9KkRpDlsXct41vO5
         rB5j0bgPxZ4k7FdPkKk/1pPh5Rno4nAieUOSFxTpi7zIK2yVnRSJ9Fe0Hxd8vL3KZXDp
         TSY9ikEUvw3BCWbDolNI66ivKlZnzHKZEw6VWWJYMeIZqcW8jRPn+cRLE4eib+b4dNWd
         Zm9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694458; x=1797299258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GvKnE1N3yU029w0u9/Ylpj6/4oNb+jtxBb3SvZaCag=;
        b=Acp88cDLa+mlYHRRzTRaEKTPXd7A0CeP/AkPAoUovtoK27j5zE7fREW6hOlTtJEBEO
         SCrz4OwlDivlBLROjH5XuicZqJo4lJFzuAX0L11My6aJesPfgSY6ukhJEhGNfLkbqQ3P
         relN2lKnktMrQ2FrKaClO3u2uFzVC5s+ciwYDbvi1sxjSJkkcuVihsMAR5NLz6/wNfqd
         UanNIoVvZFyd3T6WPCUuZQURi9321sFSLQadP+OCGe0FIod56oNrIaiMbUV4y7QEOUuV
         7Trpml+zLEMOo6dQ+KzPy53sefn1essicsaE0D8KPLyDA375MAjEcD1aO9Z0QS86q08v
         2msQ==
X-Forwarded-Encrypted: i=1; AL+hErH8OrO9hHl7EU6YtblMtwOHa4bQPYl1sNt7XTr+wTmmNp8/o0CYAipXzHRBx6VE03V4W02WBiAau6yUB64=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB1HZnd6gb+89VT3Mujg7EARGxAfHwFvz1bq3WYWeYNq/vbbOt
	PTbDgJOjk6dZh8zP790ka2qEG6mG12EJvJdy/iRWJrdicCpfVfkficuX
X-Gm-Gg: AZFdTZeuvIbtGrRPm+8NHBofQW/QB+uxqWWdz43vvXxXVU9eHAmv1MejSzeiZSdiOfJ
	rXfE+xTzoScV0j+Jb429O/XjRstGZzJaX3QPAQXxpxs7Nt6ouZeHrYa6ilODoO086jDmz2Nsn1r
	QJElaLnFhVcsa3qSR1a7e7U09LrV21cHz+Zh0f4XIei9O5FUYzypwuyxT9Dc03MYmHEC0xxIFaq
	jhlky/N/RfFM4otP9cDpGNEiKUm1erFwdIl3HtEU7IA/JNgkdYI8V18eu31JfCKR+xSaezpUotr
	YJ08VvPw2kIz6HvFrEAH0igCGwcc5H9uqGjcVlnxAmVFgaiXfqf7WdtF9oLYHP8AZ/qRHrg8NCT
	NWSV0btmRXUm+Zu/m7bCcQ0mLMg+w74S6xsTbt+s2LH4oqsf89puM5zY07pe+YyJbgIX9nGoVzd
	51vB95O3V+Ysf6B8pz4bymdsDGlDmpO3SODXJ1LF5rNfi/qH77OzT812vFkGYIIyUeU8GfTVJB2
	K/ettZkNo78Wer5ViyMxr7wen3T0s+BwbaOKYu00EUPDe7fCqMKM6ig8nlIuiUE4N/qqL/1Pnxy
	/4jcj1YkiPWGdCuOtmYOCHYD1mg28eLsvqPD/A==
X-Received: by 2002:a17:90b:1d50:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b5e064d953mr11439779a91.61.1796694457595;
        Mon, 07 Dec 2026 17:47:37 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm1575499a91.4.2026.12.07.17.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:47:37 -0800 (PST)
From: l1za0.sec@gmail.com
To: shaggy@kernel.org
Cc: eadavis@qq.com,
	kees@kernel.org,
	koike@igalia.com,
	jfs-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	krystianmkaniewski@gmail.com,
	Haocheng Yu <l1za0.sec@gmail.com>,
	syzbot+c732e285f8fc38d15916@syzkaller.appspotmail.com
Subject: [PATCH v2] jfs: fix use-after-free in write_special_inodes
Date: Tue,  8 Dec 2026 09:46:54 +0800
Message-Id: <20261208014654.1325159-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20260701024009.13822-1-l1za0.sec@gmail.com>
References: <20260701024009.13822-1-l1za0.sec@gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A KASAN: slab-use-after-free Read in write_special_inodes is found
by a modified Syzkaller-based kernel fuzzing tool that we developed.

This issue is caused by a race condition between
fs/jfs/jfs_logmgr.c:jfs_flush_journal() and
fs/jfs/super.c:jfs_put_super(). In jfs_flush_journal(),
write_special_inodes() iterates over and reads each jfs_sb_info
object in log->sb_list. At the same time, if another thread
removes the corresponding sbi from the log->sb_list and frees it,
then write_special_inodes() might access a freed sbi and trigger
a use-after-free read, since it may already hold a pointer to sbi
before it is removed from the list.

To fix this vulnerability, use LOG_LOCK()/LOG_UNLOCK() to protect
each write_special_inodes() call in jfs_flush_journal().

Reported-by: syzbot+c732e285f8fc38d15916@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c732e285f8fc38d15916
Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 fs/jfs/jfs_logmgr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
index 306165e61438..ccf19737b602 100644
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -1567,7 +1567,9 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
 	if (wait < 2)
 		return;
 
+	LOG_LOCK(log);
 	write_special_inodes(log, filemap_fdatawrite);
+	LOG_UNLOCK(log);
 
 	/*
 	 * If there was recent activity, we may need to wait
@@ -1576,7 +1578,9 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
 	if ((!list_empty(&log->cqueue)) || !list_empty(&log->synclist)) {
 		for (i = 0; i < 200; i++) {	/* Too much? */
 			msleep(250);
+			LOG_LOCK(log);
 			write_special_inodes(log, filemap_fdatawrite);
+			LOG_UNLOCK(log);
 			if (list_empty(&log->cqueue) &&
 			    list_empty(&log->synclist))
 				break;

base-commit: f1a5e78a55ebf2b05777fd5eb738038ddae609d6
-- 
2.30.2
