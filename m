Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772533;
	b=ISqC3/Yf/KuF0xuyzPu03RFATkKJXEJN55g9y1XnMOYe/1AxRChjegkXLiNWlrRiwsR9
	 iZG+Lg3Yk54J15zHgJOE7iBc67ljhtpOH3hzhqATO2n86zomxmQI+t8KEHWc0GNgI/fLF
	 GWq8bbEWR5eOXIQMLR8vyI5bQQ6gJsJiHRdHRVuI/78AErkyb0sCzPQ4c6kr38lxBVDOw
	 Lj4deq+hH1fEr8WsZC7fLCvEWQSPqZ4EDCNcleXHWLtz+K1l0jP5cixjyzsEsUUvTwYMI
	 dz3wMdRMf/RIkXjsJOV/iaQH4YRv+OQyD+q4qISjqlZLsZ/uSkfuWIOknindt3CbOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s4BJNillBNijm8P2a3Gw29Ku+CGTaOBQlwbJIYhkc7Q=;
	b=f/ys+7q9V/8EoYm0X4zrRfr2esfma2NpK6P9sNtSvq8A4GTiNayyjprt08ABDylKXJrr
	 KtvyePvMz3rnTK1Fd51Sq7iKVoGzCoUXhbq5txYQA264nx6uGssh1y+EtnGzKGIGF87G/
	 wgTIpoymc6esrOJxCGzmd5DO8HGf/8sxc8dSus0lnXW9YuCO8thTnlIgR3bF3/LFycbVM
	 KH4kdsuP+VjOdkEK7HVd0eGelxawSZUZO7QRqMQTfSik1IYpzEkRxvHXsfhl7L6CXvt3e
	 t5FGpr/7w8qsC1d4RarwM62svSLU2AMK9NkFi0wX2OnlzAR20ab4qu24siuoiWL6A0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PPnVKoM7;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CD3606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CD3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PPnVKoM7
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so519198a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797772532; x=1798377332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4BJNillBNijm8P2a3Gw29Ku+CGTaOBQlwbJIYhkc7Q=;
        b=PPnVKoM7F30eaLskDxG/5yR9Zf3pRMTRuZrDqSG0uVwH3JVmnQDwiRWNKC451xLGs+
         PXGhAL9UORmWhiV2yEajnLsr/LrBXTtj/m0zLZclEsdgJ5cuSmI9V6ct9Az98RsdmMJw
         pYZK9iETbR9mfUHUF0/CiFpfQErvFxnetHbmACqYfJb+vXX6GdCnnE/ZM125VByeqnvl
         QJ1wJgaq7wVM6qM0/GV6RTcsknKp4szCeeglISqcTuyDg5atAJzZIVvmjh1TlbiVm/2B
         8f018tQMM75DSuazY8YK60psHVFdU3ei42Jo0jyqr9O/elJdWWFrGAUj9piFmzqoPlYm
         fG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772532; x=1798377332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4BJNillBNijm8P2a3Gw29Ku+CGTaOBQlwbJIYhkc7Q=;
        b=f7+wMDXH4QiubQNrI3F0DrNBBAUkvOdzXaWU7dWPgW0h8Jb00mNH19/lA6N6jZnwAq
         IBcGHAX+UGMotL3LoD+XBsw8cvf9ZGtN29OzHLAYkvgxc3qgHg9/1Vp/O2lEQAunSOKc
         l4dLxH0UddK2hNvCG5e3o70PZHNciHD0ME+DqYASaCdPFE2nX/bFGXGeRGdRfSm4wG8J
         EDJjQfGumLVCCppehvOUo93VrijCIdZ8imyisFqg+N9+pWrCs3FKpFhvELF7davH24cX
         wqXKqeAkBC5RnoTuCsbtSrUaZ/O860Mz7O3qbG6hZUsRwc8q6S5Bwhs/c3nCEmZjk2OP
         FFng==
