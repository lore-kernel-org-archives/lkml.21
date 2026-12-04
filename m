Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353256;
	b=UeTWTBu7qnvA83qsNd2bmgZpYLWnJyML/ylMCbTTSGlmDR57d3oACnpc+gv6jiY7E4mc
	 xH/GGUI8phXkrmhiY8dqWyHcAoDrqDEC0ZuYTIw07yogrxzkJ4lhg5ZrPxN0KhG9FrAML
	 qpqTE37EqnNVqtbG7G7nGS3K1nmC1leR0w8RQT8wVmN7nDONolj8EbX7LdR8egFArT42t
	 2+jS7jqN2LR299+zCNQNar+fjzkneuLquy9U8JXvura+njodepxyxrH3odD8d4cqtUdlw
	 QAdM0zw2WM1i2UuVPbJCWLiDMdZQcvTnAjlzDwtgqtAXziJzSyncAKnY56ZQw0nWpbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
	b=AsPEvYNbVTbx5610sYoH1NCXhAzZcltieCTeKdSe4YMf+Bo0gdI+CMXgImr61O7Lx+a2
	 +GcPqsmawFc4ZYl1FajWjydtljYKad2Vd58BF5waNpxTnq1hkcUdAfPKfxYUxX2OHFNir
	 G+JN1a28ugLo5ii6uLaWgyzfqwsV8Kt41v0FOLZzklYpJtEDgTuoFpCli0Wch3PBJfeYO
	 UUATjTJ81MSIBu2qq8VmkDZFAnvFDex4StRDO9g/zTwNz20ZS3Rez1+ZuYctgkli5yoH9
	 2ck7XN2rHfT27+t3ITNEZ94mywOyUpQWlNPdmGAuE2T4ilJuFwI8hZgP/DbwnT/lk+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9ICTc5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C52E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C52E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9ICTc5y
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-71733a926edso28368eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:00:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796353255; cv=none;
        d=google.com; s=arc-20260327;
        b=s3a1RStGRcnDwQW+Uu/qvIOI7E6m+mcd2pfN+bn7FwR7gn3UhDwyls8gdEjq5sFtDP
         3mcVu4LEr+Wo7zZNMgv6N3at0tGK+r6g8INwf9yPcAgmBDUQfxoMI7tPkwD1gpKSJl5o
         3qPvIuaj75pNzril9cCUPUoRgLamrQ9SZ3+I2CbNrT0h2vvfZHT5vl4y8Zfrmli7pmEI
         uBvNnInnxJcXP+aRHnPQFjf3UpG9wwKYhISUgvAeBE3xlLqVb0I7agl9AobnmIrOJiic
         gKlCqsj9Aon1NrbHqZhX4fQ+cLx4Hli7xHgzsfFT57AyOoCiW1DDuAkGN0BJ58aDddpC
         dMtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
        fh=3JJAZrUxgTD2S+fRYhER4wGy/WKjd7OaiPqxTJ6t9LM=;
        b=C7qShu8PIn8eJvnT6Kpm6rJx+E4Q0PNojorzSSL0ltrkgZ7eLloTp3mR5WgiBjjBSJ
         guS0RHIJMQAmc1wHlX/gRGbeLXAZuXFkzyFclKv48hzv9PQYL69T23nDoISBfiyABXcM
         zW3WakEYY7k2ID9kwlCbKb37ouBh8HjArZKy5dRjHY9sqVFo7si0S0M2FgjpyHCM4ztP
         wamp7MmPTGfdnEpEykSjds9plUUy2662GO9Lt282Bjor2LWU9HRgMmn8Psj2cgJWy9Fd
         rprxCJbmsW+BJuelfLGdAS+Vq5mFWRGNHxW3zXlT529mzWz1mz+rbj7UjOEEdwMWpQje
         5NGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796353255; x=1796958055; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
        b=S9ICTc5ya2dX2FmEAFl6NzGJIUP2sfC+4DwEa7191MARWIBnh/f5l3ja60JE5TeGwD
         oJjX7yIiFEH+vckhMxLORHsiM3vrDzZnjXTcC26d34ejHgrydzKgWxmOaXprZ+GOSvP9
         67noitefmLHYck6NCPb57CIDDa8ybjyGLReB0rs7MwLegtEdXuT/E+0gzMhTXNpjmeRY
         S7n/CCxdON6JCXltnhzb9bg68RSoiKKWkx/NkaX+LKXN/Z2/lq4uisNutfyWu6nYvD1e
         EMPed5LcF7vZLRTjI6WMGk24cpqd39o+EH8IkXKoMsRm74r1yWXw+BG8+kiBnCt43TSA
         HWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796353255; x=1796958055;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
        b=JgwKcDN0d2M/sh92rzo4PR8rQaomarLv4uCHqXjcqazCi8ANF1+PS8vT6/WBG3FTQ0
         bO2TnhRmy/riFE/rSXgytKvZxbJj0OznTsy/NHECuzzq2ksLD/rpwnbFpBJx6RPhzmZg
         sjFWAn60L1BRNPaWrI7HcD2/ZPYq4ckR7IdL1veHNF+oRmAm7tTE0wDZ1z7wWyUB+A+a
         gH7/4tUi8NnvC+3qziWvmcsknePC3GVuqDrvpgMAepVDKOroSGFev6H0AvmiaAjmXGPt
         o9zBot605kf9wR17m7z5iFiq6GJJOMhlAa8mJF99OfV5FONDjBKj9dHdQBmSxdkkipTm
         Ye9g==
