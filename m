Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108089;
	b=C3bbGXffSvWa1NadzJcX94E8efCLO9GNtLsVxAZoa1/7BHriitJyJ5zYzRdzL5c18xNW
	 qrh4WeDXj2zstPvo70TkpNwJvevlRrL6xGbYb6yPEmbNOOoAg3Qxm5T1SDfbi5dI5wBh0
	 2vffiwxroN1g/2bAU8q8YeXndLvbmfMPxDU26CZPB8OnCBcsKJ79rnkQUDxPPnqjULbyi
	 U/LolibZHmblUTtVkNSwtsh+5Ekz13NgsdgyQKWdkyWchsLf3x0xLc8s8gGkoIilEEDS6
	 NKQz2rrEVPZGlZqQhRIV+O6x1RrhbBx3Ip7VE/m7uO1BxIcry/wVSbQ+qSTV8D3g+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
	b=RvouFd1YzeN5K8nmgog2I+JpQQbOmgO6mvi2y3jpFpg2/RMnZMZQvP4p9Vn8zzfGlXaI
	 3PKzJdpd0vMmw2iZ3+7E2y2dh0LijW0mCu+QWvD8H+Nvr+nc4kIt4Apb/igmzYFYpWIAS
	 bWKAmFURRhmEHqmCHuQ115036rtE6f33JlTwVaRYLCXVLbjKaeSkCPnzarLxhKTx6f2M5
	 FJGnF8Ctli71Lzn61lc+p1kut7aHOMVw3MNzCzGtFv8JmOpLCdJZa+rG2B/JZN6U6WX5H
	 NLLL0nflcC0GP7vZvSvu0DVvHiQH1ONLhs9iq/p3+htsAY2qLcxkEeVDcfxu2PsArpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POVclECD;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C360A606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C360A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POVclECD
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1152159f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108087; x=1797712887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
        b=POVclECDu2E1frhVwNwnipNlle5McY5YiK8xq7brXfLXXkQvTQNwi4+eEtjH8BPR0C
         8b/+Neyv3pF3c7ZZAFd1nLY/UDbv7gWNErnJapa04SmofxSfIs/odW4aLSIrQKK2/JF5
         WuDLfjBSk4Q0z5EKFcYmcyvS+v9buiu8vOaqVlJG7M4fG0OOYhTY5j5iYv83leoMTynG
         NJQlZthUkUIyRi60wMFV3G9oQTSmmo44KXsWWGDZrXXjU/q5nNpR4QinHwN865LWqFzA
         f6dzXOjeTNAGLqbsi0eNZRojpILPZIgmBwdCZX/2vrSiBn6pkw8w+Y5ZKCuJf9ZW0OJv
         oUyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108087; x=1797712887;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
        b=c65KPsNONYLdBUhh7pQXtkmmdHPv+dsT81JpdBF1Cnpuvr95Zi3pLntqO+X6wMugyd
         bKMGYPC1gQblRvHvYlgA0Ukru6s0tGBU1x3sF08PwxXvUI4OOBXN9tX8okP4U8Y5zBhM
         WgfJrUbWO+b7zT30GkGKg1y404gyL6/i8v3I+b1mU0PVc2Xs/0GDw+l8VDQt0zos4Arn
         8KLKri6uOY2m43Jtr5ecbTALJFugZUrYh/6mFLUMSY53w/M9ghyXibjSQhPqHn8sDqqj
         AMSPD3rbmBEDzklvZgzu1ItfU0rcKbYocFCSo7d/kSBdBU3EkiACkm0nI/4ggnNaGZOu
         /bwQ==
X-Gm-Message-State: AB4q+uF7DGlciyZjwzbXS3emzNUSAGkc011w18DLA5agvAO9mx43V6b4
	mn1WHMNndYDkYUFM2giljv8jr9msFsCYusXQJo0r5hOkG79LMPb4Y0rC
