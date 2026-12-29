Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548452;
	b=YPSTH9854yaw4Ct8uwHFJvzfAjlfHc5aEMKzqnGzOdx6292h6+bmBisVCOGO0/mTaqjo
	 OyWYMLlgqJeBDkomEhLXETGzlTVMUT8A5mnZMhcGOAwyDm/sOi6+clQRcdojFZqP/8UlU
	 SGSCt+ZIeNLTI+VfYKhRoV9z7bf6DQ3nPDpT/I3GtlSZSHG3A83fnGe+rqvOWzlX+8WV9
	 x3/Aml0lDEsNJQk2EMEPiLstT1WwADwqG269XvePA3yKxm5z2IcuALeZBKVoXzW1YPZN9
	 LWSrndpf1DivdzJmNSF0YFlAzwlHFyEGrhQRInWPbZb8I/msjctsAEJWd9SU3P68iew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OY8Eulpv6lbhzSR+BDqUHRNw4mve16AnuRKweUTWxzQ=;
	b=4Qaifz0i6JJTYGGrbFUVbEUn1k6JJlSni75ttO1/MBqYvrvhnl5VTBiYDpoQWp98hX7q
	 zjqT7suzHauICM5C4jRswOwoMy9Bf+EEYV+TIJ+7wefg0YW90tLgOm5lLNY0E+gk6uRpc
	 8C0O87JLUruG78Zfrqszk+1rH0LYxiJZx6PUWvFmSG9Khnb4Kco9Q81OzPeTQ1zJQx0en
	 07T8yDnq84LlOlzfPkrLO7HfIh9nFrIbYMDuMS3f61xstuwPeLdclJcUhngfYi/vY14Lr
	 XYdRNxoOqFv5eoc7/5AtqN+csZY1SP5QsN0jTTCnML0rJafMJx3aayqZZZ/7sojf7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzjuSwy0;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2C4606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzjuSwy0
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f76f7542edso43915045ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548452; x=1799153252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OY8Eulpv6lbhzSR+BDqUHRNw4mve16AnuRKweUTWxzQ=;
        b=mzjuSwy0tEyi8kKj18jYjXe9ka1jyl+sZ6ABX6FMz6sw7mZoBvLw4frDHGa/SEoOGo
         dt1lmXI7w6ye15WBIhZF95MehkvDBfoKmUpuk6ht/YSIZtOn3MYhWqhr/9B9CulJWZPK
         a7wqKtZGFDTImaRLW2H0C4U9Ok4ot5DsVL7z0m/e/gqL3Mqv0FQmpt79PHxuiNZNlmXT
         IQ3+YHhI3KMTYgr13afNQhddq8Zbi9yddrMjbOf68Yu2HrE70KK/y1PcGVufEC4LtlEo
         Uu2fs47QJOU6AELsom7qZHghA6DeuLHmZ/IitSLbB74ZF5U8sdO64yNs1RPDiedNPmGw
         +atQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548452; x=1799153252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OY8Eulpv6lbhzSR+BDqUHRNw4mve16AnuRKweUTWxzQ=;
        b=maWJpuhOpr4UgBr/4Vuqcvx4uFhPuzwAyWlnh1rJwh/4+H+NfIyo0852DSfXDaQZpq
         pPgzmhaNw4dRNU0T5cyPRFgkHRdFbsyy995ggwDrOLTuMXZhTv6A5QXGuUJupsFQPDhe
         k85unm9ga5i2T9sK0zkVeTPLr7q3yF77jNS9ETCpOuHUyRokX+lut8P39FcnYSkDekxb
         7Hh7cqFRvq+UQML0ZurDFX6ELwtgcbeEGcDmSS9FQssmlqVAiiPLUImYD/Ezk647CF3H
         VaW8wDXcOEiaZyCfYI1uYU+VhDu1Sk7gH/sTfx51T0sygJBdpza3eOez6rtEvit4vvlK
         r4Ag==
