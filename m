Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553557;
	b=QXZEiWUZoThlA6YSG5uoux9EZa0Ey043rccYmNEjkQGUgeL5mfU7/5K4oIeWDuNZaf/l
	 20SC0BRSfBZv05Rj/aH53LRMfp6OiwCdkkb98rHsWmAwvLMDZrmtWVG6u30w3ZdAbSdUJ
	 djH87YRZmEa5Qv3yRNRYbupuGmEdqE/CO7+535xvA1fmjIwPhDOI8FB6hHARhX7QcWau3
	 224Fw9+0nSMqUTaM73Hg5jFbaFlxcZGr4wdRaAB4YwOM5s8mgkew/9W+7u4rDV4wqfHek
	 4fYsMQdiwK1U4H9qm6DROykih73KqCQjs+vyp6pChkPBcsQdfHqbVvpM7n6cwIFwhJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
	b=TeV58R++Rgh1fG9jPG+VnfTiz8WbBxGT18bPBhV5639NZbX1JVGrDFb5mZKocGiG1EWK
	 kD+lCvwxuZ4lYIYVurpfFDz9hCBfHN/4daAzfnsXIT0sdeeZD5c4hzFrtGQYug8k/ItXZ
	 M6ykPxI+x33TCGtu08Oef1mwC9H8af42MTMa4Y6dtCkq/16H1vaexJ215pBQ1RQW6gpKz
	 RFszDWHRtRjxMBof8GILZRGCISy55GleLSRVjX0hXgxCA385tHk1XxPk3qnxUYIJNV36z
	 cqnVJFBKfIwcE9usUeYH4Rwxf3sXmNPHsqsJBpeSoxuoeiFxsaCOwVGoM3MeiAeHljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXjVByiv;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAAF606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAAF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXjVByiv
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f86bf51a28so336555ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553556; x=1799158356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
        b=eXjVByivsJs1NsBPYQCfrx+LpxwmKJ7xViipsnB9m0sQLLRaGimJmYYRRVUr+gzX2j
         uSvum6WjlWA+APu3Fglv0NhIkguIvZV6LVu/ws2xPJDK7AEznA+Ibj7Jih6eV91bBb6G
         1QUlYkxInoHV86FCMjxT265hN6sPX8dv0JMyqiKWgOuVP74bS6pnmN1A0fGWhUdTgQnq
         /MSNDa1dbtRqRDWapEbVHwjFsBsyHVJgYgMPLIWItk1ghkyYUq5ubpnXxUFvDBLA+axe
         e0sjlJYjmhAhlwpMrV+G/Urjwe1w95ZuARj2O9i82YwhFAix+dLxufqmHll6S1IiYJ8S
         vKQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553556; x=1799158356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eE24Zrwl+Bc0t4EnnKm02tprAyuOlOoXDHvPNIORwSM=;
        b=zaVXFRAl8DIPIPObf/7yylOH1HxG50ewTYQ9x+EeZFmXTdHsy+aspx73QIamW7Kj7q
         qkGRWx4alf8gFmh0coseHYnQtnarEWOiGNbNt2bPGJk3DAkT6INKj+1hyAgWtkHqBh2h
         74pDzxNU7MEDm8Ly626VLHz8uRpexFgt9gQVU//ouGRrpuebEisucmN5rBoucmYe1QaK
         X0pn+pYQuydWD6YgvkU3VW80CGvZk6r6yJBv7msYrYSn8HtACW7eJf9orKVqy+ndZxUE
         svsmVMonDHReuVoKR+WTpaBHsj6Hc02NINkqUyxo6+mNNzYF0ww3BVP5UEHFCZavV8tu
         zqXQ==
X-Forwarded-Encrypted: i=1; AL+hErHIu6D/D2kI1IW8wqOxcdm3rosK19BCktYIVbvNdAuZAk65xjrjfVzuM9+SwjVHTbyF7d+5/igRQ7+WfaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcQls0jRY9UmSnUh/LqiA0Qke59P+mKIENczaX1G8LSPOYKvF8
	1JeO9l7SGwX0+59dC9Cx+1NFIWK8fhiYgpBOhzbqYiAvvCcICUi+78hn