X-Forwarded-Encrypted: i=1; AL+hErH+RF4r46/amjIIPlgiSgTzmNMSvsjDNruB8zDYyGuvUWlB8mLymwAA2w6F687PgN6Xo5eMuuJ4q5tYsM4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rsOk9BWJEUVdBvkQ7/UERpQYtNOfkzcjS6Abc62tq75OU4rim
	Kn9r23E1exTwAbmdLHRcnP4GQ3FysruZYpsrFML0LEv+JUouaa209wrW7UHG3gvSfx5GsNrQbG9
	P01gvK5opAXjMWgtv+9X5bztpqe/3mPr7/ib56ro=
X-Gm-Gg: AZFdTZeYM43qB4LNpWMrtIInpR0gte8xHDYE+Wu668scDCLHTzN5F7ymJMZ9NQaGH2t
	NgBOld/o4lPbWmFvHrNTROyLuRRMwVtH+DOuoc14YLPmQInzrlERqoMegLiOxcY/Q87cEn3my7p
	xxrSec+ybC34BhrGc8zTozh9JXGB9Y3NUbzdEZyyAYmXSMFnMOZQnp7wQ2nZGDk4OvUsWYZGbBG
	g2Gw0JkNYHrTXFxiQ41X7wTNYfpuDCa5lEVyu2I6fyT/GptD8NhsuYwc/QiXUtxSlVoBHIRY/lH
	xq6EvRbWYiwYLgLC9KeFm39rQV5rc1autgq41n3Lk6xOCTbdfHjfffY7lJBTRRWLlQfnSya8Vp4
	f3Hp9dqnOnFasflNO/40gvU2fClm54bKK8mAVvPnGSfzKmzPbc0Z3sEjv1Si66fW8ubboQp6dYp
	rq3AyBKtmXfPvo05duiKmdX63AuulLb90t7N1XN892fgkmMRLEzhvD
X-Received: by 2002:a05:6820:3391:10b0:71a:f754:a23a with SMTP id
 006d021491bc7-71bf21b4121mr422034eaf.60.1796353255157; Thu, 03 Dec 2026
 19:00:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119130814.79404-1-dennylin0707@gmail.com>
In-Reply-To: <20261119130814.79404-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 19:00:43 -0800
X-Gm-Features: Aa3M54o-JCaWWaQnWdZLrfqiLxoZB7cYAoQgtFpc2Gn_ZcTa785tf8EBi0Do-Fg
Message-ID: <CAGEkeHfJcDmy=2v5KFL7Qd9HVOu5ZgRJ=uXYi0U8kV7SjjNQBQ@mail.gmail.com>
Subject: Re: [PATCH] f2fs: reject immutable and append-only files in secure trim
To: jaegeuk@kernel.org, chao@kernel.org
Cc: daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jaegeuk, Chao,

Gentle ping on this patch. Please let me know if anything needs to change.

Thanks,
Hungyu
