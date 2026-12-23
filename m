Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024726;
	b=owij7Ajh+nx7aCXn+5QA9NgPLtVAnI4VKaBv4wc9NctixfYg7LNuCubFkHHb1eywTwtb
	 DPP+p6pubsUmqILV7pEdWdy7ZewoOAKx0eZJv+qAgfFSyzul8mDaqJLBz+WTaGtT4dujA
	 +wPp88yun84zVnKaD74TMIK2FHFjGFAM6GTdqbBOeJWD+oXLiTtKhToHTen9Up7xm0zea
	 8THMATypdkUGBpu14Y8b8UL5c7K+XHbpGfBtkl8HJIv4wUDEP3GxWV6DOa+E8dK6tyv2A
	 7y0bApOLxebY4YGfzlWm7IXXJqc19czRgwWwbs627u1jxGb8hz1mLvy961hRmB3uruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bvdyErM8PZ4c4G4iSBILve8rJKEWT5W6pU8twTv29mQ=;
	b=4Y90puk2DpLqPqevlecT+qfH7rKmTwogq2MjGw6SAQoGO5RM+eBl1xhXkzZTsFKXMb3g
	 /GGEX0ioB/1wLYBvm/qFy++Gxm9dt2iXAvWfNB4nAd+bPcNJ9fpBSols1ZYp2Jt2UcyHg
	 /el4Hvk+cWn8FP+KS2+Ip+1PdZiMJ7dSjzI4vQ8+P296fQUuJ4qeRb4dzv4HHBt5qN34T
	 jeT4+iM8fooszJ5iqr3G4a3VdkWRNVos7LpM5tklcegBpYUfqJuQ3BEmutGIqdfCkpCRS
	 FouMeXgsY7ygBIUpVAcVXJQhvfN4IvYodJP7V5lPANKwjlBWepS6nSK6f1YGXwgf1RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eeMfpi/y";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CD5606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeMfpi/y
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1280230a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024726; x=1798629526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvdyErM8PZ4c4G4iSBILve8rJKEWT5W6pU8twTv29mQ=;
        b=eeMfpi/yCMN/ZuJ0fv8RDsXY9pjKQwS8PvG4DCIVTg6gzAkwsjhRW2isPIiTQosclS
         0Eyj8j9/YaXx8UMyp3VYwYm78vRCJTvP3qMXUN+ocEk0crgu/CA+6damXTmY0Vne0pbB
         lm2dnsZThn4t+BJ2a84JT2iC+n+k5U9RGUoSCpWmKOaGDqiVzq+cr8U2JCVZS++bmUXw
         f6iCF4+KAFXFUYMKR4FazaF1Dlk6U9Bsn07SlNGdjC4+bAcjPwQ7OTx8GA4UFkvb9Ry8
         T1P/EJAS/YR54re6EB6A1P8c38gKTzSXo/7cTwap+SSvgtMQ3JJl6cpyUdXIV6IQRG+x
         MSXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024726; x=1798629526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvdyErM8PZ4c4G4iSBILve8rJKEWT5W6pU8twTv29mQ=;
        b=kuR8M7O0I2cLI/lIk+LL9T8/mqQ03u6aPMTPxJgkPo1n0VCGBufT470apE09+bLuRd
         6IighGLcNJq+Nx/vXnhO2Q1eBeMkK7wJKR+f0yFb2ryUy+Y/BAa9C5bkhiiE5U7YO1eF
         U9P6kc43GG7CKCDQpZxLaYR0sA9t9M69dduqibW773djMd7KPf5UfCR21Fvz72yRGEHU
         DSJx8YMifsVyzlVyFEQGGxVfbiuLDNF3yIhgpJP1UilnDmOOnhR70o8IS04EbAIag8nl
         EiUfjzvAoO1RMuIXvRcTCvbsKZ14UhnWlp37bRG23pETpdexuc2Poex733QXP5qoIOtO
         IOAA==
