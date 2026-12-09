Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841365;
	b=sxELTbBLIhG5HUAc3YA2ujME/yPXSRl+tkqgIKKnBV5FMpo7oShp0OaaheD9QErJd6O1
	 qHPPGCtCkOavff6xowIujlgW23/QCVijGDlqwGvQS1VzzUwT2kw7Whll3ItOGSfNC51yk
	 rIX5S3vt5xJSTYXYHhnZt97RRtqp5GLq9cb5lfFChRb9szhMnyPEzzktj+lAWp6WuqrUp
	 mZBYimip25WMMPwkzbaaPP4TjSzWnEGew5RGgvdVZGqSfetLZR0XZOhBJrsIvP+vhVVQh
	 SDxqX9Lql6NM0O9zzyD1El4Lgk1s2njfFlPXdz3oSaoh/Z+jTDqQOPyd55+i2YQs6XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841365;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
	b=EWA/7c/AvRa6odXFbjGjyGC0FPq3BS34wzoeLqNXjU6Qvuj7F0UdSvtuEJjNclq6GNqi
	 myLBIE/IGfbFg2zwDpBM/ajdvj6amk9dqrSg94mzkL5zUhwusFCxLBqtdbwvGAb6j7TgY
	 4zIxPjR6OUDXQmVm4nW/R2tuq1GlYcuPIMEzQPxgTCdtp7CGWBpwqF66uJrdBO2UZbYsB
	 M/266fHaSIk7OZmTBP4SOSpCU+ddMLzzypZPsgQNPiBz77f0Vs+kRbDTKW0zVbxIe157P
	 T0TMVC2TngR9IFVLEIxwImd23Em1wMqTRqGtPHAeoRbcpvus3w7WNWtg+cMffgDvZhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xj0PXIAT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VByKVTg1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF3B606A331
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF3B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xj0PXIAT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VByKVTg1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796841364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
	b=Xj0PXIATK6Xru5DqoJq0dAq8OeJ4WuJFydSg2PIBMhMGL2PEO4rZDOXQNDjYxOJuAVf42m
	FPG81P0zjUWSD5XoOywCqzxpglQVfjWrDOTQpnpr3F+fTfpdDk7TkpUMqnu/xHYW2jwoz1
	yV5fa4qgzlbAK7jkiLqX0OweUJxDhOU=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-fGZkNz4dOn65HI1I9HVY_Q-1; Wed, 9 Dec 2026 18:36:01 +0000
X-MC-Unique: fGZkNz4dOn65HI1I9HVY_Q-1
X-Mimecast-MFC-AGG-ID: fGZkNz4dOn65HI1I9HVY_Q_1796841361
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso175624785a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796841361; x=1797446161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
        b=VByKVTg1jIj67OhI4gqOhjabQuMYoUzI5EU0YQue6J6Lhp+2YUHu8vsUkP1V81bHdI
         GQCED2ChZ8OoJIzDsTmf7dh+NMzUh34jNHY7cGNipoLCfKUG1iIz4laU/fazE4pq+Gnm
         XCBBRCLHMMYea+37iqQQHuzSDir/SM/6HbV/ADXBpdobWgc5EaupWXqfTEhRICNxZRHH
         N0uJzZHyD9cKQr5E5X6BVjCEgxDaMIMA0+PpHc7dOYMDB2TIYKgTMwmzjvgqPSDjJSbP
         B0HHrfDGp6NJXxNoLHeOuTsdZYpbmhE4cZV3uG0uS6ZYyjZsOHuBJghoDGIK4PR7Ekea
         DP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841361; x=1797446161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0rIR8RaIEOnTlVr9tLZW8KKeH/dEhTU2IdGESnGizvs=;
        b=zZHxlf6Tzwav6ucdLoUOt27xQMNb7733jqWNlM4e6oXkS7y7YuFnR0lgnL1PNJ2/Cv
         d4mHwf+TylbxRVNz9mcQNARqa32rQlfgqaF+CeI9v6Qi8gaJ3w3uQ/zw+abJ3ZyMfdLF
         W2Q9GDtEy710xMeMG3rMjTvsyFUffsF8dtTKceQ1KiJ3cOzLdIjOSszOT8EVo+bSXnSA
         Tic8mcrh8FtLG3BH6NcdWrpq7kDhJmxpM3lxwrcOmJljU0AIDZdyupFEM/BTf9aISw1k
         SyGdMDlXlmg1kTyJMQ9qemq94YcI1Pi54PiOkGcAsOaxl7IEZv/go7SOz1ALfRYU1bFA
         Cx/A==
