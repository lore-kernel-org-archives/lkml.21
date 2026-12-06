Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538970;
	b=QZZdSMKx1sSCKJjt5Ptpm3zTciVB3F/jXKrlrP8gxkO6e6uUbRJAg3DoLcJrVVPyJXoW
	 PMcwsj4QJgeJS5mk2CgKgHcONbdXgN1XTX2As4D9ehdmzrRoeUCl+sfB7eq4Q/kTozfvR
	 1JE6bUsQ8MdRRc+ZzoKUuviD73IVMavxJU+uT48MNX+VhiXeuHKSG3cjEz3wzirQ8XoB7
	 YRQcAlOgG7FGKrkMDR4dLfEYssC4EvSW+W1DcR4NjbU9wRB+Wi9XAkaJ53Ctw3wIHIarP
	 XV1RwynejQXrkD7P/D0BUK2cCwXkWQOm/oQT7T9xJ5MamXtXfRE/SvX0CNPsOgbr0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rkMWnW/1i922YKoE/gbu6EX2roySc9QFMZh1itxxDzY=;
	b=MYic/gl9TQRo6ps+JXEQl71N0K6ySR59kSj3NcqkBh2s0qXMQvVpOS281fQnLDhPQIz4
	 kn6MIlE9T2EwVXomVA9uoUsPefNpioPhgK8qjP7hHe9Ina8K/xnWdaOmMOQpghudtCEHL
	 xbdtTGA2gep66LhkPnLNjvcHZqLsL6pPUkc9spWNbQPL7NgFU3PY29NZfD+xga1E/mkiO
	 QVvqHpnUsGBAWAeH/3ibY2HsfFyuap5taBgFEWqqoh/UmM1TEA69EdgHUvtn7J/9tvHDU
	 EVwqqfnAPJsipUlfs0N+Ac88A2K1u+0/gO7FBgdubj50rvETx9yc4R/XtA7dRUqNZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BaN2Mjke;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3177606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3177606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BaN2Mjke
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso2742193a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796538968; x=1797143768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rkMWnW/1i922YKoE/gbu6EX2roySc9QFMZh1itxxDzY=;
        b=BaN2Mjkeq9469eaSZdBTK73H0O0922e9CZfeS/lxpbXQeqNeIWgBpni+bfSw7h7fRY
         XVAds66/qo2cT2eLB+HXNkzFzv8p6dO+cuS4OWwuTs9xSxboG0r/u1WMIYQu5lpzFidx
         OxRQR04YHQviNhuH84h+fxXE3tMXsa3G7+U3tzgVJROSGa03ttcsz8WnAZFBdte1v/jK
         B4k41ETJsCRggftwxxybM4Sna/zRYfDvFnc2D/sjTJWHiL9w9KMHH3000K1a7ic+iSWD
         vol5Eoxi8SHneJO/V6NCAlksHviIFILl8vbwh7SPB9IYnH/4W/kmhCupmOxQHS1JOCtg
         IfVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538968; x=1797143768;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rkMWnW/1i922YKoE/gbu6EX2roySc9QFMZh1itxxDzY=;
        b=YT042HIU30UtTUtUVMyZD/wMgezqAPJEtn5YVd6n5Jm4MYFMftFoyKm37EXHok2jZj
         NeG87UdilVVKVymT12jJigtTRbDuSk+NCE2PKtmO+vo5Og47Sdtkp6XjQ6dhFtQsQJVR
         IgBUcsP2CVAOnfOyOdkWfOsyPvjuv+a3LGG0v21q0D8N/X7OtHrXAch3oxaSr8TotWro
         vPapk09NTP3r/mjY52JoS8aXnZF9idUfHIQzjCyVCFU3mfHp9AzvbsuYwMJN87Op4N2V
         jDzLRyREEcdXVGkuSV6vyBl/q7Ok8XVh4AroAgb0rfxq3r0RXPFvXJaoV/guECjYtoY9
         OQqw==
