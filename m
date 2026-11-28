Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890473;
	b=4ZNAU5KsVx7IlkunJFX7eHnza7szzprK3kxbtv1whtM6DygaB1Oc05Zwy0ZVMHKDtsc6
	 41y75NpA86ps3fSMTOyZ3rZA25ODdWHw8Qn/b/f95eeWT3vFm7MwCGs9CfFijxkEfcsRX
	 Hi9QDWyOFA/OlOGZz04/JGY6TqQvIq3UkwoWpCFAKs2gotG2JNNo3jd7TbmWo5cQXYMm4
	 B1PM686Fym3X619U0PMw/tttmD2vW51iohjGtAs78PA0w9OQwumDyqRNOpjK/TobZeJhu
	 EbOYvRk8dS9LVgpju9b+KN6vHYcne94kKi0xHIx44WVWMzUCyW0CQ08OLe7wi7VBwEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=pbqkVKTwkANdfpPS7SBzcnIpwG/tGr47yiVJ82mmtAc=;
	b=OLrO80nEuywhaIdbDvZU8nK39SzkQwQAJcyIobQ23hTgfLatbcDmxYUNGvZWYwQai1ci
	 e1PA+E2QTbtUcmmKwj3vHxnhNewQ8Eswf66Drl9TCtCo+jJZ38XX2zXbBTLIA0iy1hPrq
	 mPCjZq2/AG7m5h75+dSv2DxqS9Q+i8k8wsbMmuH/CuZ/oxhX3FPqKRsjMrvv9JnDA2BYM
	 xiCHFRT20hSVt0DhH4LQl5FLnkqaXpaTQos2GI/sEOBxNv1T0KDME8CUZBY4vU7GmOaYV
	 93S/XqtLh+PwHpI3hqvKnMKb5uOWigvzrV5A2Xqlu17RkYq0WIRNIo7yYx44EhVcnlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TeGaDgbI;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9C960A260E
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9C960A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TeGaDgbI
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db3a48dc6so10868662d50.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890472; x=1796495272; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pbqkVKTwkANdfpPS7SBzcnIpwG/tGr47yiVJ82mmtAc=;
        b=TeGaDgbIl+eEro+LhxWC9OR8ut7KfVHjN5krM1mC3+fbw0dbR3K0tsJTR2m52FCL7i
         i9ORhp+4d1s5Mw0MBnfzQZFustPncbrhFM7kCWTR/xAxrNluYJpAfGyNyvNbd8FwaqkD
         qHzBJEKgWExHOd+whDXqg/uODblKsc3Z3c2Fk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890472; x=1796495272;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pbqkVKTwkANdfpPS7SBzcnIpwG/tGr47yiVJ82mmtAc=;
        b=MpIn/y5/rCB6MdNvh94D+JNOz9G3jrC7G72nCJAXClbyDcVyw5yJOsDJ+vrCuJ9NFv
         /c5t8PVAgsQiJf/c+ECa/Ya5xsf39A5qph7DjSeDmrqRRloyd6cVMW4S8Xi6n/ok9TvQ
         mv/AV2+0dGgTw9orIEf1SyGv0mmQzQbecM6sYsiT1QUAc35UJ/LJ+2WM/IGeUsX+5Od9
         km6Lf52n/nF/hUbrVUtnQjqu8YSPiqmZRQuJT8w2bTYNZw2SQCot6BMaTmcPaNzRfuui
         i4wpC8JM8MylH6nUssTSwTbgDVHp2aLUdJDKYoOTobSi+v8v+H6g5L5goJwdYEH/j1/c
         CPbw==
X-Forwarded-Encrypted: i=1; AL+hErG9/2SpUwVjho8UpHz6cpdofXprjEO/XPXZjPsnzo+Prq8VWspJ3tGUmPmcCmJf7NZEjM1498DAOCpNy2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0hBMrwX4G0M0R739SDBXzUHp6UDn6Aiaqmv0siPTm02dalgYK
	r9TircWZL9NTNqZwP2cOvJ0xCogyYsloujWHFk+9bIQTjh8QZsribqiYKPEYhopOM/M=
