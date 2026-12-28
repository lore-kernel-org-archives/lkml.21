Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479666;
	b=u/6A1/w1+BcPSoNt1hQ+0aijqjwx92NrPVHYEkmE28gUOt83eD+hkCQ6aJOtAcT0/r8C
	 z5eNEMjl2Kqh2fbjAZ0vzuFHFryL2l8QJNwYFYSaz5VgHzPfH7cNrl4jlEnFyjYHxa4WS
	 pHOzveoGRVvmkxy+x9nD7d8VKeZ5h66a/cIqu0W7V5lP5QEeuugbEXqIOTiZz0gYx8hK4
	 KO1H4R60oipjQJT2DR6qsSI7mYpsrO8j0E+3JLZY74fc66exBjp6LzE2AfkSAT4Zku77i
	 dtFxEQW1mOpMzF0dPIe8lx7uXYp9LHev+5FiS3A1kIdeRvBG0dBBzuQY2X48WiWWrVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
	b=JS1AS5O37a4T3AtSK3hBwLU8cI5i+K7C8t++5X1PgDZa/S1xk4y9iMUALegi/dlehrnr
	 DTrFD3SbdIKEfVGi7Gs8MjC3LFDH/RwTC5YB5abPKssyUL24oxe7EEVWfmjwriyVhzG1F
	 o6+k0Z/7zBH3ksrH8UeUFQyznxPi4F6mjsvQ6y+mXoanSS0xoCtb/txbUOKp0MeqJzKE1
	 4NGHbOxQSv+0amNTLL+wTbYWMSKg5xDc+b8OWWUp7kxTGjMswnCiNGiaL88ba0DRRk6TL
	 P2TgrmlIOX52OMGxgh4x/u3hfZKIuTvQQhnNgetX+n2EcKAlQXH19ILkN4v78O2xSWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXA5Vixe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EC1606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EC1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXA5Vixe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so13161290eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479665; x=1799084465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
        b=oXA5VixeQbUpe1vC79yZU0yRlJIDa1B+F7uPbOT7+8pRNE27q2hoLYS35UqXAAEi+8
         nLnU7hEUyZ5pnLboYAXL626hhOhhDqLZs37IAoRrOBXitQEdOe4RFOsALd9nEHzHK0sJ
         4bSl5oxj04ZgaOcLs+RYRV0Oj/Ral57Xx8bDeD3vHA9RoclvUK7Z2f3LDVEaf1dxbAFD
         YjV6kkR/rTMYoiexv/1SY4fTy4LA7vHF11nlXQ5RgyWqNY/wRXqa135vEJWaCgwcoP1L
         C39Vq6rxcIdP7IRcYTBEtHYnhrPlbZbGJK2uEnEgxa3hJgVY3Dknc8+2YeKaBbLKEkpk
         3//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479665; x=1799084465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
        b=PudGfaMEuUdNxcxpUxsSvJfVFTn7H+1XpXmlgIVhqG4t/dTgVOhqtH9nYH4HvaL9GL
         cJonNXIfNV2K6rEW6ctqWOnwatJfVLEvP7KtprPJFXFh1kxHg8RV6tIYjlnBVa2rz4JW
         0q8UtDIRNWXHIXa0RAzLapgPiGT8N9zV57AJbvozHiqGPyCsdnoDeyfWq4wwHjc6plfZ
         Xvr0Y5zt7JP6TnGs0BIZacojfwDSoAGzSnxfCUzjs8Vb/3rtboIwIFbq1TCnXrX3PVH9
         JDV2BZ3x0XeW1j67UQcsNbVkRw9A1KF0yBdrHwTmkq16EOR/5Aa0RqCOr82lcg78y0W3
         JnVA==
X-Gm-Message-State: AB4q+uE1of8YmHgzIRq/Bh3ZIjghc75zdDfI6ZbY82wLmYSJYilBZDcp
	ymqvi7MCn9dFOFQYqtPujRwJWgG7hx0koDlGIsxPIp6k7kE+pniVnaEun5sy7yEqpQ==
X-Gm-Gg: AZFdTZc4zJdahsXa9z1bIZbNRu7HqDyMUomZDUa4kot/Q9+VYSGrDUq6cz9Ge8B/+T/
	F5Rzn4xCMlEwJFsoIm7sBEg1VVMXT+WCyFGxZbV75UeH3X7+rf744jsEofPq0cgMe+MzekPvCFS
	mJHPLO+XS1u9TX3yjyFz3kuf0WOu7V5RuNPq+5Jf/Jad+ZMgBVjyKfHoTx6U1ehttZlcnhdeJus
	yz3oJ0qwbM46+C/5F2X4wwpFIv2gTWWpEzGFdFSN4cjg4vhm5tZuX0pyL14EXpfqVSra34ANLYn
	853XQkHjAh+8u55WUGo2Uv0xt92FGJKEtzyOqnTJnKx6xH6YJLrDgtHYO/adty5eN/ZXKeyVJGf
	2fuwzu/A7q4beJIfnuMXpSwWumauSYU0DNbr9ipRopai/Nxv9uwzGYPULXc9p2yq3A2ZDLEnutB
	LMIfown5z/n/UZlkLvt5XcbS9XcVG6Qn/laza9aQ523/Ra7U/bqvPrkDfUTt2Z1pAXaO4bvI3Ua
	i1UZ91d7VlbGZ3oLPZlWvB2inHnLhdv/HC2SEoh5PudhVeexURPdP1u48/yZB5yqZvjJ9ehwdiz
	Qt+a8fqGKE0zCOZ3y9aDUIEQR2Y/fJSA1joxUqJj6gYA1sebcLmAfhyL8WqRPWVxtPmFFYGs1g=
	=
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr28051274eec.0.1798479664664;
        Mon, 28 Dec 2026 09:41:04 -0800 (PST)
Received: from main-desktop ([101.12.93.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm46064867eec.27.2026.12.28.09.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:41:04 -0800 (PST)
From: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
Subject: Re: [PATCH wireless] wifi: mac80211: don't build A-MSDUs on slow-path frames
Date: Tue, 29 Dec 2026 01:40:03 +0800
Message-ID: <20261228174003.382559-1-kenny.kuo.fs@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <24f5c3762d49ba71b43e6ee45498f72b7228dabf.camel@sipsolutions.net>
References: <20261225082144.553604-1-kenny.kuo.fs@gmail.com> <24f5c3762d49ba71b43e6ee45498f72b7228dabf.camel@sipsolutions.net>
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

On Mon, 2026-12-28 at 17:31 +0100, Johannes Berg wrote:
> My whole TXQ rework fixes this bug and I'm not going to take such a
> long-standing issue through the wireless/stable channels myself. If you
> want it in stable eventually, you'll have to organise that yourself.

Thanks, understood. As far as I can tell from v3, building the A-MSDUs at
dequeue does fix it.

Once that is in mainline, I plan to send this small fix to stable, as the
equivalent of your change for the older kernels.

Jhong-Ken
