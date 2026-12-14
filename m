Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291594;
	b=eH6Gy7y9iaJg6Y4gk9lb9LffDhA0FDU5lmgcHgSt3KkXNCK6d3Ec+hNmPqUD1y1Oen04
	 MBdt6h3QMkd8bp/Ym+BEWUamEdT5EqHr/rUzUIv6U3fVVSpFzqWEHCYhVGo1zUPKvCiWY
	 TziMjOuggJHLuEAqhJEVBT03dTSgTVxGdGEcyFtcj/5oG0b9HHjaOBv2EE4vVPd6r/KIx
	 iBtc1FZGOCq4D8zu9A8+osrTZ2nIEwjiZHX1DBesGU3GGDaimfBg+yqfi2KAWL5iPh0dL
	 4/6QsSpHPTIho44qbv72dTJbL4VWwCoVBe8jdkYiAf/gsdSOLvTphRyYlqzhz9zlF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6MXSqsdxjom9ZBQHYiT3xaqix6Nq9LiXGUNtD/Q76ow=;
	b=fDDp0NSj7stFp91zu9sifzja56NUboRn3mhDu5cqx9iufhNAJiWFGk2UheAPTw9C+ra/
	 iJ6yXub4zVKZ3lx5sPNnW3l7v/Re/N9Ed+4P9MHV1VEeA3uVcM9hoCDxJOxuVxYe/Nuc4
	 LyZzxxWBc8kkZ7vd1yhetrbUT394eeNPXsof7Rnf8IZhuhtwkXXSzoUEH1j1oiUUlAaFf
	 APMKBKw95IeYlMp7X5kgsPrBw7+YpDkjzxov8ijffsuhZj/U/+bHy6sW5dWZxv4+WFtA1
	 JxzkIOsN72xxpG/Qg/xqQ8/irPxtozjE6F6GUSAoIB4G7DcJavVcZrll2tWdpiNBXBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZQ+7pel2;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55688606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55688606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZQ+7pel2
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so199147c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797291592; x=1797896392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6MXSqsdxjom9ZBQHYiT3xaqix6Nq9LiXGUNtD/Q76ow=;
        b=ZQ+7pel2Dsy7DnnREQg2T7TX/r1MzpS10x0lTPIQm2id7wDdJAPVewJ2Eq1GB5HJll
         RPjcKSeF815+OEYHqoyRcqBcVnKW/oQ7hCLIXj807+Gu0vt6RNHRMioUeDJfi74wIIF/
         i08nUu3yjCz9goPCDMLsI2g37Glvy1V4QJ5PqbSVxmT8t6soWU3Hg7acjkxw73ZVODSH
         jzPHcLmCi3LzeZkxCFm7v6IIjnq3ejuB9mmonp0jzN87FqWEQaCzYSCB7p65+AjOCfWf
         cjfzS3ARHOx98zWKRYBg+sMDBsogHZPfZLVSuCFL2wX+/oHTqEj7D6onTo2SF2VPRh+w
         MZSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291592; x=1797896392;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6MXSqsdxjom9ZBQHYiT3xaqix6Nq9LiXGUNtD/Q76ow=;
        b=mkNRU8Xd3kQgMftgRnXc1QUR47oyRmZ5jIdB+0rvDUM5kBfrU+gfJRn0QvbBn/dNXh
         0iV1ClvQtyj8KLTJRjpuoCiFuznu+pYF5VBeR97tFnHJ+rnMcpjkb90yJnmBqUX+ldLz
         w02GIfOqLJHQOQnB5OzfdZwO0tjJZrwh44Q64uWN4H+ZnELSJ9wEa8xmvty8BVekuM3t
         P98ox3A4XaAOSt8pndtqn53Tl0N4pAeopcdDBPcBi/9P3/SccYgjQ4ELdOw9Wq5M1yGj
         cpWnP4I1N48OZSqMRxtPphIRxZGFhu9oqCd24x7DtggVjpxXQwerQQKGQZaeeKcfipI6
         GUNA==
