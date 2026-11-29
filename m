Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950900;
	b=ecvBbCnqbmoSlC9nCZLnfqROw8oQvqAr/Rd65raqebLjSCXucBTHwRb8CSbDs0QO4L8U
	 g6ETNZhqNfF77Vw5X+QeuebvKv4cxImOVf+pn0RxhFyPYfMQLr23hqzGGbxLAZtQSnXw/
	 V4yVpp3A8UeqaChy+aJYaTdJxDvT2LtSjEsQ29sF/uMF8XDidboY76QgbLB6HZ0EYb3Mw
	 Z0buve2ZFIRMaTq4TjJJLEAd8ajDGWU8CmFihAybQk2/R+hRoXmz6ZSfLLcpTqN9xKbSK
	 1kOX4y0DbSZzc/mTRdtBcTxQRAaGpKGFQ2er5BZ0INROMoxilh5Q4CAGKWq1NFVLtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Reviewed-by:Content-Transfer-Encoding;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ahROXYq6J/YjSZ9L96qOMHEgH/XUCE2q2MtRXcMjSZDwO8HzkO8fXfQhnvi3oXXIXb0Q
	 DIBs9nGppNeiMX4ORgRKTUwQKjToZeecjYUev2uHA9DbIXANaAlIJqSjOf/hqJ6GGeEcJ
	 Ebyr0yeXqSdvgesC5/xxLAs81NV7ReoFxoLymWl+OTjClASP+218UdHWWbBKn53ETRwzk
	 BMQGQL4QTiKgfx+rnyHd6yPg/dWEjpzfitPXCz9grXaGAhu6Hw5hmALidkUWR9L1iXCpS
	 L0MBpL87rFVEiWzquRtaJLuSZZSmylquNniM4k1byzPAMhrAGEclvnVEC20+d+RaBkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG4t07SU;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8390606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8390606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG4t07SU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso67228135e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950898; x=1796555698; darn=vger.kernel.org;
        h=content-transfer-encoding:reviewed-by:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=xG4t07SUGyoRwagfz1aHV6+jiqj2LqwjhtiCZBmQ1I6lpS0rj6xNOCtFY5cd2sqTnh
         /FlZ7PQatYl6k7AKfLBMdaIZU+iOSkkCQRcz7xdUbUymwld5+NWzKMJGqiLWIJ7dZxWe
         CH5Hlz2egaq7IINCBtXwAUamYiLeEK9SiUdDzIAyFaFMpEpU2ej0kOQTXiLewaS4grMz
         fPH2ZRm+NrwB4FyfgVKYt6RgsoV+o+VTzb8NG7Pq656Gq4x7qGPGSBP9SY6tll30UiZi
         LxmxwKJkSNXu6Tk5tfb0YQ9gOpJvPihPzbQWKR2/i2Z9haEo7Kqw7mdf3MB85hQFYyKQ
         otFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950898; x=1796555698;
        h=content-transfer-encoding:reviewed-by:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=vFSwbYlo/XqRagMv9luUUh9lYVFt53IuKVW9DD0HOb6ncPFojw5TBWJMCynXE3Bkbp
         O/5p2WlDxJ/5DHIcH18KU1uuWN9YVjBIFa42Nydiua7iR0+k7OTIiyIGJcRxRUpIAzBs
         LfyU28oFhuXEjbHPdF5LNae4PNV/5zEwD10oQHKOpkRPrW9kNCfLxQvB5qMGDvyGrWDx
         5u0UpMO7yS2QLlpUNtDEV4HQLPCGS54/2Un1fZ9imsH5TZLBy9kG5FduY+wUf7ustwHz
         fgrTgV4o1Ez9NB+lKDn76ZNmJk2DCDM6N7OXizWAuWawgYzugGxEJJCVDRZy9vC+uiey
         ESrQ==
X-Forwarded-Encrypted: i=1; AL+hErEnuuVV8EAZ0vUBQMFtB4m/Rzc5OPOwCr9XRXiYxCt9j63sOdb9SB97/fZTJqm2VC31OCfwYYTq9BryI90=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+cS/MuQ8hSR/O/3dFlV6MOv8sibw1Uaxazf7FuA/ULgzYpYkQ
	W1aYL7dHsEs514aK4nzFsw2jyefied19rg8R9jm+fpIvWhzdkc+Of4j5
X-Gm-Gg: AZFdTZcmxQH6qVP9dxaReMmFm7u7U0VlIILIGVCudNYOuV9YkUycz4skkFsrii73bBv
	VOisP+RuwBnw3lx9wJ2p1R5UxIURsVh0WSBcDj8afQRDzq0hvPRgW9SX/r7kZvIgfsGIQn8CmiO
	A1STzm/qEpZ9MG4cn0b7crPzV1P3YaZJHepIWK/uEGBxqZNpsnucZNQfooS2M5zHw+gwSO/pEAd
	myOtgcRt08OiQs+IOqDnBoqChBMT4jJDzYPsG/XFhLsd5VUghrg38KpdN5GshDlg6t2lyOUFe3k
	f7y37Pm35LYFmlJfcrhsS5CcfJg2hUT8mRfvGoZwn8lp02H6CbIDLPZG0Xfee17jgFEUPI+zUTC
	+XUq3m9SVZ3beCnnSscl7RxhzAdUtBKRRfPnHSgQVHe+1b+i6Th3JHWVHyskeywIsMBnYoJ+9Kz
	vbGqsOF8SMcIIvvCRb6UEQTGFuIvi2XAHyoBsHNqvJBAX9cgyH57m39hP+Q629POvB2i9I0Ght+
	Sx3EcAhVQwBf96kkbRNrWrd81M2rqjviN3dpgmukrAbF7xmqpM6JGoQ38knG8uVZX0J2c7HPrc4
	Yogzp7DvaklaojBETNM98nqRmz3SCXyJeIql+zVNZL1rEy9EbiJWbO6sA2aT+Qy76pA1/cKkR32
	LBPpDvxCUgbSd9R5DNcwHOlwhLGRBk1F5cehJYq0fF3HmlGDE7bwg
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr614614075e9.16.1795950898032;
        Sun, 29 Nov 2026 03:14:58 -0800 (PST)
Received: from othello.home (103.153.90.146.dyn.plus.net. [146.90.153.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm341626375e9.0.2026.11.29.03.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:14:57 -0800 (PST)
From: Cassio Neri <cassio.neri@gmail.com>
To: thomas.weissschuh@linutronix.de
Cc: alexandre.belloni@bootlin.com,
	cassio.neri@gmail.com,
	jstultz@google.com,
	linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	mlichvar@redhat.com,
	sboyd@kernel.org,
	tglx@kernel.org
Subject: Re: [PATCH v2 0/4] time: time64_to_tm() cleanups
Date: Sun, 29 Nov 2026 11:15:12 +0000
Message-ID: <20261129111512.23018-1-cassio.neri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-time-time64-to-tm-v2-0-117cf8afebce@linutronix.de>
References: <20261123-time-time64-to-tm-v2-0-117cf8afebce@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
Content-Transfer-Encoding: 8bit

