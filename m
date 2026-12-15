Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362342;
	b=nQ1hUFYPYVCb3WafjAqfcO6rlHhmWPVcr97j6P2vLVbaJb9Dp9mhS1se1j1D8ZOcoyDO
	 XRCE5IpXbPSpMRMhXtnz56l8YK/MXtVSI+RLhdfcXEMm6hgTDYhg2X8XTgosvJdXSUSH3
	 9XDA62pOJk4HfMwKriMIxj2UcxoYspP1odirH+KPv2kr6PydE8Q/mEBU714+/3EY71v4v
	 OLpRAZ/MCCUqUsaqa25Jk/si5X1nL2vjkSCYyYxTaVjkLdJ/IUv59S7vppB5YebtMHiR/
	 mHXL364Ea81KHrp9dPNlzkPdHCjeY0+HymZ3E3hYyrAn3FJL7uVL05sewwBEKLBUeWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8aAq2ourXucbM7aFOTgztgaRNEU1UO6JV+3IdMM0+cw=;
	b=kYjhL40B514dpld67llj4JdBIiI/aIVNHyuwZjG/ZgZBvCzso42dGoHYiG7lQfMDy1Av
	 qWQiLlhdhLiC7hwDiVXTiT7XUpL9B8NwJ9tBV2XVqn5Cy9Ju/d48HFcvQyE7i4XcC7QkL
	 MohLRvWyNIWTANgcx6zitvXjbKDIcZJllmiu11t6onxY3kY7Gd+0WyNBiY029N/PHKhkW
	 6qSPHzZxeEBHnsM14adZ4H6OBdt27ryWzfP8z4eNbNo86kA9v+u0jAfiyYLBtGzENyO6q
	 5oy6x9qQu+Kc4s6NkqP4B7rQruiG+xGV7Tcsuk1VK67DHPX+6jMH9+UEPm4YmAZzZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dz4kQMOY;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59044606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59044606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dz4kQMOY
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8651abf0325so636139a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797362340; x=1797967140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8aAq2ourXucbM7aFOTgztgaRNEU1UO6JV+3IdMM0+cw=;
        b=dz4kQMOYm5vHQVQTHeb8OyXHjQndSK2objpH4P9IEe63EEC6VPJ6cx7Qt6qIVUAE5v
         1eZh+gmjWEYDRXjIRCmVrIaMHjqcLfYEdqUcP6iBQgm0MwXWqlxtMEIdWhlom8Big/+7
         IwTT16lU2nvjAAYHh9Pl6pD+hdCJhV5RGzlX/2rnjgdn7RB4NT9/tqsBoxjcsFCuz2p8
         WXURZFgULo6470XrgYlanVsdPYFwTdrfS4sn7zWRRpDxcdgCKLwgT7pKhDOzAE8b2OYP
         FL6lfBUWt9F/k0ZXaQ17M0nSrUi0ux07SHfVJtbVUVsx9TgexGjxHy9tpRTJB8f9rd6g
         jnAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362340; x=1797967140;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aAq2ourXucbM7aFOTgztgaRNEU1UO6JV+3IdMM0+cw=;
        b=ZBRNtfoh2u3W31ZSIGdL5mTRHoKFDmd7bTwRntAwTwx1nG5PxPFMAFNCYgYV/KRLS3
         RbpU48Q880hW7M5nmWDjF8JK8I4ebHIO/rsHFG7OzzCyby4b2Js0w6Ao3BUc1fKobF1g
         vu+6+b56P1gpgQg+/VkCTfEDvl3PW9I43G2dQ2N5azzbo4SXgEu6ADADy4ciDPegrPJp
         ahSFvhnoxh4TLcL97ZaMuW7HrnAf5dyGrmCV/AEO5x5QJ2SBl0c5lPNb48OgKIHAKe9e
         oRIqY9pvlLFSeXC3iUSAU9A32kjQCor52ozGdqGNmRI3/JRar/ix3XpXoH7kDSh26N3f
         8qew==
