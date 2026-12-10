Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908824;
	b=EbAXaQjC6jiMVkPx+xlH1JtdmLsgGH5Vo8BvctUvY76jH/TBRWq7pDQQDbqFJzMu9bv8
	 pPHD5+mV/5JHeZqrN0ewQoXgha1vefDAQoFZnhsXI2HRkfi/MQ223UEauCUbiC423+qK3
	 Ox+A1DBcM5zRe+PyiYgAd7c3i2bxX4S7xkC90EdzoT3Hg8/dNIcpx9ifNPE1Ce92py7pF
	 lOSt7BaYj4zZDRSvS+8h+FjiUXt8wjjXUVRVUTagw7kt0GCS8HEdDEvKaLwaaJFS2+G0E
	 8F9zUvVTERROUYNC6Xi0FGuhCVNmUm5cV7vrpeqkXTacGG9K3uJx5be8FqO5ypj3Z1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
	b=BtbnPoy5SDLRoogOsHOMfvVJXnddmBBkQYsuja9TSWivqIsTsza7euBzLXPnMOAyn2bC
	 A4+MXcLm18AWvWJRi+nLtFuM2MvprDWaSLIkU6+Z8xwxKJ+rObN7do8ah2SBBm6GC8ukf
	 LcPwhqKX/kWSwqr43Nez8ZW8qxp7QGoivWiTavZy2wp+BwMq0ATAI5ovAIQV8JcuzvxIs
	 2VQZhRh6/8cr2y4d+EoQQSVlh7y1xopUPjJ5g+KcIUcQUJhQQDTw4ReVA3C85JUi8WRQY
	 lpXImcYhk6C4Llesg15gnJ6C4p39Fl+n2thh9sbIoe7J7rpk8mPlay1PZumoQKJ2s4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrV9doJ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4DD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrV9doJ3
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so104169766b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908822; cv=none;
        d=google.com; s=arc-20260327;
        b=jlw/b70wUwaXbXbcZ7KyE6tGrLlCPlga/9KjhSD5X/Et/kx3KOorrBbOK5CtmqQSq1
         L8fT/5Mrl++O4DvsDGdv3paHxXh6Ytrso8ZLOLAi8qwrNviARtGLyN6c4l2XmpPmUpPo
         21Ns74+9lauZvDXteKCbSxjwlik605VPPeZ349UMVwcZSLzWrsksXKZhFv0Ay85OcIRL
         LKglTPaw6jWmfBSOW7lTTOCCnlKAgg+b7hifeg5QcuUy0+YU3feOtVuml+mEcGkTizEK
         I/RtZFnP4TzgB/EkZkLG+j2HkAZ4Ol72frkYOuIItVMmQZyP7lUnzUWhnVLPA9NfOayi
         qbiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        fh=EKsXWnJom+w0Ip48BGEGxRHqZIM8xoLc1ShTB4uB7DU=;
        b=hlywk8sYwHJuRWO9ubCXBG/fYXfrkaQ+FF8ioT6h3kotSbgYthVf/PxqNqX9Er2H5F
         s1drcZ+IhqVSFI48JdjDwY5gmlONvLJZ5Qz2BlQ6DORoOnAHyuYjdeW3zX3iPpss1woJ
         E7xIXUCgWLw+AWbCxFEoCoG5WLnSd0zHH/YtGRx0S3JJzxiboVqsDpugJFZovVuncu1w
         ANwnVNeVbjOPBbkS9s6JQe9rhRgdRYAhgSkQsRiLi+8gPtAlHh+YlgZvBvRuv7TiXXW+
         sKQFpHppofXx0Qipko6m9BXizHCZ5VRZDlO3IDUKSMNHZJY7hcBC8MQWYv9UxqXNJrIE
         1RrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908822; x=1797513622; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        b=qrV9doJ3G+5QT4oBreo4BTA5LhxhJt1SMj2aCxWOByqskKaAcBUQ5UUsQeUeKIvi41
         Gtwca4udXNu8X75jSxnmcv78D3mUSu6y+5IHFLv7dzf+1qd3E3kns0juTIcHzKv4VVQZ
         NB1b9EIr6A4nXObddgFLjdynBTDfu6hRIa+MjirTJBOeZhPMnQKibB64sQzo5uvVny52
         VVhvIFSYgB1/f5dW/RtPjKAMqhW7lLU8JqtA67JtuAhG1U8flt+9nBSKdSw4wRdPXFGt
         lbiRRXW+qoc2c2oOIBNDhqlVIaVihgGrSR2xCbWomd0sGgkHAb9pRwEcbiCcUKDJd7UE
         Bxjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908822; x=1797513622;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        b=lYUGCxpLXoIBgPQa8Tv8G8S3M/EwdCN2+U4zrObFb27r87U5Rp2epxXHc0Nji3I+DB
         5HH/+my20Ly1aYKw9s4YDabW1V/LvZ4Npbyok2WerK+swaOI3ypLGBmzMX1lST/izT68
         QmtsNZ9ifLFaJKhIPkbV8uwmSUbZH5IJf8WZOkU3iYK+a6jiyNRBMl/buIdTAhHkUp15
         L0DKyGA4UJTIF8ENj1UQtpdYWfsG97XOEe7t4GyA5W+vWdcptfqHmdE08uSUjVuE6DBX
         iDOrKxoOsZpGiLk/+4ChdVxVl3mHW+ijny02uK7z7TjMcjj1TiEFZRm1RwWdzMmAtn2p
         ltyA==