X-Forwarded-Encrypted: i=1; AL+hErHLmBU3/Kl3trQfzBbmxz1THcG84BYT+ljd8BPDt04lq/P1lZ/HtiugERkGfMxCcggg6fCAUFRBDXoGHjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z97EWf4mSUqbjbQosXXudN/l5tnliudu31q0tfbG3WCvoTyPYrz
	kwcDX/VjnfFLs5je8nHRlxqvYa4NFS901PhMwi4NQOAi2SHBC/zj/Rg0R/XU5t3K0VU5MsHJege
	iHiAHxwzGy3gNLyQSGSbwJ3F7p0ozyNGZsbW6tofVswvMi0VjyqY5vyXKRrsWTXyCLVk9NWdddw
	==
X-Gm-Gg: AZFdTZcMyxmv38Q3akWls505xQjvyXo5v1jm0dzi723nXq8KWc08lmekK0qa9YiHMfL
	DulU7MgZ3JH6rNxhspr3h+oXqIP0Abn3S7R0eM5aiyQ7FdQ6VVHDt6otR1uduxa8c3LbysHYOXn
	t6siyWM6rflHO+ogeZeEQS/VhG39+dritk7Jk19VqdZZah1y+IJWoVICC8v4wTSJFe5A1+MSL2h
	5QPUEqsx2fhbWvDGQa/FnhMMb9mQhuS+EBdfBn7GVSrxZMJLrQqIJG/z7ciaGz6SO4g63O4vV8B
	kmsq36sCAa/Y/xyG5MrELKacIEbehSJO97nnaHSnnoTzt3hMnQ9NzeNH6N6geFadtbBSWpjo6QT
	8kyqvKbTXiePWwtfh88T1P2qZhNprhmSeWuHezZzWz2Pte6YVkLDiXteadyF94Gu34MAM3BA8sO
	TjQj19qFxDIaUXBi2ZyoP4+D8vFEORFGdm1qvvm03yKxVo4VTtH8u7pbn4AUR1cNQEC+blDq2ff
	DwGxACraiTN7yapBfDF8a+KgsMXrTkgB1X5boV9c/tXYZydxmwE
X-Received: by 2002:a05:620a:6849:b0:93c:a191:88fe with SMTP id af79cd13be357-94ac2ccbe09mr614132885a.8.1796841360836;
        Wed, 09 Dec 2026 10:36:00 -0800 (PST)
X-Received: by 2002:a05:620a:6849:b0:93c:a191:88fe with SMTP id af79cd13be357-94ac2ccbe09mr614127985a.8.1796841360297;
        Wed, 09 Dec 2026 10:36:00 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac41e0fa5sm244415985a.0.2026.12.09.10.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:59 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] libceph: support pg_upmap_primary (the read balancer)
Date: Wed,  9 Dec 2026 18:35:57 +0000
Message-Id: <20261209183557.2791871-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com>
References: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com>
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

Hi Xiubo,

Thanks for adding the full-map recovery in patch 2. One case I'd like
to discuss is a pending pool check while the client is waiting for the
replacement map. The monitor's version reply tells us the latest OSDMap
epoch, but it doesn't tell us whether that map contains the pool.

I'd expect the client to wait until it has installed the full map
before reporting the pool missing. I'd be interested in how you see
that case fitting into the pause you describe.

Thanks,
Alex
