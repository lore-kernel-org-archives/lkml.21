Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417831;
	b=c8tn2dTSvfRE776Me6+Cy9SIeeaAAAhAZJJbDz5m8IOMEKyS2t4LVH4u1Rnjp0BfVyZX
	 9nD5sX9Lwk/MtcQXJuRhQs8/nCOyQf6dkaPpvZdOBetoymdny/Vq0hNPoTT0KXVlHdJMT
	 +eUuO+rBqKP/nFmmPbFob6eMXfZajpm5xE5lG/uJFirCj326KvE5CmIonM+WusIry+hZ3
	 o2z2a5F2F9mvxXmYrftubPN5DXKO2RO3QgAKTjqaT7eoPQCnk506li0JHu/dDd7zHsQCB
	 WZAlb5wF5lE8ast+AmLK9G9WpFJRs+R6yQFIbzWdGcVSlVWqr7WiJluQBRNjVpUnC5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
	b=GzdGbKamrKa+SRvmrb+vuM1xsr4YvMDHUaJ7J8+S3IO+w3lYX3VKvZo4O3SPKUGCdoVi
	 RKk8TgU8JPm1O0A8F3/+pRTmIhKBKPd29CmqfeD9WewkjbTKgvwMyI9jEdHqI2ilvGbIm
	 ZKWlqsXVtqrJ7nsAyPDpLV5fqRJLk7JY2pIXC7P5D+heZAVOjS/S5fHSBKYAqrzZdZ370
	 Cl+m7odFbpd1pO9GTjb9FgVzmXlWwBJDkUoi4DWMsJmje8s4Wz3S2jcPkhkZ7eCGkMftt
	 /4sdRY8zjqYvd8sk8ImVNmFzwGWneyO0Fat9fDSJI8rYaERkciHAnFAf5mh/xl91nLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPyajVU0;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C47606A686
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C47606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPyajVU0
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so1308217a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417831; x=1798022631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
        b=mPyajVU0mKMUE4PY0qI3DK57n4VLXDCn41dMiLTozrljQVjUBMJLzbQNyNdmspKixu
         3fWZBQLCyrnho0zAnLfmPAqVoe0Lutar1WG3Cv/3yg+7f7ClDjZLtSpVVyo2JT4e7LxK
         ozWT8BGN8VBojVutKmnJcNKFMPI0x9Jdwg2t9Nj3hqUM/1it4ySSdKQBbsXY8SKO+x9R
         ErTA7VRzRGLC14znqdg166VAQre3bbhBoji8zT7Xe6o2tcVTk3oD5B11qWy51BCQXvTg
         T6vo7eq8/Xs1qjsSW6Xgj4hZ6Y6N4orMZrfNFV63tDiqIdt3S501DopNJoUwySAlC3CV
         uUWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417831; x=1798022631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
        b=BpcUCkVARJlzpu5nyd+Ldf4LzQW6B5cjfiRLSM0spnbJpLm8J64qClG0Dk9YewDtO1
         bkF6yWLxo2OzEXE0tHkv4IVX/Ucy3/ZFtspWfNgV9RyrHjhTN0jJjESHroKUI8dLuP/F
         DjVxIsRc1y0Zi3rk2Q78f6KxsDVC/rVqBMHFF5yXAb8jiyz9Sn/iluBolJ+TVtZzKApo
         Mb+ZdjM10VAi/qlv9B+pcpu0/bdx1JMgmeozHA2SkSK9VUYigMvqyAl9WLyecjPmPnGs
         qnJpUasxd7aZz3gLVDih+Cqv6W8WnpSdzosj6zDSYj3E+8L+7yocl8+CjAJ8h3NxczXU
         Z04g==
X-Forwarded-Encrypted: i=1; AL+hErHffnziNV6IZPlXa8XtjmEcjjMAfDXqwwPyTdIsF1TjyeJJ6/17ZBR8jFlW57/ZFKTSLHVnGDKCpq2uQCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQUCrX0BubCsOlVYLVTwidiIEC8LQmiqL829HYUn12sMEttHmq
	AfPa1guyLd7Cbu+/uR0h36t3lXGSPeJKZNIJJcBuW6UApPWCAYqCb1ZDTJAiqDcLT+A=
X-Gm-Gg: AZFdTZd1HCJ2G5akpBohawN6LoWb7tuZXZDSdnFJOyx+f8mpgfh72ALIkuvQTLdThFM
	B4FiYgw+qGc+KFFBYu9VZ9PfUCK/e5UucFDm5PaG5/ZAqCHgTTuE/bZBiq2+Vo4LtWTD9Ns5/dV
	zCWKhyg/81Zhll1Inmynk2VkIdt026PxDQYkM2obR6k59RNKz0F2xvrP2iYkfgRRf9NZL9/2RAi
	IrV9U2yEM/5EMXuJGiOSRUxVHqemvaNDUDLqcI5Fmm3lSTxPRdaUzp0ncMPy0KwfkNZonZhThZa
	KzWRYtqnYqgLJz1SzPwli4UQfR8Vyh+mhPLc1bCmRTlTct7phlDUlZ4ur2dqo8YGt/79jfLQ87A
	DIUuAiFCW9dZKEtFHHkZhlxxknzP+MMJ5HmspQzgM5/Kx1Y2UCAdTohI/WwMdx7w66f2zEZ8+yy
	/MieYpOz2pbwBz94cDTmn+Yb45gKrzpUlT9hqKFPefGAS+MgWUM1T7mytxs9+kZXbOXzznuSUPY
	o7fa6M/dUukVgwFLd7ujwNJG9wP2yPLQePUE2Xk01O6hp7fJhjI2lnh7j3HF+tEdFOxuhTgK9+5
	qYwVsPb815LVu6NLP02x5jkdrOSFqwS0al/POx3q
X-Received: by 2002:a17:903:190:b0:2f5:317:1619 with SMTP id d9443c01a7336-2f52126a2b1mr16981995ad.44.1797417830275;
        Wed, 16 Dec 2026 02:43:50 -0800 (PST)
Received: from iris.. ([39.183.161.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e5bsm44058245ad.15.2026.12.16.02.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:43:49 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH can] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Wed, 16 Dec 2026 18:43:22 +0800
Message-Id: <20261216104322.3325478-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179734360494.3133.6938330863832771018@kernel.org>
References: <179734360494.3133.6938330863832771018@kernel.org>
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

Agreed, thank you for the review.

__dev_open() runs ndo_open() before dev_activate() and __dev_close_many()
deactivates qdiscs before ndo_stop(), so this fixes the lockdep IRQ lock
inversion warning rather than a reachable same-CPU deadlock during
open/close. I will update the commit message, remove the inaccurate
"before netif_stop_queue()" wording, drop Cc: stable, and send v2.

pw-bot: cr
