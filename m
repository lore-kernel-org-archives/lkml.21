Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254581;
	b=Hr0BPHoEj8c26bk4jDc0hUbavdd/ClRTgo9ueUVNaZITHfwyJLZFmNKqdwJZ0j4FDl3W
	 UYWnxttf0vj1sF6euCwJ/L+6iASOLVK8d2Em0tQK3HKfenDtGCgTTV8/kBAcOD1YeTMat
	 6Uw3odnOQzHlJcLZFH7DCbPBZOc+5ZucZuGmlDXoy0j32YWJy3DAfLqiIkf8IIRB0W9jl
	 alYUsVVHwyKxZW/1NZjLC8DoAPIP6hUoii2eHTfRr70WKXJJ7JeAqmbxgOhotS9YqJWuz
	 ykuxgiD64ORjp7mJesgIf1diDBhjqsLl5YOtzbgj08pNPcPu3SajbAfhikrrECIXDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
	b=Xe1cpDaKoYk3B2BeWoDbyTGOQQRVfnpeEMnAwdCwFDl6HhCzUmAvdHw2RUlbZ3oJAXCq
	 nsjAuoZmnWeTGIrw983rEySfxShQaU8E0IwCG1h1vYnJYxsIoCi6r1kP/GUYNZ0J6tcwV
	 z9d8PUbzYCZHwgmBI0IFLI3qIsI6c1Sz9a5iZE8Gk9L5UyzadGfAVeivIka6ws4IjvUXt
	 DOYdHY/6XtoZX8rp5BBdmy0Lo/7rgeHPvYPyD8VTzcurkxkxFO//c+vHylRoxKDqeTK/0
	 yMxocpLYDc0pfYRcAZMygtD3aJq4zcup47smFgu5Sqr3SYKjBY6NJnwheV/Fwp4APCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEXGUTQz;
	arc=none smtp.remote-ip=209.85.128.196
Received: from mail-yw1-f196.google.com (mail-yw1-f196.google.com [209.85.128.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E34606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E34606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEXGUTQz
Received: by mail-yw1-f196.google.com with SMTP id 00721157ae682-8b51871c5c4so20736897b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254580; x=1797859380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=OEXGUTQzSPSKBpzPyCkgiPxV+/MRZKEzWwvfQ6QxxclW/5LlD7ubTb/6M/pzpORo/+
         yiQChjNhsVSQ0Tjv7lONGYvVAXnZGy7oQUym3emIGFZxF6n8ghKvOrftGzoKY0SG5Pvo
         oK/g0ebkte0K3qj2WTIGk0GXy8E3DbXopVXuYHkVq522PWPE1J2KfeN6lQm2GNZbHnR4
         wR7zBbgyFQCJ0ilh1xsbiqtTdHqIRoRvKgYEL2ZUgGyMzj8CSMNKnigb2bqIkfEC3vOM
         mjDBW6SI52DFXfyivT8VbS5GiCRvIMDthkchcXme2YfV8J5FgoZ6LRFrXQjrHOma8m4J
         MhTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254580; x=1797859380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=ESDtcAq+5u5fUiXXVumu64dL4GY1D7ptF/0AX+fjDNxfZy+4i/QeuaGZevgo6CiL+0
         h9JLwgeBTV+y/tbrbTnUaSd0297gjcjX34f2VlDMqGqqvDwreiMUnvUBsIxpGI9QtftI
         awuA5SbczuUWDMHriA0aSGzU66uLsJVpPPCLdBsJhTZR0Y+lFblvttK9QuFcVzgb/RWc
         JU1NbzajCKFkf4D8U+nLO+ywJz2sTG4NPvFRcmjAlO3Fse3v1G2V/6T7q/9hLPCds9jR
         IYGUtzmJ+XRp5HnRLooZP3xDo161c4l4Bzbcoi53fDKenYh41pYKmbOUsydKxuUkEfwB
         Ig4A==
X-Forwarded-Encrypted: i=1; AL+hErEXijYdh1rMBmk65MiUuMSuTRmRIAKAu8GrvHFuC91wT4pvU45wEkz6HR3huaB/RAMlQnp5vIBNDIsC1I0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1Qd7+hkf7wfIeCwg947YTzG6Xh2wP+yqLpgNQPcsDJUJRX15k
	q1wm6yfHVxkCeKrFJArKaizivPx1k7Oo5J+KWRkWXkvADCNokWKxyg8j
X-Gm-Gg: AZFdTZdMabLDx/2PnorqfQCiwoWcDxe5q0X9klXt8np3pPkf9zCIgf3wD407tDQ4Swu
	Y/Kmx/WN/wFxJ1pIyNqvfbMgODjVg7nmgEtmSdXISdAr0Q52hlXVQs+2LiNOlUgpwOXgSJctO62
	msQ77wfvkUcQyFwNIRe3Jf3bDb937WoB9g5EvQoqq4Kbzyt7UyRhKr/q14EVyyTfzNl+toPW6FS
	zxZ24Ubvp6r0PtdcNE3GK+0KqWv+cum80mu7ykKkRVBb9Vkk27hYuBU7fh1wZPwLWk7HeC5KDhD
	EFAFbDjN125M00WLlR117Xg2XSDtXIQRddYIrlFz+jWeDg19FeQlrYQDGL9zsIoRAHov+/a7i0V
	Y+a0YPKxVKExFS138FG2HsSrpwOSnZNBy0viELAUNSyRXPR9B2y0a8jimrD72Mktaos2WvFBIU7
	wwXCGJf3M1+K/NuDVfUVLTDxXO/G4Y93akMTJNpqbOHq0VM9oYwGChE/63MwHOSRP3oFfROCA3J
	Ike3d1YERykzv9ja3x3rNRcZPmBYumlWLpqdYo1rdRxouWa+7Tm7eeEeN4/AmBfKoLMZ+7S7auA
	eeC27aTvMM0joQieWISMS5MjKweArjWjyjMK
X-Received: by 2002:a05:690c:4983:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b76f34a42amr32289867b3.15.1797254580429;
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b811ffasm25310257b3.16.2026.12.14.05.22.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Message-ID: <0590a2a4-eb7e-43db-a04c-3530e4ee1d20@gmail.com>
Date: Mon, 14 Dec 2026 08:22:59 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
 <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
 <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
 <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 07:57, Hannes Reinecke wrote:

> Yeah, that's the problem with the dhchap keys; host and target
> implementations have different lifetimes. For the host implementation
> the current model of using (and updating) keys by reference works
> nicely, but for the target implementation it doesn't:
> We can't update the per-controller keys, we can only update the
> host keys from which all controllers derive their keys.
> The only chance we have to get to the per-controller keys on the
> target side is via debugfs, and I'm not sure if we should do that
> for normal operations.
> So if have no good way of invalidating the generated keys for the
> target implementation, and we either risk of invalidating keys
> while they are still in use or not invalidate the generated keys,
> causing issues when lookup up these keys.

Hannes,

Thanks. For the host, please keep this model in v9: a reconnect
after "keyctl update" must use the new secret. If v9 adds a copy per
controller on the host, please take the copy at the start of each
authentication, not once at connect.

In my use case the storage side is a storage array with its own
NVMe stack, not necessarily nvmet. So the nvmet side is your call.

Regards,
Martin

> 
> Hmm. But maybe we can make the generated keys _not_ show up during
> lookup (ie disable the SEARCH attribute), then we can leave them
> as they are and wait for the last reference to drop.
> 
> Let me check.
> 
> Cheers,
> 
> Hannes

