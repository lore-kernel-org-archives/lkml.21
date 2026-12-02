Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245011;
	b=Y2BhkhLUOmqcURCxu7OY2Mo0y0clpkLdggZ6r2+zw6qYmaSk2PWwDmEp7ydOHRHKdAuF
	 hss/JjAWbihLLI7ymqvr/wb/UtfWyy8jYZzTSsqV4+iTmA/cSqF5vvgfO9o64UNPoiDp6
	 mPRTuM5innx8j9Qh2dfHVTbU8wg2hYoZNWWJcjHe3j9RBj3D3Q0ZIZVzMxBINJPkT9NZI
	 mS5IdRVpnF3AmueuLkIgrJtHjYs9O8GQp2xWIcsqdVkkuR4fztMFe7/cxwQDW2MW5GkOu
	 T3hb/RuO1HDx+aFhaYUUMHZYfuu0vFPr6YNwx96RaYCepWi2KuM27XoQdXUaaPoOzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
	b=B7xZX7BdoO9BqCjaYa8vPiXfXc2DZxpplvkCKTwRbA6eGc82gKKSPRPwCVeCcWDxIIhT
	 txLRaTKvOoiSd23q/U7PqCFMyUpmmTMkP+5lG5S4M8ldAhSccnW1vif+OX79+RQx0CkSZ
	 l5DXeiEU1DWieEH14VgVKthk+XXRrvGU9lAK2XbB0J0uKYYevR+1fXfK3+as7tuOeawA2
	 S1WD5PfcIlzaucVMWKCWbVElBWbDg9s1Vys/LeM+fkHYtYSqyt/Ld72kkxRhAQTda+Wh+
	 l12eBmdReY75p4OfKdAl7cPOHdOhvELqC3gYFuiCIv0OcLp5IAVZq4E69UGRLkrf0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GhZQ7r8J;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18960606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18960606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GhZQ7r8J
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso9958739a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796245009; x=1796849809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
        b=GhZQ7r8JeIvPgg2OD7ao7plQcYxlsjbddPrOP8woyfacRMFTHHuBdf0XeEejOAPcZT
         nI/Jz7aZdPVKYfp224u0/Wc3u0K9Y+NTziPB1S1l/OINVrOt9AB+gvQ97wNbm+0Oy4MG
         /oAvTJ89FOVxoCGF9FW2FLrBGWbmMcTI3UCvNH/wtlLdhVsAJFhWtmoZ92SfNm7ktrpF
         /YqljGFQ4MOYOTPJZNPIhd7v7D9wgouBhgifCFd2HBsV+y6j2RW1vnFL+HGUHK0sdNuu
         f4aT5J/Ees5/CV+7LGdEYrX0XtF7NyMK1S2gmhrX4mwZpjGnfGYWmmd6RmyV2ESovH8j
         J2aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245009; x=1796849809;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
        b=XFHk5E/FKcYibsb08spZDhTVYrJNlUBRihJf4G8q57g7+kDLlyV8vBtzNT/r+rZXks
         lr02o7FW2QOw49mhn4h/zhDp3bluLQURoePe5FCOh/qeXw5QdHKRt73uqv3aGhKRi82D
         F7ookcJnO6d141opH/V4UvEhcZDSCoG54UEEJTxvUHLx2FNklqBV3sPJ/4FpmAlnWhse
         /BumTawBCNGloQNPYM0HfE8QRdrwSoHT3bvjTfiNMGW0tl/eqxbr+CkyVX8VT45E/nth
         GRkuPlDTzYRMMT59NGypmlOqFCmIuWV75eHveMI2Lv4W756qu6pUVKWK2K5Dua46mN1X
         Y/Cg==
X-Forwarded-Encrypted: i=1; AL+hErE/z/jlT0sZvYjMk4K7HrnbOzJehUUfPx3gtSEMcE1x73JmZ4DFfHVEmBIh7T9axrCXwboAM8L9oeTVfVU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8magb3HsYKZOlpke3t4qNQp3rnn7RbHSwoyox3xerdKhvXKhVl
	SEAc0489KAUjZ80MeaWSyCNyieqlRoI6aXApCDqFJ/Zs+KsKGgsPcs3cpYgKlT43I2o=
X-Gm-Gg: AZFdTZdgeRZAwg0dN4qSD/NySYw3qEm6hbIcwGalh58ineNJnfmUjZD28rmrM7OPWXo
	BFQ0r27eiNP8FGYL3D4F/pqW0TYzFK8Tgo9gw2BAsSxh5MyoAv8Fymw41pWj18ikFl3OcvkPnAD
	NyNaLrDjF2XeC36AiLS9xUJcr4Tf2D7FcONsxxhzbuoTifGOupdmWLUZIJ+y/zEayH9JdfmW4EH
	Bgm1h/36MArbQq/P4Oq2MZvTKicQhBI5ohkoR9Y2wE0ry1vtuMg3vo/2hJ4ChCkGAvTR055I7gA
	xn7g5jkvmzYKteUdOdPObtLNRmANB7QcBgYRDQw2cnX61iET5UcX2Vpk7v0aSg2OrtwNyvistTU
	9BILHzVoOzJIN90iLQkQgEMjtWSxQWTUV1AT8Fm+ZTWKKKFkFTqqiSxGgdNKAXvN4KBmK/OuMfh
	94iA9QqYJikh89wW7wgLI5x8OdaBQsFvkDC9VY2EMEsgWUswkN0iNwvRRrUrzxv9V0ePjQqoOvd
	53YjRo0okWHE3LYQEMQ2v/DOCMXsbBCSlMQN+9j5/BQUg3GUv/Jp9wfZ4XMYaBqmtBncEoFvoYH
	EvjweCZhD9caMi1tpR9u
X-Received: by 2002:a05:6402:440a:b0:6ba:a799:d9b2 with SMTP id 4fb4d7f45d1cf-6baeb8952e8mr21452627a12.25.1796245009327;
        Wed, 02 Dec 2026 12:56:49 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm21926157b3a.21.2026.12.02.12.56.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:56:48 -0800 (PST)
Message-ID: <bebe3421-ee68-4871-b755-8d3be8a5a658@suse.com>
Date: Thu, 3 Dec 2026 07:26:40 +1030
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
Subject: Re: [PATCH v2] btrfs: fix bytes_may_use underflow after a failed tree
 block allocation
To: Vlad Poenaru <vlad.wing@gmail.com>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org
Cc: mason@kernel.org, osandov@osandov.com, josef@toxicpanda.com,
 fdmanana@suse.com, boris@bur.io, quwenruo.btrfs@gmx.com,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
References: <20261118170332.992625-1-vlad.wing@gmail.com>
 <20261202203656.3429321-1-vlad.wing@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261202203656.3429321-1-vlad.wing@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/3 07:06, Vlad Poenaru 写道:
> Hi David,
> 
> Gentle ping on this one. It has Reviewed-by tags from Boris and Qu.
> Is anything else needed before it can go in?

Now merged into for-next.

Thanks for the patch,
Qu

> 
> Thanks,
> Vlad

