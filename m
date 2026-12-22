Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951203;
	b=A96NjnBnTsnCGRD4cmqDSaONf9/coWCOj2qnCR/PD5iBBirBNboe3cMAYy1MPiMM6Et+
	 OP1hDA+RiJwF7i79+T/SmqRlSTMN5oCxO4RfginViuJBOBmwGDXCFSRTOmmDmG/xLw7WT
	 KjWHx2m6PVNrtNGp2gMETdQYzw8V8pVXw0qvQlSymIDxvbS3Q4pSi+fEGv+ni/X3hFBFU
	 JNCn09YoU9/xQ1LPtzVyW0WpmisGkES/mfpotYX3f3qdO4xAu86gSmG2Pu3I/Xp1hjwtL
	 nukktj8AKdBg21L93fgOdLR0wjckovfU2bzcnNXMcDbOwD5sBp5H8/KmwXPdKJkS25A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
	b=wN+YKCkBuji1gKsc0k6kXPDSbc/54beVAlZ54AyCD+CWCX1S2VA8W+lqvM+lXn86FoOF
	 IcTVOREICbDrjHZ9FMQSh/7D783/XcMH8cyAhe5pjJVTPVWl10lmyPgavCQoNGPrbPXTU
	 yxpt4CDEsE72dIAOpKvxmOGcVHq4ENidhce6LaVLrzPFiWUvZu6NH7siM9vG8Tbt0ITY1
	 M4CSELd9KDj4x4gtEO2eKlieUZ8noTTAIMwA578Mz/sHYfIyKv4Iv5yCBGZX8trEWOJHW
	 7RC5l+o+wDS2oJK0r9sSZt1opO94oMgmUi35qM2RRt2brsU4RxfQasRMGpdf9WbfahQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PD25Zx8Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42E1606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42E1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PD25Zx8Q
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so514020a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:53:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951202; cv=none;
        d=google.com; s=arc-20260327;
        b=WGe1uMXPHHUsQOkh/4oDiJ67aMm+66y62mZQcTkNFFkK3uCaJtuS78A1eAizXPbrwd
         QuMHvre/Q23CKX0Ktl5OoSnK1ihmn6EgU6cNz9/bK9RMTDXBf+8PmeDYk59xT4anDh/9
         GR32LXuKN5UsLdpYea6DoP1rYckf0uy1K3mWhO12sPC0/dgAcomxYG4qNxinKdz+VveY
         a2J3qxJhJnXUt91ZH4ZE82xIu4evKaNEtYZlRpwIgc188W8p+whuRDIrl5qg4N3w2iA6
         3tCJHjgtBdtjOFNGrYgvc54Bu+lCs0d/8W3IoSSy1oQgU3AheSSPB1zUWID/n3XXNIOn
         VZcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
        fh=1ZmhxSxQlITGIsxslwlte6CiX8wVhmR7z2jgRoK6PzI=;
        b=HjUfUqL2FehGJDPsBsE+P/hgnzuEiW6f+C+JnPHCFQkN2j3MGCk92tWKy6r+YSXOYa
         1YqQdixTAbaONCkvx+UXIuwembq40E2wB5+zWNVJNjK1QS8sapZku49i7I+nLfVoR7M7
         7TKq4k0x8A9+JMFJDZlPIg3OUMCVjlQWkft8bkamJkgBngbmBlrjNLVSg6GhOzqPLDHw
         i7XMfQsT/ZaOhQwFFyCQObmnltX20Em0IAT/wR8BIqUyJTaEoHeGtsdUSSfuHpyiFkmE
         QW92aWSH42wXZlppkHsHEBlviDv6O6xWgezTjLnF/zIU7zmsEfvZMzQsv/guCORrLuX7
         clWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951202; x=1798556002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
        b=PD25Zx8QyY5X/bRViIEMIT7eyoZZOAGBmKw3RqjXPhgMM7aRK0ZN7jYwsACnIPCPZ+
         PCbNTSmUcMaFoZufju1Bw4ceLWYwEj1v/vsqaMFbJvRBqaFZqMYb+75GQbpix3LmaQ33
         8ejZvbCFfIIeOAG9t/vuhb+UATupTUY/K45+tkXogrkUOv/MdcgeexAWnKY0FWmG6egj
         /iE+ZeppgzZjzwfw5JqskAbhYVKhqXo0U/qqeMZel77dO4n2NOeUogm46sX8DUxD3EF2
         JLETnEFdcf0YKgA1ZJ+zaU+hPttvrecj8h0yOIchen6xY2DvYVdA7nM0TT2ouqOd/vVh
         dRFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951202; x=1798556002;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DjbDBO8EDWoy2QbSqY4yuAcZhU/wY47Q1rrpsd+apMI=;
        b=xE82qq0KN2yp7KwNpSRQLKOhFgE/S+N3G7NJAPXps7SlzXKKvjdBuQ+3jaATvZotGQ
         kgNy1OsaXngMMAV0d01DhhjRrS20BVLmZeyS69oaDRnRxqJzZqbnD5txYRHwMCf2Z8ZT
         sxSyuwofbGzdCJFlSMEi2fjV9xsCJhvmWdypnFFryXVTwizFMrjMAvcwNzkbUuZHx3mw
         eHMx6sXX4WcGi3+hLnbLRYA4nslddeZI+HnBuFuTzOnKQ24adc+/2LU4kstiTgHO4ntB
         k/kyZUD6zrhf7dzj51BjeWQ0GFQL2QButYR7qRXhcnScdoq+SbeM5L7D5k5aVja0JnB1
         OHxQ==
