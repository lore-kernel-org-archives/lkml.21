Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058326;
	b=XoXjxgLbFnFjRVs1kDT23RmSsKTY4Yh6eXA9TSlUbm+zqsnGzyrW6uyrkYupD0aJYkzl
	 ebAgIPb94XS8zUryrVra6dRgNrHDc1Q1KI9hzQZr+7iSBeqRLgtMc8KZc8K6UVAip/3Br
	 ECnywPg2AGDi0eh5s0q103P2i9ECf79ksVauNkurkZ+MOill12mqBHDnVjLHckr0s+Xhh
	 ++lsDFM3o7AE49WI1HbT+hH8YRFubdv4/g1YQM7iPLYulSYtoJVRvaixRqGqQ3OMRPIvt
	 AGh5lQ3qMTjhdGqGrCgDExBaCAw5dYWbgclJ5EmEhIOmTwDpXqWzQvdNEKJSTQ9mOew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058326;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
	b=h9RVGA7l6WK+74AjkKvYoTQhgcct0RtLl72/hZLB0ggjMz7O9Pe4GI4Rd+ePBGTLPlvl
	 E+MotjHTASt0RGKq9syTbKQKaQBq1mny0aRDkRcCvFnZlbT/Q34AjLsW2VxEqpmNU8qBA
	 /1HNdTXe2JQt5AvhHxESrR9INl2EArZiy0379NiXrvFhy9nASok2k+AsHWLCJQYD05Beg
	 XqGahQw7ChjgFswKYgzu/BLy81chTcZbpdOYIbLjKVv9aucZ36tSnSsfn0cZexJqZCgxT
	 wcmYuA+WYzSws/QH2Z8QbGU5xchLBiXO7dnTdM3VnF+Ej3/+El9pLt65DFlzBue0MvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DuNmytqe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R5s2Ljvj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77534606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77534606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DuNmytqe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R5s2Ljvj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796058324;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
	b=DuNmytqeI3X+QDVIvYmtQIbEQV1BBCclc4J/Cm3HFtUYCp3RIOFh4AwkcCC5JdA02aU1UY
	Y4izbQuQy1r1KLi2/TWMV+NisJ4PQL6fbbkQUeddnKcgnomK5zmiaaqfS0x32qyFs7V9nU
	stjbG6wsATQz23zujM+H3Pq5mlJe/LM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-695-ImICyEqbMFyT_p3pcsCzCg-1; Mon, 30 Nov 2026 17:05:22 +0000
X-MC-Unique: ImICyEqbMFyT_p3pcsCzCg-1
X-Mimecast-MFC-AGG-ID: ImICyEqbMFyT_p3pcsCzCg_1796058321
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-49953abe51fso77346185e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796058321; x=1796663121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
        b=R5s2LjvjRKDvYVuVWjst/tHVxyj7BsYXGvnN4kGqx0bGq8z4jGwPL2tJyI2yEL0Zhg
         EHGIRXoakjHRQQM3YcrKajyqDA4nRWqhSUu0eZWYsQYvZ8mcj9mH4Q2oMo9G1k3PCcuq
         ckwL/+W5Cgaf24VxtgaJ90Rq07+sVgN7nzlMItqt+DY7iHE33QUcKkfilC1gevjR3yZl
         3IyLIlHUlerG1Z2FnOGyBft2kc/oVrdeBTR8lOQADKEMEFw28vs7v7oXa7gdnPmDObiL
         9pabTladpQM39SFbeo/WIEU8lzZTmFCfWJ24JOK96dTjPdu/r7ZTTCk4bqwu4BQDHXdj
         xVNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058321; x=1796663121;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
        b=dOrLaoxq9IvXxltFUqMVIGoY39xkpr0fCLO2MX2aMBESO5u/rfJmYthikZXRCFSL1v
         FRekWTojGMFapXts4P0g/AXka/PlqcBpYZuCEaHRPIoUt6v9duwTROH9A8aNROQKO5WX
         iDuBPY348+SgAkIzzKVgKyv9zLdp2Tzg3tCcJO6RScdHxdcmWkzZenkZd05ZxVD2mRTF
         5FG347vQ3mIyPwphum+/NwxVJI1km8uNtI+Oe/DxIDV1KmjzG3qBRFgEsLrW59wtdF3a
         OX9rLGnUwaDKF2Q/UgwbdNd+dessewneygVofEKk5agl9zF6AmTouwYLJqSXddqj1kQD
         oWlQ==
