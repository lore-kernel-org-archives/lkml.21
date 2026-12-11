Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012757;
	b=mbYOuf/XXYKZg5tvoHdZTYFPgN5xGYpwlcVUrJqSJTy6fo/LhvgZ9kXyizleHh/lyTlk
	 9Jc8qAY3oQJQf0GP64wiZ1pHWQItTP7SmqYughQnNf3QxpXqIiTDM37mx12Toh04ApYJ1
	 w3AJ1upD81frb02sJjIsUs76NFMU/UCHJcSe26lX6g2kWIOuieBz22b5M70omrIxeDHrD
	 7+hYZ6UmMZWgyguPQWO5Zcnuc/i4aGnjMmt1k71/eS5GmXVl+ShLrogJH9fphjX5v1ehi
	 5xIIXuVgpWNacplqTr98rp/IuRb03x2dgNRiLlgmeNZr4pI/cec0pew6evJyaYQV0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012757;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9XZEaV0I7PuPG26NBykA10NfXfzXvonBIsvUcrev5mY=;
	b=BMACT6lGhNPBGudWq7EZLVNYi0f0icDVKqbBV9SPyGc7KdFvaWlqQiDZjlAKYvRYDCfV
	 5xH4EfUNp04WIKYD0sV+0mp7ux2sbfjM08lqDjPjBQrfuQrPyaA1LJ8Mc4cos9f/ziHv0
	 vIDChoMJXzFvBdO5ZUFp5Bcs03vn2HkoEGHFiB4ALuuTiYK1jdFabit605OXgXqp3uhoM
	 DMZW8gywfqLB1QCTqwi33fxWmmp2PaeEUYo9vBFp8cOeEbcDZzux1EoyqXCPh7st+e9Pc
	 X6lamuBF18yRMRu1l17R60a00PeRULm7g3D16QAAEnHnNLbMWdsEpYPDKOdKIJsflbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=oM14qTgo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wMah9NfL;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461F7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=oM14qTgo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wMah9NfL
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 73D50EC26EA
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:12:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 13:12:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797012755;
	 x=1797099155; bh=9XZEaV0I7PuPG26NBykA10NfXfzXvonBIsvUcrev5mY=; b=
	oM14qTgodYB/jDZE8nnX8xfClqEiSuUkoVlDV82kwOTVPdgsWwLMFIac1TWB/rw+
	XuCjIbIZ2V0wb0rK2ZjJ6ryKxjCbj+Fvvb9HtrjERyiOWqLi/3KG7iwHy4fJnIAW
	91xWZVI0JgUxETNArd7ADNQYWe+fn/rSV7qyCG1yloOQ/bQHPoCDLtZkcUofXtiT
	xctO2F6jrkJ7+Zz74xQuwrZ/n8LHe6c6ZulWql1h+2SRQvOS1xHq+IjVkMc//c3l
	miqOPTPOvc5TWRpZJzxBFtiu6HMKowE5cJpWo7ghGDwglzGcwVrpAwagyexkCu90
	+jzQuCcoo79PyWiDbzJ1nQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797012755; x=
	1797099155; bh=9XZEaV0I7PuPG26NBykA10NfXfzXvonBIsvUcrev5mY=; b=w
	Mah9NfL28fpRQyCWz/0rBWrorlFxaKI+1fXaYaTtxmPlyxUZTxuulCRbZ8FKyy3s
	6No1mDrWgLGBfLvYHmatv5j/87yZC+ebtIORvRhyaKH3iYvu7dWflAxtqoolD2x8
	RVVSpnSLawKgDU0cZ0liBOdMdj27sFqiVkiyfUjJDb381joEWFgRorjeczCm946F
	iVT6zTOJdf0hZ4JMN+Us8QFBLC7RN8PaKqz1Wy1pS1Ku+FeI7bVDmXD4s9gNovr7
	pT0UP//StgEu0GcJmFjVOFNc0mToNL/K1av080yNcP5tl1TOy2kRiNk4dZxAjPF/
	F96Y1h/xSFVtfQB9IN/0Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797012755; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:KhvVAIXESIUAhmWYFlwmaXfSyB0dmNIt4Vr8hV249fBToxa
	m208LtlyjdvpeGKaoUENrfUXQHD7v6rBWHESB1hzlEz0pfBF6UYkVxzPOAiFHxru
	BTCsGcmNmq0dSgozGz6JDem5QPyKD6mJYXaPp9sfuedIV8uj3Ntg8PwZVrH8vaF/
	+RzdgplpqYjxMwyUEmjP4iS/VnvmE6yKh09bF5X6Wh2Sq4Zxn5MLt6uvQRW6gKvc
	2EGsWl9xXmzOtKTiy3QKOkgT07VJkwXfkiM1zmHBEEIxEHcdt+9VtZmgFrw27RSj
	a4MOn1LXR/D8mhfq0uw0z7g+1NiZZ+duuVwt9GA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xdrVlirL18FmfR2sOJ5AzosgdRDu43xEE5kZObiTf9s=:1cG8B5FdohgYfPlPi8rFNBORrakNjGp6DCAn+/WzQH0=;
X-ME-Sender: <xms:Ej0caxHMuND1M7mj9jw339NKMdDVjvT4w07cHC0Et-hN8FTIi3xgSA>
    <xme:Ej0ca3CXYVKbW1O7O5LgVlx3MIuoornxdYBMK019aepBCEACXR_aVXtqtPI-xK7bo
    0M7H90w8-bVOEX_6d2odHtqZXxsBuPIyBLnLnvqGpL_9XW3FhCHrQ>
