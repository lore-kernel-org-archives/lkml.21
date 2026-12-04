Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406158;
	b=LD7ChZHo6Cii3LkffEllYkmTwxbNSIQNlaDefpVVcXIbPNqIfBwKj3d6Y1fqebAYFoIu
	 v3a+SEUMXAJOTHZWz4F76o/NGpBksNat9j3kbSPXT3UQkU21MCj3K/aPtjEfMuwgauwWB
	 fsZXWxQTJLYLFbyNwFBfjfN5vfXMXJkm/2uvnU8dfVaSpHic7oUWR/2mnV/kaBYQpaBwx
	 lq2h3pApMNcXOZT9ZXcrFHeBKeUd61dIuadytEvzjEUPgRWU5P1Z7tRyJJXoXB3EcUCL2
	 75pV5Ebt17crS1Xsqfy5f9TBlI596aMcCpzUMvLMCSRRqQSOXz6luEQy9s4L3Av9FKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NSK4fNrxvh91v1o4EzDKI+cpNDxDA7q9MltpN0Q+h4I=;
	b=a983OOgBVKOYOtIUUemUXAX6h5PPNTcrLv6jgkLbzQM49tFX03/SBc7pdcRwJXkSNOTC
	 Ww7bYjZgIWVdgU1p5/P8ibmiKrIO9VjujFG+cy45UNuCUEy3DKLHD11I7GPcULNUgA9tz
	 3bwWtwl+65yZf6fXZm3argYMJpjq2WdLcxoz3UKfBm5ltqPV+B6PgVJAMblQcatzrXCTR
	 QR8GJWHos+IUUAVT7QzHhHWCuIX7BjyJ83qW46lrxutNHS8iw/FiPbPYsdwuj3zDVIqTe
	 xTUuCkXDf0021m4hDIdtgvJS8+5IBUH15iGvnmITiAjO4bT+h33coUJ4n6i+mIFa4QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M3bcl0+k;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1242F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1242F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M3bcl0+k
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso1521757a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796406155; x=1797010955; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSK4fNrxvh91v1o4EzDKI+cpNDxDA7q9MltpN0Q+h4I=;
        b=M3bcl0+k1M3xVgOB7LX6S/7XyED++czaII0YAIAQwKRP55YT8QM2cOPJ+Zavdxc5Yx
         hOIJYQlxq7s0e7KqT6YPDuOC1TlRVBU6OWeZ08bkkzsW4JrnYoxxa8qRBLvFVIqIUl/+
         3zIYXN2wxmu/VYj7zq3e4p4pV0pZvDzH+YayE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406155; x=1797010955;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSK4fNrxvh91v1o4EzDKI+cpNDxDA7q9MltpN0Q+h4I=;
        b=dVdDLSl0oTjAZp5t+1CdV8loIEv22VyuAS3uLUve4d81Wr4t9Alt9rJj1v7CPie/qL
         /S2f8Vi39CZwWh+nuEjhKW3Kikevh1kaWUrFIa/UWrlcOdYLdukkmVSMg+R6Gxz1Cevg
         30SrGMiQxODVoO700BB/EAfDkdmkJHWVWAxnVbxZ+/vp77OX1rhGbgNGu643StYMDBJG
         2qjTUaZ/VHi7DIZ6H2SlrjiNabiUvNh/LyJ+vqrHje2pQXsdbjO0pEuZHMC1ylAHOH4Z
         vbL04GqwMfbaAOq6N0wcbz8jdmlAeqK7OtZxbfmsunKlgCPVNY2uxTINF+ZUZIojmKR9
         oyvg==
X-Forwarded-Encrypted: i=1; AL+hErE8FL1fFNlCmj9eXTb/v4Dl7XtWQSZqqoKei/HlySguvnH05TmhglPlDHGI+iaNnwp7y5gTqZoOsnDJoVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UE7iStCUMBQmahtTY9s4R0Hcf7CSVBS459fvDzKq+wkj8BZoX
	VIr5pa7zk0FiGLEqxzoiIIrGzHfhHjixo3ZD0edmnnc8i92ItbxPoc2wx5r6EMsDI8kSxWj0NrI
	rPJFfg34=
