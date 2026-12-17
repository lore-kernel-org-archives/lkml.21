Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529823;
	b=l2anzGVPiKIiiTPCtEZ0gMiJEWzIDxBCrbC0QDaP8aUN+2VCCESdxzV+xhpXJXjecNyt
	 fWnI40DtjKnpDF74e4Z4mpjYnWR4pYCT6/9lhNsGNNNpSLPs/2/6J9Eh2QJ27h8XgzAC3
	 kke57YUfK2MceYmn7omNnUUy89zatmquEJRG9i9MvrlJAs0pOhVgdUBI3xlKvHHwg8h9/
	 atOSvYV6qVsglGoksdjN1mWKgnkBDwq+LAnrQ/2vslyvcGjGRwhqXO0HjAmuLQvHSso5N
	 rGrNFWu/57P2zGi58cjO6OY0/zm31FLDdJ48mRBUKNDSyZQKRUg/5X4O41yu1cOFZ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
	b=4TmvJeYhMLkRpcLIPSUdht7wAB6bZxevQnjQj0FUBftPAAqKoh5Y0GrMMl7KEX+uBQnH
	 xRMVqaQATx8QJwo6qnj8XLI1G/i8Pxply2oTbbVAHaPPshxFlKXGXkFBrCS3ETIGaeP83
	 UJNU1VSRLc/PqDSni3h3LSsIDS7AP+aCPTif+LSjiROCuPuZpF6z08IBTGOe8JpUo2mXl
	 7Y69ohXkikCYCE7pDdPkSYA1cr9sw178/uNMzhjQ/YNKtLK4PhPdv5Pd/qXu2p/FwvS//
	 HJVgnOg+YSEM4FQ/RwP3nERYtd7N3FXZPr0RIGeEUKjneEKxGxlMMDPdG/YYUAWnVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4LPDWuI;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B325C606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B325C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4LPDWuI
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso10089255e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529821; x=1798134621; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
        b=E4LPDWuIiCJ04udW/pCLDp+t2cr4PNd/BFSy+PZ5yo1E8kTJKx9yOLpLw8xA+ISWjr
         PUmXK4+Earwj4O+RP4UXtz4U8sBcP1RCOc/W0Sw3bp6d83ikAE6Ue5uGapR+2clxv73m
         jZpFwH2VaXbKS+ZbpC2ryuzx9vQdEjmNzx2yfMVea0aNx7sHsuVe17HoA0iNiOLdkRNo
         FcqJ/9iBnbyvF/gczoNhFl8ZfYiCwuDNpizx6EZUkEiek68xxq24tVQfb+9ZPjDqOMUr
         h5fVs4qNt7jSIbfDwkTfJh2ypm6go9AH+zSUPH0z+L/h7Vh4L3mD0v8Mvz56RtgU2NMa
         bh6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529821; x=1798134621;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
        b=LAwCfe5H6l6hA1DYK/qpF8HfCr3frSgLZ9vWhsztnyhxFIDmnFvVKBFLY2einPU+Kd
         yAH1NB+7RKY9ovFN9bcsewNZyejGa0VJGmsZfDHUVOaAmN4ti/uI/PELONH2ccL4yP2X
         9BhkUQR4ZuNHwrksMGaQQj+STP478y1bRHaZyu+3J+vcxgGoqgxGLWEHOAmKLBuoeZgN
         ET0PRCVEpJYANeAhPFFaHZXhjSAWAyCRftixIvdmjLANn7Llsqxo4A1JXyP9PK19fF1i
         uBoZRhqdwk+s0j9Zz8PIDKLuD1mUzemURufoVonm1hYDjWAtK7EeDO9d/m/qcKHpF5kM
         oMwA==
X-Forwarded-Encrypted: i=1; AL+hErE50/FkwxZNZpOMDFMhKb2R+AsSfX6rAdFLJYO25qt1tOgFTEKdZUvv0yfjUO6CoUCDhrtEH36WiUZslZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/3pCMaaKL+AQCSnFvi21thM7xGJJJEJXnygJzM7qoHxQOzLfX
	8lHlMYn2gyNntVvvnt6ov3H3zNIsTDopGdkJVmWpjl+L5Nn7SDyMtfAq