X-ME-Received: <xmr:Ej0caxXvkMS_3Xu8ZML1OE4pz6FdzKjtpndLTQ21DVaEQaDMaC3tfNL1M1iXJEVMUpKDF_Xh3-QT0hkwmBKP5eoyDTyI96FD9cIuSCFQ1NB1yD4BHQ>
X-ME-Proxy-Cause: dmFkZTEbaMJXc1QnH8+Of+tC/fo5ZzUQEGN1c6NXvOltlUvfCog3RzO8B/UKIcIs8lRsbB
    kzj238Rmrjmer+0iOWCeyXGh4bKQsr4MtMvmq9rTTIWp7rRCrFd2vVP8UHd9WjEznNIjp1
    agRFRx4FEwv+fekbX6kpUM2HBsSOtKcZ1XUGY7cTwjtu1lC2ThNiDEmn3oSFrDf79nikLX
    fdXZihtBfntYazpPpq6ZHK8Njx20hYlutaivt+k/aAVqV+PmwoVscR/WMFvo05w27pGL7s
    2tBduA5iM6UlzRh7phHwscMX5nS3L9T9nDy8qmCNN0Zn+aai42t9QeYb2wj8hKkgf4+2D4
    eUkKY+I3g10Jk6baBfZB6FUfkf6FR3Xee1/hTgyoDNgQrNubAbe7oyzdV+FLwyWlzNshLR
    QiyOH+l/8x5WDMyioXLEQlg0QgXGmV8lmATRqnCu5jIV6K+iPmJhfjDsHzKF5Fxj+yfJYs
    PIGtHqcQTNNKPfeRNHtQvVGrNmHYT41/kM+8rqxMNlPAJM1aGzfpjwMuelMXmViNhzrvCH
    PhIdWBM4R2tqxjOR3iN0By9qnXhp96N539jUsNZyyxqLhXqIV+bTd0vTGeYb1BanvPz2Db
    mg4u5ofMXZ/CppwvZ1FhiteF1FaTJE1lrwy7xosgt9ZmAFWfKkcdYIcZUJGA
X-ME-Proxy: <xmx:Ej0ca7oJLNgyQHwHbDbKxY2-CWUrPOOqnizJEp99NQ7vzeyLYfavFg>
    <xmx:Ej0ca9Sbz1JC1Siqw-J2mh3WN5wpDp4M3MJD5W83yxD-obMJ2Nkt8w>
    <xmx:Ej0ca13MPtYgWTZHJSdzOItxRMTjk_LaP8yuVTQ9p75IHgi-DBKspA>
    <xmx:Ej0ca5BPoUOxfuSIgVUFuKMlm2Kz2VM6mCvtPkWC0VHjYFhuhl611g>
    <xmx:Ez0ca6DsPKT1XvzwnUQeA5_0gaMm-QZl2WI-OFUmG7zSgEE82-HkH3UU>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 13:12:33 -0500 (EST)
Message-ID: <5aa3ed39-b38b-4a8e-963b-993785364fd1@bsbernd.com>
Date: Fri, 11 Dec 2026 19:12:31 +0100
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
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>,
 Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org,
 Horst Birthelmer <hbirthelmer@ddn.com>
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 18:31, Linus Torvalds wrote:
> On Fri, 11 Dec 2026 at 08:38, Miklos Szeredi <miklos@szeredi.hu> wrote:
>>
>> Christian Brauner (2):
>>       fuse: make readdir requests big enough for the largest dirent
>>       selftests/fuse: test listing directories with long names
> 
> Side note: I think we should not accept insane path components like this at all.
> 
> Afaik, no actual real filesystem supports them anyway, do they?
> 
> No, we don't have a real system-wide path component size limit, but
> maybe we should introduce one instead of just saying "PATH_MAX".
> 
> I think all normal filesystems effectively limit thins at 255 bytes -
> and we technically do have a
> 
>    #define NAME_MAX 255
> 
> in <linux/limits.h>, although the VFS layer typically doesn't enforce it.
> 
> But that NAME_MAX means that *userspace* already often rejects larger names.
> 
> Let's start enforcing a real limit instead of doing things like this.
> There is no upside in being silly and accepting garbage that isn't
> realistic.
> 
> I've pulled this, but I don't see why we are bending over backwards
> for "look, a bad user can do something that no real filesystem can".
> 
> Now, there's one subtle reason why we might accept more than 255
> characters: Windows.
> 
> Apparently windows also has a 255 character limit, but when they did
> their (completely broken garbage) UCS-2 thing, they made it be 255
> UCS-2 characters.
> 
> That's not the same thing as 255 full unicode characters, but if you
> translate it to a sane format (ie UTF-8), it can become 765 bytes.
> 
> Put another way: I think we at the VFS layer should limit path
> components to that. And because 765 bytes is such an odd limit, let's
> just make it be 1kB with the terminating zero byte.
> 
> Ok?

I had increased that in fuse beyond the initial 1024 char limit because
my previous employer has an actual use case (S3 to posix name
conversion). In order to test I had created

https://github.com/libfuse/libfuse/blob/master/example/memfs_ll.cc

Though, I had missed, though, that glibc allocates larger read buffers.
And yes, I should not have increased the limit to PATH_MAX, but
something like 3K.

The proposed 1024 limit is too small for DDNs use case.


Thanks,
Bernd


