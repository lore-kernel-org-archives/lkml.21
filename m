Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195117;
	b=WsHLkPGVAkF2Z0V73njVTRMZhOn0HGU53UG2z4Galu5ZrhWvEtTuFgxE157z7gOzVdBm
	 j0A2+7PBiKoSgjddB8hELxn5RLJxVaEK1NrUbprwDk8f9luUm8t1EALKOyXgG+JdDNXg6
	 oZsHl2U4fURK4CKa6YjZ2KGSHH8Kl5RV/fM9VJ2vKXRWRl420i4EPbnBJZFjrduD4eIiT
	 gDrGHK2FAW6VLpYlsaHGvjkw1rsObrpf35T21EihcXzcPhhely3w1B0/QezQt8MD0x8UR
	 7mOvGhR9G+ZRRqfDpcZXgIjlG/5aTP8pZGbpEj/jD/7Rb9Oysd4ECQ6Czdd0XbdAzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOssR9eVIrKpQywOnIMjNB+Bek5VX37z3skWug45Zfk=;
	b=qdiUqz0Vz+khfBfqFyxQ0dOp8WpSqek0cSM/W4OYaInaTBn3dI5fnxf6KiVt5xJ1CTHv
	 enr3Kf50KRte2+xZ3aSjyy/PEoTKA3J30Nxv6urww0lSGc7xEqta7/s7jsv8huU/XysOH
	 mcQq0kXLts2ocLm5mcgeZimHFyQ2r0ZUDkQDjRo01wpCKTEX8yAjtls1Htc/LCo3XL9zJ
	 cIx5mZi4zj7LqSE1zfRXngzuZ5xFMYHxKne9jnfj3eu7Iy6u3PXR5qiru21pjtCixPZRc
	 RdsIBpReAJtA7+pGYX1Nlq9KQmyvgx1dkjSeIFF936P+LCOVlgaAHwdVQMk/KD5+ClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVvATQJx;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF71606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVvATQJx
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdd8c20bccaso644905a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195116; x=1796799916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOssR9eVIrKpQywOnIMjNB+Bek5VX37z3skWug45Zfk=;
        b=rVvATQJxMole/WXWBqocduyUjOV8KY+BiPciXNaCZQfmrmGt5x2nep0/rkSbP0gWW6
         aJCrTl0TaFHdwMhTLbf3aZBYn7vnHMFbGMPIPu2CqgVVuk67szSULzYz2ybJIa8+J0qz
         Jt8QfA4z9j4w5g5audFbUDVwi+uz/5ydxreMH7CqTFouv09xbwJpj34RDw36gbC0pw5x
         hcH4N8RbeOPBVgNvOy3lS07DdNfVm8tsfzd94NJUxrbANSsVppLlexmYMt097KZMYxzI
         7VSicKVlx7ZeyLW8yOllbClG6B+l3O9gYYhfZK0rAZDgqhv2JXbffVnLR6JPNOnbgT8+
         advA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195116; x=1796799916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOssR9eVIrKpQywOnIMjNB+Bek5VX37z3skWug45Zfk=;
        b=oaz2Z8o8faDLxKBUCnLz9sX5PimXOyKSE5loYhxlyYIziu2APqbaUEV+8nv/nRtJqf
         VI+nn654d4rZuVlPas8707ENvHzGh625UasD9Za5ZKdKAhXDLXh9ssbIi3tnE4wo02YN
         i35pgkym61D121KmhHoixA5Bt/tI2UZbH+x7z8XoMbzF+flPqz5v6puRrts1bDtSfk9B
         1JwVGwsQKdUVh+KPeWy2VJ7owDNWFeFxoyAQYPfVcefOVZoi0JOo06P8/RP8FIL6uL2z
         oEchG9Re7K+xtXpp1cwBuYkBgz+n+IX2z7b11RlbFdEAdDL88BDXdyvI5+rDu8uBDWuC
         XjDA==
X-Forwarded-Encrypted: i=1; AL+hErGoVKzE2SIJox1PozAUBP5EsTPdZ44cU35bftR1AEvlGpgrFZ1V9FiSgz0wo4clyQy0yrpGBW71/0EzmvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ekR19kPGEaKAUWQF6tAnTJ+UyuVEfuB1JOOKp6NK30ufdUTEZ
	/7EtrAViCWTqIfUA1CSG8G4pZqyjsOHrNz/nFbvgBDmKTX8/4tTSTGth
X-Gm-Gg: AZFdTZcvjqlCZh1Tcpajm2g212XDeK7rJjVKoY9vXic5pjQS6qbDWkuCioz92C7y7Gf
	y5kMagmqBzRtSq06ARssR9I0Ywe+RE4SIo9tPqUwtEEfZy73ecshcLq1iS3k/xud0heiIiJAc/f
	Hen7yLmGBmTHf60k6TuK2CEzPQCCXuo/Ic1/Cdg8negS936KCUWwYZpf3T2cN0iq0tnMGvdNIG6
	yjgdduw8a1D6CpASZ/feifH4w0suV0JSY8+0GkWrVW2TvYlRgNdIeG5IwuJ/19qToC7/sfHzh4P
	BYtT4O+4AhqlgbmCpckzL43tSD8pLpyt0gFBm3hUcgXC2BtZLUYRf+LYk569VHTC4i0xeEeUnhP
	ftKN2IjCclk9tjYTKdNUWG9Zu4++B/DxRueJFVbHsQWpcCXfL3zcN6ycPegPyddmFx5MicYuQls
	E0xVtognZawOBuHyTiHQJYfutKXmBMJ5BlvORLmbHmc0gf0Zqt/ZLSYRRMg0nlZ8474gvaumFHf
	YbB27jAIMq0rRqENNbD0LGNuN8ptwXECtn771ycaVlLdGkcOJJjMzf35//zr1F323QGErJRlwOe
	6Ho34oiNZh8OQB1JerjFn5QBRmJohR3EUY20YnyfhSWWLsasdg==
X-Received: by 2002:a05:6a00:93d9:b0:8bc:35d4:a983 with SMTP id d2e1a72fcca58-8c87bead563mr45501518b3a.3.1796195116399;
        Tue, 01 Dec 2026 23:05:16 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f16b41sm21212213b3a.56.2026.12.01.23.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:15 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Ido Schimmel <idosch@nvidia.com>,
	David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] ipv4: unregister_netdevice hang after flushing a DVMRP tunnel vif
Date: Wed,  2 Dec 2026 07:05:12 +0000
Message-ID: <20261202070513.331-1-junzheyu1@gmail.com>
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

Thanks, Ido. I retested the exact reproducer on v7.4-rc5 with ref tracking enabled. It exits cleanly and no unregister wait appears.
