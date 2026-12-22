Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975156;
	b=BAdrLTr0RRinJUtrKVc7TGXBPqzaDzf6I82qLeCwrQbcm/OQ6FupxwFrKiaL0/HXpk+5
	 Ym4fjyZzSTPEJRC/dvRckSmAoA+aIoWuPsaIVA8grF5rqeT3HAqI/Y9O4SXMhCHrq6QSS
	 pOlrFhkcS2I9n6NXRhdjWcNjOUU4aDkcsGvwl1VOcAiDo+M/JlzwbRfPnH/RlzlbtXsJV
	 rP+7T02bg2SXDZJ1VQ5dvEUfcV1qae7N/fnt65vENZw7gmVsW2Lk5Rh/Ps73MaGl64Xil
	 Y2ce/WHS/TR4GyMxiX7c2LucA6f4JndP3h4evHVw433O+PvBVUha/3m/BNQuuEAKYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975156;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X3rgKCj4iizyxqKr22jmCKlYGAoMAXFh8/Wpea5TE/c=;
	b=gQ011klAfeBjXH4TE1JpevYCY/9UHAyFbYsk30kSWeFZD4Q9UwPbgEi8zJt3tlH2I4MP
	 Ho56my7wGLCia2r49g993KQwTWPrswwrYLvxAYSWEarTPyHSD83t1ihweScRguHr9Kezj
	 L1P91osr/LxICjl/DTomb0igcU01WTyBDTa+hnzzl6w+hwGTJZQCqe78A7giw/yNfQbWe
	 Qtt0ztC4rE/qBuP/JSOu3GYQQMc/6Rv00yOdQTGmQ3AhxwxZMJe1Kilvt+cC9cb38HmBl
	 QGxSMN5EH2X4ZU8YKJqOJwf/W4k32EcjWZXxVQwFN+AXoUYvjgKdHk8ZXjeoDJDgvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/+uLDbP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910EE606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/+uLDbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335581F00AC4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975156;
	bh=X3rgKCj4iizyxqKr22jmCKlYGAoMAXFh8/Wpea5TE/c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=S/+uLDbP1Pzm9/zTZ+CFg53BUDMnmkhQZfJk+FJE5mtFOFRsPJXqld8GHXgdOahuD
	 1ESOKc0PWAq6n2IEGvwxOJwNLv3m6xa8bhbCpJVqIK9bArwHGbLp3NS0lxJyxAxKi/
	 vt/BvAxkbWzyPJDw/2lm7YnY4TS4uvcQ98upD0mQwKl005wMvLzkrXOfRt/KBTbCnC
	 U/0F/cVV7BMIzAO5dy13BTwd1fbhJOTfR3aNOGCa0GdvlRXhMLi90XHlCUH/X+2Bgh
	 C7R87oxFf8M7aGnMe7CUQzGCeB4zFbA3WrUcqBeFZ/1kqeWusIVR98Jf1IYEcutZ44
	 Vq5q+/MmrNmIA==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c649bfeb0so102143485a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:32:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGxBkW+GXwgbPDuwXgsxRyCkcsvrZ0sWczYvnmXcs2ZV5NDLy9NQnL/FFtv450t6Qbv8rDMCA2zoD6015o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRi1ozxaWS7MyJWfePxRru8hDt/KuL+GdjMjrRU1WKZhbr/GAr
	6SNwNx9jXZQ5wYzut+aynFFHymCyI4ZhxKreG7TD6Ts5+EvW1cj1Ivwv2uuHRclXllJFEZNu5Lc
	vbdO/richsReumfWZpqOXpgDWLmhnsBY=
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id
 af79cd13be357-9562c00417amr655861185a.22.1797975155514; Tue, 22 Dec 2026
 13:32:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222121146.209419-1-wujianyue000@gmail.com> <ayqRE0ku6lXhipsu@infradead.org>
In-Reply-To: <ayqRE0ku6lXhipsu@infradead.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 05:32:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wgFLHqWfdwSBr1J5BFqLoyOQNxEYgYxrwfuJG=D3=ZKQ@mail.gmail.com>
X-Gm-Features: Aa3M54rP6CB1YdpfrZU4bSYLcW3IxLcCUc47fiKFacH689Lug3GA8goFf6WFkeM
Message-ID: <CAGsJ_4wgFLHqWfdwSBr1J5BFqLoyOQNxEYgYxrwfuJG=D3=ZKQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block devices
 for hibernation
To: Christoph Hellwig <hch@infradead.org>
Cc: Jianyue Wu <wujianyue000@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 11:02=E2=80=AFPM Christoph Hellwig <hch@infradead.o=
rg> wrote:
>
> I don't think this has any business in the block layer.  Fix the
> hibernation support to allow specifying a specific device instead of
> picking a random one, and warn when none is specified.  After a very

We already have interfaces for explicitly specifying the hibernation
device via resume=3D and resume_offset=3D, as well as /sys/power/resume
and /sys/power/resume_offset.

So I assume what you are suggesting is to deprecate the fallback to
find_first_swap() in swsusp_swap_check(), warn when it is used, and
eventually remove it altogether?

        if (swsusp_resume_device)
                res =3D find_hibernation_swap_type(swsusp_resume_device,
                                                 swsusp_resume_block);
        else
                res =3D find_first_swap(&swsusp_resume_device);

> long grace period we might than be able to phase out the current buggy
> auto selection.
>

Would we still need to prevent non-persistent devices from being
selected during the grace period, though?

Thanks,
Barry
