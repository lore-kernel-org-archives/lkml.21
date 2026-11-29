Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925087;
	b=despgvRUivTE85QvrcNHWwb3oERhhKxexsTA03ZJYmrM9bnNwPCI7hgMVA/J+UguPCl8
	 UdkuTW/ecrDgaFARR69vj8Y5Tl6eaBs+dYXC7rqMv22gb7Z7po7aCi5cmLtoSRVyZ+cZv
	 ABWOpSZWVCi4VdgPdhXt0O/xO0idZTFFgVTKAqRqChXOFZKozGQUxkIt2g1Nq6x8YYzZ/
	 tyFqT+KyzG78p8YwIJhriOIRpIYJD0mAmrHiVyS6AWzLOyD0/tTwljtio7ENLZJorksY4
	 nGe74d7+fDcDr+FmkB2Bfa0vV5oy5pv6oQFpLJxvCgVrT5Kx6pgsbppfutPbnz28F+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
	b=d5IPNFinZ/WzOed1y87V9koOXC9mW2rU77yRhGO/FUfNFYgeqBTpE85WJomrvtaR53Nu
	 ycYPpNAiyANRMA+wbNjTFd4g4iGEzKB0VjAQ9ls9Jnu3QpiRbQcy4W9mI74mb6hrSqbak
	 ZmpsdWxRwJeo10CgcWkKSz0kWPdBAxx1zS5suvfB6KLiEodyQJdYqk8PzhiOcjnsqIE99
	 3hgaxmw1qsCS8Gp6ZXmJ1qvnwbh/dNjsZwNDmaptCLndgyHhGSPoJydWJgeaHXJBC3Azt
	 nFlkzgTA2xT1+RsGbx3nYbbdv/NfwwBZwyAAwpLCW5FT5PZ68sBm8qekl/Kr1ZT/Tfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/9BNWkJ";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAE1606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAE1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/9BNWkJ
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d2f5f1e26so102001851cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925086; x=1796529886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
        b=u/9BNWkJiVMYISTvLIxpGHzrxdVd0Q+yYzsH5f26qbDKFaRsHe1tdK/fqW0qZC2JQt
         44UZLS1LIr730dIE4QbyC8x7aXz8mfQRtia8LJF6Np9u/fyKrVthFp5uuJVyRd4h7zk0
         mlQmVqhIa6KM100QUTS/QurmEQbP3Qp6/8zFT47Xlm3QmmiX7tjrIMnaohW4sOvduWW7
         7X2uFebkSwHoqlbhw/hR00gsSYWM90LzqAQsRFrzbfWiH8U2QnFWXzZ3DBiYlefllfEd
         XY4LVPNUp2ay4+y0gFsZ+8XWZFhPshOBmkWD6GBSoVTU11BvqiRp5c8cBZAGbfQ0VHv5
         GUfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925086; x=1796529886;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdGADLrZa7SPtJ/linVLlumVHlByOnewl0yu3xJQxKY=;
        b=JQlqbMUEG5ZBJ2nebeCmTWe1OYOF09neGU5XB1g8dF3gO2rCyqbxb0MYunzaHcFiFB
         3vwdcMgavITQf0PZf+ggZY1+wR0OEnz/FuvoHBqywCygsNgozltQDPT2dPbhcSc0yOwJ
         hqj4eTYrKhiGEsrVohB+SZn9Me43ojUsuq6juunIeqvFIf4OEZN2TNt6vlIsXSHywT3O
         tPq+B8EEPeLuBEmAI0T/nRdTJTEFuTMuy2hAJPrSqi1dqIsmDluG8RPNsKSFY/vYE3ub
         cTgQzoAHeIeln99+QB9sgHplewVFAg+cZKnFoSzlQ6usRSxf9jt/vPnTVBxMgNYnZqwi
         nDow==
X-Forwarded-Encrypted: i=1; AL+hErFo3J1CBZ/DSM7vO0OS1MUl13UO7fEmyqLeXeAcsoNJ7hEV8LmaN65PgbIbKW2u42D5MXRpcJaP9EbSGiM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b3M3z+L1yq1bN8oO5Sl0LSEZnNEWtZrdDfwMZbIQxAP0lHCaX
	eIGSZsSo+r2rSjU0iWm6Vc7EaG7L512kkqCwEZLimnGmXYTSm1YQVB9R
X-Gm-Gg: AZFdTZeXfrwhscRdBHEH9+b3CbZRXdaoY3SYl5mIb94ZR/d6fFijSS/2Mt+tHOTkR8o
	0p+c7EXEHxy6cs5T97vhwxUqjIEQaEs5spKsGwN7KSn3e9T2/HyLTCKETWgqy0nwPDcDDuLxgvp
	s3yYeWAka3wu6J0jWMZsdQhn1Do8uvflGQrcHG3VCaToRedMIOhpg7uPI0s0BtSbFa0fOz/1ntS
	LiFBRAmZO432xc7HEfvwYMX5kRJcH4TTqh7BnYA5ydcutJdx37H6G86h7h+g5ShWjskTRHGz2mI
	Z+vzaRYRf+NBpiKOLFqd4ZM0/6KdDxFzM7Bre0lZrO7D+NM0plIxIBlLqoJeZfYyM2OUmecA5ey
	Yxs5XjcEWjGpy/AdvS1wPXR+B4x0yM3oIL1Ml8YHnT2umoiaFa6p14ZBU/xHeXgCCsul30Mh+c1
	rG/urYfIyx/eoCkGM/eTCHZN3AW/+CakZsM+qKJLQbc6/kvtJTy0/J8cOsk8Ltesx7S3mgIbrLy
	8J/HbDYGPy736SHh4vfVswDU005+C0J2G5bsbdR/4eCtzZh5IL3xUJbhjv99otqkMkicITv4jAk
	ygPCX3K3kRcR/p0IFCf/YDX16bfKiqwgObBo7i0VoJQw9gqdScBEjhQwWNiZb5ThhtLUZKKB/kU
	st7Ut
X-Received: by 2002:ac8:5f50:0:b0:54f:783a:f8d2 with SMTP id d75a77b69052e-55d76aafd80mr567846611cf.62.1795925085686;
        Sat, 28 Nov 2026 20:04:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788506b0sm244175651cf.17.2026.11.28.20.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:04:45 -0800 (PST)
Date: Sun, 29 Nov 2026 07:04:43 +0300
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
Message-ID: <20261129040100.retract.37139-ndokutovich@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Sorry for the duplicate: this series was sent twice by mistake. The copy
that starts at <20261129040025.37113-1-ndokutovich@gmail.com> is the one to
look at; this thread is identical and can be ignored.
