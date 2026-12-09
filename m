Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786531;
	b=nemGrRYR0kg3mrJs7ooeTDRfNJbQcf6VvlXFoMaoE3xBplkDjEUIj/6zKMskqWo+Kw7o
	 oVDzyfibXhYzFSbSKBI810as7cjcNR9wGLDvMcBpdm0vHg4HoFJzC1dW/CV+Wr6GPod4w
	 WlXiebLcFv2FHS0e9udB8MhX6DBnb5LZy3TBrD0/UJOF7d7yu/6DciF5YyPTMWMTRj97L
	 fvO49wpciKrJRchMOORfv5KUC758HTYzeeBYkdg0iu3CXlPe2Znu5MK1Ffq0GFEBZEdLm
	 Im+BtqK15+Lam+oDiED3AXugybBAICC5kAp/nG8sitnaCIKeIjKRp4tqpEAiuFZU1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
	b=0/wqT+HtxkSzCavM1+uHOmdodJ9g2d1Wx7BEGoosEKEYNW0vl1EwetzccJBfmC7unoxu
	 xEox+SZ6IYsTx4+BGgD9QE7ekDSOezkx4UAdhi2rCCodTfj1bkz+z84S0wccGq9H0Lv4K
	 9otnC1HUaOnFZ8yIqDYd5pcfYQ78tfGEaabz6sXYlpYNIZoH8Kh7a26KtWKcF0bvj8wbK
	 ZqO1FtIeXMdpB4HKsHB+w57ssHAjR1HkNQxzOqjc7+z+z1oak25C5eXFHYELTexGmh2XC
	 1oHAqE0SlVcbeKSrE8Vidn5UQdFtFfZC9eNRuMXQDMoBaPkcVysUbulBKGJPKV/Ryiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BAA606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BAA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso916541eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786530; x=1797391330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=GYS7Tf8cK8/eINTXBgzkUZJ7erQmWWK44O2VTzyApXQ8ThY30DFRqJuNEfHeSu9aAM
         QsFtw97abUrft+67wyKSWHcQlckSGGXgwLPGihcTzoqVgHg+/WBnZgTcCrHBa5C9aKSb
         uu/uHEyl0tKL5XWYf1GewHsGyDI7PFqkBTgmfuoRZ13bMVPaD5iwgSmtaf7r5++5qca5
         MxpK6mKBjK8FUc+4kt5AlMp4pVUBs7cl5gno3NobDXf0zewh/oh7jEaj5RfnVTEFPUPx
         RH6Lclt6LI9BHNfanWtyq+dC2mb/4krTr/1qydlnuuCE7cphvmmwwpE5N1ZjwBAqwLtM
         yG5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786530; x=1797391330;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=U3yB+TdwwMygyfSKS59xpF7Jf8wisgJjmcxbSe5dB7YODiUk1+vQMPO18or1iyo0t+
         QP35tPYuPotPOdpl6Ejq6BtgF5obev3eZz8D3VHOUtRITS0JdBug/UM7umFZfpk82V/i
         mF4k01C2GWKR6yVhYTBntmK83KhFZrEfbtHN0G6hu1+NSqcCWiGs83XyJJPZ2VX6Eh8w
         BsyvDTTMwsWMgNtclBIpZ+mzIHdVIieDbDS0OaEVAROFADw68KeH94qhK38QVr9SmrTm
         vwZngPR2B33BLsi6doGl+CdFLXOXswBMr7QyQG8oevcVnX77Hams/2oQwviIrnIcmURo
         0wdQ==
X-Forwarded-Encrypted: i=1; AL+hErGrKukdbwumIX3DFjybJK69uZnmVwuFyDQUbulp/1SrIvcHo1lauKRg+GhwwMD80OcY0Ib3uFJ4i4p7fgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGglqJYWIYL/jEwL6pXIasj6FzW++JSAnduPSS/BB4q7cj9R6tD
	0x/Bo09R8kwWC6ysEAnqwTmqhjSvkgdFAM8mA0y8pviRUZSHy2Y7xk6FrlieXmYISEE=
X-Gm-Gg: AZFdTZdH1bJ/bLaA0d+VGa2aES4f7cHT3uDUjUj/nwAyR/fQKBY6KtD2NYrFOIfuXJj
	m4CVcVrzjP5m7CmobqDD1q3ad7uO1FLc5UXpsmeK+wAL0AWH5nrFlcG3dAqFsWsZK/wyMHJa3OO
	d1295Fv5Mq2/e8ermRuOhMYQHBzJO0xgXtHGeSNXWDznV/1QqkVWK7IiPbx348KCcIJak2/w8EF
	mrcPA5pJI5bchjt1kQvSjymYDeYQi7nHhvQxYoPdScpPiOIO8O6y8MKsAF4L8PdvhZvkPIoDHLU
	WIVEfHDa6Z0d4pcehL126nnn5SOj/1Q4mngJCXT/w60OYQzpwkuEbJWwN0tnUUX83kRneFZ+E++
	t7ivSZ9LP8o78N6aNT8W4S2nIvPjuxVZyQ8qQDt9AmIRE1G+3444Iz1eDfTeW4JfuounB8TSWtq
	4D2SUFcy2OfbA9VzoN7sGfIPlp1aBm9Rht5bm7+W0nTde3A8uzp71zMCDo11gUDn8plqCIXbusm
	9EeWVV2WaGheG962XTddvxV4HizfiqwjNrLvHG2oXbeKg0cMrdkhaf5ZgGg63DR7Vy/qDMY7Tnf
	l3q42YGVJBYX7URymTdcojfm2OBYU1vllxkYCYgTcK2kVI4hsO1w+MT8fz0D4DHfTF9nyB8Vatc
	yrnn3BRmnzr/jhHTDn2cnxS83THxJo5aN5hKNciTjUyoGbLalAzZagHmFt7K46CHvYAA6eQ==
X-Received: by 2002:a05:7300:ce85:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389bc6054aamr1065153eec.39.1796786530510;
        Tue, 08 Dec 2026 19:22:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
 josef@toxicpanda.com, bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
 skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
References: <20261120153939.81178-1-dennylin0707@gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
Message-Id: <179678652865.15559.13968532848838888069.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:08 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Fri, 20 Nov 2026 15:39:39 +0000, Hungyu Lin wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.
> 
> The attribute exists in every cgroup that has the io controller enabled
> and it is not hierarchical. A user that got a cgroup delegated owns the
> files of the child cgroups it creates there, so it can create a child
> cgroup, move into it and write "promote-to-rt" to its io.prio.class.
> Its requests are then issued with IOPRIO_CLASS_RT although ioprio_set()
> fails with -EPERM for the same task, and mq-deadline dispatches them
> before the best-effort requests of everybody else.
> 
> [...]

Applied, thanks!

[1/1] blk-ioprio: check capabilities before promoting a cgroup to RT
      commit: 141669fbd4f6ae7f6923c31e621d77ad5a3c760b

Best regards,
-- 
Jens Axboe



