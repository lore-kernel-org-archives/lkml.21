Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551557;
	b=bNgY5LluA97KkteNAgMeZPxwVHPog3/ylGYI4UWy8QpGmu5l/ZdOdhTMJAGwmaIi0C8J
	 PEswD5tvKElleI39Zkv+fYuF7kqTVPuDggd39ibkAe/3cZXgLt+da7QUTkJh47Ida0X9r
	 EDSu3yJa8hDv0mQoW6AAXlB92o4H4WgWjgPvhliPBabJwdrR4JF9Za7bfYDbsn66Ia1yh
	 hSZZ+phQiAFoeOGWqzRzoFf2sLcjVXKTUCL1topfUOU0Im4ccnEVbhdcn5Xmbpwk4ZgoD
	 836SNb5sMso3AcWIXq2qAeUM+NXV0CoS+wsBjpCazKAIlvL+6e8f8MZ6aX2KvUmseJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
	b=EL1zMXQH4QTxi6tDWy62UWsd64XVRNO8WY7HCf4EiDDgCjMV4QTU5hmgS6yMFje9OHuT
	 BPmfnhXiV7qism/TJ/g7TKI59Qv/S0Nyu75t2MR+4e2WsfFyHXLxjeR07se4MmjZdjj24
	 qQkOD1aj3OifeLknYHjnSgnYf8bTu5FFASsifbieLegdQnQa33cNeoEjzzdfLsBBRk1XL
	 QYQwr6K3jtjjaLc9aS7aVtLv+FrsA0MltkEw1SuK2gBG6lGlT7YSY/1s2vtWeNokXC98O
	 kYwUgm8UBI6ukYEHl+gGJ8/g9m/ItxhynzeTEuZen3xPPEEieki5nISbxSEBaMQe3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cmfVx1cu;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028CB606A693
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028CB606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cmfVx1cu
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2a394335so8230084eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551556; x=1799156356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
        b=cmfVx1cuA5dG74xVxp6izU1Z8/RXMYiICpnZ6Y1g6ygtB7gggH8MV6slApI9DXYPWF
         KJjuPL0ShJWQaxrRihSq6p1bxoydijZvm+eVyEQwrq4ufCplppqrlG7akQ4yMZkRGP+e
         8AAU+MUpDqlRVq6RXwydm46vHRe+vqR/okEDyo0JGryLLAhXFX3tvsDEp0eYs/IimqGK
         5Uly9c5IXugBKrurB0EaXSA28dCa/C1FIHk1w7RxtNbwsOaH978fSIj6a25zra3BXVLS
         BEXA8y+q/UKrNrMGIPSgz1ng1bA2gvHAwggi5drg+1ojwnx9bSSKI70w/A/7M0c6/7xm
         wVMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551556; x=1799156356;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
        b=DybI/DhsrFUvvil+OjjVtlY6NtDQmql/ycW7rbyrZBH/N0Qz9s6gI166MnkxSyBWs+
         frR3NoME1VKXWhBPhJqUOMgmCbpVAnDnR8g+NlFWKNi82Tw5/CzYqX0PvMKlpfXw8+Qc
         yeRtTqYrFPtseOv6XsUg6n2TCseamEdStZZBdrqiX5PAvklfYW1JeGYvhedHrPfcor6R
         uViQNovyXQWJQeXvgTEf0+6RhF5dS8uuLGTFpuO/n8bTQXBGFZMxVADn///GabG5NrdJ
         qpJKZv1c/e3SgHfFQKjJNChgVP9z9FrCt+Ju+bd9ZQ5OSkyiGWGXbsruk5p2jjQvM0mk
         ocmA==
X-Forwarded-Encrypted: i=1; AL+hErG5t94El0i2XeaMbxDmqfehcC+t/Ptdu5wHA7aHRYa0Tw3S6O6z/mBZk/GpWbNYPk/RrZ3nOZvcoXhKmFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAEmtXjBOtZwNA73dCjzm+0VKW4ehLpcVFF3FQ7ly25irlGQvY
	kbBq3R0uINP1gQ/34u29j4PeCPH7/QypEnzBiWnKaANN3w8WPkNUjkDyj2f3O32MV+s=
X-Gm-Gg: AZFdTZe5ZELevgN1sRMonixwrCnlJ47/ncvkx2dEA116jDae8iidcv1v8XdULfgP49r
	2xgw/AGuhsrk4HASCq3PDZdouL1I1HXExhLXrE/z5Gs9pj7vbL36ejZ7R7nHy+2UEF4oR1TGwRe
	GfMgxxoD57U/DmBJaNEldvDglrAVKHxFzF4Essm3ovJAIo4Gt787sflDyLykSMsZDpLTKvA9H0d
	+oStZekvbhlgzO3Mfm2ntE39Lin314IEGeva0ebqlyvJOHl4ZbFgMIP/Ts3d7yGKZlzRab+rHBY
	uhUBENcuXsQ9wF+TdtnOCOuh9rkDiXZ8Fuwr4LShGnsgFMfX+aJPtxizO1eOtoU94NlFzQUZwH0
	rzxFTMQ8Fmb+bArCanwfhGsXG/UiyaGUP19EWbckLteiE9ZZasyx+ISGwmEAtNwH34GMeroJrJj
	8zEYds9YLvpYNEVRyYJzIFmlzO6DL48HAOfvL7K0xwtsnMD/208P6hPATzSdCW8Ho2DRRcvzzGs
	TvM/wXjEaZ+FIkqICeJidJAlt4I8x5t5EhSStzZqXogmxKj09iGsX3QdwK8FYmKAy2eWby+2YnM
	MGsIXoGwN8f4UebVU1wN281gynSRUwXM899vK0YeAdos2SZ8tSIc5x2MhVP8JldAb6FbKWL10ZR
	Uc8Iwt2JOyVBluWEzJSGwFWww4ea83qzaZdo5qRXnfTc+rrXgOYtWNpxBYQCyhb1iRsF5KBbl
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr34948947eec.13.1798551556192;
        Tue, 29 Dec 2026 05:39:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm59060626eec.23.2026.12.29.05.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Daniel Palmer <daniel@0x0f.com>
Cc: hare@suse.de, linux-block@vger.kernel.org, 
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261227130844.908512-1-daniel@0x0f.com>
References: <20261227130844.908512-1-daniel@0x0f.com>
Subject: Re: [PATCH] amiflop: Fix regression with multiple drives
Message-Id: <179855155560.250307.6918299372087142605.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:15 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sun, 27 Dec 2026 22:08:44 +0900, Daniel Palmer wrote:
> Commit 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
> broke having multiple floppy drives connected to an Amiga.
> 
> fd_alloc_disk() sets first_minor to (drive + system) but floppy_open() is doing
> (first_minor & 3) to get the drive number and ((first_minor & 4) >> 2) to get
> the system.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] amiflop: Fix regression with multiple drives
      commit: 8a49385642f700e3337f55fc318a3d08319e4442

Best regards,
-- 
Jens Axboe



