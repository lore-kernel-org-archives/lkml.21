Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582761;
	b=OlFdueeyUyKCo7GRRDEmaLukJ3rFpIvGokMfAcjsHGLPVQBcxXi/EJO1JWNRixjp6lJr
	 a/3USMgsC4tOf6Jf623M2ZWZz4LudbZbfF+nsCtm43gaq9Xr7lBR7MfPyTtctzYzrYUAX
	 REv5h1ZVIbLhBI4aLV0D55vtR08pVHKLqUeiSpP4W5m2owSt2xUXnNEoe/eun7Cl+nIZW
	 wh4I9+bu4BnPrcAab6KKsOQV7eDeTBcfSktkffXbiWbF/xsrav0lHgERwq5gmfD/Kd+/B
	 5ErroL1M6NMBG5f/g1sldW2Tw3zK2rfPkUobpf9WmjQ4sBvWkMLtL4eUdtJ8wkKnJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YHdlGvw2vo9mPdmBCefVrOXifkKGgxXrTQ+9hCOtfMY=;
	b=cLo0EL804SnotYYcNj6NtoFUE8bVMSvkzODl5NFOy1JzpXi38RghYhCPYs8mxv6IazSV
	 4UgKk31io/Uh72c2rczGwfFu4R/gdnKGWMKWoxkIJOjlTR3KIqv/1noJcV/MRe/4Da9Os
	 oxMbFoxOJ25fAFthlw5w6TvWIWruvlfNFRHx7QMzfvbH5epAbPoSmQtBftPVXCE/jDlc+
	 0OgGRD/gWV1QnI0KnJaCnbT8qYj89YvRbZhq6JBc3p/82IzcheSLebb6/0s9mvYH5rhkI
	 iYaLyJbBg864cFzXnd3Oy+W/4tFB31E5PxJWSUwDaHC2hXTt9cFjuFPLkq3YMcLaUAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPdgAMSF;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F88606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F88606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPdgAMSF
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so710296b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582760; x=1798187560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHdlGvw2vo9mPdmBCefVrOXifkKGgxXrTQ+9hCOtfMY=;
        b=VPdgAMSFuXLlgcEkWsuXaDlo7goVSslahR2STIpgcoJKRehPSQ0+MdaBugKJ7pOOub
         RDbWgfT+SkzGeXs2csFQhuxAPSIMGhHkuJVt+Y89H8nV6dxzHwbVh20Ng8dCYJgAL0Kh
         Yv2H0hejjg/3aSnglJ0SStXNrFHODxbcotBUj2px5/s+rNceV0r3TfBnrRs7Rb9y6oUp
         Hpp7F/IusuwBNrbUqg7MkQFDZXCJcPzfxwYUCTfaEoSJitKUblA359L52OhF7+HonEzF
         7hPH6Bb7zaqGDmvXXWzjVxWVgiQ/ud/ozSYEBfOiTlRz4jEMgW9IvZeJh0eMAdloUo57
         FY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582760; x=1798187560;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHdlGvw2vo9mPdmBCefVrOXifkKGgxXrTQ+9hCOtfMY=;
        b=uVzu3My6RCvE0JFTHOIlFa3cy6aiWVmQI0ATw0IC3GyR5qUYqktEU+E8yfeEWYU39A
         8LNdoFY3IWp4fGKwWRVWV7cBh4cnIqVnIN2WwVUmjxt+zMTQ6zvYFyStU7Uji1qh2VzQ
         Wk39oLpfrn3JvGbCX35N1AxCiMZclpcaLbTIW1R0UoH9ZmKGw3H9Ij3mS+NGnQNP2tcq
         +iOq5BIeZ54XKsMlf14uNYLMBo2TCT5rcz7DGPnljs46ohokz1l6eGTyWjofqT/aVk8c
         PIyDYH6hEMxfSdQvlcnk05Q+I/avuqeUK+kOrtHUZr04NxL05nnPWsxOXM6HuBhrBPKm
         TYNg==
X-Gm-Message-State: AB4q+uGLG/MT+uMl8uwxClVlbw3CNlsUavtHu2pTkHmzjyy3JYlpw0rF
	Es7RArBTM3XisBxNUKwClT9TSb+18qb960e9NVw4DLbc07lNSvFQMOEVcnOFUokKfhI=