X-Gm-Gg: AZFdTZcx2oK5sxYu3zU3qxYdjADeIHBrlSUtvSUBDpXIdjmIJDxXXzgRe5wzs4Emqmx
	tnjy9NsjXUbLSNllZMTzyYLQoUQ+ocwZK09Dlr4Lu0xprcdSV5TZZ1kDgM9aX2kD6Va8sRi8jNk
	XCswbT1xoBmVesS8/W+zu5NZgS8PgyZ4NYxkulqyjHlW9WIjJtqANXJEgKRgvNyfNyJ7LvUQIVb
	MHrAsYsDKa0/K8Fbr8kIJw1Eaay9grbdgkYrntkwWvlDwXZwsrGsd/D6licMV1At7LVQ/Lq4YFI
	hHsMI31224BemSrpDlAtM8opmsZA4Vgnhq7+zrtPpbIlpXqRwzWV9sDS3ntC1gJz7+hvMu6s0Fb
	+y5ouMTLuIDwOlb9L08DAiYXGO1w8jjeANFFMt6ti5AtEnxKihfLOnvqPN2qfk6bf4ZYhLgyxaH
	jwK8G1RJEkkG6FNy7tjk5j2g3c+rdUja7VoLzJysnAz5ENBQRDV5LKe46UCcfKt0ZNLId4zpzcC
	CcdBFTrVKnY02HedycR33dsT0dNOu4QMH8DviRO+sMHwyLGRrNYxq7m77l14/BBvz4b+32mrgN6
	9tqyJ09gPYRI7wyJo9crjWytvsaedyQKCRCZ0H8mJ9zpNeYfO8/T8ZRB/zVV3m/9M5ykoGQdMID
	mRUk=
X-Received: by 2002:a05:6000:2489:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e5525d0677mr2929720f8f.0.1797108087159;
        Sat, 12 Dec 2026 12:41:27 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b8ca2a4sm520114f8f.25.2026.12.12.12.41.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:41:26 -0800 (PST)
Message-ID: <ee08837a-a1dd-444e-99a2-2766faea7b15@gmail.com>
Date: Sat, 12 Dec 2026 21:41:24 +0100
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
Subject: Re: [PATCH v10 11/14] futex: Wire up set_robust_list2 syscall
To: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com,
 libc-coord@lists.openwall.com
References: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
 <20261211-tonyk-robust_futex-v10-11-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-11-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:28 PM, André Almeida wrote:
> Wire up the new set_robust_list2 syscall in all available architectures.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   arch/alpha/kernel/syscalls/syscall.tbl      | 1 +
>   arch/arm/tools/syscall.tbl                  | 1 +
>   arch/m68k/kernel/syscalls/syscall.tbl       | 1 +
>   arch/microblaze/kernel/syscalls/syscall.tbl | 1 +
>   arch/mips/kernel/syscalls/syscall_n32.tbl   | 1 +
>   arch/mips/kernel/syscalls/syscall_n64.tbl   | 1 +
>   arch/mips/kernel/syscalls/syscall_o32.tbl   | 1 +
>   arch/parisc/kernel/syscalls/syscall.tbl     | 1 +
>   arch/powerpc/kernel/syscalls/syscall.tbl    | 1 +
>   arch/s390/kernel/syscalls/syscall.tbl       | 1 +
>   arch/sh/kernel/syscalls/syscall.tbl         | 1 +
>   arch/sparc/kernel/syscalls/syscall.tbl      | 1 +
>   arch/x86/entry/syscalls/syscall_32.tbl      | 1 +
>   arch/x86/entry/syscalls/syscall_64.tbl      | 1 +
>   arch/xtensa/kernel/syscalls/syscall.tbl     | 1 +
>   include/uapi/asm-generic/unistd.h           | 5 ++++-
>   scripts/syscall.tbl                         | 1 +
>   17 files changed, 20 insertions(+), 1 deletion(-)

Shouldn't arch/arm64/tools/syscall_32.tbl get an entry too?

> 
> [...]

