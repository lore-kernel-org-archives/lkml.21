Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867994;
	b=fCjD2OY18nJJAwWvtAGbYl93pQkHCfXstdrABitLroVMVWzmgRNl1GPoo2ylyz+v8kiz
	 2vw6r++J+XGfcwdLhqGuOECV9ZGhK6Qt9/ItqIRWdwiFeHnZ8PrmPQ+doWsAHjFGv+G83
	 vRtjUAlSXFSA6D1fG8p9Qwv7onedMIdoHA/qBrlEJoZdFjKonImnvm3KDZ1pnXi6dPypR
	 8C6AKn5yKLHB+AsTfUw6TkWFsuNennpl0uJwfKC7HYTYucfIbrCneoqphKQxFT0vLw/Hq
	 8mX2oGrWtWJjDgbRuuZZwSzWDEsbvBbbFH523gyfBD1OkemhldpkY1MON8CIcF7Jh4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
	b=nK6zm4S4GDJwi1egIWpWauqXUkrXk0vHAh9Wi2a/FMbYsoPhIaasiebLTWUM6v7E184w
	 EQfgHLAghB0Bw2HvOKsUP3hus+J855Eo/FPtj8/cX+3k79SgHEEsI9ADK/A/1jfri/vkV
	 81FVu8aAg1gTTfIySZlSE5/0HAD8uWvaXyPhrjXL3Npot3/ymBsD1N29qzCbzNucDdiJ4
	 NpS24phcyIXWn338GfgfgWRrJS3TK32X9JiIIEP1oyS6bKpuMwB8AyEDZDzdJVR9VuSYP
	 Pyykl08fUW4lmjIW2QhL60QQZqD8RQJSXg3OyrOZTc2BctdjsyAJAQ5Nd3phTbDUsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP5JbuSy;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEAE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAEAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP5JbuSy
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so363165a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867993; x=1797472793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
        b=XP5JbuSymmK3runMFMvNVCg0QpO8V3qH6xJ9ganylpLvuE/3gkCoAE7msOT3d0vGNW
         sDZHVP5krgs94Hh3m2vfUi2nQDNJFNu+ncRrv6GPqpHpAFlYN14lexnbXx2Tza4deXKQ
         i+3MGwxOFiymjRBxAZnW44sNT6hBoor4v8Fg/GK1sQ7pWB/Bkp04198V7ZPk4Qtrowt6
         m8MeP+7LUSg3yPhQivKOxVkD1OZoINTCC/zmD/9eZsGkaTtMMBwfolk/ajgL2tpW4U+M
         JPjEVe5Yj6tYBhZfT8a/E+Nh2Kfr1rsAgUHnEks9kT0VnOd6JSW4i7Nzp5RgPxO1J8tN
         2ggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867993; x=1797472793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
        b=ba9RjL7Frp3c3hGJAZAhyOKGMif7nwpOUwQ3MWR4Tt3oM6hpNYNCL8M9XZ1pWteVLc
         c8fU5JcbbaZKu7NezW4mmzjEE/zFoUVhOOBwBgmm3O6QY2rRYvPNuvQIGg1aqb4D+R1u
         r0D9nAOoHolXPaF5EGou07Lh5mkOyuYVy9BIfQEWaFU9AGFnJR4c3v86Wsl6ea4LHa1Y
         96lZ7C9h2nt8NubFTQqOZcKfMJHDR78ltmL1oPcgivXjKqD7oPj2BscUHktXZHPqiA09
         +S2u1IqG2FL291plJCIaXCuDrnEn0ZHWVAqoPW+SKky+gdS0d9z+a0+x8jTCfql/BKJz
         wpWA==
X-Forwarded-Encrypted: i=1; AL+hErH+XYTVsRfN23oyMDTfhY7jvyhf2oIive5hFfv33FukqcTio9AKoDUbBYA+l0d9S9qpQGvPBAPsCGnwAus=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBkj9HJk/Yy9qFynUTjFiKCoi5oSOrcBcNnIvZPR3rFmOlshlH
	IZ8QnwyyX/9fmUQ/A9WoyHCXQyjEzcre9ctaUZ7fNn+A2VdPVuxeaSNQ
X-Gm-Gg: AZFdTZdeJ+cgL17MBxBLxPdILu/13C8+5BbrXdGS8flEALXo0M2Q4iHVtowYEcGG7mU
	+U44DA4STYU3/raiBcZlLL2+OTCN5kCOFcY3uiiemFt43mQLqhwst6oV7FDRcW7ihjxHSSL1w0F
	03r6o7oSEGFdenvpiF74RFbCS95JFSXta7XWZL27O+qsDBJ/pQXwCAZHmGF0lzbVSjhr62sh4so
	QTbNAercU2Tt20oIRuG/zZDLrqx5lY3hMwTRK77618NofNbhhWgku4G4ZpM8li9BVMh9xhnzRI4
	n4B7jmO79fJjqTg7vyUl68+Kh5wa0pD24+sIbxGB3GqusnCuNwDW+1rTvssNpFVJ9cQOULswjII
	k2qtqSBubNC0OtoVBmsv7HgjZTkqFg+1rdPWo1fS/PiMuKD424U8K6M9ARTkQvvwZ7eGpq3WlSW
	WdJt3psmG/uopi8rj14GEkGzaPGv7oHeMdM4cHBNAa+hDPaE51fxZJZUXprrzRv60KEUPaIohQr
	EGL8Re2YkFyHBqAyCsnZfKxg9BLtOBi4eZqKUv5LxRuW3Cbpw0cgZhkDg6Z7QRm8JrPecxJCkIs
	WXwGd+IEzq/MZGurBp5fCUgGRd0D/lh7n4mZoZNrXDU4b7wd8WHRhID5xeKTQItzs50mBaofuEP
	TlPV8hMJtgiW4eg==
X-Received: by 2002:a17:90b:5744:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b86f8605e8mr4547919a91.66.1796867993201;
        Wed, 09 Dec 2026 17:59:53 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm1550575a91.3.2026.12.09.17.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:59:52 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Thu, 10 Dec 2026 09:59:46 +0800
Message-ID: <20261210015946.3091992-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axlgXxHq494C22-B@google.com>
References: <axlgXxHq494C22-B@google.com>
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

Hi Sergey,

Thanks for your quick reply!

It was not until Barry Song pointed out that emails from my 126 account were
consistently landing in spam folders that I realized this issue. Switching
to Gmail as the SMTP server finally did the trick -- glad it made it
through! :)

Those 20+ recovered emails were likely from when I was working on
"mTHP-friendly compression in zsmalloc and zram based on multi-pages",
which is currently still fighting with feedback from Sashiko...

> Hmm.  I see.
> So fixed timeout is not that bad.  We probably still can do something
> with the backoff, just need to think what.

From my stress test data, it looks like that. In real-world Android
workloads, we often see mixed scenarios: when memory is under low pressure
for long stretches, we probably do want the compaction work to stay backed
off to avoid unnecessary worker wakeups. When memory pressure spikes
suddenly, 5s might be also too slow to catch up with bursty fragmentation.

In the long run, we might still need a way to detect frequent zs_free()
activity or directly perceive the pool-wide fragmentation ratio at
zs_free() time, so we can wake up compaction in a much more targeted
manner. What do you think?

Thanks,
Nanzhe
