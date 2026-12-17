Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536801;
	b=3VQ0bp55asRGgYVaHHX/IPW10fZOgascBTS7UXi1Apmx14OBIiQ6t58Q4Cn7kNfSbTgK
	 SmsIxHPvTasjb4PhAYr/t6BaVNnsPbq1bCyVnZzbBR3wTLcFG1ONl/vwRQW2Cxvdsy73x
	 qQqw5Xtw1C0LRZwQ2OgPep6DUFWcEJd728lkVeKN1MFEj+2WTSH8eBvGtNfAV92FsiqcD
	 MeHDpoBXZMcqCeaufs5CJN+Cr8ZVi8JHjl2uc4pTryjpJWyxE2ImBDoRrJAU4HNOFW3u2
	 2q7fnYijtYzDRir7F0X/lpfcbaZaPRwE8xXJIcuSqSU9KcQHjwbzgWtHDHQfFpKcfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
	b=QSgP7YgcQ44BgLvSvRD7DmYtjxxb7QnMgqkDX19XuGAU6zEVZerid8VJDzNVAEaTPSjD
	 aA6wKqzFNxVTQbZWH8JpMJoBxGfo4saoWrtaU+s5nyJKIgqxh4lP7UauRx/DmkLpt900a
	 ATdBlXyl43/LgWdxFpRVQvlVfsN58N2KlccFhBZgqrnkVqB1TRTUH8QQE9wLsufhpM24L
	 Ys+zxfzdeScyo+WSZG25JKT8A9b3r1LzPye7s3RY8n/cu0GiHQk1Ht1OB4IpuJr841Led
	 FI/dJyRU12psqn2xkxyAierJUNIDHS8GcAuSA5hySF/393JoThy93RgPPzOte2YIvHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czY6X4+7;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F671606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F671606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czY6X4+7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f53e3f1f92so7677755ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536801; x=1798141601; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
        b=czY6X4+7iBvDi8q4re3Ehp4+LFMQpVhQj7RyMEODy3PxWT48bodDF3cALYPwEoslX/
         jmIEuP7/bbvaZdOBJY+mMolX/mSRpT0k5zbHpVBOyW0djdOrXV9KLQ0+0wcnApdf5ZOx
         PoP5FD9jztyHKRo5jSaIr0d2TtcYA6QiKsGNJbc1Mons2AjlFaKemdZ6W8Q/SW/obXZh
         aI0C9dfQc6CpM1EsQ7c8bfn3ES+dMFFjFYZED8N/0+vzIcUKNr6yXE6RITW6urTTghUV
         HBa71QeuBk1TaMuElzMgzmPvdv2UtZFx3h8YvT7d3u6i3yT8XxHL/DoUTAhj0eJwIVAP
         R2oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536801; x=1798141601;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kw0WlrD2Ns3rhK3017m2AiibAMnvMN0rIq0Z/OOYKKU=;
        b=scF5ZzqBjP8CDHobC4iBrNFFsNPfgcfXbiSOMW9+ruUSA7yXvJD/mD7XPlyR5vgkc0
         WVQpNbO6dHRUq8seVgrnUv4+v6TkoBIOzrhp/GlyHhsXDGMpFWmjuiyYU0Fl1SzWvMB+
         KP+FBYXwX4Cs5ShJtrn+/7d091o4+2XUjwENa+BcAXlT3q2gQ6wT31RJXGHF0Ne+nCCQ
         ueJaWGXi4OxHAKH0btb5eYndpWLjiSbobO/8Ythd8//1TacC0YezafCKi3VJ2BE9S5rr
         6u+k0bhDjaantdDfJa3g5GtJjzWpuPMTPImYzb8sG1nnJYEUYRodjVj+AOzEbamxkImf
         Zggw==
X-Forwarded-Encrypted: i=1; AL+hErHXt5wS23WdVghdkrQpCzKz5TbMnRS7A0TP60WiNJsCiPWyEvBAlK8Mf7AWsGjFVRq1o9UyX2BlYjYi4Xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGndfKI/ZrulyNsdETDEaFJMbPt7H0LARXaoCTSr2v9oi2syUW
	uci1QiYWSKrGp04FiM7pfX4kqsTXgOvXBKW7UPTAmqgC/Ea+C63oJii64h/AyMHFVQ==
