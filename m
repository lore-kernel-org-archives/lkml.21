Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617391;
	b=Xp8Ouw6zU0roAtEPdiD7UmOCDZ3DXWbUdYlntWWyq4sPsW9fNzfH2S0F34uCQPhe/BLm
	 ha5CKHgq0afWJUyh0R9/ueiBJtQM/ZVQamg70OdP7/9oo260miyOVxuh6/TTkSeACrFF3
	 l0/WD7dtqZCs/DHYFPyTtQqn2ABuMXD2G/yXrdhqrTAL82pG+yb1NZi8V1T8DrSgG8T+x
	 0crVjzWm5g05PjhD3BzVQk9OzqoF/4cyEXeNvl3LGjHxRtPpvSGAPRynKvxu/o50krOQB
	 +jSoGmUxSmwmtvLnxho9YdS86VgFUssPh4k727p34S13Fw8fTJx5WVPDxTcMh5Yd/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
	b=e/JHdqWAO+8i8EhpABtqjq4TcuN497Lx6hqMKuuiPTGDWZ6a3aFeL3VmTUHWnJTYGYh0
	 vC3v/30yUtoPuvkWNPyCO4Ykoee0mzNnCvs8MfYFC13ndSNi0jB12GiLzfkyInw3tB5y5
	 yrmBsJ3r7qtiw+bSjX85bHpL5D9zZN+373eizH7HBHmczG6TgifM8X4tRcfJ3rD9TUL5c
	 BxzsEDJnUFYjyRHo+/v2Pn9ICd8OL9cSoRBiI/sQJsRAj0eEJyVuvwfnrkgxc9Kumljck
	 IhkEdAd5wfLqKsSTAH/3Uu50kR67y+rpJZORgfvT7ZDZE0vjUxoUn6MSfrNpr19kz4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92A5606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-943e8d35f74so237627685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617390; x=1798222190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=OaH+LQqkPqMPrC2UQaQ9n8V8968oKbmTqW1CT3BmmTfn/nQqitLe4utS62v4az+/Dw
         FVkWu6bxwHP2wKV6/vJCfV447d6pgA8WHIHlqN1XlHLwTqETuixy5Pjihai3ASlOhyWo
         lzrA4USu5KPHjc1FxorF/M6eCtKbphPL+lWP9VuELbeimFEU1tZK4j3qE0SFZTgMWrq4
         R4CMRyOqoLUsfvUOb07tJ9gaadUHDAGBKB5WdL3jlcKW/4F3ilrru1Nwo6q1j/ktv3dy
         mNXv5BgKrWdr3yT/47BgmtDKfLPFZjwcy4xWAYxpezCMzB37dIYFmjY2NPrc9LvOqOIo
         Z9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617390; x=1798222190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=LsRBwqhl0NEkvTQ2eeaNOoICDOyVs5qCa445wDXamzq02XIXFiAQDLebRnFnQCdTOj
         vbvYPlti7vtQM7rs6IHSbilOcugXt2DiMJ8P3Er4dVk/CKXRIWr0y1+xoxN7J69jI9hD
         hhLYg53ZdwDrrMR6ttfrM5nWFJgIJdGLreddPj0MIWOTE58GHdqaHzUw9pNU0miZvfvS
         wERYXpzY9YF2d52nrRSYD+V5aCegL1z8xwHYqeZAP4vA78cKk8YK5KwQ8gux6+W8sNST
         OaWfW6W4/FQzfL2+XUzU0Me3L/efpgzGeeLJoP5uQvJkPSX5OcCx8/+cve/F8ZUpXikn
         RBQg==
X-Forwarded-Encrypted: i=1; AL+hErGdQYgxQSEQeX6K2h04VLObYijW/LI7drjvRT61Q0S7sLOexdNwSgm91MtFlz9kWqNwUpWIcp5Yh7mUdbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVErsGGCtw6p4A5Fo5lw4+cldFpNcKT+JRp7lSbsILl24yY2Fr
	uQTh/7mFEq8FU//tmRyaENWQGjJfh17Je9qk5Q1u+/tLWdFjsMa8BDzC
