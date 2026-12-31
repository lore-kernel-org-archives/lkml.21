Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687016;
	b=jU8/Tacnl94Ogyfla+7J75dfy6WTH7Ceb7/cscsRwpgoplxjEj6EnybIRbk+9hiLTgM9
	 lFRiP+4ahjxgHvuZPvypZ05egJ9myHSHu7dnWzK2p1zuNBIuMzrfW3xZcpE2ObG0QHTFX
	 41qLjH041GRKp+BJLfM+TILLFcTYg6vMphP66xXlgXG3cY1+VPYpfQokO6F+OpQLOQby+
	 VYkm2k58PAXFQDbTp3j/+LkdtcstV+t3L6bzaH2zEmIO6Y1BRHLkLA33dVcTO1mtx6MWo
	 7EqOt0CT+Z5UHV7lfEmikVLwbgn5MWvCc4iEzm8h2X0KYTFLE1g4sqotLdzq+8soTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GkcGGIZ/U924stls5RgQD0I90tY2sAODz2NMG1oK5Es=;
	b=UzOIUvbvAPc6XjwPb8YmQ+nyan70tsKmSArdNHQZex8ecIo04OGTP8bGF+fNpgzwYUJs
	 46wzylyEViYIa+02mLy7PPGQmXDZcJ69+S1Hil5aTJ2pwCiGMt7wIUD3sNyYd24A90qyF
	 V4Jb5mB3aFH0KtV/iUaF1+epLD0O7GgA5RkiG2z2qHXM/kSuceGHEiuyWazZWb+XYBfyI
	 M/9wIoaHE3rYB4NLW69goFqFtEULTZvTZNcJCbMqIPG09mQ5Nj6hcKYyWlr+zkZVS3hcU
	 3Nk32fGgNcxefKqWMJjMriVbcgBG6XfXrqZMLsoCVnnNBNrJDAItiKW7WR4XZa0eyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMhelOBT;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9D0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMhelOBT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso4670363eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687015; x=1799291815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GkcGGIZ/U924stls5RgQD0I90tY2sAODz2NMG1oK5Es=;
        b=aMhelOBTbGEhZg/kq/ci1gmC8JrSH/guPkobebOW6KfzfJ6ILj76Kr+NnO+mawKKTe
         XB4d9/7ADYPa75StIzcCx5+sstzha5n9mjF3SITyFLPeI3i6aIUuKmZwWeH4kazvNVwy
         RpIw8xAllDa5Zr9PhZjKI09UGsMRHPWIXlKi9squrbdODi/GSR6B/nlIcPiIeGu9MNBj
         P0+gb0rl/Nv6aHN3510wxtc871Zpzi5J+9YmR4Onbg1RM1V4OP18QswbevOzeSH5i97K
         w4YMh21ywDDsmNTQlWF2JrF032Gzfl3NOSJtvsfkraUxN0Gzldg7P0AyuVXfoKPfUNi/
         XKzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687015; x=1799291815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkcGGIZ/U924stls5RgQD0I90tY2sAODz2NMG1oK5Es=;
        b=v7NdFkC2de4AeCSA1Z2CB2Rx1yIlqgQ8OHcWs23u3WPsBSRbTpCpeoVQY4p+wXvZNJ
         DlGHNxvFjt6uRE5Mr4eiC376ybC/XqgIXzsxlF3u+dU6JuJf9tdSciICZMhUfaMY4n3P
         E+iXiB1gtoDzTlxrigAiSe0cGFwVYQo9oUgqhbWmD9fVJ3TKKxHP1aLNyct3EcORQalz
         9W2DiK+/iaW+3HXoent9GmdrxAdGfipv+rwwvuYkH5G1KUjFTN/qRY4TntVeeHXTEpQU
         LNCSgRV9ezLPzYl0vwsXNZOS4wDa6GzI1ccf4fkDGvQmNiEI8ZmjmqNaykwChNnr0rwQ
         9fDw==
