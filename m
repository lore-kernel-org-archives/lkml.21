Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695483;
	b=WkcvIEbFRQkFRv0Eo2v9vmMbXTdIuAobQXrj+IOAn8fSQrf6b4xGwRo3kRA1q4I37CHT
	 jz7+h3SBOqTvA+78NYrEkI+K6Du/Y2jZHn+kLHQCCJNhfpix5ivzyVh32JQdG8ayQLXKb
	 2xgaDOFK3Dr5fG4LCatQRtQnsQRFU0/sTIznbA+wmhtf0Nwiyk9/HK69TBwVViYJCAF24
	 FFYZ67qCJgouTAGNVYKCb8IuT2aM9OE2bwEntzMdLjf/k73kfUTGJoa+nax1l+ZE60R4a
	 VTBqrN3K7oPnylxPwc8eytjW+QdjdQwTgYr+Y4u2GoPAUyUYxJlCMISB9YTCBdW1m3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Comparison:X-Evidence-File:Content-Transfer-Encoding;
	bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
	b=p/2CBJiCO2FxEX2OIywNIoqBylzreuAwwABW/m4uouPerShuLlEc1vWkl1kBS0Vrve3q
	 AnTtaZQ1FD6lVFQagASu8e2c78U3EGH5BeH3AmI3Wf79fzqkNi1gZFtTADSIPoBK+6sie
	 urxxMWGYBgXXLBoGWUiStKX+TbsgbxcX9wTGI+yP7x96f3dJo6r7UhTVDyicTNh9gFD4z
	 X4Rhe7dQra1ZjPrZJT0rrUVt4lBhA7Izh7IfBtGcM1JPjvp78uH/UjT6rpPSr1C8y3uIW
	 NLwXAx8Ete5kiZwWRpPfSNp0hiUZb4npTARGU3jV/w91jgUqGXxI4exOUMNsQ3jrWIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTSuKZT7;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D62606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTSuKZT7
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1495583a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695483; x=1798300283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
        b=oTSuKZT7C15qhNXwvar26isZsvAbC0ppXnKO/ZSxDJKNyhBcyCtTbswUqyxG/v037G
         ij4DOhLeG/zLFWrmIXxBT7lI7WwfzVFo7qZTW6yPsAmKjXjG4wvZYWK7IPB7bJ6Qvkat
         /3Hhnd2jDypfpXB0OPk5goBXEfLPeZ+Udj6VtXLKaOQLSdAYvtCktWSIm+vHdLbNlWaE
         +0OnWHIKGGKYHO6BlyacmMZfPgmicOs/R2w2OQvn4vgYNrcF5SFMbgCuEGMEWRPuEeML
         zHvXjJ0RiBLaNG2sc505jmA9uZI7wt9PCXrv2kQprFYk4HzjFtzczwzWuD/dWIuYDP/h
         ioFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695483; x=1798300283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
        b=e/da0I2jUTeIaOTOXKsvb0DCvU/Jy9hE6Qm1311D0gwwWgGA3hsbQM+xY7Gpl4QVU8
         2aHaU0SVhEWW5sBZqGbXVqnDSA/z4/M1d4I08+XvCIz9Itlwx7fNKcISbTQkpT7Cb0SO
         qpijxSHZ7zFXMmNchqnvKeLoSInEZUPJ8+Tzs4VjF2woQobm5o2TVSr7aKPNdC80QhrB
         2YuZKA6R4bglVceUQMnodtERc9lttlljt+e9sOOW6yPsdoP3nnrMph74K6A260pZLisl
         wa78sPBWIvZz5egDLBiZ+giFNffSe1T+8ZD6CjKW0pYLUK9vbywbax9jxyr4THuoBab1
         gsdA==