X-Gm-Gg: AZFdTZfi4FJWmSsQj0rQsR4VIoZjIKLBUbuq0eBeKULNdkSCEaL6eWcKOCn/VEJ3Mvo
	bmtZmLU8r1hTBPH/qB0tWEkX/F9QP7lggQ3snblknkkiDlzRINSGA+WpLZZSwZzwA+BbFgsCg8K
	NuK05uR/2r7gDOAuJB5S7juJWfzv7bVD2Pyvxor/8liEghDWVuZnLtDLhKiSlI0Yma6atCQQ5Ru
	IWBUl+x1FfJ2/UaACf4lVpFAws2C/OXtN62hKIX8QHcxV5K7ES5oVJGge8/6OtI4oM2/Wkxr0pf
	WKXxW74QDRbP6PiKpvey40V/4ZkHInQ+ABgRv6XNExWsNVxwS/oGGq8NTfpO7b52LXhNao3exMm
	Z4yiVUT1a0t9x94sMRwPpTNJtdLSEpzTXAQOJ2FDLkvDxrEnai/tjHQZk0gDgKbI93yQAD0F1z1
	oWPoXeM6/OwrMXEHUBbREwJq642ywp3zSk+LSVFeYUi6dUgSMLgiv5moCQDgQ0qrKM10vEqnVLj
	DcmhrqiWGXCEUx3Yf4axq8C5va5/+8Ry3y/vCraMbPMIb09vnmGmSViHqvhQ+VYfWIpMPezTCw/
	r5BZjP19hEXt1n29d5BdBw7p8hsOZBjWDjNEZTILvvax+nO2D7nEPt11rXVUsulp
X-Received: by 2002:a05:6a00:1825:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8f210ee75abmr3659600b3a.32.1797582759792;
        Fri, 18 Dec 2026 00:32:39 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:39 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH v4 0/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 16:32:30 +0800
Message-ID: <20261218083232.251194-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes infinite -EBUSY retries in gfs2_create_inode() on
inode hash collisions:

- Patch 1 checks the inode hash table locklessly with find_inode_rcu()
  inside gfs2_alloc_blocks() before modifying a resource group bitmap,
  catching corrupt bitmaps that mark a live dinode block as
  GFS2_BLKST_FREE without touching the bitmap, and defers
  gfs2_cancel_delete_work(io_gl) and io_gl->gl_no_formal_ino assignment
  until after insert_inode_locked4() succeeds.
- Patch 2 checks no_formal_ino inside gfs2_inode_lookup()'s DT_UNKNOWN
  instantiation path before unlock_new_inode(), so a stale lookup
  discards mismatched I_NEW inodes via iget_failed() instead of leaving
  them hashed on the LRU.

Changes in v4:
- Patch 1: Switch gfs2_inode_in_cache() from find_inode_nowait() to
  lockless find_inode_rcu() under rcu_read_lock(), checking
  !inode_unhashed(inode) with i_state under inode->i_lock to stay safe
  against concurrent iget_failed().
- Patch 2: Narrow the commit message to clarify that it only avoids
  retaining mismatched I_NEW inodes in gfs2_inode_lookup().
- v3: https://lore.kernel.org/lkml/20261218054520.84792-1-r772577952@gmail.com/

Changes in v3:
- Split into a 2-patch series.
- Patch 1: Detect live cached dinodes in gfs2_alloc_blocks() before
  gfs2_alloc_extent() modifies the bitmap, failing via rgrp_error (-EIO)
  instead of checking after allocation.
- Patch 1: Drop ilookup5(), the 5-second timeout, -EBUSY create
  failures, and deferred ip->i_gl assignment in gfs2_create_inode().
- Patch 1: Defer gfs2_cancel_delete_work(io_gl) until after
  insert_inode_locked4() succeeds and add cond_resched() on retry.
- Patch 2: Discard mismatched I_NEW inodes in gfs2_inode_lookup() before
  unlock_new_inode().
- v2: https://lore.kernel.org/lkml/20261217181651.3636178-1-r772577952@gmail.com/

Changes in v2:
- Keep insert_inode_locked4() and inspect collisions via ilookup5().
- Unwind transient SIGKILL (-EINTR) and 5-second timeout (-EBUSY) via
  fail_gunlock2 without withdrawing the filesystem.
- Defer ip->i_gl assignment until after gfs2_trans_begin().
- Use a boolean retry flag and sample the deadline before each attempt.
- Report corruption on GFS2_I(old) instead of dip.
- v1: https://lore.kernel.org/lkml/20261206115601.482515-1-r772577952@gmail.com/

Jiaming Zhang (2):
  gfs2: avoid infinite retry on inode hash collision in
    gfs2_create_inode
  gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup

 fs/gfs2/inode.c | 16 +++++++++++++---
 fs/gfs2/rgrp.c  | 36 +++++++++++++++++++++++++++++++++++-
 2 files changed, 48 insertions(+), 4 deletions(-)


base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.43.0

