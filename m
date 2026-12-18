Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629077;
	b=hRcp+gpzhCD4s0vxKTjrhBU2BUXYqZunOxe55mBA+S22BDUB4VRuvhjRnWiJmVTBQIBY
	 nrVyugZJBjuZVxRszym0neBgCpmN4g8Pwi1rngSXtb32BviHrFuDZ2YiY/XFrhuJZYGvD
	 u2HHYq27eA/O5Ndz4nMZ4E7QEDqVWsNESXxYxzGoUT86FjCEGboSM+9co/MjPX0m22ruF
	 AteYDI4b57bGuWKPPxNGh+BvlWRW9sQVZSojfBt7UZJpbPSjwHtjlQo6RPaVSb/eGS9Ns
	 lUsw+CvkM45CY1PfZsZWT3dTX1oVKsAiryqLrOuBqwWxOlw+wq3JZKoDPDEMQjYJAow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=iWtG4qh/3pC3DyaVJz0H1qClJ3bJEqYNumFxF51f3L64N9XMS/Qbb4mqaVcG9ciIF1rA
	 vadIWQdQN5/Hc2TuurTQ/lX0V53NmTxq5ANsKBsxmo0+4X2XSUDJYlHp8J/+tK4irkihY
	 WGhAE7h4YgS/HbfrNs+awu63JAsi2Tccir5mhA/tHRwQM75S6rmS9BpoO7p6BPHF1WFY4
	 tk1QYn259jGRaxLqJw67iOzx0+QTu9B2cj2djWcUkM+/DdR1TUL1sBNmYBjSHI2upZYQs
	 xekUMZW5PErRoOqKx8Hub4Q0vpgJx/ZTguWyi14cp8vFCuDExrhEDT706DZtafBVKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF474606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF474606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50aaad19fbso283070466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629075; x=1798233875; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=R3ZVvfnzO8qAdsDwYtQLOCKmepXLXuxppSujctg9C2vt4l+RGKkWKcx7DGZky1Vyk+
         u479fpcylMFOePyYaL6ouwEF5J+v5Fjk3tQBVrF8DjtmDSc9laUlrzMi8qaDPx3CK6N3
         C3q9gu/JyrmCa4n1iMTu5DA09mbMC3a97kAT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629075; x=1798233875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=ilzvIbdckSv11yPB0x/RXzmdXcz3GsoEufjF4cZnxmLZhNMDiw7oOWSx0t1Ius69Id
         mopAb1l3qHiiupjODUOxED0jeTYb4zpyy8sKsPDMXEk0p/ZLSzV4rBOJlPzgvfWdWTid
         ImLkF/5q4RVc8RoQ/kmpxPkrSP0/s1W6Q4CfQaoEKjMeKJ4BVBRm/S+eiysJ5u4uEW3U
         sQuf5Fc6sxIgoo47jzf52KMN1meR9oLJKd0I1AlSxU10o1FKtq+eMnzPf8lHswSCJQx1
         ausnCutRT+1wExra7BjRhSScbNEeSrJ+6s4ib1U8bdrkCuR1R5w1DRnKP2g0t6IWpHAh
         z99g==
X-Forwarded-Encrypted: i=1; AL+hErGxZdMEJH2Q1A8rpS0WlbUSbeid/D9q49HrGqr2kfPOyG9Xd9jRjTIeNE11QhW/xbsGCE9LNnrTGzUQd8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUqd3ogXT2CY8YXb7CuY6sN0qryba5pGxBReFNOEOVFevejfge
	hFEA1PdhW9SdJu4gKI2rkJsJiwNfTDIMyEWnjOGvJxtHQO8a1B+odvmdfPCrGuR3xORnFf2VCT/
	2nZ/5yDQ=
X-Gm-Gg: AZFdTZddLrC4D5KbDNGl3tsg7G7YSIwXjZ7Zf2GGBWoqXL/9zeeRP4FJwk1w2OhWEpn
	vJehzMfZwPVvAHvtk7sBWMW7G0Df5v+tjc5lNGMhcbpwJFQcgrmETdmFKyqc7UI51yJiTiPaj7I
	9XTXnUm6YVT1o9A7Z3BSGf6nYHinJNyRcyY3rN2svrIoXpVBglnEuX50irvOqmrqnpRHPq1LxNb
	LruKcCu12nR+SEOMLPi740HAX14HcgsQ1jQDLdjUWILBJZIeGCL9A/fmTPlRPVKwSGxn+WW2UFy
	vrfl0xMq3HX2Ebgyzxfzepz5VkSVZoxF409E1QsbzEzVn9PvX7ECzatTGxvf7KEuvD0ekjC/PFV
	4M7wEz8qlUcy/lKqs3teQmVGpS3Gpd/z4sgG8lq+GATiLbStn2tBVlK/+0JcwgJlEGTkQ0bweKk
	qlguFZNUTgy/WtaTl6F167/XLAaz9ZNaq6AgrEmvGeM03DATA2R3X/xdmdv/giZTq4UixjmIbw2
	KKoDm/c7WeaQpeFj47i0+5iPLFoc6nwuvRipMMKviI2j3eWyQeyZyGa4kJZYvxS9V5mO1aB2TZK
	qNFNOVWxquul+2PdDbQa6eDJBiqiSGgkMYW27uqAmjzixviM3Vx26IVDzhDlBDmFt0pullat92Z
	N/RAdKj6Uhb3X3eMN01pL6jAmyzfZ4ltOknAtxgL2ZRORXg==
X-Received: by 2002:a17:907:608e:b0:c55:73fa:c750 with SMTP id a640c23a62f3a-c56bf841bbbmr306932366b.8.1797629075344;
        Fri, 18 Dec 2026 13:24:35 -0800 (PST)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com. [209.85.218.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5889cff0d2sm60467766b.41.2026.12.18.13.24.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so345031666b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGKPja9u9QBsM7uDLc+7p0/f0vlOK6ciSDq5aUXHpccd2NnEA5GujkRY6puYK8BvR3sGaVrXVOMJKcXeU=@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
