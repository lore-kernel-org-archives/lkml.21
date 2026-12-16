Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397339;
	b=uYWvHJRkUXUfXzf+9IkiqDXjbaLEK+ajnsmGkSu9Fv/12zOHfZUvJYGX5bntMwDOqgaW
	 ypz5dMEatw5nd+rNhe4G/0uWerMt2353/JENbnu+SG1g5ToJkf7/WbwqtbEZgIt5CrmGe
	 HApIWiki/XOvERkg16dReB4ib0ChpEiKM9LAzbPlGPfChhyEbOu9RrzbW1ezZabMPL+CI
	 s5JcudS7qffOytkg81iYnigDKQH1XF4LhVY20My5EsTuU+pSa6LPYdLsqXW3DAEJjtbbA
	 0aYxBQsipd/BzqA3hF4v/aFw9w2tcKSLtAsrfx1tFV/oicDDuw53bsUlwa7gLUPGnQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=gjg0yL6re5qDEh9BXBQm46mu+sXhRVfDX7Uhrp9GaAM=;
	b=NvmH42k4mnNWgSqrn4voWQqeMIPDeAMe7c3YuQ8o+Xg4ctM9xOP2aoXDANB3ae/suILh
	 6X2h9SUpRo86/lH3trODueWsqorRbIqdLMu3U2tqNyXYqJ+b2h1XKJazeTVxB+KxCHsTd
	 6F71VDFXYxr+F3EB2+oJn5fW2ZkDsRXfDDFB7ZxYjvlp9vZ/QXATCw9notPPHWldeXB1e
	 WX5WkB+Pbgm7pqmE5ZlT1+vcBHolj0YuFrwnAJLVeZaacl63LIThzKlLX3kqIZETxHgP6
	 /w+sYZh+LAbmHy/PYZA3u7zb+99XZ4gjvout5kKA04S8QDiLxpitr2MW2vwcIiHCnNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYnlR5Dq;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96E9606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYnlR5Dq
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7cc013095d4so525921137.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397337; x=1798002137; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gjg0yL6re5qDEh9BXBQm46mu+sXhRVfDX7Uhrp9GaAM=;
        b=RYnlR5DqHIOmwkqkus9NYcMVtyXK4mf7cnQl/KPCRjQNMGcYBkFutXTBe8ftKQHSsW
         eBT1qLTHObiLrGuTGMdEW9OWYzNmAg9DSYF5dp5unS/z9J6KSfEsqjxz3KO+arVqqcwR
         EVAMQolUS2XbJxUzqwuov88+MQjpNyNQDm/gNLFBjRkUrBTLX3huHZgd15iz0S8jj5Wh
         Rpc3yWh5gmt6JLOqcxBPrsOazSOsQVsbgSk+RZQ4t8EJCHWOYCflmMB8uit20tQN0ioo
         CZDTPMXDxeZf2pQmXjB7XqRnUpu78vDC/EZnZdkWvaKlwH8YfePxOXA0JlMKPoNh6b1H
         rVwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397337; x=1798002137;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjg0yL6re5qDEh9BXBQm46mu+sXhRVfDX7Uhrp9GaAM=;
        b=Ivk0ZjWsUDNvRCRV6CSlfarpUvT32LWni9TgkmZWhKggvpBwo1N0h/VJjbuWWvTcZz
         t5ZEL8M91R+zsJonpshQt15QsBx73m7Zo8hGkYYLE8mA6pIiC8aD56dIYWBCNeDOA6V+
         HFX+uqXSmpyWr6w2wPM+Vk+ojRBUKXaVjJXWf1BQpDzLnWDG2N7GJpwO+dggxJL0fOPu
         e5FnVx6LVMK+2ly0wRM+2jrSqIp/aMM7/A1XYtLxUdttTlUKmaIHwQrDTF/8XlyIijL0
         guJXUVIR+4G+nE4TfZ91REB54jV3R9R1MM2iYI4wL2YLl9pyzNYeBfrcefwGL5GCSzXQ
         dhsA==