X-Gm-Gg: AZFdTZfxosiZwxT8KReJ93ezTs8d3kf0Oy3iQvmo8FXUkGBAJrmRff0FSMimiwN8LZN
	MXNIg8q3ye7uphBnopdzDVBpffaiYs3hRHrAWf3Z8Is6IDov9O3k4KUNWgzRSltNoMkeiXny0Ie
	TRB+ozw0nCdHDnTc2tYGIc8ZyMFwNN8RaHUJ/Km1P0oqhxrfZDyupUuvSYNzm3rOacbAl/1zLl5
	ow5A56C9A8qir7uYL1jy/WcChtjbRhZ6+P1yZAKZi7EXTg9YQHQSk2zMCFAT7LYzj2L2M0p8idw
	q/3TFeVX7rYGr479siMfmUZLNZ41YyZAdyQOpJq/wiC0y9gKeVhjJkCvNuN62mBC6fXrA/eiAVL
	BapzBrHgetu22kvzVQgE6MjleD5BwyZzQI5htwZY0KdejRrVn4a5i1dSFtbTqdqcpfWmnMAIYvJ
	nBUxcYC+EGykTREKrLwqAFXl1FvyhV8xBkPQFaxU9fEOP0XR9ekF12kFTn3gs7fl8GwK14jWu15
	CCNei9O6KJupjGe3xU6cczQTV4Y/q5rRneWSUkEbgTJ4JQbHqzqQtee3umZDYhNJ4SY0r+ryeRR
	aXjBluooqIJztGfOODR5gyZZFdU9HHi9xs+Z39wxjcjK5Z+EXGJQpQFNOVhS66Ao06rejqI691s
	/W/2UWnREim7muTFHbBBqq2eOV9oBgaFiDgOwU0RjKq0nQhHOG8HGJXRwM39OjLZAHeNON3qoi+
	1Wm95ms2erdrfkZnVXYEicKptjzEf3/cTfjsOlnRJJaeyBBucdWkAyC8bzM2HMzrUhf3WnBK7Ft
	Ao7SucoeSgkfDxSvwiTouI=
X-Received: by 2002:a05:690e:12c9:b0:67c:41a:bf5b with SMTP id 956f58d0204a3-67df42b592fmr12948184d50.9.1795890472059;
        Sat, 28 Nov 2026 10:27:52 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519613d50.3.2026.11.28.10.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:50 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:49 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/9] kho: Make bootmem reservations visible to fleet
	monitoring
In-Reply-To: <avoD9gIBLvMW4vPp@kernel.org>
References: <cover.1794383544.git.chris@chrisdown.name>
	<c41c639fc5f453d60a265ba42a233f2ea5b48319.1794383544.git.chris@chrisdown.name>
	<179443886218.2329176.10742245280418377061.b4-review@b4>
	<20261113003059.056dd036a6546756@chrisdown.name>
	<avoD9gIBLvMW4vPp@kernel.org>
Message-ID: <awsdJYYDgmMa0uH9@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Mike,

Mike Rapoport writes:
>> I can send patches for those separately if you agree that bootmem should be
>> counted in both.
>
>Yes, please :)

Will do.

>We'll need sysfs at some point to lift the requirement for debugfs mount.
>And I think it can live in /sys/kernel/kho and there we can have incoming
>and outgoing and the implementation can be in kernel/liveupdate/kho-sysfs.[ch]

That sounds good to me, and that way kexec_core.c doesn't need to know
about KHO's files at all. In v2 I'll move state, preserved_size and
restored_size from 6/9 and 7/9 to /sys/kernel/kho/incoming/.

Nothing in this series reports on the outgoing side, so I'll only add
incoming/ for now. The bootmem size stays out of sysfs, as Pasha asked.

>BTW, kexec_handover_debugfs.c was initially given the "full" name because
>it lived along kexec_* in kernel. These days I believe we can make it
>kho-debugfs.c

Pratyush's housekeeping series [1] renames it to kho_debugfs.c, so I'll
call the new file kho_sysfs.c to match.

>I promise to look at the rest of the series Really Soon :)

Thanks!

Chris

[1] https://lore.kernel.org/r/20261127122536.3708770-3-pratyush@kernel.org