X-Gm-Gg: AZFdTZdkoOOg9L47sG6HBwtGSCDrX+Xoxmc/72cbWdLTy3VQGOy0dFR7Nql3u2MXtEC
	rFTJLGoO/bkbvF+X2dSto6AeTIiGu5wJVXcfKL5dcDFhn0GGW44Eo/A4vluTvTGUNUr7fwBF4Eq
	PQXMTlM+ZS9oB49qVkP2GYei64aZGquF0OCxu/JnDrm1yJ1rpp46dA5ak6Ba+Z99sbqsxuRLlRN
	y5SvVW0aLkxOrNuzqqzSJHsbzPQIGEZ+dYeBwtKSPbW/9x84pTCPBludqhBpDGgN4NaOE2tHUv1
	UPeDi2vEZXjquFRpYwsnb0xLnnXSICutH1g1DxpY+K/B2+OiKDV9qx81FRQ+Iu7qnXoeji+tSzW
	+aZsOLS3L0gpUBjhzQDsCxUkP2APsIAWdxgNzr5YJiaxJHMmbNPwwWVcu9gMygZVl0VL1wOJeR/
	fZteD7JOx6ifVwPxJShUaUboWxdCE6ztfiAEWy4r86h/GdMI5xsuTijpw2Ew0oBSqvXm9qiDrCo
	vzTrbqn1KciIZorclglbYe9tu1/Lsbj7piJJG0LSYpGfmi6k9hHW4v3+cS890xsXh8McWlRYdlM
	McCCVwOblffvBH9Ycxmr2IwL0qlO/dtBFQFN5+tJeBkhWQNbdzsMw++jPqk+5eZt7DY7WmJzE1v
	CVC8flpNmOg==
X-Received: by 2002:a17:902:cec3:b0:2f5:3767:629d with SMTP id d9443c01a7336-2f5488db7eamr26995585ad.5.1797536800232;
        Thu, 17 Dec 2026 11:46:40 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9d8a8sm80253105ad.51.2026.12.17.11.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:46:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 11:46:38 -0800
Message-Id: <DNN9M5H2HD8M.1YV1OFS16DH31@google.com>
Cc: "David Matlack" <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>,
 "James Houghton" <jthoughton@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Raghavendra Rao Ananta" <rananta@google.com>, "Simon Song"
 <xinmengs@nvidia.com>, "Matt Evans" <matt@ozlabs.org>
Subject: Re: [PATCH v4 2/3] vfio: selftests: Add vfio_pci_find_mem_bar()
 helper
From: "David Matlack" <dmatlack@google.com>
To: "Mina Almasry" <almasrymina@google.com>, "Alex Williamson"
 <alex@shazbot.org>, "Peter Xu" <peterx@redhat.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-3-almasrymina@google.com>
In-Reply-To: <20261211190049.1029532-3-almasrymina@google.com>

On Fri Dec 11, 2026 at 11:00 AM PST, Mina Almasry wrote:
> Add vfio_pci_find_mem_bar() to libvfio to locate a BAR (or range within
> a BAR) of at least min_size bytes that behaves like ordinary memory and
> can be safely read and written without device-specific side effects.

> +static bool vfio_pci_mem_bar_verify(struct vfio_pci_device *device,
> +				    void *vaddr, u64 size)

Since this returns a bool, name it vfio_pci_bar_is_ram() so the name
reads as a condition.

> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar);

Let's rename "mem_bar" to "ram_bar" throughout.

In PCI, a "Memory BAR" is any BAR that maps memory space (as opposed to
I/O space), which is nearly every BAR, including ones full of device
registers. What this helper is actually looking for is a BAR backed by
RAM that can be read and written like ordinary memory, so "mem_bar"
reads like it would match much more than it does.

(I'm the one who originally suggested the name, sorry about that!)

> +	orig =3D READ_ONCE(*ptr);
> +	for (i =3D 0; i < ARRAY_SIZE(patterns); i++) {
> +		WRITE_ONCE(*ptr, patterns[i]);
> +		if (READ_ONCE(*ptr) !=3D patterns[i]) {

Use readl() / writel() to access the BAR instead of READ_ONCE() /
WRITE_ONCE(), like the selftest drivers do for MMIO. Same for the BAR
accesses in the next patch.

> + * Return: true if a verified memory-backed BAR range was found, false
> + * otherwise.
> + */
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar)

Return 0 on success and a negative errno on failure (e.g. -ENOENT if no
matching BAR is found) instead of a bool. Use bool for functions that
check a condition, and int for functions that do something and can fail.
