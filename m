Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268532;
	b=dipk1io7L8x9nlHhAELlWKqzBwcQZ+Rm2y3TBWZJsvx6AvdTDvDHOY7cePeJ22kaYNtD
	 NW/l0kCgvhWvW1eGEpX4zFicKuU7utAMGB/TnuVf52+66/eAv+1NxtuNKuuZxGF118mH7
	 4VcTyhKvlcxmJeVpWtZOGqnJhOIaNbAmKA138oc8B40wr1wCVaJQwko9tjRZurmjBMYpk
	 zI9JpRnDxrVarXuzA4klhB5k3IRQUKzE4r9f2CherB+Fox+EKkXrgEvccaITGR3++8kt7
	 aG5r0iESiMFOX1+OstOu7RpO0TezrJbeJhBDkKEh/6iC2cPbg/u220z33+x5EX8Uhkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
	b=Kov7CVmB4WXVelRV8u0Y34PoCHNEKvtJl4ZegltXXCNVVlxDrNi+ZBVX7d+wgvjb58RJ
	 //VhF7n0+kHohP+W8DwmSTTkTxgad/Fji/hGomFHau2VnRN6iDKS/cuAo1Uvm4zCwLwvu
	 nmFhONYHf06Rqwcyc4P314VfSSFsw+/ioPfiQzi3If7706BQWCjOaLz2prxNBm2Sg4Hlk
	 kRj2KUFgcUB5y1VV40K7ttHrN92YU2IGEF5yGBXdb6GefiR/I68MyFy1Z+Vww2JG7kMOM
	 iso4VlFsyRck3F1jr7YVA1asFfGpYo3cQwjZyunZZUBO1edq0v8uRsPTlas0OHCxSQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=gOUffd6A;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C05606A680
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C05606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=gOUffd6A
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11415095e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268530; x=1797873330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
        b=gOUffd6A0zzWJG4JFy9BDLkA3VPzly3wNTYcuJvIMZNpk52RYOBu7e9nVxEbMTqbxE
         k6ZAI5pP6cf7jE/QCjKDvg4H+WDYvw6DT8Oa+OXfeL8013wsq+3fXhi4uw2MjDb+A38A
         4CR0ybw+Ol1pfORQevsrBH5GyAL06wNn64CBs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268530; x=1797873330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
        b=ahKlaigb67y/fqkZ0yayPZgfD9Y+DANMKxccUrzTIaOorlor83FBZk+ipMgBvbkpv7
         VZ1ZxGSkxoth/dSc+PQv0zAJosOiSke4uKvuuWpJI+Je45hsyt8H03uaSJfLJAwRT45i
         2XcHXin98lyC7wcOHDb78oa08JXohXVFEkhZjiUfJxkFjzxVN5tYXrBvORG1ZamrepFb
         M2bJ98P47Z5D2cu0BwzuOCplZ3Jlrd2Eh11B9XymP9sH8JBy17Au0hAURKOhBOFOrD1o
         ur1LDXXTN6LGM6UJQtxztQnFGYdhCGaM55tm17FE90Mubq/QvGmzGWJozI/g58z+y/mY
         iMmg==
X-Forwarded-Encrypted: i=1; AL+hErHXIjuk8hk+Vm7bAUNLQAglVL9E21pPzbv4B9h2s56LNK7K/2y6RszoFbPrHsxh6T7cuIEF7izBmj/qNUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3TV0J3P7lJsAlVowjweveclLUCh8cbm9wZrB45/O28bVcdWP9
	UuxAVdgxFVS8XwjK3t5U3T554aQxGc4j/5Yl6zTHf9Cm2z43UkF3BT3ZdzYKAIiN3qg=
X-Gm-Gg: AZFdTZde4ap+iE9vQqXPxGZIJmq0QoZuV3cIJjrzucUdSeFDeIGVBfkDKcbgqw2wsUR
	D9T8cQ/vEYpEeEFaxL1/vqP5+ExX1Q/MAuuabDa43cMdwHmhfYr4+p+9B3xxD0n07zvzFN+Tr1V
	TV8IXBjWW9aR+Z/sPnlpaulvXYjGYguc2Z5R/1QcnvEr5YkllHOrjfdDv9ATjtS0SPrNKOzMD2I
	lD12p56JnIwrwLZwJtDodhmDFE6hq/sPba+xQBmKkUlZpraxvlrxJl6KqYabOpu9KgmlnZZ1VDD
	jN60kv3Z2ACM3Ojrb3wZEj7ywY+lvU/6B6e8o8seVhWWGp6Iq9oEE0doJBJStpVlcaIwAE4qDXD
	/XVtVbFOn6G/Ahsslb8Z4jaS/fgdy25r9LrTEv/3LsoAknetFAWndhthAHdicuSpFIVIPiq2qP4
	5YVu1nhGM1FB3Yvk1O5lTXTo4HuVSpMn9nC5GPsvAO2rqXakXBAu1s0t8QC1mmefF3peT/X4228
	F4mfAHSXt96lfTfrjn7bmWVVDFmMg2ZQuP12yVzmWekkDvgaJx+rMS8v5kFVHwAIHC52TofOiQl
	oMeI+XgzEGkdOVA28IaZnG0w8GQE90O9FxVuh3sR5PFP5HtaGU8ymQIDIi0aubLNnU0shNQ2pEz
	LRJ+nTGl4zV4X5W1wtytpTwlhePsS+wVIo7tXIVoKhpIx2IA=
X-Received: by 2002:a05:600c:310f:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bc3688d821mr123778575e9.8.1797268529438;
        Mon, 14 Dec 2026 09:15:29 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:28 -0800 (PST)
From: Michael Mulqueen <mike@method-b.uk>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Howells <dhowells@redhat.com>,
	Pierre Barre <pierre@barre.sh>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Michael Mulqueen <mike@method-b.uk>
Subject: [PATCH 3/3] 9p: fix NULL deref in v9fs_vfs_getattr_dotl()
Date: Mon, 14 Dec 2026 17:14:26 +0000
Message-ID: <20261214171426.1490134-4-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214171426.1490134-1-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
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

The previous patch adds two early exits that jump to the fill: label
before st has been set, so the code there dereferences NULL. A stat()
on a cache=loose mount hits it, and so does any
statx(AT_STATX_DONT_SYNC), which umount(8) does on every cache mode.

Only touch st if we actually got one.

Signed-off-by: Michael Mulqueen <mike@method-b.uk>
---
 fs/9p/vfs_inode_dotl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index e7b7053c82f2..69b37148d358 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -492,9 +492,10 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 fill:
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
 	/* Change block size to what the server returned */
-	stat->blksize = st->st_blksize;
-
-	kfree(st);
+	if (st) {
+		stat->blksize = st->st_blksize;
+		kfree(st);
+	}
 	return 0;
 }
 
-- 
2.53.0