X-Forwarded-Encrypted: i=1; AL+hErF1wvZK8kcTaNTb0FL2Zs7VePnRI6X371sLTl6ps0yXfyvFyqn8M8pxcpTbkgxZH6EfJxvV9IiZ6mh+6Hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRfebzx/aKGxfCFx7jjrUECTZJ/s8g8KzIxTTRSqEOKsO4Z5oN
	L3FOX69W1E4hXqH3MrXngPTsFhNn4q7xL10f3AfIuAYnavXC+0zhp2vnfhuL2RkVWKs=
X-Gm-Gg: AZFdTZf5Qr72VYOKf1BL+qv31e30rIhHQ+4uyQ5vnk/DovKB50AahJc0N3sCjROI7Tv
	ZE19GE17Ifama8xW38CSEDtQ+b3o+0m0uzELSiK9vKc3H4/mf2LnmPKwmi/l/IbpU/kPGiYIwy/
	njZKA+a+W3sHMdsksBnIj3nxH6pYSxS5X4zyaBPD9sNZIHqF8nbmXWvcXF8sPFRM/tFh/HVyIKK
	Fs9FHw3wq2Jh9ZTSu7/MxPNlDTMH+xKHPoFppGLaT/Q7x/ajbkKU3LBcg6QocB0iwZGJwsjca2G
	fJIXM/Tg0C2MdkMAqecvPRfWa94+PoBZkXmXkcmErlMW5Of6uyBZ/1ropm68drviM9TQk//Qkwq
	uHdZS95iE2HcPMt7Ec2+ri6dnvbqydpzrVkBJn8PGcjl39jCTzvlJFIaqjCUMBb9RIqURW1zRt2
	TH/+fJQRo+uaT+138xvUPB0W47XCZfw20VsZQhr2f2g9O3xCanfu1QABjGpDlXs7K2awTOSd5Nz
	puMcsOyLIiQUFyKh4Ah27jaHWfKJIw4/k31uwMyk5X7dNFps8aD7jiGaH1jMx38f1UZubNF8Jt5
	K+ayoeU2+C/V9YQtyK5cSNeL7CBROpGJCnpG1lWU33hZA3CN7S1yzlJofl3wEyBazFvo+dtI/1D
	2E9K7gNyxXtNyVE3PX8EpGV/cHuDnx5gpzEIipBW0nr1+XDfr
X-Received: by 2002:a05:6830:25d6:b0:862:c4ae:7fe2 with SMTP id 46e09a7af769-866195865f4mr316525a34.4.1797362340318;
        Tue, 15 Dec 2026 11:19:00 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d8692sm2902021a34.3.2026.12.15.11.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:18:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, 
 Hao Xu <haoxu@linux.alibaba.com>, Anuj Gupta <anuj20.g@samsung.com>, 
 Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215180229.100214-1-arsenova@a7snv.com>
References: <20261215180229.100214-1-arsenova@a7snv.com>
Subject: Re: [PATCH v3 0/2] io_uring/rw: bound the -EAGAIN/-EOPNOTSUPP
 reissue
Message-Id: <179736233926.106570.6157204846333158818.b4-ty@b4>
Date: Tue, 15 Dec 2026 12:18:59 -0700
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


On Tue, 15 Dec 2026 18:04:27 +0000, Yun Wang wrote:
> A read or write that completes with -EAGAIN or -EOPNOTSUPP from a
> nonblocking attempt is reissued from io-wq. This series fixes two cases
> where that reissue has no bound.
> 
> I found this while testing the ext4 dma-buf series [1] for bugs. A
> direct read into a dma-buf registered buffer that covers [mapped | hole]
> of a sparse file fails with -EOPNOTSUPP at the hole every time. The
> completion runs outside io-wq, so io_rw_should_reissue() lets the
> request be reissued again and again, and the CQE is never posted. An
> 8 KiB read of 4 KiB of data followed by a hole took 348 device reads
> instead of 2 before it returned. A read of 2 MiB of data followed by a
> hole had not returned after 5 seconds and had read 15.6 GiB (15932 MiB)
> from the device by then. Only exiting the ring stops it.
> 
> [...]

Applied, thanks!

[1/2] io_uring/rw: don't reissue requests that were issued blocking
      commit: 0aa299f153e3a2213d602fa60423aa69b71769f4
[2/2] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
      commit: 01220758f4d15507c2d092ca2af2fcf97307cd2e

Best regards,
-- 
Jens Axboe