X-Forwarded-Encrypted: i=1; AL+hErG5kFv5rtLntVP6tvetPxK33u5gpqUdjJpTJ7QLklYcXrGFIHpZdhDyqacbsQHKHxW1k9jIlLJ0YHF5DHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbtqz+hMmrD4DzSLp84mGwL1yCCY/q5arY6AioZ20iB7aqiuNu
	cpC7PXgr7A3bGdF0Hv8uf405m1I/Qc0BRBiMMLLsVmptiksBwPNUJ15e
X-Gm-Gg: AZFdTZcbnCi9Yk2gcM5fw47G9PbQe4yPzrFKMv0MFmWrnUI0aA3RSRti23ifKYv/Dq9
	VcSwFck/WSkaeA3Vh4o/SruBn+eB6gTApQLGn+l+zKlHCR90yrrxyWPk0s5SS5c5TkqmI3UE0/I
	kS2ajcusFu2w56JCgWYx2PAcTzrm+i37jVD/LihvXSyRLNPwBZ1q21aCphnkSuIVmr0eiCOkz1A
	CxuRoSwICATdaAEIph5MYEKiRi9I20f/OWfYfqLOsY41+ozCYhJoBySysQ3uvl78glf2g2Z5h5x
	Fcp8+K7DaISoHaPeyRwRkrLLgzbhkYFoqeOdMCyD3GaZJEh52+Giyg1hptZF5iahAR6PxC5UQ6h
	vsWACoS8F6vna6Nd92D2Iikj8nOu8Rs5/kuin8Tojm8uO/22uI6WfS0d0+6HCJMg0uZ///KhF9s
	xOtHMrX/z/muN3X19cEXe1hBuoOrFLW6cNwkVtq2Y5hEPY2yXqmHtqUyIiAmy0Qayhw3fzo+SHU
	rePHfduhbjjRa4Q5fk0DoDT22UbtwUV3abTf04HPY/MyxyIiktXzXvJE+LOR3AU8gAvx9hVmMAg
	r9uGU51MHyEvHqQkAekz9/nxSJ50LjZ6S85+VekCEz23fXeuXGftZGdyGMHD81NJNzU8b2mjwtp
	Ah22ofAXf6nZTOwVtregKXaOj+ecnyouR4qvAw9txG+bxAK4yUmVYAg79qiZuGjHxO0TvMCWp47
	jFuQJfQGrFGyh7hm1wOaS/eA8A2Mg+7A88YpQ=
X-Received: by 2002:a05:6a20:7f92:b0:423:eb8c:fd37 with SMTP id adf61e73a8af0-430e04d5b36mr5155094637.59.1798024725745;
        Wed, 23 Dec 2026 03:18:45 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm11599793a12.19.2026.12.23.03.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:18:45 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: jack@suse.cz
Cc: jack@suse.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] udf: don't let a stale metadata buffer overwrite expanded file data
Date: Wed, 23 Dec 2026 19:18:41 +0800
Message-ID: <20261223111841.2524892-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <do3w2kv2vbyhbwivuenxawlkqxzzuqpy3awd4b7ameimenuo5k@6zasrnoiii2y>
References: <20260926023512.3035718-1-matthias.goergens@gmail.com> <do3w2kv2vbyhbwivuenxawlkqxzzuqpy3awd4b7ameimenuo5k@6zasrnoiii2y>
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

Hi Jan,

It looks like this fix never went to Linus. I can't find it in mainline
(204d9a62039b), in your for_linus or for_next branches, or in linux-next
(20261221).

The bug is still there. On 204d9a62039b my reproducer corrupts the files
in 100 of 100 runs, and in none with the patch, which still applies
cleanly. Could you pick it up?

7.3 and 7.4 have been released with the bug since then, and 62333e480d12
was also backported to 7.2.6 and 6.18.52, so I think the Cc: stable is
needed after all.

Matthias