X-Gm-Gg: AZFdTZehIpP16JGK9itMnYE5Fv1oMSMkWmrBAKqyIpt1kX3Cj5WbSc5soxlRBHGLN/g
	KfCwQROLNj2WrD9+ulBqiyZsFTFU2Av+6OESJZ63wLKcS4BBUK3dU87gSwrAwfsahr7IwfKD1K9
	xthVnpljijT0N9++jKhs+0lTYIHj/DvYWt9ezfEdGgnlqouvoVGZdgFc4mclacKHeduoSQY4rOJ
	63fVTmkdSPvl4A5uRt7N5L4L1qEqm/bSDGf0R4PqAjbc2ps0hu81eJAIpUHWx5uLe0kNX2PZ8vo
	yChspB483Uw4LpxGZRQxmmPhBF0dbkSjLDia/+cAxGYKLWMIKsehtEsDMDSe5aYin4/hre9qvqq
	4045DfC+ON4EnChqMxZpHW0iKeMmlX16WQrYs9P2fbo4bRePJC52oeJtHUpYyJ92lUcC1ULIXSM
	b0q1SnbuAm+6G3wKrQKun/Jhs/yMrA1Dj8Z7i6iK/hN0Vlhm0AC/TdEOYZzo9D+59FHmdIz/P9Q
	xzGoii9c31gZHVEZROSPQ5L9lFO3Z6mcCQWVM3IFkPH+RbApLSnZEJF+8WORlNs2L/Kzq7XV41v
	y/jA/7ptfBZAEK1kBJfu2xgshZM4uDdNxYBBk18HJChpFGvdGI5o5X3kp1XT8z9MBhvDRnwXg5W
	wiHpuMcI5aDyv
X-Received: by 2002:a17:902:e80a:b0:2f7:61a8:1092 with SMTP id d9443c01a7336-2f7723345d5mr186745725ad.44.1798553555879;
        Tue, 29 Dec 2026 06:12:35 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm176808625ad.74.2026.12.29.06.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:12:35 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v10 0/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 29 Dec 2026 22:12:28 +0800
Message-ID: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A write fault through a shared mapping can move the initialized size
over clusters that were never zeroed, exposing old disk contents.  Patch
1 fixes that.  Patch 2 covers a racing O_DIRECT read and a failed
write-back of the zeroes, at the cost of writing them back in the fault.
Patch 1 does not depend on it.

Changes since v9:
- Take the invalidate lock exclusively for a fault into an unallocated
  cluster larger than a page: faults at 64K and 72K of one cluster could
  leave [68K, 72K) unzeroed (Sashiko).
- Rebase, use ntfs_emergency_state().

v9: https://lore.kernel.org/all/20261215072605.3052861-1-zhanxusheng1024@gmail.com/

Tested on ntfs-next 13d932dbc211, 64K clusters, free space prefilled.
Four threads store through a mapping with pwrite() and O_DIRECT reads
mixed in; files with old disk contents after a remount, of 100, in three
runs:

          base        1        1+2
          68-71       0        0-2

What remains needs pwrite(): without it 1+2 gives 0.  With writeback
forced early, pwrite() alone does it on the base (10-18 files) and patch
1 alone shows it too (2-6).  With Ernest's delayed allocation v14 under
the two patches it is 0.

The examples in the changelogs read old data before and zeroes after.
mmap, fsx, insert/collapse range, aio and O_DIRECT tests match the base.
No KASAN or lockdep reports.

Cost:

                                             base    1       1+2
  63 stores 1M apart into a fallocate()d
  64M file                                   16 ms   327 ms  420 ms
  16384 faults into holes, 1 thread          1.5 s   1.6 s
  same, 2 threads                            0.96 s  1.01 s


Zhan Xusheng (2):
  ntfs: zero up to a page that a shared mapping makes writable
  ntfs: write back the zeroes before a fault initializes them

 fs/ntfs/file.c  |  93 +++++++++++++++++++++++++++++++++++++++---
 fs/ntfs/inode.c | 105 ++++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.h |   5 ++-
 3 files changed, 188 insertions(+), 15 deletions(-)


base-commit: 13d932dbc21119703cfaaa79a6829880738c23d4
-- 
2.43.0

