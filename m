Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443912;
	b=RwYFG4IJPzlRVXj1jEysZbAA/wd8FXWFOKdC1PAnGQN9b33akPTGpq7NVIR/zDCiETAD
	 J8o7eJVt/ZxdO1LtQR+Kfx5GAO7DjJfoO/SdKBR62EUY/XG+0U73uxMVh9kJIzC9oOrOt
	 DTFcwNj1CZUDQtmO4qaraBrNLsUFblnhgaFEO+oLjztu20asmnJGG0iBFeYEy8e6nH11z
	 pTZNm3lKDMr4N5V0BVEDiDZs4E4JqoV1tP4yndCZc5Me987T/p54pXw1O6XsvqTzTJWl+
	 oe14ZGBXLHGTDQ4nJbor3P5crIHHqdBDY29ETfnN3rpeyD3e7kJ4brlN6AxOOOGeWZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=SxH2X9e6UcwX0HFyeX/ELKifDdEnJIi30h67Pvc5wew=;
	b=25WJYr0mFeNC/7tCTqsBEN/CeJUEtqL9o5EQyskjviFKKCgk+gzRBFyQcepoxsG5SaXZ
	 VqjQ+mSDEwvu0OQnipaGeK19yrIalvDfXP+9vD+p2uKGtQxenTqPx0gtY5PQNCXDj5564
	 RhsW3IFDKZH+j1wjYddoh/z8TFmXThK4gi4S99dXTt7uuD8hyXO0uclRWnS0VjYVRvVGZ
	 8ICIIdD6f6WHiZdTHrtb5Fa3grla1GoTX0llDjMA2giwOcWZNB7T/BawIKI8PQFsPhtaY
	 M960Yx0kOVj/zR9uNlHnKGyNLFf7teWxAH0to6QsEz4tIyYjJ+HEYm6FWytNkfmdhxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="G3mQO/yM";
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88351606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88351606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G3mQO/yM
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-49429181ce9so1376343fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797443910; x=1798048710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxH2X9e6UcwX0HFyeX/ELKifDdEnJIi30h67Pvc5wew=;
        b=G3mQO/yMxErR9tvZTEK3mvovK0yjhq5YTYOVFWupvT4AhcH+ZGnM9m9HWSEzfTNSad
         9HTZzUQmsyR18D+oraply+jRSapStuSEcYyCtIeWgnZgfhbGCZFe/lbrJN0N1N9qmUcG
         Sl/JKMP9Ph9sByFnUAFLdKOCfg6gitZ7uijphti6u9E0Y4CTcBlbjeNNGoVWJSQkpuuW
         7XiElOm/aGIqNe+HlvCbmjTPCfW9aJUfS9F2vFTeO39S2vMWRopEhFkxSdv2z5tWXH4H
         slkOAnFaXhDMoKKidOb3qQU8PiTiKJEY0vg+KM/a3payaSHQ574+tnEKpVLFjfvgqElm
         prGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443910; x=1798048710;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SxH2X9e6UcwX0HFyeX/ELKifDdEnJIi30h67Pvc5wew=;
        b=dtTbpuMFUzIoEhGCt53Rr7B9H+OqEZgvma64CQd9ERbs64/FgX7h/DOhginMs4t8Fj
         hHoA1o5RomN5MUT5MNE979Rz/FfDgJL9NHpUnUCypLbeE7hDU8M0HPCCyugo2e4IkXHQ
         tMY4sWW3Ykg6jKESTb1CoNYBpUl9vDK/MmJAjtQ/GpbCsjebt9pqD0xmfdXfZ9d1TMUE
         7cjX9r/LNDxXpwnJEZtp7IShKAcFup/RWPHmzqJNO7pDYHXIZaRp+b/EL3T2d6hLyPDg
         2Qaz/5SGFiZm4cntgSF5zKO+zCr3SBgG2+dhXO7zWQJGNhXK0Va7hVPERyPrBCTqGKRc
         iYXQ==