X-Forwarded-Encrypted: i=1; AL+hErFuUbiNuVLeZLcGyz/g8IberGcqkH/9iGMvZ++z3PhP+BLJJatCngonlpySs4N04XjXLJadZMK6GqGUMM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhECfOmzxjnOalrn3ztmF929PQ2vu+yL//fybzY255wfy7DcTI
	IhGKW+MxDYPBKD/8ljObcfepcK7FHkHrRItRgBkswdQUN+M5nY17Dmxr99ldAx0PNGM=
X-Gm-Gg: AZFdTZcwsxY6qCpDXvKFiXFPVhTglmjjk2QPjtNgeLe4IxjhMkR2uL7RLDw0sEjEjpW
	KFJtk8LmZBUJQXE6yLDM3Nbyry/DzAGxlO2O0l2meV1SHdmsQHgFb4dZNZvDxyXsO5kJbbpgtxi
	g+EJSlh3Fmep8UOfocc+59hq/y72ubUCA+6EX5sURXlEMiN2HRdrBNCtQAIB4czNZCsibxkpoRJ
	uz+NUw/buBEZQg9KtQBPvoBqsFfc+FXfYDbklI5U7DjBPdOsMv9Bx4U8fDHtcRHylQjFuPZwSmx
	k0n0nTv0sMUFGs6xbWP+yQP6lUK2Hvf61jica6goTFPhqjHtbcGdn67ZpXhkJUpAmVg/5xbArta
	PHwOPpq1f1VMAMj2sxhSjDkv/SdOuWTOQySVmPWCt92l7priGlvYV8MfeqvGRigc1wlotwwGDC2
	XjsP55cwE145yxtMJ5yP5InYwll2OTsekBuQm9+6WxZ2xV/yZFz46OV5yKbOsIgIDLDOziyZS1N
	k9Jd/mj4iOsnghlb2xaeLg0gq9DPpJvceaazevitmjG3TUF+EdjTSXUwoB2cs2UQcYGSAfZGbqO
	Uek8iJ8dl2ql3ZmwuESsJrV9WxBJ3IwU6HelnyLXZOdzuHp8ynqDLSUu+g==
X-Received: by 2002:a17:90b:2809:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b9b6969d37mr3125151a91.52.1797772531674;
        Sun, 20 Dec 2026 05:15:31 -0800 (PST)
Received: from localhost ([116.132.239.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm828750a91.5.2026.12.20.05.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:15:31 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Douglas Anderson <dianders@chromium.org>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Matthew Brost <matthew.brost@intel.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm: migrate: avoid blocking on folio_lock() for writeback in MIGRATE_SYNC_LIGHT
Date: Sun, 20 Dec 2026 21:15:26 +0800
Message-Id: <20261220131526.3409794-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
MIGRATE_SYNC_LIGHT") stopped MIGRATE_SYNC_LIGHT from blocking in
folio_lock(src) on !uptodate folios during read I/O, but it does not
check folio_test_writeback(src).

In migrate_folio_unmap(), when folio_trylock(src) fails in
MIGRATE_SYNC_LIGHT mode, the caller can still block in folio_lock(src)
on a folio undergoing writeback, only to immediately return -EBUSY a few
lines later once the lock is acquired because MIGRATE_SYNC_LIGHT does
not wait for writeback.

Check folio_test_writeback(src) before calling folio_lock(src) in
MIGRATE_SYNC_LIGHT mode and return -EBUSY right away.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 mm/migrate.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f5..84d8db9a107f 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1264,8 +1264,14 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 		 * inserting a page into the page table), but it's not
 		 * worth waiting for I/O.
 		 */
-		if (mode == MIGRATE_SYNC_LIGHT && !folio_test_uptodate(src))
-			goto out;
+		if (mode == MIGRATE_SYNC_LIGHT) {
+			if (!folio_test_uptodate(src))
+				goto out;
+			if (folio_test_writeback(src)) {
+				rc = -EBUSY;
+				goto out;
+			}
+		}
 
 		folio_lock(src);
 	}
-- 
2.39.5

