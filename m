Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143996;
	b=Rbv3vVCWmMRhfDJ/sN6rJ8H9DyXdtOhqTjW2J/fgMEkAYAb/ozurybThXWZ+JoRIFAMn
	 XUp2M6TwujTuvDOODrb+yBfF7rcNf8zrmzrQymlsUFIzPjJ8YBxyL6KyYvC4wwiuWH6XR
	 x4ONqk8Vk6cZOchF33Al9THRKP8Ut4fRHvUEYSfmYfgwG61syGRrVnqUhegxaYEBXEhq/
	 K8uNO5M4Mf6pzhGKMat+W9aIQZfbHpW/NOHxcnzsVID0mhnnq2pAq8q0xpqe5auj5VX1T
	 gYXwCxRL3Fn/MwBTpobcFTx4YEzK+xow9B90Z5BkMfjvRi8GxoJjAudxV9yoKZvZMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nPnnLFXSw44DGuYUD2j9k5CN0JFxjc0trYhewBC+GnY=;
	b=MgAsnXnIgi2uvZrRNWmNIk/qX29D3P3//yVQRwbLJIVbqep8bLekM023qBpOIprwabKa
	 xCbAoj/yX2dnFjLRo+i6gTGqauiQaDIW6wB4SuuPB6Og6BW1AAGqIwJYapnzNwLfroiev
	 ApzCl5jQxKQ5IzKiGbun353hv+cjbjNBFwB3zZSlGFblYI5Rdytmhmg/5tTs5aajW6+DR
	 +ENzJs6dX2LygwYAMMzh5V1yK6yY3WAUDbE0ZZt9w7SHvVX0/hGnLGSIFAm1Kn1+NAX8X
	 eBTGfWf2lmj3b0u7sCxUdUdB7sJ2/MqOzQ5iDJmFkJjBmdWCWQn5lubl79Mm/aVxQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HajScF66;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC55C606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC55C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HajScF66
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2133457a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143995; x=1796748795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nPnnLFXSw44DGuYUD2j9k5CN0JFxjc0trYhewBC+GnY=;
        b=HajScF66GnUUn8kKtusiP0S45lugv/GBUZEPK/rjKu0WoGz3DNK+/Wf5md0uI5l0If
         a0Q9YHXm3rooGfC8V66Tq8rK8vbS0AX8GCYQZ3SB3NVr4BAoJVCv5tTfrBc2BJYjUHbb
         5TQRd4kStN9LBf2KCka42qw6nyG0rkSt79fpuK40pyzmDJXJdmyn+eYRkoTk1tBtQUIZ
         Daw1QswRGvBibkzOs4XnyQNq7CEbHQeHblHxtMDEAffEzUXyAdtHFYfMCngOhT6wDH01
         eBPb552d1/DVTL74GJto4VllcyfoLnXHnkaxC38VCu6cikstHm426iXr5uCLO9+UoOGI
         NJ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143995; x=1796748795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nPnnLFXSw44DGuYUD2j9k5CN0JFxjc0trYhewBC+GnY=;
        b=UX/iUuQ29IgwXc0KH3ILulLFKLkSVZjlY1H2p6jWy+w4FAhoJlajUV/pm83maFHIsB
         EN/ReEVoE5vFieVG2RnKspJzfnXKC2QxqnOXOcO1wR5lI/+bLPHWqeEb4Ry+Spozc2I1
         INarTW4wp4jHP0Aq3U0qvElDavCWjajHnvzR9qA0JYcp90J88RnnzLxyWFh6YB+L7UMR
         1g4rgrVmi+4OxckLaU7ry13MVYs++Ah9/uiXOMV2OY6tyQIuhXcg9lh+oWY9rA+1kPR7
         i4tWDFDpLaby8ywEcftMiiU6IbkTauVd5wZcgOKIQVC2boO3eF4EArZmReidWwru5fkk
         mWLg==
X-Forwarded-Encrypted: i=1; AL+hErGSRZxeaQOJbPaWuvB97qzNenJ8i8UC+OkLuAym63pgX1P9P38ZKevJdRv4BmjvFDD2oQPZqeCs48RriXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sZgvqeNBh97UUWThRheD2ksRnO59JmAtw5kAYPMFxbnspVaZc
	iIFfXWuhmXf6DuWuZfdn1fQ6DSy2X5ipT6Q+xTheVBSUDhsB2JKyfys6
X-Gm-Gg: AZFdTZeAjVCH/gOMLuqNtu7q7LG8BaUvV7sKFAB6cT5VJfryt89yE9HR4CvamrvGYIl
	nY7TQfANQdCAMaG/63gGf5HM9zzpJtziGg2+IPr9V1WUmb9FpcTaHZhbsgc4sWSE6OMuQBP8kEg
	FQ7l6I+Y9xeVsgDmERDrMm9xSJqe0Oq7dDtfiRjNsN1KNSpfPSyPhrOv70A6E54gGOgkFHX8FoD
	wzGZofMhwjg/WDs1DXVw7CPzBHROWUDTgbOM4zKDK58HrJyqBIUqrlAeDyaNU8RLQ68MbK6Z4xd
	1SkLraYDxyZpSK2zOf83+JhmjauGoXu3cRh2m0/QRTpnEhc1Xo1nBGQ/oshw37iYXxs6w7pbVpL
	94I5Qr+vzhYlNk8gTQD1mLRjj+/RpOuPK6vXFREatXUmDfDE8O/bVuT3B0L03Euu2UeA692lwg8
	TprGtV/tMFN2Yw+BBwp+FNIkW156SUUfCQeCfkHXW/gSmHDIIIsaxDu2W+KsZZv9FZ11Zf0mgaB
	UOetMPVGMgIBH28WhbzYgK7N1ATS3RkwMOpSlvzRdKTT2EVmdUByF/gnCz1UacLgtuZZLbVNvGJ
	pZEs5bYNFjesWqTkffyPCqvp2N+menN6qW2gtcHw8DwHUHxFQ/EL
X-Received: by 2002:a17:90b:2f8c:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b41c95aec8mr35776365a91.46.1796143994926;
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 1/3] mm/slub: remove always-true check in calculate_sizes()
Date: Wed,  2 Dec 2026 01:52:49 +0900
Message-ID: <20261201165256.1286791-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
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

When calculate_order() succeeds, a slab of the returned order holds at
least one and at most MAX_OBJS_PER_PAGE objects, so oo_objects(s->oo)
is never zero.

So remove the check and return 1 explicitly.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 47a664427c50..e966a0de1515 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8233,7 +8233,7 @@ static int calculate_sizes(struct kmem_cache_args *args, struct kmem_cache *s)
 	s->oo = oo_make(order, size);
 	s->min = oo_make(get_order(size), size);
 
-	return !!oo_objects(s->oo);
+	return 1;
 }
 
 static void list_slab_objects(struct kmem_cache *s, struct slab *slab)
-- 
2.53.0

