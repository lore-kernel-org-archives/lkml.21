Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636981;
	b=5WGOrSm+pIuCNo/KVjtmEkr+ksCTY/NOMBAmNeoYB78+0GzZBfojwU8ZuEq++NTr3RZi
	 B5Tpr38tQW8WR1k3IgpC21qWCWx9AGJYqo+cRz/6lZzzVYEx/eGaFd9LBD6KzonpTszJh
	 CkkfOUI0P16mtv56c6Lr7RpQIjCej3j4o6jnTeevJG64f7bocRyES18/pn6yenVQX4ENS
	 EWgBVwq2RkU035FHfalnUzWpyl06w0Pc8v33GGHkKpNg8qYSaBZl2L5SA2g+yPyqdsaQK
	 e2ZYzcvsYZZu3DUMSoJL3U372giaLQvgWC9MQGRzCGeKXS/Nzxcce2O+aYYoDKrx1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=x3rNWwBz2mmLuXP12FNAkViXy8cHds/GCQ8szDiRmBM=;
	b=vZNAexCV/p8gdQGAcJq7fvizjCxLMEl4un8s4fQ131RZRw6qV+iw4Zsv6mDkFF+rstvt
	 ci7tXy2aCdaxC0Fc2GYANXkjZzr67QH2RuRjZMxDVsnfL4ZUgWQkK8uzwh3vrA0qNmjmp
	 tgjRW069mVNjb9JvLlUCaZOchQQXgw4mr4shkTznb/+JNXUuLCV0kYXFEhJXvcA13XSje
	 /FM52fX0u5/DX+CxAMuTzjKD7gQa1QHKchbr0x0MtJivv6Ye0KM5m9Geozax6Mp7UZano
	 A9BysRkuN05HKRpo9k9k//CzND4KaZDG4EkJKoTeH3gUjm7LRyVii38hDzeIAx5BD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="G18Zv6/t";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150D5606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 150D5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G18Zv6/t
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d6231bbce7so2362938c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798636980; x=1799241780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3rNWwBz2mmLuXP12FNAkViXy8cHds/GCQ8szDiRmBM=;
        b=G18Zv6/twXNPOuyW2Yif6lGl2aTv0h8nllZ3zNK27qAmPr6zCbNRYwaBUX+r5rZZfY
         qCsvy55UGeP7XxspbShlOBumNq8sTZLemJmUB6zYYAwwTdoITcmsLrP0IxahclIRY8oQ
         pSOcl+sW6sQEmHrAQRtniD0NoNCU+Fju1sjny6lGqVy5MyDGx9PMRbdSBv+lGuSXAhhg
         f0Mn10ST3GkSl5mWT+9NGs9Rvo81FsaxY7erZaNlNO04cTRgBK9irAouUid8mf5rURta
         sz5Z1lhcFG/CyAeo0gZliCx4M1mtbFsXTX4bCN/4HC2I0n55SJVrUtJYxuCoun8n89R1
         rs7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636980; x=1799241780;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3rNWwBz2mmLuXP12FNAkViXy8cHds/GCQ8szDiRmBM=;
        b=lU93csoSaoQ1pyLqBVcvu9w+LWFI6Lf686OdjtPBE93iPlbA3uNe32e5eeBEcmW8K+
         U4onvyzYRGdEQCRxNsKeCY17OtlMwjMa6KCU20TdbwAN6PGiMQyLYSClS/ZhcR+HyIAe
         VWyVmcS2PatlGBW3r87NxQ82rk8DweveLWloIsFURQ80NFTibESRrZ+NrXHSXqMpetIx
         yDrxQgNMSBQTl4bMNcvM5ZjEjAIP35dv0IdQFjEeeX8//53i3ebYyRrVcetFB7T9w/6w
         YOcN+59fMn/EEMDInZL5kcw0lkWwmXak5ngRnMUetZmnHvbG6Rm+qMJMf6KQV71fkEAu
         Coyg==
X-Gm-Message-State: AB4q+uFXwbMkzj5F54UAdGuYOmM8rqdYj1dxi/t9Lzg1tZq0EigS8q/b
	BwNgJ9kmrjMLn0kVw6tiQC5Ga9alscHt4XF+UNwECEYB8RHC/omL4CGbr1I+Jz+kp35PqTVFYWo
	jE3D3TKQ=
X-Gm-Gg: AZFdTZeUg0Khmo8DoZk2uRfKAv6OzAXcKP1dvyL1C5kTsFPyzOgY/SDjnJGe9Lch6U9
	WhqFebNVIBpCt3oiqbriD5H97FpCAzxspMkw3TLjaB+fZ5gFzB0gWOEVXmFmJEsFiDM4JJBQxQT
	Wrl+iLRoSxByNstwTSU4ifkqtFp2mMKammpQkZPpAan2Z928EV3yF7X6AxTCgecJ3kB0Paq1MOx
	xWngwmRNm2LOiwe+Zv+54uvgsopUo6Jp4+XO8b2asnpJ48gL+cig5Mo3z7CCg31yBTLlFpkrF3K
	ARz9X18vuzJ6oFwbRHc7xdZZWojDifYBxwZO6d/Yrm2nV1XvWmgSMtRqCGzX79D/b5SAM9VCbdK
	7LyowVrlEUFdvzsnaJFEllaoi57F7f9P22bc7uHSWJKNjvg3AgXkz+6aayNWwPw77Vzz5HmY100
	kP6PlUPotBZEcuJsm9IeyIzGP1vXyxT7vut3gVHddtB6orTCNak08JuZXWDxFu3ZikRO2aDzhjP
	/Rba3GR/l6oebxYzZNCKuBEByzIxcVxAvVobzWjd4rOL0AFUxcKDGA5pZ6kIpA5LTLKi6bukYke
	7KYwr61KjJ7Ayqbys8fctiITHIzM5i3WBRqxjy9cssClgq7XJP9+XBta5WlMYAhmxlXDw9WpfdT
	E9qabB8n4QIPlDrVLaOVUE/9D7mkRnQRnS/9ODOvy6zYaR4pqItsGHKNiinkODYhnIfg0O9Ki
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr26399255c88.9.1798636980006;
        Wed, 30 Dec 2026 05:23:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm89107290c88.4.2026.12.30.05.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:22:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: linux-kernel@vger.kernel.org, 8209240404@csu.edu.cn, hch@lst.de
In-Reply-To: <20261230-nullblk-limits-v1-1-b3a1166ed910@ncti-gba.cn>
References: <20261230-nullblk-limits-v1-1-b3a1166ed910@ncti-gba.cn>
Subject: Re: [PATCH] null_blk: Reject max_sectors smaller than a page or
 logical block
Message-Id: <179863697914.20037.15031056324524684840.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:22:59 -0700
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

On Wed, 30 Dec 2026 17:41:51 +0800, zengwenzheng wrote:
> Powering on a null_blk device with max_sectors set to 1 via configfs
> triggers a warning in blk_validate_limits(). The old
> blk_queue_max_hw_sectors() setter raised small limits to one page.
> Since null_blk started passing queue limits to blk_mq_alloc_disk(),
> the block layer sees the user-supplied value directly.
> 
> A limit large enough for a page can still be too small for a logical
> block. For example, on a system with 4 KiB pages, an 8 KiB block size
> and a limit of 8 sectors trigger a second warning in the same function.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: Reject max_sectors smaller than a page or logical block
      commit: cbccc8f923723b688a57ac8dcccf9804abcf5fde

Best regards,
-- 
Jens Axboe



