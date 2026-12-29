Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508677;
	b=GXxvDrgoI9NTBihHtQgwOFwn8s2NcG5mAOAhuDxYLL/V26ztZEq1DzdxO7YzfD0ncnW1
	 kF7bz/jvFXp7w/AeeUEpYsjYLdRt3SmjwIJIxNBFvwbWlFgV92oW0K16TRMgHI+2caR0u
	 h2tM6PCmaVbdQWvSzK711dAKh7LemLacyfPBLyhhGKa7K0hiDsLJM8DT8pbS858ud5xfL
	 2t66Cr3WQgcD5KTljv+iIYcPR6/MwiZjdNUrB8AbA4y2WywU54/r9aeFr1G4oP3Jq34YG
	 P62L0AljURyhjSq28Up++1a1j9x03qewOylKNiEE4gylUXk+pyLNIbBfnqIhylHs2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:User-Agent:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
	b=ZndO0Ej58SFg5TK00032erLQ3Zgx2i/ER8jvgtpQBHq4+SVDs6DhDYCb1UMBgLck7+ow
	 Yukq1wCRaTH4Gt6rov4hB02p3S0+Z2XkGj51+cl32Hm3JTco3nBXfFZQSwoJXao/iTodF
	 UbTL8W4Q5fqHhEjFDIYCyy++JhVGgI1BYJ5aXSIczf/PD0bHjyCZ0VpcBaAbyRyisxakD
	 cs5035kp6vzXzTq//xKoCPcmeWgw2zglgMXzJq/CG6Y7IupcDNNqIqt5QKphdqj7t5QRT
	 1WB6JlLxF2XgdbZDHZfdwJrsiEtwynfWkZzVDuLu4AhD4IMvbAsybODLkrCHokaUKbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EDTNdI/G";
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9B2606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EDTNdI/G
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-52285b5f0f5so3944530fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508676; x=1799113476; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=EDTNdI/GWt2eBySmDuPRgFeoghAt7tlmPBl93lcnVjN656EaTb1XdkerLJQ4GGFqD8
         OpHC5HrbLV2fb3MreD5EhI4LtCtH+sDnPYEAzfxiW/xnzD1ZW7FebykGcLxOuTmCyAGQ
         05M3ssppVoleqMMWTV7xHjWuznPdAXno2QR1VFwUMKy1flF0RicYWDDqGvXa5Gi/dcep
         G0HSxzvHh7iIUEHgMO/WIMs82MBbA/9NqBSarEKa9ytvSnO/BBFx2i+gyTwznB9/3kR7
         zNdXBOsdkQm3qsGwckJ/7beV2juMjixnoRiyWZCt7YeaX3sDXWudWvboc6hHwh8xUgcL
         kcUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508676; x=1799113476;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=OwihdCBKgWnysXkbVoGrLfDwqT+bggEx3IXZEIKQQucJRsMbnPi7Sd1JZhO/f3kUqD
         bUR9fuBlTAixupI0vU8XYOPf0m4ZaF880GXtPh3mp7g/Iz4cNN02svxJjHtykVe8HPNi
         WYJ5hBoNm1CrQdgOd+ZB9F/HlHyu6AStW/2bBy92WMBILLcWVCRKU0YH+7yoSSH3q0iG
         uI/xwO+llduwJ4U+BQ1zb125yGcFEyw72+3b8npwtNtGvGAfCeKRBEH9UgwSVvKbBpwQ
         NwU4B2UczvcH2tsH/mYn6wjlDbLd8ehvOgvR0Z71k7aUgzw5MEyO8dr6HTdblloHpi+G
         oWMQ==
X-Forwarded-Encrypted: i=1; AL+hErFU/px8L2CuxqZFVqDHQVBeAK46gAAnj5yOgpNKypVf9bWqzUWNkKqTa4xhr+8J1J0tUpZKPsN3HH9BvR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEralArQgGXvVTcFngXw3zBqQ7FfaMfILyKrsoYQBsv4hWINtUG
	JWjGiqzhK31UpV7vNyCgM18bilkb3xIHXvyHF3lVB4UTciY01Baci5tjvtrKDdeaJSHaoVI+Qgw
	D+AyhXmDkzg==
X-Received: from iowa7.prod.google.com ([2002:a05:6602:1487:b0:9ea:d3e5:958d])
 (user=wfelipe job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:17a4:b0:580:3512:e07f
 with SMTP id 5614622812f47-589a3ea390emr17784561b6e.21.1798508675479; Mon, 28
 Dec 2026 17:44:35 -0800 (PST)
Date: Tue, 29 Dec 2026 01:44:33 +0000
In-Reply-To: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
 (Geert Uytterhoeven's message of "Wed, 23 Dec 2026 14:22:50 +0100")
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
 <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Message-ID: <p973pkukkghq.fsf@wfelipe-west1.c.googlers.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
From: Wilson Felipe Pereira <wfelipe@google.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	"Maciej =?utf-8?Q?=C5=BBenczykowski?=" <maze@google.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-23 14:22 +0100, Geert Uytterhoeven wrote:

Hi Geert,

> Hi Wilson,
>
> On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
>> Currently, s390 has the ability to configure the maximum kernel command
>> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
>> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>>
>> In some use cases, such as netboot kernels, rootfs configurations, or
>> larger initramfs setups, a larger command line size is required. While
>> for embedded workloads, it can be reduced to save memory.
>>
>> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
>> init/Kconfig under General setup, and update every architecture's setup.h
>> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.
>
> Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
> arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
> upstream.
>
>> For user-space API (uapi) headers, wrap the definition in an
>> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
>> the `#else` block. When user-space headers are installed via
>> `make headers_install`, unifdef strips out the kernel section, ensuring
>> the same value as before for user-space applications including
>> `<asm/setup.h>`.
>
> Just wondering[1], what happened to "[PATCH v5 00/26] Remove
> COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
> that series were CCed here, too, but no one spoke up?
>
> Thanks!
>
> [1] I still have an earlier version of [2] in my local tree, so I saw conflicts
> [2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

I wasn't aware of those patches and I was wondering if they were still
used. I can follow up "[PATCH v5 00/26] Remove COMMAND_LINE_SIZE from
uapi" patch series and resend them here.

Thanks!

wfelipe
