Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277874;
	b=VuRckAn6rH35Bkq6llb4SJHrTPlTo4ooJj4MAHgD83Mw4T+x41M7SnLHcX+OnJTAJfGK
	 9pJ/5DUYCeFVk9HyKQsO9k+MP+MBKXLjLCX5+o7KctEpVIWXoRsgryeV/tPvaoG9IjJAn
	 zi2KKGukX89z7naI4Q90udknTaU5cd68fgXOX7p+Hm+Q0xoFF6oEcgRYEM4m+uDH+QXwR
	 kpIHdb1cbPpUfaL8SDixrxs45riap1mCwSwfT9i6MzmbuxeuAX29zsgxPL1oooGol5cBC
	 HKRu/YDpAQiw71ZfzLt6Bv8d9fy0z7QOQJ5p83y1N/5R4NGtYfF8RksQhFHsX57FoEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
	b=5egAtzxxUujAfilVihwLqQQEMComlYBD7anFIgyucwnHpZhidEK0Brf7NUPolMRzLso8
	 zrkt1MpRpjWh/qq/mDCpAZzNQB+jhzKQUrHji3UwOP1cOcWIkZlWJ/meae9l0j/hbagnI
	 +svPjCNzz7Luy5UvOjqnyn2a1uWG/Ehwop+F5g6Ut6yjSedXAcuNdUlFEy4RNVW6XqdbR
	 0pWEz4VNqnOiEHlwlwaRkcRVgjaVrZ7BneK1wYxU5TOFBFemyiszxYYjnnTV59Woi4U7c
	 A42x3a6USxLiH2SCmsENdQim21ZtbApFDbJbyJgEJBFNpiBPKcnHlFgzu4hWyZQsDXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ma1Tguqm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7F3606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7F3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ma1Tguqm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso7105705eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797277873; x=1797882673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
        b=Ma1TguqmOYrFao5cSgCmN29QGO7YK+mh5hfhl0gN/3e0R5bQ6S4RYRu2u1vHi4SWyW
         VPcbUfhIJWI7cCKwmcow8KfOHn4k0T3jYZAF6LaKN3Rc825BfMMeqXBQWplGTytRj9pa
         xKGpFPab4fXv9GB+TIU4DYpGmLKJ8ULteKIjRazC/C/1yTpxuemmlAB6ep3Pm0dBPJL6
         V9sz3IbQbWzaRP3UL7TTfR3qJu12ARJ1ZUOumHdhrrztb1IYpb0/kK1LZsE0p9/wijxu
         ScnG/ikLEkiE+1cmGjhzryuwTKcYweqDxnVJtOXkGNW/f3SklErl9k99ZV/KyAN5O/vK
         056g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277873; x=1797882673;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
        b=rjOapxJVtSuTiqlrvuyJCD8xMpFWmfVnt2Gci/5cqzORyoI5jE9NPaRwnNQUQsPWIx
         DKWa2zDZ5f1S5MUntNnLRsKnSVXefgv0eu923Tr+pFk7c5aMW2HTyplLMjMvZYw3BYQj
         UEvp7GPPibxjozjKvWSazD6cXwQIZTcuPe3FOoZ+qJLP+V5DbzG6TRh38E0vL6iDQuw8
         QJIh39kZso4sqE0ZvOHyzRtRvPTnKKbN79vUUvxmHiNIIYrVH66XCHgHs4AJ9QdGwtsF
         VYAOoJrubfcADSs3Lq29saba+oi1yWuK54ewi765hrxh3NQnVYyHHvBjo1nE+PzRPkhk
         ViJQ==
X-Forwarded-Encrypted: i=1; AL+hErEeouGPZGr+zYyUUnkmfwNdBxMaAbMgNzCtRpx+cICRnRX7kLCEMhfFSvKpA/8Ie7/vbQXpi/opPg1x8lQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ7Lvm7TXL8PumwYWEP+s3PkIzgPSLNgz/EwYlDsurqrgMKnHY
	N54J5pfGrglYOevvN79JYkZE5DWIurUjOMUpfI66oD2luoY+afssA8ZB7f657sR8WlFAVjBa3pU
	lb5MEUDA=
X-Gm-Gg: AZFdTZd/NZE7pAvoGr+lxd+CXIyoUUuNZMFViHUW24B7AuCxqKf9G6GOrN1mI9+uNDc
	ueavS7R0qJTWjKZJFGYU4X3UlYE89uG5/8BncLQhnhvMSfnNxPCa+inAVIvu2Y3ZRPLKse/gIF3
	xy6wn4cXh0hsV0y1Zkf4GCQVE+Osa0SnCM+qXPVRrUZj4mjtywOJ+ILisRnI2U7oP3gDImStwwl
	8seXqzDSn85ogR7JaT77XGfrbhnH6vtChY6+B1k4JXNyA3+6Z1VKTkK4frvCDECPlrFg3sW+4SJ
	5jrBM3vqc7G84gPVMPZHrd+8CXVEK+a8vfTwlL8ArIDwYinm+xGZJRh9+Q7LzCUYjR60ejJDtBM
	ebSVM3JxSRoiQZ+Cc8MWnevpbLNImoXS4JBH42MGU67OcajmrrjJ4V8j46QQrBLiuEygw0TT0H4
	7+4zCFwcbG1Abj2+AsdIoSTfqpS7mwxuNH8c3IXJaPNycvudaV5t08i1ymMMsAvCtHk+QXZtSGx
	yb11cnbg9w2XAN3U8T/kLJ58vEz8bCuJzVp2oowStLJ/uGJLGQQGOCScqPWiG1jYu/kR75K9iJr
	FlJ+gZvzKJyvhvCa5GmJoh+HYnWw7gBRcgpc/xU+o+c5+k9qgQXj836PhRpIt9R8aqGPbDZGemy
	14N4c2SQRDVFQ4ktvGYXySjzJwfhwQBU7EO5gG3JqyO0+FzXhWmTr5ePzJ5pqe4pASsusjw==
X-Received: by 2002:a05:7300:a199:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389f6485776mr9814184eec.40.1797277872846;
        Mon, 14 Dec 2026 11:51:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm27002286eec.21.2026.12.14.11.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:51:12 -0800 (PST)
Message-ID: <919bd240-7eb2-4a46-a561-107ec0016cef@kernel.dk>
Date: Mon, 14 Dec 2026 12:51:10 -0700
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



-- 
Jens Axboe