X-Forwarded-Encrypted: i=1; AL+hErHqQUYWCFbgZuKzs7IqYluuix9LkuJvmfv3JpGqknTwpkz0r1VwVpl45JtvFJ3kOA9rIpkY6g28OAP/+Ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6J2yL2cBu8wn1WW/BxsOoIxcjP7/R1a5n36Hha4chFkCOojUR
	GoCrpykz8mdv47l3k8SFtDqSgwVfAMOl/l7P8fluiKqgw2KPeas1h/zWHvkPdHP1zTlhcvqXMFx
	KcGhr1C5El3+IoyINqraE4ELsikBDJIY=
X-Gm-Gg: AZFdTZekK4Y7oxsgFMfpqRDDTeka4FdvdJydwDS/+C47bVZbfEYkT6oWidZaEMhRNL6
	qIb8H05TSCg3l/YLKVTgPKKiIEqplPUX47UwGfXyZ+dxDqzkXNMq+dOl2KQqFP17mdiOk04oerp
	6NjOXPHqD3jgE/PqTnihMkHZtZ/dmrTEiRskMitZvhLS/iHwDyymh8DyE4gA2s5le47rTkd/3YB
	eE8qH5gyi1UNlokkO6nbaxSLLJODM5U8viTcFGdzrz7y4kvpURI2FROgWhPNVurPQe+JepD0BoE
	H2AT1AfRSLU0dZ5QtoES1/ixHGQRzYvBwTNjoHbjhTooMP+MY+nUeviEdDCg7yTzGO3IBS7JQi9
	TACyS5gmTps9ChZbWRQ6hB1kMg4FhV9hwbC+IObl+h0JHX/AqNDtGKm3lF7uQPmZ1zF4aenW2Yb
	qjQC9O8I0TLPLu
X-Received: by 2002:a17:90b:394b:b0:3bb:8152:6fa2 with SMTP id
 98e67ed59e1d1-3bbbb44eb5bmr2164989a91.13.1797951202160; Tue, 22 Dec 2026
 06:53:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796741955.git.allen.lkml@gmail.com>
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
From: Allen <allen.lkml@gmail.com>
Date: Tue, 22 Dec 2026 07:53:08 -0700
X-Gm-Features: Aa3M54qIlbbLbttinnHFdKi1bBJP3d4DhZVc1a5XrxYh-wpUZS8XH6zNl27KEx4
Message-ID: <CAOMdWSKdm9PMNcDNnY9cBUpd5yhAmO52uTkM+DuzGDz+da+uvA@mail.gmail.com>
Subject: Re: [PATCH v5 00/30] dmaengine: migrate channel tasklets to WQ_BH
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Arnd Bergmann <arnd@arndb.de>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Bartosz Golaszewski <brgl@bgdev.pl>, 
	Dave Jiang <dave.jiang@intel.com>, Linus Walleij <linusw@kernel.org>, 
	Logan Gunthorpe <logang@deltatee.com>, Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vinod,

> This series moves DMAengine client completion bottom halves from private
> tasklets to a common per-channel API backed by WQ_BH.
>
> The first patch introduces the dmaengine_*_bh() API with a tasklet backend
> and converts virt-dma to it. It also updates every driver that directly
> accesses the removed virt_dma_chan tasklet, keeping the patch buildable on
> its own. This separates the driver-facing API from its implementation
> without changing callback context.
>
> The second patch switches that backend to a dedicated WQ_BH | WQ_PERCPU
> workqueue. WQ_BH keeps callbacks in softirq context, while the common API
> centralizes initialization, scheduling, and synchronization. The
> workqueue helpers remain internal to DMAengine, and dmaengine_kill_bh()
> keeps the semantics of tasklet_kill().
>
> The third patch adds dmaengine_schedule_bh_hi(), the counterpart of
> tasklet_hi_schedule(), for the one converted driver that needs it.
>
> The remaining patches convert driver-owned channel completion tasklets.
> Tasklets used for controller-level processing, recovery, or other
> non-client-callback work are deliberately left alone because the
> appropriate replacement may differ by driver.
>
> As agreed in the RFC discussion, selecting hardirq callback delivery is a
> separate API change and is not part of this series.
>
> Frank asked about DMAengine users outside drivers/dma/ that still
> open-code completion tasklets. Those will be converted in a follow-up
> series once this one has landed, to keep this set from growing further.
>

v6 with the fixes for the review comments here is ready and rebased on
your current next. Since the merge window is open, I plan to post it
after 7.5-rc1. If you would rather have it on the list now for review,
let me know and I will send it right away.

Thanks,
Allen