X-Gm-Gg: AZFdTZcnkUDutQ3X0jwq+U3OQR6bDrRR5QLzlAw6qMn18JM6CCtcdx+nMqstjhM81dN
	yBToru2/qUTK8M4QYECsdM8jaS/4rhhcgWjNG2R7KAxq93G0Hu3diMCF7zJxx+k0uOZP33WP3vj
	AIKgnwy+XQkPqg1isc0nxUvggtHjSUi8PpZWSI3W3jWLpuz51VZ146/J/evFE2OQMOoPgp4dsgn
	Yfx5CJfvxkIMWFverhunYBFHCmglt3RTIiCLgMvXfj841a15UF8JTvb8+X/D1O4QllIPWVQlC6v
	TX84gG6lMmHQmMQwLuT0NVofMIpZi44JTXkAefmMvvTAs5FMA2wBgK+ND6QbqbfYt1x9NmchI+1
	q3VgczBi7o0Af9kC375AYOz3zd2rgSDbtwx8n+d2FC6lrw5U2jYVEMfXdkyfazIhxeUBLMXO9t6
	lclFNCKXbz69Va9hmyN9WHvDeazMvq18Hh/U65aIXvhh0HXQbmJP8e97C7pdyH200db7OS1ZO3g
	9OFyfAdEdPTntb4LhOGZzh2E1+Euxu4kyRb7p7obqsItEHMCP9S4p8WOYTuzZn4EagOTSuTHA5y
	cSzPeXAYidAQNy+tUo7b6qPrwKjk4fndq7kTAHOPPLn0okGlVSJBUxS7jKHXt6ClpvaYuQoSHkK
	+rQ==
X-Received: by 2002:a05:6402:42c6:b0:6bc:9144:7918 with SMTP id 4fb4d7f45d1cf-6bcc0c62846mr1493354a12.20.1796406155520;
        Fri, 04 Dec 2026 09:42:35 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm1160542a12.24.2026.12.04.09.42.34
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:42:35 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1729733a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:42:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGkB/BRLohSFrrnClEGGnpnANsqc7OcoNkVyXUiGBpFLGgEIXYk/pWlaAxPkPbzi8IdZTEblmElD2p8vac=@vger.kernel.org
X-Received: by 2002:a05:6402:280f:b0:6b7:b872:27b4 with SMTP id
 4fb4d7f45d1cf-6bcc0c639famr1807783a12.21.1796406154441; Fri, 04 Dec 2026
 09:42:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org> <479190828ef22bb4af9ca7580a77abc1@kernel.org>
In-Reply-To: <479190828ef22bb4af9ca7580a77abc1@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 09:42:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh-JCr_ep_WhNb=b3VG9EUQd2FdxeAvE8yxq8-c5KUzoA@mail.gmail.com>
X-Gm-Features: Aa3M54rPLp9MC_hlJy4f60e2D3IoDGRYKufUgI2E6prk5MMQhVjHz5gFxaEYSjw
Message-ID: <CAHk-=wh-JCr_ep_WhNb=b3VG9EUQd2FdxeAvE8yxq8-c5KUzoA@mail.gmail.com>
Subject: Re: [GIT PULL] sched_ext: Fixes for v7.4-rc5
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 09:14, Tejun Heo <tj@kernel.org> wrote:
>
> Would you prefer selftests to go through the development branch instead of
> the fixes pulls? I've been keeping them together with the fixes they test as
> that seemed more logical, but the volume of selftests is getting higher and
> it may make sense to separate them out.

Yes. I've pulled this one, but going forward it would be good to keep
the fixes branch for fixes only.

Your tests are at least in the selftest dfirectory and run in user
space - they don't affect kernel code, so it's at least _less_ of an
issue.

We had ext4 tests that were added that actually messed up the kernel
itself in the process, that's a complete no-no going forward for me.

              Linus
