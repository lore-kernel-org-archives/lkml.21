Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610098;
	b=Mj7QSkfTrvgnGq6eX/lJxdAP7QZGQoay3z8kABB+vQlHo1wKyYOTCU02I3Z1W+6GiiO/
	 SAFR2y/LC5L13WGDyzSwx9ZQ/Hod4c3whVPDIE2iRoWXKG4WuLGInJxhoqS4RF6EazClA
	 PGeYyjTlVbMsG3kRnwe6N/d+YAOPfxE+VDb+aZ529+ip5fo989zp1NCIHH76fnT1lX2hj
	 S13oAQoBSa0kkl2BkIe2TQuPeDO2+fHPod+7K2Jvt6XepaboQksVSYVOqhwY/crlKDpJt
	 TT9VIbsNtUYYHRCE11ezeDNLpvIlvXJYHz5y9kAjLJK7K7aG76L+cQ7NLLbD8dARdTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vlILp8nI/0UAOwGXaEzM/N9jmdig4UOyBCELVYEnK3o=;
	b=HTKWep3Kk/8Qr7bqaxNbxhUcXhHUmP1s0CVGVF8lCP5QmyR3f9/rZl7z2VIW6xfE92Bc
	 rXou5bIMDvmh0FXh7J8G2RNQb4//mfJtCOGzAfnNES5EkD3+RMqT8ZVgFt1HQ+L0PCNro
	 t9Ew38VfIdxz7jtqAjyBTbHTUg8DSLLF37i8/EMJAsUbEWt2rTfXGM+cvl0fzYzelDkBr
	 otwNXwK5G+2CTWw2dnP7E5SQhkZj8SYHrpyHrJ0jQWi+MW8+Rw7S8inivcmVVk8n70tN5
	 RsjvCnIBohkhPDYgiVwR4wqC9t700MHCcFEzzN1rgm3U2liyxun3bpPYqKUPVhOUYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gRrE2pOL;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD04606A6BC
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD04606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gRrE2pOL
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso22257227b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610097; x=1797214897; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlILp8nI/0UAOwGXaEzM/N9jmdig4UOyBCELVYEnK3o=;
        b=gRrE2pOLhF/PsdPk7staGZLa2AF2tivVO8hx5eW8AKviw5l3sn9Oxkm9LAKwWAL044
         S8eM/OiJgJplwfYS1pSQhLfbJjiWWlrWee2PhrPTyUv1f0GnWTwcLwXlmVvWnnbn4R6J
         OW63mGSoKPF2DzmhXnDzg4yFBOqhRYdkXWx0I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610097; x=1797214897;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlILp8nI/0UAOwGXaEzM/N9jmdig4UOyBCELVYEnK3o=;
        b=dFdPS5uAw35DFaT+waXYtqZMBt7U6mTJzSlw5jV76peOT5OXyJ4IaWzxOu/MsKB5Q6
         PZefrVBv33CS0HiTtTDz/pCywULhsmrLQFSsscmNLpFDAT4Lv4SlKtFE3yv7QeZVowvp
         u3phRE7BRTCb01nphXcsVTsnLROUCUAKlsvO0lV4ddRFS6VOiGxXYmvFW8qK/nHbXkgT
         EnYoYCXjyuoPeRkXy3JRzimoygkFVRwKDAP9grspXXDEhEByIjDJYOnGBePyCXaQGnnb
         tv2SmnvWtcP6Ao4Ff2BOj4C+lDWfj1QgXKi36w4gRVCs3uwHpezrM9Kdpdqd8d4K9pMy
         uG9A==
X-Forwarded-Encrypted: i=1; AL+hErHp0UKGTDIuqmocrmma7ymSur0DFLcDb3egb9lkQwAts8PdXOp5z5374KP5a8jZPYK+uZbBD6/jq8hMPhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uESKwDgnHFd15ZBR7l/1HsxYN48Qj+Ds4B1d0T1eU7XjRfzhxvV
	aftMESEOpmsVJrcQBAn+sKPTgc1DD0Uu+QXFdnD3V8pNZNpEN9e6slO0/lHWuYWpyIw=
X-Gm-Gg: AZFdTZf1jii+UgNFpK/TWPO1TLpOvZzmGcsPQuP9uVYPRmdsPX9zZuw/BROEueGJ0rS
	JfiarzUUn29Cag417uEpzqNn5QG+XHGGqNzMr/6DpLHf5hUKJoEg5wUH3JWLPYSYVnDSym3ZYk3
	Zd0+2rIr+8mFXjzFJj9D92u5JsO/mUkUOriwjQpCJ29wArxb/aDw34J/BcWgp/lOJFfZhpJ9YWV
	v3eLBWeyAqVQkT/kWtFjm4Vup5c9LFS1dRU5EVHEjuA+xSWgIiI/QViRI3p79hQXC6guZjTq3Wc
	S74h+WyZ8GG/gxHq9lZtInSA0cPZfjDSiHQdBK5+B37bfzt2JvfqIenNQ5nB4TSWU3LCUt9hWSt
	hXBsxidiLZcmfEUjez9RdzDr5MvE8i+IHx9+P9WqxLxNfidA4dlzel2abRfCwQDi4qTnYe+mlxf
	piyx9dvVOxBchqBq4/NRXr806OdTNpWvXwDL08QapxMi03U9X7rxLP5pFqQ/Vp9fWgEWY1ulgzy
	/WnlXDfRi0/c3hOjli4JSx3fyZ51kFtXqPRwZhfpzOqG3gJFDDb81Eex1p0CTi7lleY4IRpWaNC
	AqVX8NjAf/rPjL/1kKcO0Gmf8tVypipznw7BAg/uU1Ey/1Rx5ZWVp0irTvqvD3jsfGe2CITMzJD
	+U33gLwQfqgwcOBkqHlSmEs6bYK9lheLGUMkrTrZoUTNpIqhkB41vL1BNaY3a+tbC1N4tnhMzQA
	9V3tzHLD5kwExRnsym1ORINJi1P7qL5hfxyGrMiv5XApDE1qozwCISp7wp2zIlW4W2lb9hsNo0w
	THOM/Qb33XVOZMwOHw29yw=
X-Received: by 2002:a05:690c:3391:b0:8b3:3854:c294 with SMTP id 00721157ae682-8b660d92094mr40865097b3.46.1796610097496;
        Sun, 06 Dec 2026 18:21:37 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm39748607b3.4.2026.12.06.18.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:36 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:34 -0800
From: Chris Down <chris@chrisdown.name>
To: Christoph Hellwig <hch@lst.de>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: Re: [PATCH v3 2/5] scsi: sd: Fix data corruption in WRITE SAME(10)
	write zeroes
In-Reply-To: <20261130091746.GB12202@lst.de>
References: <cover.1795967558.git.chris@chrisdown.name>
	<acdcf31694b29dd80fc9f10a2509121ece0b37de.1795967558.git.chris@chrisdown.name>
	<20261130091746.GB12202@lst.de>
Message-ID: <axYYLg2nHGMFwOaQ@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Christoph,

Christoph Hellwig writes:
>I find the subject a bit odd.  Something like:
>
>sd: don't use WRITE SAME(10) on device requiring 64-bit addressing
>
>a bit more useful.

Sure, I'll use that in v4.

>The comment seems oddly misplace, as it doesn't seem relevant
>to any of the conditions.

Whoops, it was meant for the get_capacity() check, which I added in v3
because sdkp->capacity is zero while a removable disk has no medium. I'll
put it in the right place in v4.

Thanks!

Chris
