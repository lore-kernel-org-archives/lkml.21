Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786528;
	b=FKG2QY4PbmQdvLMZ7FDxmWOnHr+AaeHnRIUn279QHVPPXT9ll9IUT+0irm1PI94e93L9
	 5ynhEgnrMp194BTj1Q8FwSO0qdxQWr9gSVWQpKifGsMeMNzbPoj5MElFgXgiI2X7Rc4Y5
	 vWYkc7BNDZ9PvraApOPRDJe2tJvnmrXFGBkmPF9yBnMjTdKkyuxj958spfCK2OJ6z1R4R
	 Kf41qb0pUmvZZtrPaPV4Ga6Vw9C+RwGgB4ZhZXUjfal+oYaBVW5hyOrgxCYavR/OrX9H8
	 n4X+qdCGSHtvL43wI7tFX5pfqUkBVJ6wnFvcHGTSkzOOvn2yNKXXZUfpoWgvx46XoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
	b=KAwPHvIOziKeu2ywelJdXPhCi19qG/ogpIZAkE7ZKRmsBjek833TTfSWeZUzVeJsSJU8
	 NGdt+xd37uJueuvrtEEHvxzBCIjjIO3HdivjOxUQmG8gbRW6ayAiPRcStCCwGUbWN1mWh
	 ErW9SLeeWdM6wVhe1za7jFSTFVeOPFryBOnRcSUz+czr3fq6trgEO/YYDk1T4zErY2nBQ
	 Tzhm+c08UW/cFIL7uszFGYMkUvDmH2G0N7CLbt7zET0LKd+SQCy1fGeHZUQPREKEHt7EM
	 tmBSS6iM9mcyaeXFbHJkO9T5LSo1YW1sxi02QeMOYQoRjtpOQmWnW5Hdo/9KG/IyDag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q6er04hq;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDD4606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q6er04hq
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso1100337c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786527; x=1797391327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
        b=q6er04hqJXxIvM6t3fl/1CYyb68UBkBGeVXoJcajDVHx9g/F7WGMFrD4WjMPtV82pt
         Sh2umQHZUD4GrHdwxO5d2LCCAtEOkbxGf9ux/uJa5XnEIz9iGjV9/QsD2V2Yuxs7Db2P
         T2Q+LdpjaAV75xWqrHyAXaIStbsCe1pi7BcVI7U8FZaxXdwUdWYWNJF3t2Z0CruU3zRM
         62EsDz+2e7yap3/WgnVO0mTsd3an4KUkhncEcpxrTXPvCjgJN9wRcee22f/vgK0YzNMa
         3BQ4vpjOWaIIJsIBnlMoOHYbYM+bnfwQFvHl98pJP5yQTNZZxDsSKm3/Bz35FImG57cn
         uUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786527; x=1797391327;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
        b=BWsb4mhIX98ETlNjhdms40t0t9bRbCQ4i0TkCSzV/PKjafLSXf4qUVzluywGb6wWR0
         tlfKmBCibz5/ScIJTbxNR7SWBhFhr/Xf9HYMry9n0oZAgBKLk3GSovb+1fT20qR3KEY4
         5kU2bES0kUIo5n+v4gwqCjdHepI8Ve6SOQo5DDRmcjCgRPsfApb/ht9OlRzIZ/fg4T0D
         kZ4x9RLPuv/rabBLWtWrfywGKGKml8gfdPoq+uGb/66loSyrxGnSqYfVXLc2IGji789F
         uwWFGE5BX2OiXuQhaEXzJd6WYIZtWqXYSN5JqiaSzPA1h+GrQ7SZSoSFc8+MaUqMGmDl
         NKrg==
X-Forwarded-Encrypted: i=1; AL+hErF2iolxKLqKDj3yFN+/a5FFz6+SVVjaoKAsnRa1OSB1Qy7DEF/GBJSQq5anSai8JWrpbstsBylShn17aQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkBCNJRHPvMWbBdv0NgALu7Ww3c31H8+W1olbBuRVt/CSIzBEt
	7rQeuEk7JVeZWZ+Bd09JmScVq1syZscpW19RRqVXc2j8QkLO728ggFEZ6mEElLu27+4=
X-Gm-Gg: AZFdTZeU0pN0AJCvyMfQRg7LxiYELqCoNbHhx3kWWI+fFIMWRsjvfiKFYQ/W6EANULs
	wskv+Sh2vsmprgzfLJc0SjB6T580SDWVbR5C6s42QiNgwGLscpCweel11l3OTsrZEAs+kHyqUgP
	HPNwHULi5OCxC8dW5J1zw2gek5ELmRmFCYwuPjoWGQnik3mzoVM9nyZY2X1i5qvTQpbQj0TMH01
	VdMFYvv3SX/sLz203eCrHdXjNrJw4omUkhgg3oUGlCM9lu7Uqe2f+j9TuL5Wvf/oI2eyY3hoAF3
	AL6sL+ugWC6wXTYKZqm3+vhPCJU9nouufTdOQKQev1RdeD/yb0ySo6gUmtJ+07VNpgFxzNrZtoH
	LCes49GFAe99ebTQ1g9b0DB/g2aL9Ud9Hwa44w77cJNiqY/Djah+YHE08gjuotGwFsjNKWHBlWA
	PWis4P7+UenSFVexXPhcWbWpvaB65YJqzOSRcgf2s/EeekBTRYcokgB4B87rRiLMGUjk/Kq9qDW
	YG8HI55G0+mmEJY0Yj1IZzaPfOlJLxhJTN4km1vtZHDnL2bfRAo47jccNOfv2DTU2LGAemRohYr
	ZfAJVWUmHbQUja5E2H5UGbPzExJS27Czwq9W5zIC4CF1/+R6sL9WSNTcFA67+OWnmvkUic3ahXI
	b9dkTVTuVNrMJWWNr15g8b7fG0RiOaIBH6ezS/YIEPLSCG3/V
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr1284465eec.0.1796786527603;
        Tue, 08 Dec 2026 19:22:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
References: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/zcrx: check the DMA address alignment of
 large rx buffers
Message-Id: <179678652608.15559.2115083885193596464.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:06 -0700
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


On Mon, 07 Dec 2026 00:51:57 +0000, Hang Zhengyang wrote:
> With rx_buf_len set, io_area_max_shift() checks that every DMA segment
> of the area is a multiple of the buffer size, but not that it starts
> aligned to it. io_populate_area_dma() cuts niovs from the segment
> start, so they all inherit the misalignment. For example, without an
> IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
> segment. It is accepted with an rx_buf_len of 128K, and its niovs are
> only 64K aligned. A dma-buf can have the same layout.
> 
> [...]

Applied, thanks!

[1/1] io_uring/zcrx: check the DMA address alignment of large rx buffers
      commit: 75f65139881db1995dff3c25c5802b1d9b5e3cd6

Best regards,
-- 
Jens Axboe