X-Forwarded-Encrypted: i=1; AL+hErE6u59bCS4AAy9bn6oF9C8tYie2XxDbPbhCfxQSw5D+b+SVkDWLZzJtdV/SEnetUC1l9v2k45IibLlKaIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7whf6pUU9L/MDpi7nncjSog3npoQyMZI/OATjZCvvxEWcxsD1
	qoNsw2RThuhy35CncvopeSNcouPYO18aWvb8kne8Y1Ak1pFhM+2jfMfkSgYt3n7POac=
X-Gm-Gg: AZFdTZcj4bzx+x3nJAYERWoSK+Tctr6x8zfKoyZ5fZe17Ew+qIg4RsHTU2Psf8WQ3cC
	g9VYTrWovi6gcD/13W6PEIxNYXlfNKsvFb5XOs2Px1RRw/keBcFHg3A4Fw1LqW7jJlV3oGAi0xq
	og8iM+A5WXNakr7CDARKIihi+ILkdoxvJeHDnjjKebPHk9t1EJbSTPl3hOktQjCmLaRVnAX4Wgv
	mNU5qFjp0tHZTp9IBIK9/6kZNovl6SzVR0/zDazssYsedPUA9BclGxuIfvzuotiqqTxOAuaxn2X
	MfN+UvKo/eNlHzBnxG8Vc4jv9VkRNJNQvbElgSh4e63o0pVugd80uDUN8G5RImFlA7hjafCGePB
	SS7trrUfBnuFW/xjUU0itVuJ7ccJHhCEny2fDrh4+Q8M14y4dM2PWzy12QwPpEsC1oTFzg0HVxF
	A6IZTzmRpx0vIZ/KNl7Ob/buw6LCYSV1WQzcs59WHvGHpjilGsIAyNpwopF2AZzWIUdMFxDlNFw
	0O5fS0Bw7N2BC1xMjpti98tGNoBBPlobBWl4g0V2Qm19zEZ1ELywW6PEssJd0qpdoYsGXaUhsP6
	g/ixwM32jTU/Yj2kpF3J+F+cuddgUNzjkIMz7/W2sPx2EA6TA3DWOvu7iN9PkibY2wRVagc89gU
	2nVAIcp7XY3QdL3PscQyi9DHkswz8OlyikGN8QuudMNlR1hbAjFZacGp7KhFLlaatSUn59g==
X-Received: by 2002:a05:6870:16e7:b0:4ad:2386:45ca with SMTP id 586e51a60fabf-508c4ac91a8mr3518497fac.55.1797443910380;
        Wed, 16 Dec 2026 09:58:30 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb318634sm5199685fac.8.2026.12.16.09.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:58:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, shao.mingyin@zte.com.cn
Cc: bvanassche@acm.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216192459908wGDJ2aNYdERp5r7GmcsGG@zte.com.cn>
References: <20261216192459908wGDJ2aNYdERp5r7GmcsGG@zte.com.cn>
Subject: Re: [PATCH v2] block: partitions: avoid overflow in the
 end-of-disk check
Message-Id: <179744390831.353962.7697704470905719077.b4-ty@b4>
Date: Wed, 16 Dec 2026 10:58:28 -0700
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

On Wed, 16 Dec 2026 19:24:59 +0800, shao.mingyin@zte.com.cn wrote:
> blk_add_partition() limits a partition to the end of the disk, but the
> check computes the sum of the partition start and size in sector_t. A
> parser that reports a sector count close to the end of the address
> space can make that sum wrap, which skips the limit.
> 
> For example, the EESOX parser derives each partition size from the
> difference to the next table entry, so descending starts underflow to a
> huge count. The partition is then created with that count, and
> bdev_set_nr_sectors() stores the shifted value in a signed i_size that
> turns negative. Reads on the partition return EOF, writes fail with
> -ENOSPC and lseek fails with -EINVAL.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] block: partitions: avoid overflow in the end-of-disk check
      commit: a42e181ed4409aef0b6d237b733ad2c1d31dc73d

Best regards,
-- 
Jens Axboe



