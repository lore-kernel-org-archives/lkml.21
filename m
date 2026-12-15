Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338746;
	b=Ud+sjnJgDoazYYJNjLUalima/Sd/6DmyCxikz1NoGyL2hNHviD5wBVzeQg2f0WLgYzNB
	 7hKw3hBosBeokynvdsvxTUgZ/7jGsfC5NgW8QVIc0+jadt1qEqTmAxyintIplxRIMFikK
	 KxgfbLL/9/rYdXJz8DVBhW80/eV761F+nj+zC07BpOOHeax9G5G0XhpX04B3VJjHn5w3i
	 pOx2m1K6wNsppiuPaqwrrjpXsfkRP1QF4z5jDOh+wtvSMB14GF404RFX2owhf+4BQIYOu
	 ds83WPzkT99h4fj41r9zBDs5srjvTqVDr7atfMNydeTl5lQxjNll/Fy8XYhX2fAFEeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
	b=PRrQcnjnZ6cqbDuI3dO8sWEhM2FVLRG/cxL7arB9EE/QADbwnUxOxVNkbGewUjZdMjuP
	 lsjBj412okdnghTThvnjuXssVxze3+OC0bcs+ah8YEB9Apqo4PkxYstfqx1Ca58rpcrQt
	 dnMSAyf6UDQ01CGfDtSyD+5IUN41jeu/RZsIqmo1lQ5RgMdlzpDwQusLvnYGst7DzZVKK
	 5Ip4YyDUxkh8cSvLzEJSqGMp6nHlY7q1yNS7N1Ldk6PP00zMSAM+y/z2susi3saFvAuQo
	 xfsH7kcYITLiCgYxrmmvmp1JmB9ur1YggeQ4BO0oJGQvxQeUiTjzOjyZkNAUH7NY2Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OZAswz2C;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2FB606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OZAswz2C
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so794464a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797338744; x=1797943544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=OZAswz2Ch59yOQM6sP4bf/RZsRd4UvCFDQdQ3+Ed6NovKfYWW4SFM1Yi8KqwFcizq+
         0L4RsnaO2ScPmyQAD4nLddAXrn9WZeGGTZ/aYEjh2mgx3LHarBEX1Dqp5zaz2i0Zxec3
         qwJ+vqd9JHIoIT8kcoOvaagvmqNPBce5pjowerFbqj76MPf3iY4vaGBIjOuMHLCydTUh
         IG+PecMmqpwm34OJ5bIaVV+3PKEm0sMY55HHXSKzDtfoWmRoFsqPNmELojlGFwK5axpb
         TDaYZ1U0AYSRsvoJsjNmVbuP7iZiCi02BLjUqsx8UZEtFa85lJjxLuNOeMxWIVucakh0
         dejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338744; x=1797943544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=whv8SeicMjorB5WvhL4uaCeHPB27CI3mwKHihgawz4X/QHhnVbPd2QmQu4SyQo1xvD
         zCIpuOwJjeMVJnx3WW1V7EDyh/YqAhm7VWsJgAJWj+4uilNkBxyNmMi/SJL57BwEKUZd
         hXddvXKuNTgZWtwDEIm6Y2YkUV6PtBKHsnjKeg/zGeKQ0y3vlc8Y/C39qZr3tdLrVypx
         +Zg6ujzqhC7w4+9GXxjSPffanYzUcjLHZvSBEW5iSmsuydjJ7ndlEsg9Dr2fucpUslTS
         dWwD8AFBN6kxU45FNtVJ58m5vWPmXJ9KsLE8Fk6vqw+HZdsx9UxshA6p70E81qQznf0g
         fduQ==
X-Forwarded-Encrypted: i=1; AL+hErGsPZjXb7JoM37JNSTE0ZgELAUIpVg9WMPcaIJrOiE/NadsFKo8sjeWl+w+1QX/cSCYHNYFguvmzPorUcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0KDpU42/542XH84fH9trAV24LPbkkjH1uNxYRMh6hwhxH/rUX
	QPSVS1CD815QF1bAproA8P1E4fMEG6Baick2XC/85D5QsPxs8F1VTGe8Qmme18E8FUk=
X-Gm-Gg: AZFdTZfgog4Acr3Na0joMdAaOuoKbdMEVT4OGZ5IWmg7mJRjKJZ0LKhLhXlASxFEzO3
	ub0/mZOztkZ96gAL0ay1nIQQ612e9RqlD8ZCQAaYWAdklGI4P7dpIUFMKTVFIS84Wp8RoHJVHPg
	klPTIUrNEGuy33J9S4Z3dkkoxS1X1sEzydQW3t9Ft2TAk4RziDZh2bxatPtadVlMqGY8/SsZHd0
	/0evLOGETQwU+0NKQM+JcWNlQGuMJ30dMlDSZiLEvubl0HhhrxYWopg4KQPq9dZKmMxRM/1Wkxx
	ZwAtykwMYfxxttOtqL4aGV7swLNil2sMjA3GkW8YE/sPjX+xcd4ebzOEtrPnQnbcgWZ7HoTIcrq
	rSWXVEs6uleN4YI5TnNiGvc59VqdELyoWaqBQrvSScDSL8pNQ8ow4xHFrXVXMmv5Ak6SoXkOBH8
	UXRoeWL7yZlmrgXdqTiRXGS5u7HnHEQa+Gxq2jGEKAzARUb933QAHV6ZNBZrVPN2OtoaDInh+TZ
	SzVn/JpulkfFDi9+gy6vKVqVlIl20Uw1ZTPzegCe5JQUi1smLJWmjOuCgDwjt2mN1ITkN9t9IGo
	tjemS/IWZxRxhP3IfBLJvuxxu0tiMRM+q+r6j15b7qqT1OM32v5Vey+5kev1GszLpS78fXkr2bK
	Cey6EKxgoDlh4E0584xZsTiSj6ovLyRAFis5Eqi9zjXv05b4rvW1cOKsVC8wHk3mhmkFlXI+voQ
	WbA0BuymY=
X-Received: by 2002:a05:6402:2b91:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6c3c72294d2mr5659362a12.37.1797338744112;
        Tue, 15 Dec 2026 04:45:44 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm3713480a91.3.2026.12.15.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:45:43 -0800 (PST)
Message-ID: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
Date: Tue, 15 Dec 2026 13:45:34 +0100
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
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
 <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
 <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On 12/15/26 12:23 PM, Aditya Merchant wrote:
> Hi Xiubo,
> 
> Thanks for testing this on CephFS and RBD. Holding the requests open
> so you could see the pages in /proc/allocinfo was especially helpful.
> 
>> You could drop it in the same patch, but I am fine either way.
> 
> Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
> from patch 1 and carry your Reviewed-by and Tested-by on both patches.
> 

Yeah, since the sashiko-bot also reported it as a warning. To be safe 
it's better to send a V2  to address this.

Thanks
- Xiubo

> Thanks,
> Aditya

