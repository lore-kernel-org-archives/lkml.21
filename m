Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182078;
	b=lmNLDB6QVU2m9AX2/3eGW/Sm9cGcVQF6nv9/V0O0ge1n5caJeIOYVDVfGLWZ5ehVNHRm
	 38asFBvzxsk1g3DlKmZ8rgeynuKwrW0VJnBpwiMeqz0KlEFTODhaSYIQWjLlkFKKk9JaP
	 HCzMOrILl+FX4JC6uTQbRiRNnzN6MAW/9R7DiCKjBnIyAdaU5Bo6Ym3q41CxlozqthW6P
	 oRthCk2vbcd5C4TVtrg1+3R4YjMG0MdZDKkmO6e4+qKGnlHACmm1ENo2zNgUD8C1qoJCI
	 t9nhnkKvcMzvUznLfrsstq9KjdONEO5RdKE3iSNA1rgWC6ULxHdAbxJDT1zAmi6GYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KWajeaSbIj767RiQiEdBbX3dltlDCxw5qXRSorcOBuA=;
	b=LTg7qi7fCbt3R5DM4HRyzRFEF0+8nueRaqXM7/J+OPv7WcFmiLwOPmataijPNX7B5zSg
	 MxB5ZF6Ywh6AyG0rxNTmyx7vgEwLX+kFrzc83BOLxS8COHvTSjfPb+GjSgfN8jU9Io+Q1
	 tcKtTlfBvieIRby7tWgYMwrVSBpd+hBpK3nU/Uxyk7Du9h377/G0L1apMhNtuULga42aP
	 Ci7a2k3dudMNc6jFW8DXcU+aCfCfiSiOiuHU3+kWbp64hZ4QmixaEDX8veJDtGU5WZVoz
	 rFz2VpZoGPfqt9H9YNGzo90TyuJcychYOOxMzxL3LttYvFnqfKCILs/5g11WohbmwpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn6o1SR3;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65896606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65896606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn6o1SR3
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c91e29ebaso38451385a.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797182077; x=1797786877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KWajeaSbIj767RiQiEdBbX3dltlDCxw5qXRSorcOBuA=;
        b=pn6o1SR3idXd/ObUH/aHfMVM7HdDk0PFjhJ9vCoG/+3GmE0IRLZ2STHU+8rrRTnWxc
         NNWRCJ4cDPVYC9A6M3tfsLNHlXc7tWLsaPM/3O04HQq/O3y0uy/vlnuburdqBHJFRHzr
         Oj8dulGu87Frb9jFb/JWQQEJo5Lxa7krWPk3+LiFL1fLXyx/6hRqTn0rsmMHGKsZPUzp
         4+KSOtel+JZsdoEcAeY+xCDzA1hk76uXYfT2MJZJB+zVpk76/U+kEV9sgFtmMV08ySKI
         Q440OydrUucvGSn7MxOI0StJOEN5X3lYRzJGZCfXYmECuyr9ASUN9AZGY+FYmH3JCAHj
         329A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797182077; x=1797786877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KWajeaSbIj767RiQiEdBbX3dltlDCxw5qXRSorcOBuA=;
        b=oSUlOddmuLqzp5AfVi4Nf3qS1qr/ZCpug0bzsswnz6fAeTgG3FNKgTHBaYqJO1PYm/
         VdASt+L7Uw0FBPWM2fceZg7XkMunEw6RkDW/YURdUSh+fI3PvS1Y/zF+JUD+f/qlBk59
         I8kfiSMFdmR43UFzNuqgAHiFnqhk9oXA7hK9d+0UE1vzXT8hZWvEv3KxhTbWYfkTIWxp
         UZ+g9Ihq8cp+p3G5+/k67gq+s/DoqbxAnHBCVZDDg2BQ5JSB7i3zOrqma6040+P31u7m
         42D9WbPNy0lvUXz1FQVd8V0VdLZAxlG9ZViXOh8Ychf4xXVeizZlDT7NPEFm7XEyUHi3
         D6+w==
