Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710530;
	b=RoiHq6gjYL/hxWUstPTJaOuO1mMKg7vx0qubcYAF7zvQJPzH3tOjmQMFZvUctxKc9kbV
	 GI6QrBZRMax5FmGct54JoFAWWNecwMZ2wEtfhT+NcMBnvwStIwASKEtgSGOCHwaqTaEa0
	 /Hbtdcnhm6mlx5v/XewH6GEDiQDMM3H3tU+oLM4GVCYQOtRCXsq/RfQ6zBdZdFJc21WTG
	 kOCmhb48EJordEiRycj/V2HhypoeyhFxmAvQ4MdqCJ3uaZJxpizdKDwN/DqjvV84cUv1G
	 jZmUdxF0R0NkH/mptoe5DqH2fMNROVPQddD52SESN1NjUrmYknLyMt503ky8CouS3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710530;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=39gs1NEUNPANVRcw6hFks2rbN+ZThR3sKpp77LmxHdo=;
	b=IJMN/w2XZAfDMn1P2pz9P5/sqB61nTmfljl7cK4Sc9eXfqnBpwiWfjcVL4MGE48jIK7G
	 0kL17KVcBtPrU3QTSN0bomC1toBIaOwLIxOzX/2FYALYapRTAjIKH/OZTsjIFygKrp/Jo
	 kfgK5+T62p8ueswMYEefcmpQZVODdXh+Nqlm6t4sBW1hA7og4jlaPKDLHTsDBBIsR5U2W
	 lNg24kZxzxw4cQSj/mDJVskN8BWPEvSUg7WvEctJuk1eiM9Gc3qDqkl6HA2nNSxcX1byP
	 7h9NIQuTUej9JhGzU0LfjppD5u1p9g0P967e/s6wOdyBDFSuBuXT74fKj7+BgAP1LDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495CC606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso1575950a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:15:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710529; x=1797315329;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=39gs1NEUNPANVRcw6hFks2rbN+ZThR3sKpp77LmxHdo=;
        b=2dqaRU8a8vdClUgqCpgLFNUZvmxD+F9g2uEMITOhHJKBUup4JBfO8Y/CYysXW56gD6
         esxNQp9x5DDPfS1UgSCuSyUYx2rlWeJG957mtWeQf/H0rOVtj1fXKdgSbOcbU+gQUz4O
         LzO8UuZO155nbBqM29ouYeZPRuvPjWNksuuqV+r+3+B+YaagT0qOsIXOD2aT23/MQkcI
         KhRT5wAY3LvWdy0YGE3CMHQZS3VaAsxHjrMccEaQ8NtEr89WEWr4xi2Au60mxHCt8WIb
         iiWdU26mT1NzaEBpIoWO6f60+Qpkms3QYSN1LBA/hUz8cFJXb4rs/MLb1UcKWQVWNZh+
         wwbA==
X-Forwarded-Encrypted: i=1; AL+hErHU9H3eo0AZTLtyv00HZFTu4eJwBwDw4qdQva2dnsQE4Wc0EMZz+q6nDDfDu+mHQvVNUnqByMUrKvq+hTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b8OzSz2358dXW0ZpopQRG4LHFiBD+u5c81OCiPvcXfRqK4mA4
	S4DP6qjXwaFwaA4rP/Bwi7mFCwz5fadYxXq5DBpWVAmMw0xdBTqlrZRP
X-Gm-Gg: AZFdTZe91i/Yd5sUPk9GBj8GvRoRpSBs1vxoD4f0TlnkBmUVqsJ7TGKC3aUqKvGLKgJ
	aLjgVY5uyJB+yY5o+i/df7QVMZOyV87dhZsWSK7JIb1egIzJeiXieQ2L5ur4QotLP++luCsNvQk
	v5bT2TD47R7tITM89iZDeC45/zXHQD4UZpTwdVi3fcoWPtW+AzYlJQlJ87CSoQDjD5rVs5IW9Cl
	5HRqX7/7NcMe5YL60r6lW5EKg83gX3AIt5xj46NWJvpH+gPDVRLXshGpDthhT1Ryb9LqNfytiMk
	SqkUVjFrcFfHBztUFzI0tWjAEswn+7RylLUzzPia1Gkc88b1E7itj9uUYVaTDLfUMvnA2BaFbS5
	nPGsPHbfUOGk7Ae3N2/iK68UvQi3w1/Qki4tj6otJcU7I/YDggQ+r8CR0MiwOukhzll7EkuJF48
	tYDghrFwnGSfldhoDDwRR5C1z6ShuffbFlhqnQysNcrwVswMyUCyxUhlTYfiOeOui+u/KrX1bdE
	Yg8vGo5Fv5gu4fhVV0JisRDzBDOGJtBBd07Z1jP3zIghCc3nVV5yrGB0NsymWQM64PRFvLF00Ax
	sXzs39dw09LAHp4CbKgBXm8aFg==
X-Received: by 2002:a05:6830:438b:b0:863:5d50:714a with SMTP id 46e09a7af769-863f89fb8d2mr12151871a34.13.1796710529124;
        Mon, 07 Dec 2026 22:15:29 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e67dbsm13037314a34.7.2026.12.07.22.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:15:28 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] remoteproc: elf_loader: Bound the program header table
Date: Tue,  8 Dec 2026 00:15:27 -0600
Message-ID: <20261208061527.1263920-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>
References: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bjorn, Mathieu,

Gentle ping on this patch. It still applies to rproc-next.

The recent fix 05966e0227b4 ("remoteproc: elf_loader: Fix overflow in
rproc_elf_load_segments()") checks each segment's data, but not the
program header table itself, so the e_phnum headers can still be read
past the end of the image.

Thanks,
Weidong
