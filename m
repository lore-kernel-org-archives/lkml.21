Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155377;
	b=QCDrDwSbl4In0M9a7C2kzquV14xfvzJjZ9/OWOEH86u4QNpyvFpBKy9e9Y0GwPO3o0G3
	 a2wmH12xZLKcfVm8p8IFIN3v8UEdo5XUN+IzJDIGqK6EbveWZTDwkTecOJNX/bqzcp0Be
	 t51IrrCeoHUnYJ3eOBZCMHb3yAVDxWyQhshvIgeUounEyzzOiGDzD+vI/sDNonQ9nGVOH
	 st35uAX8jcBKhtcIWnr4CkjoijTM7EJIZAKGaW8biiLmDkBPHBgajCo7+hihySJndoLr+
	 NoWkYVYwgExIKeqZD9/fDRQK97EhpQLkyVRweyqHAabAmcHoCuPlxOYUqxng+svJuqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
	b=p6Fxzhev9C6z72Tq6+u7UTW+X5KE15FkUvcXSYy+Gq8X4ZwwZYU2w9+jJwYJZNu0OGXu
	 lkHuo8/KTqtPqBEqLpFiwmQiJ7wqsdKOqizidGvzFhAQpWo4Tc8Ca+bQfPMJp2Xcee1/o
	 sJEJxC/LcTlCh+BQTiGc8mwiniLHrn+izDSSWm4zP79AWbQ7ay/WHTfistwhX+1AxgDeO
	 jsyjBnBolYSpehgq+6YjoN0i9dr5jqsT8xH5jo8q89DrUI015ZX/SltIFgNZmG7b0D2OX
	 ulAIPT1TApWnHl6ilcW71rATpAyBSEVjIx2XMKDSBJyvFlzu4Ru5WlRRLUeDgO2mI1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FknxOq0N;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21575606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21575606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FknxOq0N
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1339071a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798155376; x=1798760176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
        b=FknxOq0NRiOooorse3W1NRLA0JstZaXEGvFoWB4kWtBAmh0EVaeaPf0FeW3ZO6qxaA
         ObxQrAB86RNJtMVK0SWy982E49uCPv42jqevn/8CJcW3Dedg3SbYt49BTvGcCMxlzPyn
         iZDTOJ4iHYVtyA/oWjgZG7FeVwXw1IGBgQ6H7KSVMqO4nwd6qj7+71mVYEOPND3EfCan
         Ksho9TdbuUoGbkwOkXnHsybaoX3YfgheBboY76XIUDbiKvFRc0VWoJQ6xcCuy952ciNG
         IgXRAxduzF4vOakEapU5lgV6SPg7CDgZzMFcAlq8pTd77dswFpGToLmjuCDTbL/VW1OL
         aPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155376; x=1798760176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
        b=dvEb46POAGBouQf/6my8KzvQ4Rxl5P1sQJqwgaeiZ9dFj/glIQUW4RFPtj1IhLc1/3
         0ihjqu2MW0sHEqxGuy/XQhbj0f1gd5HR43AZiNpcHbyHFB1BLZqB5d4od+2LsB6jvpdu
         ZA+ZEBwPi0+pj5WO38HRJMQUsWz5mCHaL34+FnyjszaU233i3qLe4LPi/TMVBLOxq7Rp
         4EI/eEEitK5q8wvurnnFyCGdOXYEjLSo00JLyxgpQ57y9IbW50+7+SaD79HTPhsUX2qh
         9LaGbUEyHK30wMiPpI8mglsFqpK800AV0rEeGx7BDwRtX5apnZhxV8OMSim0MWh8h4qI
         GO8w==
X-Forwarded-Encrypted: i=1; AL+hErE9ONlhoZKthFNDoQhgeQ1zWWNDSQ0Ubg9qLlCLJVjqR9HkKUpWMKTJs0/auDupwpBSCl76abzR6UbwQaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGdIhrrwK5eUu1+QwP2PuWUtb2K/wHMANP0tXiahrzU8RqSOLO
	o9uGBd3P/uOdGxNvcvNWtNu4hnc7tFoORmV8NSyQe2MvQSwPUDg5bQts
X-Gm-Gg: AZFdTZeMDdM3r5rTrNNOZ0DzIjb/T0DJjuZvYUHsbiF0fN7Rzx+Jt2D9y5YX0pJU2MV
	Mn7mWk0+gQa0xTmGIWW3W+3v56t7yP+AetVMCqK/eZFYWEF5hygkKhWME/2ALl6GZD3QfijFvQ7
	QgkRXW6ewX+6r1Eb2Zh3bPH/h8RfNUTCMU11cZHGOCerc6Urg0w5LPjuxe46asctV/VLdTWfkxs
	dakD/bPcobfVK8vf4PFubqeGo+x8xazVRz4mkcarYzgC0ee34e03ONhAnmQEof/kyXCMqVQtF0x
	THJUyg2bWBE1I1AfCeuKhw2A0EU3Wry+2zOIDyT1Sl5js5iaqhnOh2O+7r5Ao9waMZHJ4ypYuYi
	IEBE//sZW34XfftwRZLyHmp58koHfSBpnmeWKgroSX6EgHPLSa2vAxDj74BSYVQeQK0SY2/ndIo
	zkmB864Tq91Ehb9ajoKKzjyHY4xheHqwPcrpyQJe5ACeqQo9g9xiDg9FjW4OkbIcjK8qpgsw1lT
	gGIlTPDLCF/ibjrUvfb9OdPHrZhvrvevj7QRx3W+hgjIl3UXyxAIIL3hR1NEUqb7s5LRYmiOPdn
	JD8vmG4DMDdoTLPxm8vbT8bBwoMKpD0qAdsdgAj3BEIGGtnUg/jo3uKX6bKcNCGr8yZMbe2ovoS
	WPhKV
X-Received: by 2002:a05:6a21:3291:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-430dd420c11mr9555829637.43.1798155376320;
        Thu, 24 Dec 2026 15:36:16 -0800 (PST)
Received: from localhost.localdomain ([112.150.6.140])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm14483588a12.9.2026.12.24.15.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:36:15 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: daejun7.park@samsung.com,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Daeho Jeong <daeho43@gmail.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/3] f2fs: flush all devices before a strict fsync of new blocks
Date: Fri, 25 Dec 2026 08:36:10 +0900
Message-ID: <20261224233610.390001-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com> <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com> <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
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

On Thu, Dec 24, 2026 at 05:34:48AM -0800, Jingbo Fan wrote:
> On a single device, a strict fsync() with has_append set gets here
> with atomic true and flush_all false. We still skip the wait and the
> flush at flush_out. Even with 3/3, fsync() can return before the last
> node bio completes.

Thanks, agreed. This series does not change that case, and your v2 is
the right place for it.

[...]
> I'd keep the caller's atomic flag unchanged and pass a separate
> atomic_node flag to f2fs_fsync_node_caches(). That restores the
> node writeback wait and the call to f2fs_issue_flush() here while
> keeping your flush_all handling.

The separate atomic_node flag looks fine to me too.

> I plan to send v2 of my patch on top of your series once it settles.
> Let me know if you or the maintainers prefer a different order.

That order works for me. I also have fixes for several processes that
fsync() one file. They touch the same code, so I will send them on top
of your v2.

Best regards,
Daejun
