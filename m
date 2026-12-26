Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248252;
	b=qAn5DuhT0Ggt1K6oqFtNuE8gtV7qZ00GDul6TepIhMcHu7V6pkp8EbtU3CZTCslxW1GY
	 0vYquaqNYlvPvhxZUE4inXqB1yqufXLgGCwjDiTEUWfHCUz/LAt7Rvf8kL0sVYUKnE8JY
	 PuGakovzsyXlilTW7xJVqpH12ZrZLsv2hTAsR7hCJ9eU74VIw65VyiFuA+VVCtqPCTlXe
	 bGjtXI3JQ8628Ni+/Q1VHrQBAQD/5yKA9joDGQxKEpBrctI0T3CH7N2usmyk6s3bHoZar
	 pkmLU2xYIKcNAVsoLCnZc6cvxof5pgbBWltngk5nSTguaexa5WngrnIEjxQF1W57V4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
	b=mYTH5trwZeczyV9+ir0+705ivTjUfUwdepyYp9NkdKjrA4k2D3zJ0iYPdV/AYqayO44n
	 CoyR/g+0ie2SiDGgoqyAO8o2lxGpCj9GtlZDFiy+Gr+uyRhxS+3qQ9jfu7Q0UmQXCy9cb
	 6ovbh372odbETJAxKix/1Eat66ScOkc02yGowF7f2y+2tmB7tc50LYW5/ZXxZc4bnU7zK
	 d2DREwSSTVJ9fl45PXJSwlMnCdOr16l1FvGxKIMRJka+Mt29U67lh8aBreMv+6xe8sILC
	 TBxLWrqqMsTUQlHFzR8i8GXwa+MKiNHB4Kd9WqeIB5uLklhhGcXqx6EQPmxC3lt31cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9A1606A322
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so25857285e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248250; x=1798853050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=B3+uMcX74hheWZEyB98bt5kygiRTvQ/j3x1Zk6oRU5ElZo1HIgiRAvFh3f5xSRT811
         MZVgU8blBHGjaM+XL6lmOHDO4kVmCbIKMuNqAv+47bwaNeTFXJa8m4TbGUqrNcOwoBCV
         KPAdI26Jcv1ftOYMXvZVXhE//YN//aSdymeOcWd+hyMqxejWhQEPv+NeXPU6qS7W7bql
         lvjL/rLI5f3L5vB8IatcQl2FWmMwTw9z3AfUGW/dIO/6OLYa9UKNfC3LaFhezyJDuK2Q
         MP0sc0IjXugbPVVTLoYuVkEUQwBGtvyUHuIg84OmGhUVSdukqAhkykALuJ/Pkxpr2k5Z
         5JPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248250; x=1798853050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=Ddic1Hzw1j52Ki/h9gBP3GtEfYo6oU/gjZAaALN2IGBn8Iy+kQgDzeUsiU9Y6oId3q
         dqiGtTgQthTwq873j5xQHVs8MJ0ylh9MNPaA7YWF2vWTJdmWKPc3C/PHmpO47ViKVO0i
         eS/lqpQtDufIC2iXEKorWDbGctaja/lnVTRC68u/TcfPXv3Bgi3tWTbwaP//nOltzoJq
         BAOWRmgl1ZOLX9Gg1baXx3Nu4m4Ji9YDVlKVsj7ZGF4KE0o4V6IpPCqyJt1+frFiMQkP
         2GjXB5VtDqP5tcB3ms9jBF5HGzBU+I4V0WBaX3EJr84m6HdQTxOnUoxWAt3rmE5yh9dM
         uq7Q==
X-Gm-Message-State: AB4q+uFPYZfcKns44di6uS20vXi0BUzHQVmVKWgTHHAwyHeCrlod1G6e
	t+xx8MMu5ljLGgdj2LVFMxJwVjYvARm87J5y4HyqEHeLhLSUZaarj2+YTpPNf+FzcJA=
X-Gm-Gg: AZFdTZdgZje7KFPAYdpYfez0L/QDE3aMa7Idi9H2FFejuhur6U46v/cT8r78xhztIWZ
	G/KpewFgRGVg5D9ZNgn50m1Of6G4/f4m5VbauKGLlB/NtD8OLZDdSxNnpMlqY1zjy2FIUg48Geh
	5sMnl6ZyrEcJ3XafyLRnZ7SC6smzywJ80Lgor71BQyH0KNu/YukEIhrwi+Rcuxa14Z3OF4kYzwT
	J910QnZx8oz7XU8E7jn7bNDyKaK5Z42s1z0p6vKYtGHko3EbwDsdP4xozYD9U1eWXIopX9R/sqc
	8qEYKYsRAa5dB/08w8EfWelUIpLDyugxbcrOpW++7CJ5d36vNX84+wvn9UG2E1b9SJ14ijNt0Io
	4mfowcG6AeEfkFDErGDCYfelbM0cC/3vSKDrAyAKXaZlNZ3zmWocvpKmxq3gC4y2L89aMmR3Msv
	lwP1OBK7M/18pOuyCYR+MSpFyehqn8IVWJjJN0YefFyHmhAV+XyCS6qwhp5y0edtjd5Vn4xLf8y
	O+g7vnBXikEXVhEH+Zz/M1pXO0kBDIHM/TIMDyQ9Fys9e8mn04JgnT9qaC3qOusKsWiQjBD4H/K
	gVbuSnjyOkzWlYPGcw5QaBJD0RJUcEf5SCO2/DKDWgC6ETiwJRpD1I1onN7RI7k8H/146P55gtg
	kSI+UlCDX/yxFQwQyocfst3H2feMdCNOycjDzdEqvy5WxWIi2fIbL02Ypz/TaPKVXSiHM/gAlXh
	xDYfBL4KZMsH8s+gTOfLKFQ+I9jA==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr198171125e9.5.1798248249995;
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17714248a91.1.2026.12.25.17.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Message-ID: <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
Date: Sat, 26 Dec 2026 02:24:02 +0100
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
Subject: Re: [PATCH 06/11] cachefiles: record on disk that the backing file
 got a hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for your feedback so quickly.

On 12/25/26 3:10 PM, Markus Elfring wrote:
> …
>> +++ b/fs/cachefiles/xattr.c
> …
>> @@ -264,14 +265,20 @@ void cachefiles_prepare_to_write(struct fscache_cookie *cookie)
> …
>>   	_enter("c=%08x", object->cookie->debug_id);
>>   
>> +	/* Don't let cachefiles_note_hole() replace the marker. */
>> +	nofs_flags = memalloc_nofs_save();
>> +	mutex_lock(&object->size_lock);
>>   	if (!test_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags)) {
> …
>>   	}
>> +	mutex_unlock(&object->size_lock);
>> +	memalloc_nofs_restore(nofs_flags);
>> +}
> …
> 
> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
> 

I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
exit, so there is no unlock path that a guard would save, and the
memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
scoped_guard() anywhere today, and the other four users of size_lock
take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
shouldn't be the place to start a different style.

What do you think ?

Thanks,
Xiubo



> Regards,
> Markus

