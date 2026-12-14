Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277943;
	b=Ta3KcK5QlIcieG+yK9Bo0lSi50j6fbbD73w8uMmz8k2/GgcxBu+gkUrPTexjHZOmZlMn
	 pOfmY2JgUmk6roVAGe2ahyQlvQufcbeAAo3Ci3RZQBxVqq0qissGB8DNAZ9riBjhKyc+o
	 vw5AAQeh18zAh+XQkDPYU/jkbp0C85nGFc8Ipy8hcBGtPX2wJ3RS6DQC3gST+pO+uJTap
	 L3EdiezBZL4DeP2bCGd+wIPbAunB7ImVcVnLnD7cZdgXSx6dFfFxD/1Z7ggERJFH7va1v
	 8i8sV2gytZZM1eCmawVVrHV5t0QuqUUBw0f3BL6MTzqW8gjC5oNY8A6ggSA1tXbNa+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
	b=jLQ4G1I1WtJfjzgUU03XoxjwxjO6etKiwYjFSCjY5lmBxRlkNZSPBpkQ570i+EvgIjSz
	 WpU2Xo4wHLRrI+0oneKSP74/ASGhE4n2wqDVg4hUbLia6U9BdT/vXOdtnxA0Cn7QlV62m
	 bhYR8kX7o0fF3SGAvppLqbMmZuoEP0hMksrFhL83s43jGD+VXwS03493Pd/10QH+HkVIN
	 EKoj/c7PGDToG/Ph3CXQ/KOK4dz9g/+TXrhEUXGt1GUl2SqnD/3FKyTBBAtH/I4sUtxGd
	 f+aMLfte/EFT46i9ABxeSxuaUGu47/7aVQX0v3GNTH2jazHywXlVl9S2GWS5uFNg37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrcPQA0a;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC56606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC56606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrcPQA0a
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1710243a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797277942; x=1797882742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
        b=DrcPQA0a4dExU59z0wcJysoc3hQxQkklk7z1HnsSgPU+mLGJHei5YEiNJs+mcStQVF
         P48gWKZYDam/QZfoLV84NBW3hW3V9L+Jy66nARThet4mYF4c7KFg+IRqHsIHtGfqte6g
         a6sKe4RD2Q8w0F9wVBAbkY8AKhsGMdrCOXAJUY5tRoEsJxLZKflovxjXVAFFeU3wHWiX
         VkfGum0GwD9I9B5xgUpJy5HyhVvq0ND06HzLDNbNsnfIMVG+8I/+p4/DJhFaodb+/9C8
         iNkNpqnVaTn+5qMOa1EB4dJfWNV1c8z7jaqCd4iPGkGGyYACneNhelTrKrF/fnXz1AKO
         Uj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277942; x=1797882742;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
        b=HxKmGzec49jyfJG6yZE3mYo9Zv95mNRrF93AX2XaYNYyXxASQNAai9pJJiCmttIix/
         hVb7ubIEhh8dGCXNkgeA8Mv+cvi7FLf/KpsCvuz/3F6jBriNuBy7hLjeptWuRKuLXpCG
         PhFgToH8TDWOBdsT+1epTnU8W4IJ2+RHB0tx8SVys9B+0L2y5tsW3JKLwvGfMncBVugI
         FVJvBmPYzIf+xJYYXwLZ+wOlblfgJVTDB9fJ4EJyn0pj4dxjBVXGT2PM/ypArzhVqQWP
         gZ+NEZk+NLGznehNKYcEU/mySZ5iI6pos5OqVLEJAORWz0HESc2kXBEinDsL9/2QtTcH
         MHSw==
X-Forwarded-Encrypted: i=1; AL+hErEDljbW7UEv4obkAAhUbUwW9OKp5I290FP6NUvNlHb1SMwVD9sf7q/Tg/6egSKbYRsqbuwVlBFg0rGZxxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPNlUsjMQw3Kyv0i8/WTBPwLGchBt+miK1a+L1f/91phX2nvKu
	mQiyzzFrj64rTFKhFZRYrI9vWX4EAX0QrFxTz8ijNw/Fjhw9K39m/2WdOz0PMSNlJwlIMOcONSM
	60IEy+GU=