X-Forwarded-Encrypted: i=1; AL+hErGkpEi53FgsvW4E1l/MovmVWX4mWvdi0YiskLZQynmxTC7g+bPVs7BBW1jXKihZUw8dNQz3Cvq3Qa64AYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNcsQJ9rIE6ec41lIDpuTcMUxW7nbbmtbUpfCB2kI6ZWMg8vbQ
	indTEWYEqkxXjdVJt9ibZzNdeF/f58KophCpSvy7htOC9GwXciZj2cAP
X-Gm-Gg: AZFdTZdHyi94KdYaoXn1e/BuIojSd3M6c6bAIBP9qdhc6u4tPa4HxVRPm/HHmcZHZwD
	0kLNeel0LPXTIyoFONP3vneyAkkkZ+0xVlWmrTxK4XxqZHsv5+AZ7Nsa8YmdTEJubXWQwlOfQ7M
	Z8eNDUKu2Px4u7qEdd1d41EEnmleH/uOuIp+hMfqHH0m55m+cuPxIIf9s6VsDHcKFZm1vFoYmPn
	WJJYDlH3/dL5mGEz1lG3yxUhIe/EGvp0PXdpYiI2yOC7goGx1bGe7wBlH+LNQ2kVna6tlPdjhS5
	am49EDKm11D2vrNojHXhXX/9H9ntBJoOnn0/H8c+bJ+gzKSlvG8mPIl8OtU4dRZ6EVfr/CXkVLR
	6jkvg4RS95VpbgpPru8n7k3mf1r5TWZCSBoS0rdyXXHQx44oVg/3Vm9K99Q8mzoSxNoYWTvR7RX
	RQXkyI2Pcs/4CyyeU4QUV9JAFO+1O4+dj4vdL09fHGExu5F7YJZ80XgwTxXBOv1Y8qOCebMWkh9
	9CheYey91EujU0fx4Jnpf6z0subNMjcFj9PZK5Jex0qjdablj7ElcsLYsI8ztirIDLS8q3CcId8
	zWHgD/wtiyCdTznHMgkTH0CZRf4USP7O9SI7InmlTKlA3sZtEr1L/9KPB/CvhKe9NpoU0tOBjQ3
	w1ex0q0x/R1EotjyZDjr4OgrtMTOo
X-Received: by 2002:a17:90b:48c6:b0:3b9:a628:ac20 with SMTP id 98e67ed59e1d1-3b9b693663bmr1727526a91.35.1797695482794;
        Sat, 19 Dec 2026 07:51:22 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afba3asm4499260a91.6.2026.12.19.07.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:51:22 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	peterz@infradead.org,
	tim.c.chen@linux.intel.com,
	vincent.guittot@linaro.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev,
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Sat, 19 Dec 2026 23:51:13 +0800
Message-ID: <20261219155112.2897928-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayVhnDvtQ9_dt1LH@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <ayKY7iNsNdyvJZuC@vingu-cube> <ayKdfqM1CY_RKCeT@scheduler.schedules> <ayPjyQ4cCiAp3t5e@scheduler.schedules> <20261218034436.1221943-2-soolaugust@gmail.com> <ayVhnDvtQ9_dt1LH@scheduler.schedules>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Comparison: actual se->h_load.weight at unthrottle vs the equal-weight assumption (stale weight)
X-Evidence-File: analysis/v4_weight_stale_verified_20261219.md
Content-Transfer-Encoding: 8bit

On Sat, Dec 19, 2026 at 01:44:00AM +0300, Kayra Cizmeci wrote:
> So in any case, most of this is from the stale weight. And weights just
> can't be equal just after tg_unthrottle_up()'s limbo loop. So your tests
> were not on equal weight.

Get well soon.

You were right. I re-ran with trace_printk of se->h_load.weight at
unthrottle: nice 0/0/0 gives 1048576, 524288, 349525 (1, 1/2, 1/3); two
tasks give 1048576, 524288. place_entity inflates by that stale weight
(-489380 -> -734070 with weight=524288). My "equal weight" label was
wrong, and the final set can't match the snapshot even at equal nice.

Thanks for the correction.