X-Forwarded-Encrypted: i=1; AL+hErGCpj49lhR5ehk7Hkp+nn8lcavlD29aA6yirONa4ysOqkknvprFrmP0EDR9NwJWzw6/5wK6+hp9wHo6gyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKyrDjyoBvSY34csJ4yZHih2N4HvNMSNiq2esDlmOeNVICflSs
	HLQxFyq2HOcGZtVFDwCluTHGQwSPtd0SbWTPlW77exN+OD9Qlj7K09MPv2g2CX4gy6A=
X-Gm-Gg: AZFdTZfYTCVJ7M0UAk6RInaz6bOUtGeEdHaUtxZII4mArATRgY1DdOVCdpxzQwkreUv
	GH3R6CnrvJDtFhmMQq+vR3WetjDd8Il9IxIXu5d8cmKaB1Cs917ctRM04wrdOtIhB2FWuhVdSjL
	BMNMRXv6MHJbx1OAoEwTJRgbt95Di89cycv8lGv5hoG802nItNCkyoJWRUYcXC0XzwTgI2rj5VT
	STKo8kv20y3r+9+sHgQaUZZeSnEY5zrWGy6eAmuWSmOzFcPIiqlvPVY7g+yWzn3yNv/ZetSfJLz
	YH5TGMRTjhe76vj9/LeX+dMh5ePAJTCSVcpiiUmXv8btnQIVLsvvX6d3IngcVX8qulHbhvYLoJO
	Oem606RaCQR2btYSIdDxFVcvnJ3t8WZ5Yb3fiSAYYoIlZ/hoUxWg/zMaHn6UShyW3EnoCtBtOW3
	hWWjoChL5oW+2xrN8zKIKoBlbowO25A7HrFumpy+itQhB54n5B25KxdQc0Wpt3H1oz26lSu4nS0
	KnSjDK7tG9/6dhCom6eFCfBHzgxCJ/0nICHQhAalFOgsbABF9TWtuFxU8cG85aA9m6fOCglmOFd
	m+pmqYebMXeOjmUplL9j3tc/n3fWrOm7htSaVYhIQPeRKZE2obDaxlf7aVbyJL9Bc4qXbu7wxYA
	KfaLqr2ufbs4gNt6CRx4Qj3fA8vTVk9h8n2boekXza2sX4Wv32xImKJRYXCgASmqLWO6E4Q==
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr9258184eec.15.1797291592181;
        Mon, 14 Dec 2026 15:39:52 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm180630c88.10.2026.12.14.15.39.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:39:51 -0800 (PST)
Message-ID: <84a64544-6479-420b-8468-a756bd7ba294@kernel.dk>
Date: Mon, 14 Dec 2026 16:39:50 -0700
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
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in readv()
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org,
 linux-input@vger.kernel.org
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
 <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
 <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 4:28 PM, Jiri Kosina wrote:
> On Mon, 14 Dec 2026, Jens Axboe wrote:
> 
>>> Since cdda2ee22fa5 ("HID: hidraw: convert read to read_iter"),
>>> hidraw_read() loops over the iovec segments and calls hidraw_read_report()
>>> for each.
>>>
>>> After a segment has been filled, the next call could potentially sleep
>>> waiting for another report, so a blocking readv() with several segments
>>> does not return the data it has already consumed until either more input
>>> arrives, the device is removed or a signal is delivered, which breaks
>>> userspace expectation.
>>
>> I don't think that's new. 
> 
> And I think you are right :)
> 
>> Before the conversion hidraw only had
>> ->read(), so readv() went through do_loop_readv_writev(), which calls
>> ->read() once per segment and only stops early on a short read. Each of
>> those calls is a blocking read that waits for a report, so a readv()
>> with several segments waited for one report per segment then too. The
>> loop in hidraw_read() was added to keep that, it does the same thing
>> do_loop_readv_writev() did.
>>
>> Hence I think this is a change to how readv() on hidraw has always
>> behaved, and not really a fix. Whether you want that change is of course
>> up to you, just listing what I think it does!
> 
> Yup, I agree. This behavior only occured to me when I was taking a second 
> look at the read_iter conversion.

I had a v3 coming with some tweaks - since it looks like you queued up
v2, do you just want those as follow-up fixes? I can send those out.

-- 
Jens Axboe
