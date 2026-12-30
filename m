Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670988;
	b=p0pxdZSU3BjIR/0BqhZPOa0q21x861zlTbr7m5tbVWWeLzHKCKxUvyiuKUtstiZ5+DiY
	 PfUTUkROmHS88BMT/uuQ660zsN7DSKHgcOSW0uScNaKjcZgV2HDnbcnXT/Dz4rNU4xBIO
	 3H0LT7oU7Vsf/o/4XESxlr6EdLycSpw8GqvSCjM0vDzMENNsw5r1JYPkLw69BhrvvCQl2
	 UY1+ai0HkW68GERr9y5gSzYtMlF7bBna2HrZiKSr6knQNgYjLwOTuMBPtTgIpZawlKXME
	 qokkKjPHvWzKn0o+SplXvfaLXETcZWnhQ5lV1xMrxUVrthG6l+4T7T7EYFcb5bmsMng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
	b=W3L//lXuNwQE2X0KC0DrwkEvlaSHszcny6nwsUOiqoDkbqefdNzPENHJIXZtbTfCgY8M
	 m92Okr5078ooRIhaWgjGqTs6sKjurkQpy0Ofk2Z9m+1DYjECz+YnR5CCFeeJa1ERTq2jw
	 IwqLsvjx+xAdvwjRDTj0bKqmw2L6qjMY8f0iY+x954duPI4lWZAY7iCwW4AEnLU5C+NN5
	 YFNH8RU3kSMUONkLDnNePlwE9lxm4PQvKLga31GGDvuM7bWLAAKRr72hgwqJvbf4kx3rt
	 jPZs93P0pRiXiKRGc4oY7U8lNYIRQo/onMbcPgqbJNVgwwAWD0U+7gYu8iHlQuQ9s+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWUERqcF;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A751F606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A751F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWUERqcF
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8688eee9e57so32311a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670986; x=1799275786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
        b=hWUERqcFgHqljHJKBMYDt4zzeiMqv6upzy5ZyYjMHwCzAlgsOA+uaahjnyobjKkjLj
         zwAf7u50kQouQ7WTQYOcoj9EDxRQqfpznlO8QSSAQ7VMfU3iq8okkFw5/DAy13ve4x5J
         4AgJXuaXTEkTNv8/O3siTkc1xpSoLdvo549GtBhFyiJbZRYn68lnTQ4wh4YeKcNwkCIG
         egoll2dOmGhBE7swF/xXFnuyV7fcnstw2nNKyGhxldZ1kn7M9arHUsCZ4xAKtxOPbaAS
         55GWGxAR69/LqE3zt37nfAFN68w1S4g5ey/x1UTiMtfvtDw/VEsqCwUVI9bZW/KBy1n7
         VOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670986; x=1799275786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
        b=C8vLOWsGQsMlvn/rH2JXeOlsfmo8twDkEqyRsclpkvyFvVVOIMEwI4MPsGTDNmtZvI
         toK6E3a0wCFKaay56VpUFeYzZOjWos3Rm1Nbb4Ewg1yb15KfDztF/JEd1Au+nQh8yTL+
         tU9O1teQ7l2ojq0SEbaxDY+ub2ND8U5RkyEPaiRZLBNjyAr9yIVPg528dO8XKwkeDBkf
         uewuHUc0w/jDe4lZG4XPIo97tEm4/nTE9zQvKJ81LkqArAk8o74cRxxY1q8qwKrdPW62
         E7r6aqi/syw88ejlGnmcldSiDk71M4a6jRIRlhsAMeGKvCv/e1JKYWvQFn7cyWqnV90l
         2UOQ==
X-Forwarded-Encrypted: i=1; AL+hErH68saLLxgURpdVb92jznpfVwFkFBxbZ3fIMJwraw3TyiW86pKJmnJHxjw1P7M1ffiaNhaZLH9Y1k4sERs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDFpSDXVjGV0I7d7aqDXj6bTTJ2NwdjFKXsPPwkcYSRj0YNRWL
	kQnSg5u6U4E2jvZgK1OGgf3MQStf0xTk0xtaLZrE+pkFivprJtO8LGDT
X-Gm-Gg: AZFdTZdlce22LzrAc8wK7yr+2LZ17DQehC6InY28dLwpiA5/R5UuWx89JEWugggwgNF
	/hwlr6lIKontgcz5HZxc8IugbKZfB+iH0Rl0k+KfOYgrvb0R1WpRxLLv4ZNVhGIaXIadMXkj3nG
	N3GrnB9WKqPo7NDa5eIDyNHeyO/t0kD8v3mYzTA2ycOO6WZzundUzng3ABOecSOFZ7wK/umr4YL
	wBkNIEL6QPwzGpoc3hYiwXe66+gZc1HOucLyqeE6iZO9JAHsp2SUzTXpGERGXACSLc1Q7Ibuuzk
	GC9dvVnbBfPIVnazRCJlwN0Hotv3jPEnjprEISLdNEE8UPsmeD14hR/dLsKdAbNR4rOO8KrLvtn
	GklthsNhKLdLPNUvDXuTEQM29hu5oRCvIJBhm/kvt8VNPOpizkdBhY2Oio33qNqJ0fLocqRuS84
	eJap/l/MF6PLpJA/0fwYb2rpRg5VI8gp8WE9gY+P1tS5a1a9aGaxp0eC8y80AYCiQydIkjnPBGJ
	qGHtdZ/MPu2F00QNs/BMtVNCOqaBDSdSH5+G/HVbdUbSTo9jN5I15rTCrUuNMOxOJRLA7M/aWiD
	36kMmbWXnCk+G15ip6D9OQA+8Izp7jc/+KuLSHwpcljOT7w6IZ/r5zdPvXFmO+BpZmKuEeGxkuj
	hXADzAWFh/sav15paMIY6Lx6tyP8iqzbiivkw2YMFopQFCGkL1esswcs+Y5f5kd1tgi5lwNXX8/
	q2F+9txPAxt4mV9F6k5UyMfIkAYA==
X-Received: by 2002:a05:6830:3146:b0:868:67a5:36e8 with SMTP id 46e09a7af769-86867a5388amr11477690a34.22.1798670986560;
        Wed, 30 Dec 2026 14:49:46 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-868896c6d8esm1102130a34.20.2026.12.30.14.49.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:49:45 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Chinmay Singhania <chinmay.singhania@gmail.com>
Subject: Re: [PATCH v4] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Wed, 30 Dec 2026 17:49:43 -0500
Message-ID: <20261230224943.24900-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215152210.31489-1-chinmay.singhania@gmail.com>
References: <20261215152210.31489-1-chinmay.singhania@gmail.com>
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

Hi Oliver, Greg,

Gentle ping on v4 now that the holidays are wrapping up -- this drops
the EVENT_TTY_WAKEUP check in acm_suspend() as requested on v3.

Thanks,
Chinmay