X-Forwarded-Encrypted: i=1; AL+hErE599EgGMrgHm9qmX1fXdrqSSVeLCeDEd5Ow4hDobM6ZjpaqoKEJSpjyDYt8nRnPLQnJ7Jp1vfMLmU571c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjO0ClnkJOPfW95zaXQ8ZfIKldRUTT7z7CLteaANM5/c/V72sS
	mgpDxDRfPkIvqHAXAilMVdGqEm3+hO4MMSptSCjDIVCOFSXxy0NKvPXij1frB7ur/Mk=
X-Gm-Gg: AZFdTZckcY0NCVeCSUTlHwuHTLdyInuQ+udGoB6E1Ghb7in1amhOYcg+N5vTyA7aHc9
	GUbpYnU5haEM6obqJAUMPPFt9ZEAdflHN/7jdhQR9o9dieWyINTrLI0j994DCIGEAh+dgyZXPWh
	DO4gFbTTAhivpqH4f6OYPZBjvr/CD4S2xBg/io1pEjhdPUP+lx/2zllf6YvufnmMfQbJ7Y06/ON
	1yCWr9AcDm9O/T6UJvOmWjgE1I76R/UVJGjl7mefcLglt7EM3IRLDt1gDsg/jdsGCzUsGS5nLI2
	PQ/MVHGKdFFJF/1Sf2rG7czSwZEoEj9cHu9OIJWplkQLsfk6E5XGxBw5b/jy1cv977Q/EIlCPr9
	svMuIjLbE9/uKjsuUs63GExGgwNEyYRMLsLOLxTI0zsCwCpX50SS0WsyonnBAlzorw+2xaV4c5s
	PBdvcVkIEGz1lrH/owyZB8ucC8Z+xqTeIoKpOqQZMmS64E55t+H53u/OPa0L0VnQuJ4WS+u7Gar
	Wj84wm32ygia4RLDGbS+WhI8r46qqYVWBUIH9d5svkF5knxo2SWmi5I8oKTLb1Xf0QssJQUf3OR
	8LK449j23ng/9lOWGwBO
X-Received: by 2002:a05:6402:1f02:b0:6bb:3e3f:52ec with SMTP id 4fb4d7f45d1cf-6bcc1645ebcmr3809411a12.22.1796538968198;
        Sat, 05 Dec 2026 22:36:08 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm17574440a91.7.2026.12.05.22.36.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 22:36:05 -0800 (PST)
Message-ID: <606006f9-f96d-4ee4-8876-c6902e925fb7@suse.com>
Date: Sun, 6 Dec 2026 17:06:00 +1030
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
Subject: Re: [Linux Kernel Bug] INFO: task hung in btrfs_writepages
From: Qu Wenruo <wqu@suse.com>
To: Jiaming Zhang <r772577952@gmail.com>, David Sterba <dsterba@suse.com>,
 Nick Terrell <terrelln@fb.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org
References: <CANypQFZOAxbWH+p6CmeNDX0pX9MYhNqfQ7AqVpxJZuvA=3s52A@mail.gmail.com>
 <a92b9c06-109c-441b-8dda-57451c51ade4@suse.com>
Content-Language: en-US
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
In-Reply-To: <a92b9c06-109c-441b-8dda-57451c51ade4@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/6 17:03, Qu Wenruo 写道:
> 
> 
> 在 2026/12/6 16:50, Jiaming Zhang 写道:
>> Hi Linux kernel developers and maintainers,
>>
>> We are writing to report a hung-task issue in the Btrfs subsystem,
>> reproducible on the latest version of Linux (v7.4-rc5, commit
>> fe6ff8d5d675).
>>
>> It is triggered by mounting a Btrfs image with zstd compression
>> (requiring CAP_SYS_ADMIN to mount) when memory pressure causes workspace
>> preallocation to fail,
> 
> Test again on the latest for-next.
> 
> There is a patch changed the zstd workspace behavior:
> 
> btrfs: zstd: use a dedicated hidden max level workspace


And update the memory file for your agent to test against the 
development branch, fetched from MAINTAINERS file, before sending any 
report/bug fix.