X-Forwarded-Encrypted: i=1; AL+hErEQIM9JM8iJqFYydHGTvhwVS7dbd9wCSyF8QXm+vRObKc1aKCS8PlaZroyZhQefid8P4faKBw9KLYcHGLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF12eb/OSTmzeXrpE+1VvRMuj+vsgLEGeBaII/60wRP1lKjPBr0
	Wmi4tXADkWbKVkxMpec3A/OL6d1PfIVTEVzsNnf+Bqn4BHXUPfX1CJppF73eoA==
X-Gm-Gg: AZFdTZe5whqCFFoRGyYtWWGxXW8/Zdy++OyjsFd5GAqBFdouv0rDg3CroFItFNXemgc
	Jkb4YHCB3BdhOtTeYe+7HEV+tcwVBlMvDAX7c/EmHb2NfgM9hu4LUGJ1DlZxfAgJdQW+wSNrCpO
	Hh/R226VzEbUI8Mca1l/ga/4SItPEBd159bS5it+Yjs75GE71beXAtmqLLDpQpksnT4JBHApgkx
	lgrkAy4gTtvVZp2f7pTK1NskWMdVlPyogz/TTUu09pw/Fd15hdJPUt128Pm+eQh49Rph7MGBsgH
	NhOqk26U6wtMCyZZWWcHIvQlhKfs0t9sYOdzah1sTfE3iRKKGvrSbpdLs4NfVzKJHKbTRW4fGun
	Y/dvr9CwMMHvR6mhEH+ypDmFnk9X0+FRBD9G1WgcOdVi/GIpsswYtNKa5K5F+HRDVmeVA2cA7Xe
	V/hlXxsmRLmBmI1GATPUqPPvDJjCclTMD3MyPKMJc8oSD5EGc5HSdwN3nCYWAZIWfiYpeM78yL2
	+WXeB9kFi/EsQ9rW4jcwfbzjmShGzu2t7UfytUJRytul4d+I+niUGlWCYrzqZBuaVnawWK8wZ9P
	1f8+RvIxN6GjpAXeDIl3xU07q/uSEGKVWe6hjogkhQT4RRX2PMu7grGmtuHbd7Im49wMxAR3Z5z
	NZfmWWIXcQQAxic71y/FIEiWGNDUuRho/RxDX4OueilGgp+50Za3SHlQ=
X-Received: by 2002:a67:e7c6:0:b0:7d8:edcb:5f57 with SMTP id ada2fe7eead31-7dbd2521a86mr411831137.9.1797397337430;
        Tue, 15 Dec 2026 21:02:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc08058c7sm1416683137.10.2026.12.15.21.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:02:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 21:01:57 -0800
Message-Id: <DNLW68N8ZLJO.3CPLQT315LI1E@gmail.com>
Cc: "Jiri Olsa" <jolsa@kernel.org>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Fix 32-bit page offset truncation in
 stack_map_build_id_offset()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Song Liu"
 <song@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
In-Reply-To: <20261215221700.111-1-ndokutovich@gmail.com>
References: <20261215221700.111-1-ndokutovich@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 02:17 PM Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
> Reproduced on a 32-bit i386 kernel with CONFIG_BPF_SYSCALL=y: a BPF
> perf-event program calls bpf_get_stackid() with BPF_F_USER_STACK into a
> STACK_TRACE map with BPF_F_STACK_BUILD_ID while a child executes code
> mapped at file offset 4 GiB (pgoff 0x100000).  Before the fix, the build
> ID frame for that mapping reports offset 0x5; after the fix, it reports
> 0x100000005.

The repro is contrived.
stackmap reports the offset only for an ELF file with a build ID.
A 32-bit kernel runs ELF32, where p_offset is u32.
So a segment cannot start at file offset 4G.

we don't need this patch.

pw-bot: cr