X-Gm-Gg: AZFdTZc6gUMGDJa2Rotzo3AQFWmE7HxgI1YPDQgUCMKv8X3NfaAznPV0oG5R8q+lLiG
	9V1PCL43r3gz3+QDZuvjWnH9ysQFog7LK75O7jAzTBcHon3KkoRzRW/odxfGE1bdqjak+mdHza3
	JyzXOarQ5d66qPCa0cxzjrS6NmoYbTK9EGcbL/eEcM1H108sAT78QeBaeMkkVSU9t/ODgnxobLJ
	vwJhKqlexX9rOCjGlvkA3cD9aGpICT85/V5nLg5D3flsYEBsk+beef+PRgwY0TYm63217wfGCwi
	nfRSXW0zZL4O3KZaAqIs5JMWKN9Y2MO8j7Xvw75LvpHHBx6WLxEnd1iHPhMWr34jGA6PrUj/5TQ
	BOaU8XiPvEaGtAFhnmuIPK/mBf6oNhK09/bHH8PPgj/zItErRYQUlms2MAT7vt0HAKxQPJP7qlq
	TjvzeyIOB5dyqoiiJ+5cyHUlwGUeteMdW2o0wwrFiHs0JQH1H1k3W91Lfcs0SicJuL3xoAWa/U8
	o+XOVB1pJIFN2Jq6xwIBCSgsCVfwaeiMDddRf25v/K5Go+h2QzJV4pQnc3I6Vb3Z63zHHenMSTX
	Rn/My8h8ZAQmg5KVfi+XxQLXQkzs2pxD7KtpHPoHeFoWdFYYQw5bw6MQnPAN2WvsKOD2X/wUEBF
	FZW3P5hZx6V/6C1yHu78URuDK1Qin35a1Wb8hyV/PsEyF/HOV
X-Received: by 2002:a17:90b:17c2:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b8ea026046mr5444027a91.36.1797277941961;
        Mon, 14 Dec 2026 11:52:21 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b47d937sm1467627a91.0.2026.12.14.11.52.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:52:21 -0800 (PST)
Message-ID: <a02209af-3e76-4cd3-b1d4-d4ca177c29dc@kernel.dk>
Date: Mon, 14 Dec 2026 12:52:20 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the
 maximum file offset
To: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>
Cc: Paul Eggert <eggert@cs.ucla.edu>, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/21/26 6:37 PM, Matteo Croce wrote:
> rw_verify_area() fails with -EINVAL any read or write where
> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> Such a request should not fail: a read should return the bytes that
> are there up to the maximum offset, or 0 at end of file, and a write
> should write what fits and return a short count.

This doesn't appear to be generated against a current tree, please do
that.

> @@ -918,6 +918,7 @@ static int __io_read(struct io_kiocb *req, struct io_br_sel *sel,
[...]
> +	count = rw_clamp_count(READ, req->file, ppos, req->cqe.res);
> +	if (unlikely(count != req->cqe.res)) {
> +		iov_iter_truncate(&io->iter, count);
> +		iov_iter_save_state(&io->iter, &io->iter_state);
> +		req->cqe.res = count;
> +	}

Looks ok to me, write-side too.

> +static inline size_t rw_clamp_count(int read_write, struct file *file,
> +				    const loff_t *ppos, size_t count)
> +{
> +	u64 pos, max = LLONG_MAX;
> +
> +	if (!ppos || unlikely((ssize_t)count < 0))
> +		return count;
> +
> +	pos = *ppos;
> +	if (unlikely(file->f_op->fop_flags & FOP_UNSIGNED_OFFSET))
> +		max = U64_MAX;

Let's please think about inline and out-of-line and the common/fast
case. Check that first, eg pos >=0 and count <= LLONG_MAX - pos, and
avoid the ->f_op load and FOP_UNSIGNED_OFFSET until it's not the
common/fast case.

-- 
Jens Axboe
