Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283425;
	b=ZjcILBSveFtP6dsZvS0Vj3VGDuFXZqhzlwV2K3fwQQ9WCKQjD1jjfD2jQyXEgrc01fqX
	 99sox6gKDa854znxBx5b85V63PdI6EfTpCXMWM9nkS7V4H2O9KQ0LasZau5HTsu3HbX0C
	 esUOfFnf0lhhxq7kQbm4y9O+GNfauh7R/oIwzRM5tpoHJL829TjXCtuKBX1TrZeEODm2T
	 J8k5lQX22aCywb3ne1jRQ3yp0LzgUfjYW3dfFzhkHsGY3fTJ6H8oNt4tx9txl9NTgw3xP
	 or/xje9X0O19Qi77QW9DSw86ZtrqfhWXn7Ck5QyAJpvAJb7GTVc3zlKxOrdAJmsiRyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
	b=E5qBI32EnoGGIe46ROBVVqucVq3ThIBhYXZQDzwtGMpY8aOUXJZyCgdYzG0iKzunIfPp
	 DzRPjt0+Oqih6L2VPddfXCqVas1Ed9cdUhoUxNy8LAd3lecoh2H6NwrgFkoPhBXYnFFPi
	 BM3nSs1Djd/tXlwNj/j2yMBAuhLvTdzfXG/u+IYDDQJOwKDn6hRnGvOREc8LDcTI9nK6Z
	 L5PjqfMiB+ns9Ip90WHi8UAmrZFaM20wcZRwmRsYzvESdX7KjKTfdoMGd1XFJ+YoopyLv
	 7cdQDuzhEdVFjFAk4hX6uaShN7PY0SDvViDLLJw0HaULNKklKUyUDeEM4S/1C/J330Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=EVFrcNL0;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7F9606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=EVFrcNL0
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3914678a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798283417; x=1798888217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=EVFrcNL0hnWZ1OJ5nL3Yg6fx60DiZHii0SWpTqTMs6BDjxBX0eHjHV6GYQEDGblYKy
         mcA/AKvoDZkIK9LZP/Gki6YgxGG6JelgEX4UZ0pDp+88oep8vD6cWEvLnq8VREtFwNI2
         fssI/Nsx4WtKVtpHOoAtsY3EqlnY7Zpem4lNk1zydoYTGZXGcs7QnvRm3x6goaUN/BnR
         u0WSHot/0VxJrifMeAERJUDqD5ZpoP+jyOnFTt0qArixpDdk6oS10AHhXZM7LboL43vS
         tYKNPVCdcgiGEUbwfBsjmUwnMWXBKdNZJWqIXo1AHMEtY0fFVUVPlvFQWBkYC05RP0am
         7sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798283417; x=1798888217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=WI7nMxAD3KVTU+0/ZE4A7ufVaYdfwcNZtBIrBOxxxCmyYCUif4bH/SzeVF9WqISAOA
         q9/qbNqI1LQmwBdcLT+ARdI4VbZ7a1VjUXC7MkipQrl+uj6sEiYh1q19j+6VZFNPgSiu
         2gEhzpCriuS/Lmr9tO6OAD4om6sYZIe2wNoRBAPLF97GzVeuwTW5DJcmn/pk1PAkGFcn
         hJuZanA/uFEcIX6TtnpYduTiE/TsHvFvdpzGd3D20djO1tQtAaRqoTTeNyXfC6EalAzA
         sZ4OodgCGpoUnnBL01YQt0xdEGXIowZuW+BnpR/ogsNqE4EZNVLgXHXC7DIe1hTy0twD
         EALg==
X-Gm-Message-State: AB4q+uEWIR04fiA9WeVXwxzfokC7+EeXIEZ1M17KuFk6BHbcXM8vJZxX
	TOBIkd2dq6tMiZweWhtTqXDN1l7y3Y/Da90KH2MCjFYk8v6znLKodAgKR9BJLaGAZpMrAS/0Qz7
	F6mvV5RM=
X-Gm-Gg: AZFdTZeytHd4yT2+g5b66iNzus94VDGx+6+Jhcx1k0oUjMCuMPZ3EjaFOdhgTAVEV9Y
	mu1NreyqnUkYMHlG1wskwYX+LwxviOkfc06flVvg0eU2jhSPTWlx6DJdSsSEUGUyInnUjAVf38N
	ZSSYu0EA/+rUfzjYO8lePdpfjqf+W+Cvm5eYczGqcZVUibNLtlgzVB0Dyn9IjPGSxEpgJ2A0yY1
	+ZM+o9/HYqf1/g78nnS1zfFov695CVrrGrmCvtIlxy1Ordp1s//myQKejyBvdpxe96yH0gePzAl
	w32j0FSV3qW41YbDAL6nLKbZz6naPI27YWsajoiAcyx3H+E2DXnA9pjN6/9u43rR1jAwcFzQBK3
	tR1IQDTmeTf9z/+9tNU8Rg9j88BVMdapgs1Xts+z2aII2289KefDC/qEpyKDHR/l2rbHIffr/JP
	TPynXyVTxlAcXvjNU8wtAbNWVSIg0qMjlz/AumwES7HqXQ1tHhXKNEuvBGICUJleIyZsPMXEZXB
	47p6ANQ95jZWXglo42iml8sRezUgdOOVqKxMoL2BESUugs1fiygB1W8LAYYYmRsJAg6RdYgd+19
	OBWbCAR7JtID2AAaAhsj1ohDe3A4rIUnO/4rVOE9JCXiVxH1hShO1LRLKAYbKfz04yjx6zp5Hy2
	iU9msaOMJVKqM6H6975DLWS6zQ+uS+Ompqv3RTnitdIxqeA6N3vex3UWJl5aenSYAxDS+DHtgR5
	tZ5DTQ
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr7074335a12.40.1798283416837;
        Sat, 26 Dec 2026 03:10:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm16562033b3a.26.2026.12.26.03.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:10:15 -0800 (PST)
Message-ID: <bc20bce1-33da-43ec-819d-051b5b2ec79a@clyso.com>
Date: Sat, 26 Dec 2026 12:10:07 +0100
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
Subject: Re: [6/11] cachefiles: record on disk that the backing file got a
 hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
 <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
 <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/26/26 10:00 AM, Markus Elfring wrote:
>>> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
>>> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
>>>
>>
>> I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
>> exit, so there is no unlock path that a guard would save, and the
>> memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
>> open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
>> scoped_guard() anywhere today, and the other four users of size_lock
>> take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
>> shouldn't be the place to start a different style.
> 
> I hope that development interests can grow also for further applications
> of scope-based resource management.
> 

Sure, possibly this could be fixed in a patch followed in late future.

Thanks
- Xiubo

> Regards,
> Markus