X-Forwarded-Encrypted: i=1; AL+hErEiPngrQLAQwx1WkSa2gVJErs5Enp3B5vA3Qm5Dl5jJUCibUWCGJYTMcPqb9O9JniaX7VclEao/sLVdTvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+H9lBR+QHgGl3wLmvmX4ExEbr441zmLF6nw5Qzv0icdtEAze/
	D/5U4epdNpIAKMu5onWe/HOCXRgCZtxB5T2RvabSAaBnfZ18LIejLyZ+
X-Gm-Gg: AZFdTZdfq268GoLlx5iKnBw6YN7VQFUjGyUKjhcec2GIJtWqYJAvUsHC2WH5XSJFyXu
	82pghF/zbDXAN0N79uL6TVfNe87XWz4G+2f804YntKUfPS3U4bxEsBCBC5iz98zpqie5j3F2id5
	thUKZHeWQ1AaVgEj7O1EBgSUzcXUU2kKmggD0jz4ZbLFnM2Hw4bMsKs7FebGCrGc0Sl/8aXISwm
	BCUN8KDjcLVYSQ4clAcwH1L6kuJOd6lzoIBOBxLNz1ru8cBD1zxxz1lF99DfgPU0xKdAeLqvFJM
	KbKcVLwCZ3Ir5FYigUleTtEkPYviwHRtf8b8yiQCDKVOnlk2oBQw6KBtCSe3zx4OjFDOSjMOdPI
	KJiSwISYFkSztDtO835YJMIa707Qeihl+pNLNPgfnLrnpMll58OGcTzzGc/Bm4MWN6wS1X6sGsJ
	duA1fSbbFIN5J6aDZ1kVB48wrYncmPppS+lK83r6WbGkq7EMwbAU0dml10bSec4R2KS9gi8xe3b
	n5WYmqI7Axprwmng83CIpL4J5uzGKVm5QezZ4zTQwXvOXWCINUe8L7NIOeOX4UUw/q8Mi5L22uC
	8XOCsB/HQH0ZUfLyp5tYgIgE1Jl7l0jfwREwvdaUMyORuZUcBfCDqE0LNnqCZZbqtSH6+kSmNPW
	Zj1VDBMRin3iIGWj7++GKGGPXWP5XW0UZNX0r3MpqgK907D1ttfjw9uhpweYuVoL3ITw2mhgXBJ
	0Ka/o5Dmujb3rEYcrIdf3B07f4iKPmd+cM5jM=
X-Received: by 2002:a17:902:ea0e:b0:2f7:551c:349 with SMTP id d9443c01a7336-2f77210dab2mr186639965ad.5.1798548451362;
        Tue, 29 Dec 2026 04:47:31 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm193229115ad.39.2026.12.29.04.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:47:31 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: riel@surriel.com
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	baohua@kernel.org,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 2/3] mm/mglru: don't let a page held by another CPU pin its generation
Date: Tue, 29 Dec 2026 20:47:22 +0800
Message-ID: <20261229124722.387713-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <fd518f74155defa2723cb6f5e6d4ce4d9545353a.camel@surriel.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-3-matthias.goergens@gmail.com> <fd518f74155defa2723cb6f5e6d4ce4d9545353a.camel@surriel.com>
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

Hi Rik,

On Sun, 27 Dec 2026, Rik van Riel wrote:
> That comment could be more generic, maybe
> something like this?
>
> /*
>  * The found page is in the middle of being promoted.
>  * Reclaim from the next higher generation.
>  */

Agreed, mine was too specific. The page isn't always being promoted,
though. isolate_folio() also fails if the page is being freed or if
someone else is isolating it, and in my tests it was usually on its way
to the tail, to be reclaimed (folio_rotate_reclaimable()).

How about this for v2?

/*
 * Another CPU is about to take this folio off the list. Until then,
 * don't let it hide the younger generations from reclaim.
 */

Matthias