X-Gm-Gg: AZFdTZcvBrzOfaMuD6HYo3QcDFwpJ3J578f4qSYOqbbfBjZP5pyt6I7if9P/EcHHrPS
	JqzWdWZzSrf9LVTTVoQenCMoiCUjVLvDgqt86klQI0erKZdGaKutNASVhl1OGh2Gnskt8fkn+lH
	rg5xppD6+0F68VS+vP75Xj1orWYFC0BU1RLCY/3108urrJ509yj51dikGxXPL7gnIlzUICzFlSe
	xljkXv0yx8IYOJ+s2pLHT2lVMMDx/mCQ2+7+yLoiCa7T+KAm38cOhMih0YzbI2eU9EnwTryCVSG
	gCdCcmCjL1Z5nI435g8Yj8vSVq/dR4ocEfZQClz6F7GoO+6ITgzpDddSzcbM0iyFizWMFr+vkxV
	47qitFdu9FVT2F7EvigxDZaNGs93wPsDNE0IA3H0HlVaAVgHwNnywNbDvb4JE9/FDWzb3mYLSeE
	0y8W+plyf30p08MNmU9M2QfKxOjwE5t8n1ZmDSkInNgybZRt5j4+feikTpbwhqAjzhJlPFKH6JZ
	r5f1xYfSnmbhmoIoyHRKSCkCMh1ikwSkm/u9UlIv92aGrikqksKylapg+Isf4AT9tNKLklfZcSc
	pDJL8inf08z0uD163wc3/m/sXfi86hWQt5B9tFyzAJ7B6Vuty0Z4GW5echF5La2iKSTSf7TIWK0
	k0QbRlH3NUntGwSA3WUAl391F2l9BTHY5tZCjfof/B6rxs5zufvgx+UY=
X-Received: by 2002:a05:600c:4410:b0:4bb:7f4a:63eb with SMTP id 5b1f17b1804b1-4bd99002897mr62655385e9.9.1797529820925;
        Thu, 17 Dec 2026 09:50:20 -0800 (PST)
Received: from f (cst-prg-93-56.cust.vodafone.cz. [46.135.93.56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm9188024f8f.25.2026.12.17.09.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:50:20 -0800 (PST)
Date: Thu, 17 Dec 2026 18:50:11 +0100
From: Mateusz Guzik <mjguzik@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, Jens Axboe <axboe@kernel.dk>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
Message-ID: <cqaoez6rlwqbt6emfcywzsclmpqker4a2l65b3c4ebpiklyov4@ibzosp5vg5ds>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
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
Content-Disposition: inline
In-Reply-To: <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>

On Thu, Dec 17, 2026 at 05:49:53PM +0100, Jan Kara wrote:
> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> > rw_verify_area() fails with -EINVAL any read or write where
> > pos + count would exceed LLONG_MAX, even when pos itself is valid.
> > Such a request should not fail: a read should return the bytes that
> > are there up to the maximum offset, or 0 at end of file, and a write
> > should write what fits and return a short count.
> > 
> > This breaks ordinary programs that read a file up to an end at or near
> > LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> > the last block, where it should get a short read, and cat fails where
> > it should get end of file:
> > 
> >   $ truncate -s $((2**63 - 1)) hugefile
> >   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >   dd: error reading 'hugefile': Invalid argument
> >   1+0 records in
> >   1+0 records out
> >   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> > 
> >   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >   cat: -: Invalid argument
> 
> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> application just for fun accesses a file close to 2^64 boundary, has larger
> length and expects things to work... I understand that theoretically things
> should be working like what you write but IMHO it complicates the code for
> no practical benefit and only opens avenue for bugs where the shortening
> will surprise some other code in the kernel.
> 
> 								Honza

I think maintaing a list of things which are technically bugs but are
not considered an actual problem would be prudent, but I'm not sure if
anywhere in the repo specifically is the right place.
 
Perhaps somewhere under Documentation?

One another thing which immediately comes to mind is the fact that stat
et al can return an inconsistent result vs parallel chmod/chown etc.
