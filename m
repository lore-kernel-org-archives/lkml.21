Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492685;
	b=K5AyYJ0du/03wjH76aMxcy6Aa5bt6v0PyhYghdyzAZmhziVsq7IlJcLYf9HXgrA++giQ
	 htLHYXE/vcIRV/MIryTIw7YVP9w9u5mmx2FvgHM5ZoGO9qcgnoDY/rEMGPz9Yyao9vaCZ
	 nPvZxq4OQ7SsVvvvsKoGNsi4I9R8BbxmAdIqsaXtazODirQl4+Sx3RWfvRPHHpD4f96yy
	 bLABtU7NiiO07NQ0tNTGNxzJd4g2g3r0iDVQQMR/rLOKKmVj6z/NcFbVhqvcIf9JBG8wo
	 hm+I31W/wB+nShip6SnlJ7CidMp7oSesrs6V15Yqj9WZroE7hQhEWUd+tjPEvGXcnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
	b=cacn3eRsb+DfcjSJozaUdOUlUDpe1RMoi9l7nLZgh8H4eMnlGJ1jojeIELt6Gy5N8yqS
	 ESZQpdhjKfnXyCIl5FeVapyw97yEkEMy8CoXkAyMEbpX0lmt2sZwdHhBe+FoQzNocXTAc
	 i+ujk7uXsV42MaB049aCYDfsFKgjDn2LaIfZx4SWzLmaznhmGbEcwUwFHNYOCUFnUCkgv
	 6lImL+WdpATpxlWHt2SLc7Fzez9V+mPBQABQTYF9NakGudTg7vWP/EpcLRCgFiR2P/LwS
	 s4zIC/79B47WvYYw+jpZ+zRhgXY0Ks3zWjp4k5mp87Itqm7zxQ8JLvytTOc+bI7B13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWHE+4gA;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48D6606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48D6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWHE+4gA
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bdd39802fbso13472715e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492683; x=1799097483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=hWHE+4gAqfb43athrVRb/VKVKUrF/TEzBvO405fonau9dL2Mn2zEgeJulur8COE4/o
         u+66i2k78c3Qrhehs2aHZvWW7z+LBxft9F41WuHMHULHgaVFcsogvhxYrXK0ZQyxRyUr
         g65YKrVnAvq1Di55AdBc/rTUan7DV1wDCLd5bPaJ80JZM7foEJ/LFvVLRIcDrHqLb4QA
         O3qFuo4oZ8YSdyUBeXyNHo5Kzj9DVeETqJhTIAZafvmezBxrvjDEZQg8Egb5oU9wHPVB
         zUHLl74YRoARr+iWD28K4cCXRweD3DmAstoIb2ssW+B+tjrWIz3t1IA8H7tkqcoDoXM2
         bvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492683; x=1799097483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=uyCQ7jB5n4UGO7rjx7SpG8ZKKelyJ3dN2TzwJTD6FUgKJX/gbh+9FOUOALIlbKlLYF
         81iE5q7U0z//6sVD6g5OgixlmKeYPGg2h84iihSsKHO4yuxQKgOlTox3DffzIiEXhTgZ
         I08L39hYegoV9NAonLrCmIRgAOsctIX077U384WprWSZdEnzd4rzlEvoJXtDOhgGA/gh
         4thV5SfdeoiPJ7d+xwjQ3h+j9myz+NXuOBlillY5oNFa3yrHnjD5Xq93YbWKxanZMQyl
         xWWjdavItgVBUkqH3j5Ob3G6q5CsOUXTwGDsWt4qHQAQDXhK0Pq3Nua+FpboVgMQPHc+
         1uBQ==
X-Forwarded-Encrypted: i=1; AL+hErGCj1Is2fdvazj4XRtt6E8DwyB5snE6ezwEmgfoicg2lDnDM9VQkBTEYF98/Gj1dx+TJ+h8Rfbf3ubjUpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFax0s/8P64HrzLZBtKhKJPC68WQ5ENk+KQa+MxCRojnSowUtH9
	pFjTyJ6EJ8Jjqx+SHbUKLtM17w9iCERgD4f6w+J9OhEoU9ySvdxacYLH
X-Gm-Gg: AZFdTZeJQJJazq1CYxN1Hz++PRyaEg26t8MD3dzVitUoe4R6zbVvphLjg2+r3gbfD8s
	+KG5WhK/yCCN0uy4nQc21GHy4xLGXTaXu1iwKN3aX+mVccnmi3DDt2WibcTm2ZGKiSrJ1DTxyaC
	wqQFjOMFTBBAg8ICrvsevUFPjxeeEEQfunXghQiZf89zDGpzrcQTxYiOC0C759kjgsq8R0/oF7R
	csvHo2J95ofYpbhCZI37Bv7Z3gykGo+HCNo6zfRMrcj8/OPnXnGYv0Z0Rh7TczZNFgqN1i7aN3O
	mYz4qn+MDKTrNwd17sSnZS3zQpNtsxwU/+6QNkfltluw8mS+03r/bRbdAgRU0+vgWlXpoGfIoG5
	BGgDqc7sFd7G0zbfmo2+kIJpUySnTVGuvB8w0y//kQowriRDT43nt7dYSxcJrnTmjV9Jngv+nkF
	eLoTAfVozS2gfr1g20K5VAr21kjQ0Cyjg/yflmk9OTyncXI3cJjTlFe4aeZAbjCoyANF76zaZR2
	QtkfJ1MNeYpHgC8ZGwiqAofDxfSnfemqPms1XCR+lfhA8i1CxeKFssQSEuvvqmDluuxlxiHhSPO
	4GYM2bkxHaFa6yOb0yUQUjdj1yaacsqeLdBDbvdJw3S1J2z0v1kG2STiZs2mV+fOZe13jYuvrPY
	Nf+hmB4Kyjj2hxoEQ2kkv8GH4pNnGZABBm6aiX1OwRCsa12fSkpnt7w==
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr310945735e9.32.1798492683080;
        Mon, 28 Dec 2026 13:18:03 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm394346515e9.4.2026.12.28.13.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:02 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: tien.nguyenminh@embeddedlinux.blog
Cc: wilken.gottwalt@posteo.net,
	andersson@kernel.org,
	baolin.wang@linux.alibaba.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	andre.przywara@arm.com,
	bage@debian.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] hwspinlock: sun6i: Get the clock and the reset without names
Date: Mon, 28 Dec 2026 23:17:59 +0200
Message-ID: <20261228211759.467573-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
References: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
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

Hi,

this is needed and works on the Allwinner A733 too (Orange Pi 4 Pro). I had
made the same two-line change there, the patch id is identical to yours. The
node is in my local device tree, the A733 isn't described in mainline yet.

The driver probes and finds 32 locks. On each of them a lock taken through the
hwspinlock API reads back as taken and shows up in the status register, and one
taken directly in the register is refused by hwspin_trylock().

The API also takes a software lock, so for contention I used the lock register
directly: all eight cores (A55 and A76) added 1 to a shared counter 200000
times each. With the lock the total was exact, without it over 80% of the
updates were lost. I didn't test against the other processors on the chip.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