X-Forwarded-Encrypted: i=1; AL+hErG99au9K3ozxtM8xMKHT71SoqWYCAgvo8xdaL0oKVlGBDcaVz6tm2hYk2cqVU/OqLVL+ntNQagdS2thUqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z98h7Dr2POtJC9lYHJDlkM4/G1B9XaXwdcaIRF1nvRAhNzz5VGe
	xJo8TzKkZYIgtM7gCVWeNDfgh5c+8Ez6BvVz8uhIM0G2oYRff/ngIzJ2
X-Gm-Gg: AZFdTZfCc/7ZxxVTGUr3T6CLLSjXZtKUbkg6vbPSWACkPRL+7eca2eKRqj+xGjZoAH6
	TON+SsVkV4G84gdjZgUf+2ay9bbm8uWI1/RFhQd0I6IEhXUte1c8LvbmhQPtgxGNIJvVpjkPEGy
	gSrOgCg72Lqm38cbw2dkXYqlcJMnUAuftLofu1fEOR5UHEk6wxBTHv7HkICYlIy+2zTYWtzYjyM
	fSRlwk6J0zDmka/XiWZr5gtB67FKzkrvnGh8UmaiHiBuvzrBNWsW4XitaF55qAg1D1a6NiU2Y2M
	ZbAbiH2XgOshVATat3oa5C7F3pLAfn5bTv5WLbXs9//33Y7Ab/57Xh0TscCNzGF8Uc8J/Nu3RKV
	DSU00hMEpBrWuC8BP9L96v9c1HtruXTo3aj+Q575Nr1izKtRuvUAvKEStQbK6sTXnQ1oWqRgImi
	3Ol8P8XSnN6Xpxh0DBFpB75U4LmqeEqYsdAX+WuVDLTH1PQTWPqHEQggMUfLAKkYkdA3OkyBe4n
	WGRR+Lix+OwSI65GBwc1QF9BXsEQp9qZVmpmyI0u1EdYYL7KCMriazIMpfHvHX8fo4Fxf+p1Asp
	sCXtvMjaCyNVoA4EjBUMF/Q7+thGuogsXNiKp18IvQrIGkjXkSv9WGZOS2pXTCKHaWRYq67iu49
	JH7etfm/UsTWskLdf2DYRcEKUrWLVXf/hGgxl0ilfmmYMLgvtOHYHM1LZxV0JvkSF+KULzEUp
X-Received: by 2002:a05:620a:44d4:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94b0037edc8mr776679385a.54.1797182077235;
        Sun, 13 Dec 2026 09:14:37 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2732a8b0sm196212385a.19.2026.12.13.09.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:14:36 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Sun, 13 Dec 2026 13:14:26 -0400
Message-ID: <20261213171426.206377-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213164849.158186-1-jdsangster24@gmail.com>
References: <20261213164849.158186-1-jdsangster24@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Takashi,

The Sashiko review of v2 has a point about block_report, and I'd like
your opinion on how to handle it.

jack_dirty and block_report share a bitfield word in struct hda_jack_tbl,
and nothing locks them. If a new unsol event for a jack comes in just
while ca0132_unsol_hp_delayed() clears block_report on that jack, the
write can undo jack_dirty = 1 and the event gets lost until the next
plug. v2 makes that window smaller but doesn't close it.

It isn't new: the rear headphone jack has the same race without my
patch, and cm9825 uses block_report in the same way. With the patch, the
front jack has it too, but without the patch the front jack stops
reporting after its first event.

My idea is to take block_report out of the bitfield in hda_jack.h and
make it a separate bool, so that the two can't overwrite each other.

Would you prefer:

 1) v2 as it is, and the hda_jack.h change as a separate patch later, or
 2) a v3 series with the hda_jack.h change first?

Or would you rather solve it another way, e.g. with a lock in the common
jack code?

The second point of the review (the other jack may be reported before
its 500 ms are over) looks harmless to me, as the delayed work runs
again for that event and sets the output then.

Thanks,
J Sangster
