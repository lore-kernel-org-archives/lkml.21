Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512053;
	b=SKFnTp+E+fUp/OKmDHbZsDV23SMP0FDED8nwDICwUIqOMMgFcDH7nx3BgslpZvxofluW
	 fV8eK0zIhyd5ZWfUAMUhIHgmUuwaPApbVdKHo53fLSa9kITMVgl+E00xRrXfKLfRk3kLn
	 jwZ1d6TTm0UKxeQALASBwXMiT5Sc+VyGgDL8tIfDZJIJpQJXqK4dvOJhBunsYJx/onvPb
	 YmB2gDUIyqqdQRjY00NwjZRx2ZHwnBOeEfTBfMrpxzUiPWf32gGid845b3GhL6jarEbdU
	 ejzEWoiRvaYwvo/xZASgpD22aH2qdVJN6gmlIKkMOl/8LR2BuExdZROweOHzIEXNxJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DOlXnW9P6hoqFLQZm7av2JBrhRo0q/qlGHFbVYyv5EA=;
	b=W6hnRE7JFquuQmr+zNgRLG4pmhJwBNFn55fMviLE+s7nyi/Tstp16sj7zzo15Dlx1b4k
	 /KvahgWibcveJ/W9AWizc+5oIRUmnMVRR+cGEFhodvwvHjzZ+/QwGtdo6DnsV8dhpbN/3
	 OQzouBo3QvJOWp7++LuQT2EOvivYSU1FTPnlphoNTYuBLchphGa4EoRmY9sIDLP4HbbMx
	 2ueqBA+XnxhJDsis8XDlqFVzC9LkdvIHSay7SLPQ24GSF/v+IqNqJpjvRFuCAzZQ64QKE
	 hbYjwwKD5VpdL5zozdwbvXMIYVFW0+QmZ3E3kORYZ2uFosHcvEmQc31EMueZeapF8Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Js31wWtU;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A353E606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A353E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Js31wWtU
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f041f88577so13079595ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796512052; x=1797116852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOlXnW9P6hoqFLQZm7av2JBrhRo0q/qlGHFbVYyv5EA=;
        b=Js31wWtUjQQB0uVdPbM4dx85Ms95y2Fut49hkOjsUc+tYqrHKBoACTqhfW8i8j0UOG
         unmlJh6HRMja/LAxIkBCngTbEJdTCjCIyh+l1oORhpQ5IAabprGgOvLyGndFVu7ABEQe
         MtlHBDNPfQjO3Vht2lB5pj+c4y0Ye93wxcc9evVtbd8u9UIrrbKVwGb9PFZaBINhmY3H
         KBz5W086ZaSE14zJUN7GEiPeij75OTqx2qHYX+zfUmiMrlCDpUD2+LU/ftKlOWaaTQCa
         VIzGGlfDYCjNUq5oqzTnxi8z/DVipShsTfDrN9Fcms+Y/5aP7eRjtnmZ6fsApJfXtEGf
         m54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512052; x=1797116852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DOlXnW9P6hoqFLQZm7av2JBrhRo0q/qlGHFbVYyv5EA=;
        b=djq2lCoOeMHYsHJ4x3N/fDi2vO7niFk4zABAHmsJyNYCFu3gQejDmR6vGbm5WBOC91
         W+0rqC9uHtIoELukQJx80CDar6dkC6Ig34nIFtS5swuGG1KS7Lz4F3y0m6kjYWbet7mz
         0uSJh11gR22G6540hutvTDfbgmIOuJNd++hfa9gbLBOYCZkd3MtWg/XFbQHDg5I+BxqP
         Wh3rh6DkAqiJ4kfCAixtWxtr1owW0PkrRmsAX9ZNffwqaT/rPv/3xVY65rf167PBnvUs
         gqZGN6i0VtEjDuSVQ20osf0kT1pnsgOn7nj1jED3S66SNTEUwEvMlHdlNkDhoRgLUmir
         3RIw==
X-Gm-Message-State: AB4q+uGQUE/Yvi4YBmPZ7L7cl2oZBhdjJ1URGwgfAVpQGBK7hishTPSR
	KPClMOlGEfPEoj7B3NwVfopYEsMyTf/ev9NVJP5/DhBuTKeTk6aGrq3v
X-Gm-Gg: AZFdTZdxhe8lGruVOrQQGpSX162kW7nkBFAC87HfaIyvkDgT2y0jfsZHrLIqs+7ZWnJ
	t7kR0xbuPQtYG27aog6I5usj7ZOKy6a9oGRMIJR8pkIGEI/msWW0nWOwzZeBRzu8Q2PArdiwt1r
	FBGio9Mi2GLhqx2jplYMW0y99k97Rbzhdo+J20xck9BM7so3pyPdk1VU/mY5Q/OWh8AmS4YxeFX
	NiteYNSyhp+BmhDDaUA2lvlTrFOEhPlhuPk5sDmxM/RJg1HRq4TPcmuacaL2qmtFTSfqoGKROII
	M2y1xBPLx7RdvVYd4HyV8obKn1O1o9yhGHRd62xTajUiAiScGPZwRxDYwPenuLkcyOX5d2tHtAQ
	QhAC916A/szRHwDp90x9qRrcuOtr1yoyMKr60M2BoKomlEutshAikpkvnO2wQkWjNb8jJcVB5Ez
	aMCIec6a8n8xP95pD9oi0VC1bSXwLnVNjnU2ikWAszCp+QlAJbVJ1XuQyEbG1FAeo49Vl0QSB8B
	oNtpfxgCd89qoRksSVZ9thCA1cUEOh/s/LxoOJAr0Aerb/ropAbDfxHIIe2W5EgslLeRl8a9ipt
	PUgO8bR5AtMdHivdMFTAFUTORVXu/1306eXCUcYTEVFBSb35uKyiOBhzOvAWUOpj6p4y0QEj8Qr
	PkY46KtPZBYeBEpyAWaFgSA+oPeWHo0yF0gJOzb4ByLVAejx/UCHMcoo15Uwg7I+a
X-Received: by 2002:a17:903:37c4:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f1ba15c54fmr59084275ad.24.1796512051932;
        Sat, 05 Dec 2026 15:07:31 -0800 (PST)
Received: from localhost.localdomain (2001-b011-7000-3d44-f9db-4d6a-9586-a354.dynamic-ip6.hinet.net. [2001:b011:7000:3d44:f9db:4d6a:9586:a354])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm30385095ad.1.2026.12.05.15.07.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 15:07:31 -0800 (PST)
From: Jyun-An Chen <jun930436@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Jyun-An Chen <jun930436@gmail.com>
Subject: [PATCH 0/2] lib/btree: fix two bugs with key 0
Date: Sun,  6 Dec 2026 07:07:21 +0800
Message-ID: <20261205230723.96179-1-jun930436@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Unused slots in a lib/btree node hold key 0, and inner node keys can
be lowered to 0, so key 0 is not handled correctly in two places.
Patch 1 fixes btree_remove() of a key 0 that is not in the tree, which
drops another entry from the tree and can write in front of the node.
Patch 2 fixes btree_get_prev() wrapping around below key 0, which makes
a btree_for_each_safe*() loop never terminate.

The only in-tree user of lib/btree is qla2xxx, and I could not find a
path there that hits either bug, so this is not known to fix a problem
that users see today.  Key 0 is a valid key, though, and these fixes
keep a future user of the library from running into them.

Jyun-An Chen (2):
  lib/btree: fix btree_remove() of a key 0 that is not in the tree
  lib/btree: stop btree_get_prev() from wrapping around below key 0

 lib/btree.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
