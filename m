Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370905;
	b=AFpKA2MtcHVwCd8iZ5zH1wulNxKfjs7SxGNFyfQ+/+clOyNq5SXtWRTJ1CM02n4F99YU
	 s8Vo3wljUdbjtPvvBFKWNIHANEvQjEP8Pw9Mws8FCuwerzDstq5hD2njNAB13agc2Byln
	 +ABCsRvpg4cZ7thAhCbH3nIQErfaYl+cQehDLiJDyADM+cW9oYrVpOZ9tnMQ9CNfxK5A3
	 Ysw6W0sC1OTv2Apy8cHjneWa8Ro2sJwrKSVVZ6HM0XPFaoZl7RMZ2pjVCpQhQvX+st2u9
	 sKBL4UJbZjTwRCmIJk6S1yKlGCAfaj+M2g94ZS8kL6AiEQVe83e/ykfESe78a2p25hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370905;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
	b=JjAbGfuDu0gwdNLOTEK63/6Iug/bdrz2FE35CxV0F8lmeK/24bConNcG7JhDxFfqxZKx
	 jjJTvnYDToRhu0UJy8TnZOhawxYH0LwpQO5eqK3upYTN6ka3bEbXOUPFFvTotiBu5hhcs
	 BBp4AIn9Wc3uBlzLW+Up7MN2cf/q07zRynX8mec77kXHnq+SyCPxUkq6M4DRaEyp8zZtE
	 1uiKkymsAYL3nRbZzFzxXkfojEh15yygQcwVhTYdYCCmdhFSn8cugQ7SvDjv2RDpOufwV
	 M1OletrtMvsuxapZldySh3fMHKqmIXC/df/gtOb3+ENv9QsFtv4ozxddIN5CW54t+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="UU/blVNE";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="RcN/7NYk";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D413A606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D413A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UU/blVNE;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RcN/7NYk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796370903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
	b=UU/blVNEZ8ALkAXn0ZriSwCrHEZwoYdq15t0Wka3I2axNeWI/RtQsc78/vg9NA125Wcxeh
	1cXF8L1rZFuBNs98Wmy0ZLcdyT94ZVPWayiy/4YIZRi3jeIMaceoZyIq31bphBC8v1vyE0
	tv0VH/EufaLDeMUPxjjj1oPh5BI46bg=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-660-wOPfv5cgMPWf6NT81xaU7Q-1; Fri, 4 Dec 2026 07:55:02 +0000
X-MC-Unique: wOPfv5cgMPWf6NT81xaU7Q-1
X-Mimecast-MFC-AGG-ID: wOPfv5cgMPWf6NT81xaU7Q_1796370901
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35db2d6b3so3810455e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796370901; x=1796975701; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
        b=RcN/7NYk8K/QbY/QsdBL/8JwMTVULZXghV00PY387T76nqRweiOTOjW0TipGiejfBa
         efyf7B0DnYsQn5Dqq4gvmiHVXje4bdDLMejO99v0s3GTnaBoeCO9jZZhWu+skXgpHFev
         HLlCWkuxuG+0lzkykW2WajiHUk+SAYm3iCMRw1/L5BSAEY53UvZgMP8fiDvJWO9N6DVd
         ERdimxislo8QweInVQktjBZZ79X08uCnt/LWmT7x5gyhwsnwRQsdtvo8uKGCLHHlbcy4
         KqdBocWXUd6o6U5aKi2/pdsA349ibxEUMgy4xjvzIPOZ4ow/kuSM3Ae0lZ3NG5af1F79
         ZsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370901; x=1796975701;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dGo/nTkGtUJaYkcY1LF0Z1gQa5CjzASj4sUzS5Qw0n0=;
        b=IBUl9NXo7TrwoE7JyWpE0qxY8TXhcVZvXiYgPeMW55SMKmbsCMvQ+r1fr8slUpCrg0
         x4ioGV1FmIsJfhuPGvXm4LORBYwUJ4Ai31DIL9+Ea2JrvMaLcXfdnMGnDxlveBmOJMSZ
         ylBxQMUgB4CY/a2Z0GvK8Y77elnY6KHuBu9QBynjVuAIjaOPOdhR0Q2HpZ0kJWPEbJLr
         DBp/D0XwyOrjf6qIbKmWdTzLcp9MhYbFoaipZ/sUvh2kH5n5hrXLZFu0i/5XXtxBoQMh
         oUq6s1BTlsCFv+7UueCP93V6maw7ksO8U7LNTch5ZocNORjrwF25gDgQi1QFgdKkeFl2
         aqbg==
X-Gm-Message-State: APuU4Z+htesw2fquYBMdqIqc7G0iGRdrYuqIOA9Hdd9OO/SmIJdFNcDe
	rhK/YfKdHdo6qNBA6kqKC59t9pHEarvMb8gPjySgdBaZSz/OKHy63qp40tTuXhnaXhcRSYCm/dK
	SUnBE1/3J1BCzNxFMBF1AJuTQ8H00J75mAjUQIhDiLaQ5kAqpWmi95x7NoDxVPuMXsg==
X-Gm-Gg: AZFdTZe+n7qKPdweHsCXgbu1bpK/TfzAr30dE83Vwzvs4PrYMYjwa+yMNAX1AC7kQrb
	U9H+DezAZpefca73go5HPtzZevPph0IFe/OvXIP4sQVzkg5VwY4sRVFTWfMyIvLZI5nJWgCgFeS
	AwNLP4lwbOxOppPdIOSFOFeIqMSC583NdOoQufYaCZ4DWp07OqOSu9BUyrQlrFxh+iO2kFeb6WR
	05CCEsGc4T8CwHVRxo7D/I4bGDZZe81JKW+vwnPTPv7i8at2RkREhPOKlyveO/7cInf/Uo6aABz
	n0H406PgwAzCfRDeJOzdP9bcN13xem8H4SJA/OZUxev/TFe45oFRnojegGJ+h61V3gSWhAqaCof
	IBLJ0tiLyUiyX4Swqb79E/ofdrMptNw3wkUyrGqTkIA==
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr19636735e9.30.1796370900701;
        Thu, 03 Dec 2026 23:55:00 -0800 (PST)
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr19636265e9.30.1796370900151;
        Thu, 03 Dec 2026 23:55:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea297f3fsm32465155e9.1.2026.12.03.23.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:59 -0800 (PST)
Date: Fri, 4 Dec 2026 02:54:56 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
Message-ID: <20261204024719-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
 <20261202020853-mutt-send-email-mst@kernel.org>
 <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>
 <20261203014921-mutt-send-email-mst@kernel.org>
 <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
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
In-Reply-To: <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>

On Fri, Dec 04, 2026 at 03:56:28AM +0000, Alexei Starovoitov wrote:
> On Thu Dec 3, 2026 at 7:00 AM UTC, Michael S. Tsirkin wrote:
> >
> > I think I will just have to carry an out of tree patch for now.  It's a
> > bit of a hassle but hey.
> 
> With that attitude don't bother sending any more bpf patches.
> 

Apologies if I caused offence, and thank you for the suggestions
at optimizing the monitoring program. I intend to forward them
to the vendor.

I merely meant that until that program is optimized, and given a kernel
change does not appear to be of a general interest, installing an out of
tree patch or living with bad battery life on this laptop seem to be the
only two options left.

-- 
MST