X-Forwarded-Encrypted: i=1; AL+hErFcVn83Tl0HC5A1vCNTIN+NZ1bI53auLoFxTwq+Tq1q6JgbzH7MliGqrri9p5H3NT6vaihbr+/WK/gzhZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S+GK/dhVZPh0Pf81qUBtKnB0NuNbU0okuYR3eZgKdmtp4X5u1
	F1yVgf7B959ZpoMA1s33NMhGUW04FHmPYNdkect9hv27rKS8LAUS8F0YdCOX6nDD/oYfDKwkoDg
	Dy5LS9PjzLqxGrR104QS4bZS1I3N6mgo=
X-Gm-Gg: AZFdTZfZJQNYKdXACp/hUhHiOjcVlsmdrkbnfKi0Z7h5vc8MzRO8yARbxOuIkeB3TAR
	zvtDg3bvm7RQHLqr8rYjKX2KGp3xr8GVkOWyGLO8Olcs1rYsW7FwWsfNv/5etSxEJi7fq+iRuS9
	xBw70K7PogWkvMS2lqEH2VI0ixysbidXz8ZUfPV70cYdxMImhRPkqkwhkt/pbzP7eyYxeNF5kvh
	iF1JHj7daQv4GE6vp8P+EWV9oxnq8dzFY6zruLYQ6Ag50hIEPeUpgeiIK5gpprzG8RWks6MmhWe
	ByFVJBOTPECzJ++MiXECmMXYnwkWeLubDgjAwfINgZe0E3YDpoZOKdVOHMdiTwzTNmmFMpSDnu2
	QB27gFmn2ezzjd+38J6DcbKHuT8saRUw8Lczor44iUe8AjwRWG199Ja3f5kU=
X-Received: by 2002:a17:906:b355:b0:c4d:18e2:e66c with SMTP id
 a640c23a62f3a-c5596459883mr320643166b.18.1796908821987; Thu, 10 Dec 2026
 05:20:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208141559.4153-1-silwhat96@gmail.com> <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
In-Reply-To: <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
From: Silviu Daniel <silwhat96@gmail.com>
Date: Thu, 10 Dec 2026 15:20:10 +0200
X-Gm-Features: Aa3M54pytKvn7Z9S0GJqGBpg9QZCH9aKZPezdRkciQeVxA5histU9HK5Ctzc7YI
Message-ID: <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, 
	josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com, 
	rostedt@goodmis.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Applied on top of v7.4-rc6, same box and reproducer as before.

Without the patch: rcu_tasks stall with iou-sqp as the only holdout, nvcsw 0/0.

With the patch: no rcu_tasks stall over 300 s, bpftrace attaches and
exits in ~4 s. The SQPOLL thread still runs at 100% on CPU 31 with 0
voluntary context switches, as expected. No throughput regression seen
in this (rough) fio test.

This seems to be the correct solution, as expected.
