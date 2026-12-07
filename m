Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687565;
	b=TGO7QXZHP+NemaV6fmKKlDDjEecXfEVhIs1WtxifasFuZ0QQd+YjBH0YdFCs2GEHOuRz
	 7say6hoZPdeXC979dSwq11Flwqf2LsfwTE4dc0V53Y7IeZeqEpXAFB2J1lIcDQvLLXK72
	 XPW4n0xwFG0ZNClJmzXYmAlFhzKr5zjXSm8TAClM2gs7A9VPxSX8SvY9Zc26UIUqPRY1H
	 RsQuoqp0gG6XQWf8+g/30dEfP24nWLwEmGyc9KvPP9Uf1ktTwXPp0xMxIYJXgCnnLPUvB
	 +rtYUx9SofKOsOxES3CNO6SxgKHRW47Vxm95DXx18XLqi2zE2zvgIMbcBcB8WieIVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nF0KtzX5lY7X7pCJpkiEL7jZcDqHaKsV3dNNI6QftH4=;
	b=FRIDXB6FHJHNgZldE4OD0goTZ8pJNTwv0iuGBM6ZIF4L/RpvUcaR6ZEgfJsFcXzNoZgS
	 FR237DMYjKXQg3n3GVSnb62vP715VJu3ErR15EPr77lTQ3hpyGgI2jjGL/LHr76YtooYM
	 3YMHRLP+Kn8p9Lt0SbY6jDmAm4+PtL0+5/iqRHFLM2PNJfSNfxrze2dvxQhW+6jN0Y+XG
	 YTVvZubwa2CV+p9R2lF0h5DnvZmgbQDQrvSVB2djzaByJC1dj8gc2ShQTIjRBE/z7bBok
	 2pM8tUDMAZPekhAgwaMKnz+VkJZnmZBh2A7g4xNrRzCB/7fxT9BfkoQ22x5bRx4CZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIgh9HG6;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6903D606C361
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6903D606C361
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIgh9HG6
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so2990278c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687565; x=1797292365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nF0KtzX5lY7X7pCJpkiEL7jZcDqHaKsV3dNNI6QftH4=;
        b=NIgh9HG6fC/sVaqwo40TCCWYXI1sUhR/gCq0MyHnD535YVEbrDy9SHcjjuifNKst1N
         ec5kTopK/XhutNpu358dnQUYVtXfC3e7fKc74jMwaIhTCPt18OMzGv1hPB7feYLFVFRw
         9Si1cZuxbZrn8lOaitWHRoMXe9ZVD08XdqOz+WF6J47UE//bf5Ijqycc1whjpuODirI2
         ViOzZYbrDwUu0SIN54aGe3oBNs06P7NCp70hCf4yb6J4C1lPSf+CdP6vjng1GVpBTg2j
         zA82bSK0/rarC2DeOLp83KQMcbtnzpnH8tqeVDqk77T/7BeXop1xWeWdkMGXJ2BTeJC7
         Fjug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687565; x=1797292365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nF0KtzX5lY7X7pCJpkiEL7jZcDqHaKsV3dNNI6QftH4=;
        b=1ofbQPwdeuAypy8R6xUgBl7lHrzZy0Wszf0j4wpCTZhglbeDXZI94Bu+DrPUnDCXV8
         tUB1dRB7+PF6Iw6tuUcPKs+qYGVyAszraoA0wzGOkoWIeuZNis7JGc0c4XrwVUyVWENy
         z2kebHfqJe1NKjYJpwAXEYgJuFOxW/6qNTqB7HgomZ4/X+4pxv4yZQmRPtTyXdu6ubUq
         FORKnN4CTNKalGNRAFed9lm7KEpSspb7xCo18jcIr6pcMxZ2NIKnhlkM94U+qbRAcHV/
         u7tHUOHPWWqnMnXXVEufanyBN/XPC+TZFLCOMYjOBy6DQMASgKUW961vCAcANr0eAvNR
         8+eg==