X-Forwarded-Encrypted: i=1; AL+hErHwLEigK43lrYYx64xsawdwO1sn91cyVMKUOSqBGSaCsE8plspSYhD9zwKxYY4CcwSjQqtm+wyRVSKp0HU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cEVYm8PSf8qewsA8woPVlyCRGck3SaFRHk5i/Ia4Ira8fQ1hS
	4FGVCtqb0x1JEaLk2B6IKPACtLJBGH6yawhCp+PYU08+D71il4nzgBcyX5kz1jWiam6/3ojj0Xn
	nfW19pAiAtjB1XbnVZl66LyhH3L5sGboZCq7gXtFScf8uJJUSeY0+24imv1fvH1hepg==
X-Gm-Gg: AZFdTZc5xpGsVYEze63ayyukiA/QSg6Ri1XtTGKudZbgbIypyTiKG7OdbR/EgBghLRb
	NXGyY4du4rKMBMpNOtIdQtgS6470C7JlvWI2+rMGjNKh0hgamCa//hOPkxv/+f2p7zz8qGEwmd/
	bVcbjUcaB5YQq1+ZsuGeG01q/Y4RdFgpCKMlE2p1Di03mo3N4TtM0LzVAfIn8QaNuZ58trFdcvw
	a90khFKKQfu2D4lbQq6POvq7osya156lf6oOa/5lCOMeFf5zIbZumyUHqTNPXnmEW54KlYli/zr
	iWnGx02TBZaMHxv7XQuoTn7DvOe5i9grhGZLUsGjgKS1KtIKizzpNCgOhX4zrKsyhGqduf+lPF7
	pN5MIBk2nU074rnz3pb6GYYhuTk7GvM3wWxhr3GVGhAxBVQqEZTeN1vp7Hfbf+2LU/nOuP+GmM/
	mlYxCoHyZr8z8iwHggPf75K4ft+rOwZEHa5lkrABqWDQ9y
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr731922945e9.29.1796058321005;
        Mon, 30 Nov 2026 09:05:21 -0800 (PST)
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr731922035e9.29.1796058320321;
        Mon, 30 Nov 2026 09:05:20 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm66396730f8f.2.2026.11.30.09.05.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:05:19 -0800 (PST)
Message-ID: <c9803a51-d3bb-4ddd-9e97-5cf4e6d0cbf9@redhat.com>
Date: Mon, 30 Nov 2026 18:05:17 +0100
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
Subject: Re: [PATCH net v7] arp: Do not update neighbours from ARP in L2
 multicast/broadcast frames
To: Star Chang <starchang@google.com>, netdev-bot+sashiko@kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Julian Anastasov <ja@ssi.bg>, Johannes Berg <johannes@sipsolutions.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, wangroger@google.com
References: <20261123144535.155300-1-starchang@google.com>
 <179553165359.3135.5730863120205025514@kernel.org>
 <20261125055416.1987174-1-starchang@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261125055416.1987174-1-starchang@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 06:54, Star Chang wrote:
> Thanks for the review.
> 
>> [Medium] Should these packets be consumed instead of dropped?
> 
> I chose to drop them because, with the knob set, ARP in L2 BMC frames
> is rejected for neighbour learning, similar to how the IP paths drop
> unicast packets in L2 BMC frames. But you have a point that ordinary
> broadcast requests for other hosts would then show up as drops. I'm
> fine with switching to consume_skb() or a specific drop reason if the
> maintainers prefer.

If the diffstat does not change much, not the patch complexity, please
use a more specific drop reason. Otherwise consume the skb.

/P