X-Gm-Gg: AZFdTZdNx+4f5dDIioS0gBp+twl7THrC9etPcO88STAwNZdDPz9u4A/jkHVOpqfggD4
	Q2BUVJLSYcskvn5a4XqtDm12rqo0Fy3h85mvuC20+CTt+6vuesHZN3y6zPlOxFf280iff+6zwXP
	BhYihChqusTUuvcXLGf1lauaNRfOV9sXtoRvDDLiOLHVNq3fZNDnBMWZPpTZK5I6ND9G+eVhTzN
	sVA1J3G+0pdK0JCZ42/xGay7n96ARixHv3UwjWsvYxStLxFezHAIbcxEMn/lkFZbI1X8S1dtZn2
	bwM+GV51bMwkfrBlSY9Itp4p9k/NCK75IomRAIkfeWAjuQnmo8pYkyrlyrC1nthAaLCuyiv0l6r
	GTx/5RcqffdEh0A2PNStXdmnPpnHvFLajZ9OF0ONudMJk0ZiSCwFvouwKAyHQwZRwXZd8D1XBS/
	dP6FBp+GVwA/SCHw6GS/JvJQO2KFBd87nhCAXc782HEl8DzBhHSKXZeXshZ1BZVdTw369yXkXrC
	BFJlrL2KNFtOX+kCtM7i25PuguNqHUaoNFcFXh818hWLGbKcbFL4yaJHCmD+ojHhyRL+QfDN476
	VLPf2YUjtlCAIojvqt4NHd5nUF16PZJYYKtqJJ5w6y7J88Rizuij6W/QqcUeuRgzSRq7WOivlin
	95YsXOg+QnN7OZrYED7hsXisOBL0=
X-Received: by 2002:a05:620a:4142:b0:949:72f0:cc12 with SMTP id af79cd13be357-9504eb60e0amr580403285a.64.1797617389654;
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm588059485a.38.2026.12.18.10.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] fs: fix 32-bit truncation of directory page offsets and count
Date: Fri, 18 Dec 2026 21:09:40 +0300
Message-ID: <20261218180946.77-1-ndokutovich@gmail.com>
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

dir_pages() casts inode->i_size + PAGE_SIZE - 1 to unsigned long before
shifting, so on 32-bit kernels a directory larger than 4 GiB -
PAGE_SIZE reports a wrong page count.  UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB; ext2 directories can reach
the top of the 32-bit range, and qnx6 stores 64-bit directory sizes on
disk.  Directory loops then terminate early or compute wrong page-local
state.

The helper patches fix the 32-bit page-index-to-byte arithmetic in
ufs_last_byte(), ufs_readdir(), nilfs_last_byte(), nilfs_check_folio(),
ext2_last_byte(), ext2_readdir() and qnx6 last_entry()/qnx6_readdir()
before dir_pages() starts returning the real page count.  Ext2 cannot
persist directories at or above 4 GiB because its on-disk i_size is
32-bit, so one patch also rejects directory growth that would overflow
that field; this also fixes the pre-existing 64-bit wrap.  The ext2
helper patch aligns its page-offset arithmetic with the other
filesystems before the growth limit is enforced.  The final patch fixes
dir_pages() itself.  Keep the six patches together for stable backports
so that the final patch never exposes those shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.  The series applies cleanly on the stated base and
passes checkpatch --strict.  The modified files were built as i386
objects, and dir_pages() was runtime-tested around the 32-bit boundary on
an i386 kernel.  The old expression is correct at 0xfffff000 and starts
returning wrong values at 0xfffff001 (just below 4 GiB): it returns 0 at
the tested sizes 0xfffff400 through 0x100000000 where the fixed helper
returns 1048576, returns 1 instead of 1048577 at 0x100000fff, and at
MAX_LFS_FILESIZE returns 1048575 instead of 4294967295.  No runtime
filesystem tests were run; the filesystem impact described above follows
from code inspection.

Nikolai Dokutovich (6):
  ufs: fix 32-bit truncation of directory page offsets
  nilfs2: fix 32-bit truncation of directory page offset
  ext2: fix 32-bit directory page offset arithmetic
  ext2: reject directory growth beyond 32-bit size limit
  qnx6: fix 32-bit directory page offset arithmetic
  fs: fix 32-bit truncation of directory page count

 fs/ext2/dir.c           | 12 +++++++++---
 fs/nilfs2/dir.c         | 10 +++++-----
 fs/qnx6/dir.c           |  9 ++++++---
 fs/ufs/dir.c            |  4 ++--
 include/linux/pagemap.h |  4 ++--
 5 files changed, 24 insertions(+), 15 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0