X-Forwarded-Encrypted: i=1; AL+hErH0+w5MOVnPHZzWIiuMoh9yEctUewXQXdOjDXGSr31bCPbE0nz+sfSUg3fhCgab0IsXUd6vZgDoNpc/IZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aXHa8aJ73xnnEvET4a2Fc67g+7rwO3W0O/1Iewj3uBU895Ppt
	w/13EIQv5jVz6F/AmBbV1iFHzjXu2Tc39lYTXn3/lV8y+dUofTnJcSdL
X-Gm-Gg: AZFdTZcEO08xyzyhFjhAsiPFZQg8QhedD2yn6koIqCED7N4s0qZQQArZqXicM2jzvDJ
	73k1AU/Z0D0WjMpuWO0I+bcUKvhaLhZkqmD4/LGyghTiGkHZjIqyX9iKDMJaFX1KrmLZYd2VvPF
	6X+sZpGh1lc6uYW/cMePnoJ3tduOm1PDZvClCqlVPJVc6opU23cRC9NGqVAZ4eSReo4VO3gSI5s
	ILXEtu/lYjMeTTgJCsUUZ/RHRdTak/Bwhs/y1C1wcosNP6yoEc/cFSlot1QbgBHGdN2a2QGDqcF
	pl71HS8Or4bGHgpLFdxc/AoOh/GEz1c+quOHPmeTX3msimHYV1O7+vBDvvKVGWK5lq5uW2WqgQq
	lZld5g6PDFpoazNDVhyh6+LOfNmNJvFWpc+Lhta/Ca+eWYLFygbn2JGXw2Wm+8dL4gQ5YGLKfOg
	OePJKQ1bolf9FfU+s5HmYKPevQ6r+YQ0eKG+AK+nuY34se/aFjsk6AHQovQmR02vbXNB0pZOEXj
	+jhlqBZDwwGeTg/pWF2RvkT2Vx8WruZ0w9HP4A/OG4H4d33aupJNsXw/EJ/5YO2Up7U6gdzDOat
	cLR1tIIu+eN/0qBJzena/x5TFO1GQ17dJBK3VZXAFQpUpkLikxng6HZ8+hpBgzmKef8Ez8rXRfy
	oUToQc5hcq3i7rcNhRABYB/jp6doVKbkGi7yew+eib1SB0336HTs74wv5mSK6zw==
X-Received: by 2002:a05:7022:282:10b0:1b3:aceb:b8dd with SMTP id a92af1059eb24-1b5d711d182mr12108387c88.38.1796687564453;
        Mon, 07 Dec 2026 15:52:44 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:44 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: daehojeong@google.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 3/3] f2fs: require write permission for F2FS_IOC_RESERVE_COMPRESS_BLOCKS
Date: Mon,  7 Dec 2026 23:52:33 +0000
Message-ID: <20261207235233.26615-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
References: <20261207235233.26615-1-dennylin0707@gmail.com>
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

F2FS_IOC_RESERVE_COMPRESS_BLOCKS does not check who the caller is, so
any user who can open a file whose compressed blocks were released,
even read-only, can reserve the blocks again, which consumes free
space.

Require write permission on the inode. inode_permission() does not
depend on how the file was opened, so a caller with write permission
can still reserve the blocks through a read-only file descriptor, as
f2fs_io does.

Fixes: c75488fb4d82 ("f2fs: introduce F2FS_IOC_RESERVE_COMPRESS_BLOCKS")
Suggested-by: Chao Yu <chao@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/file.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 93f892b11915..9d09ce597f72 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -4436,6 +4436,9 @@ static int f2fs_reserve_compress_blocks(struct file *filp, unsigned long arg)
 	if (f2fs_readonly(sbi->sb))
 		return -EROFS;
 
+	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
+		return -EACCES;
+
 	ret = mnt_want_write_file(filp);
 	if (ret)
 		return ret;
-- 
2.43.0