X-Forwarded-Encrypted: i=1; AL+hErHmlPbQvBEG1DyEkRi3jBtWdEkC9I/YI2JCizVJjs+CVeQjIsE5ZYF659rGOJ5ei0/BkB9+sL/AKV5U8kM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOeUinHuJYSt9kAuGyv53XnlpwLJRkWtk6MNJ3XgYLQ6I5+iiv
	zIUg6rih6xep8mfbA5wlDAtEcPxuq6VvbWe/5lZUtSLCyos7QIjZyY7R
X-Gm-Gg: AZFdTZeINhv72con/qWViji445ZZCfVAal7616qoeIGGrq/y/FnFaWG8YoNxn03m69i
	USSsNe27PRX8a8aaBYxBtXZ7WIrDDMVnZ4z3TST19Ps8mecSKwxE8tMnVTfOPTl2KfsYifqZrhs
	QfPAu6Jnibq7Yai0rMpIqBhxW8F5hAaWdjpafHlMaXb9JqEMO7GQGJP6EOkDYDJMoywqu2TrGna
	fMI9WODhE5KCUy+vkrfuSsCcKvNHTGrDf8cIZKZGu4+HDV0Ngvq4foqiYoifZJQEcD016euS+cV
	6h5bzBaOzfsQZWFkETbw6IA+k+WSPxcHGh4urVl3Z/wkcKKkiSvzpA4h5KNkXzvcFGZq7TIbPIY
	7RI7ZnB2BmKczgnaTULny5Iit+bxoc2ooJv8ngTJpeIxLXCDc6wNuVsIBzAZlep1r63HYP7pGSm
	JRo2KljNDEJJY8iWwt+kAdqfJOAmBRHSkQiN/6vKAfgPNj1QiK2UNunWvXp+qWep32zFzMON6Jt
	d2zCda2Xli3/rYLo3mu8/ttlu0CqcpL2h/8gvDX5y99keZ8TJXp6MYaS5/ZDdDPv3ILt3/XRE0b
	+RvIg5tZBXyljVEE1DScWppWJ7UQrmpM0Rcb9pZOkpqBcrKbPQnW58ycyyxavDJBE4QuxEQScgO
	8Aio/eWENTmGjk5Fu
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38d472d5fe9mr20066203eec.6.1798687014957;
        Wed, 30 Dec 2026 19:16:54 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm49179004eec.18.2026.12.30.19.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:16:54 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2dfc4df1c115e487fb87@syzkaller.appspotmail.com
Subject: [PATCH] fs: refuse FSCONFIG_SET_FD referencing the fscontext file itself
Date: Thu, 31 Dec 2026 11:16:49 +0800
Message-ID: <20261231031649.448729-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Filesystems handle FSCONFIG_SET_FD by taking a reference to the passed
fd's file and storing it in their fs_context private data, pinning the
file until the context is freed (erofs extra devices, for example).
The fs_context in turn is released from the release callback of its own
fscontext file.  If userspace passes the fscontext fd itself as the fd
to reference, the file and the context pin each other: closing the fd
no longer releases the file, put_fs_context() never runs, and the
fs_context along with all filesystem-private allocations (erofs sb_info
and dev_context) leak.

Reject fscontext files as FSCONFIG_SET_FD sources with -EINVAL.

Reported-by: syzbot+2dfc4df1c115e487fb87@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2dfc4df1c115e487fb87
Fixes: 75e90557fc0d ("erofs: accept file descriptors for extra devices")
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 fs/fsopen.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/fsopen.c b/fs/fsopen.c
index c139cec2f1fe..2888b5fe582f 100644
--- a/fs/fsopen.c
+++ b/fs/fsopen.c
@@ -457,6 +457,19 @@ SYSCALL_DEFINE5(fsconfig,
 		param.file = fget_raw(aux);
 		if (!param.file)
 			goto out_key;
+		/*
+		 * Filesystems store this file in their fs_context private
+		 * data, pinning it until the context is freed.  Referring to
+		 * the fscontext file itself would create an unkillable cycle:
+		 * the context is only released from the file's release
+		 * callback, so neither could ever be freed.
+		 */
+		if (param.file->f_op == &fscontext_fops) {
+			fput(param.file);
+			param.file = NULL;
+			ret = -EINVAL;
+			goto out_key;
+		}
 		param.dirfd = aux;
 		break;
 	default:
-- 
2.98.0

