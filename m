Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796311285;
	b=fCE+RyYm0wJw+oWoOV12QO7Cb5GOve1ySrJZ1CO+8sFlDG9GaX+GmYv3fPtz359WQYSl
	 0Ja9pKv9r1RvBvXfVUPMJhXQNyr5w2cqf/Rs9yfoPT43IGYTnUe6CTmv9X55jm+NgZfaZ
	 u69SHscet3O42v4h6BCjiFZW58nApXtHPW908J7VV2K1mgtBeDYJCiaU6OzIp54rXomJ8
	 8Y8jpDQzy69GoqFjWcj/969XSi6DjvPgOTz68NzgQmVaDS57IzNHK7HPs7OcwVgQOtWQs
	 doeQVFWc5HzDfykdE112NlBjOJNbUfySeg5ahWXZPcgwNtrzSxJQrGlKTO3s9I/+RcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
	b=jwZtXNLbUdffgwQEEMfE0VmrGmaWBTMcWvNMUS35Eiy2ozxQqqa0966j0ueCdbbshFh5
	 R+WBHWdDAqL1m1aJB1s0lPuLlL0lknIy1xTFovywpWP4tmnZJmb/OsARq/62QleqXa1q7
	 VtoCgJUhsZg/8HynUEh2ny0Of49AeQN671v+w31wKGtHqyVO1ksyEJfdNe8SLwbKAi1Eg
	 /t1d8uUSQUpG2VFSQOEBXOaJhyzYsm1HSB1dezbHine5Qt/0EdRe0sbiOfo2Cou47hs8J
	 T1iMLw5btVIrIbV8OgXNJbwNm9IC5NLWZqfK3OQ+q++kbpFS6WnQ7/6MSCN7qqbGfvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Na/NFhN3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25D5606A33D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25D5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Na/NFhN3
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67c0bd676eeso10133092d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:21:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796311284; cv=none;
        d=google.com; s=arc-20260327;
        b=ct6stiKuo6No4IQ8lUbJbPYg5BNtaRX/0+kM528mK/SjpDeQPpdCFgk+P4oHJhlPqV
         E5GUk/fq1DeNvbTJlfu75I0W5LeqQAdd/X5CbS2zWDPwiBIBNpwdhCaXDa3lahzdgvx/
         txl6sUhcAed1Bad5bt+4QFYyolAjs7E2YJJH1/IMgNo3p7NLu5zDLvrKMSZCJNbkKth6
         8OMYuFPoJTz6twkCXC4xZNIQegjgQHIsE9n8+dk7v1SZo+rFcp/7KHrGVF+Rf0TdctJ7
         g83JCV/wNcN0rAvhC/+72zHwE/UTDoePtY2RPDhp3AE+VIjb+elGIhXyJHc+sz7839RX
         +/pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
        fh=3OWObarb256qnyq1Rd4eMqEVf4L5sm0GYse/pYwzmjo=;
        b=jDx34exStO5mpUWfIj/avwkhKYJ4ugkXtBAtJMWuk001RYGBB3XwGav5Tj6i/08nX8
         aensUdlTgn8oaQomhOvn74K507ws4dYHd+/vxdtqohUJL4xXP7PrsL/xNWgmnocD/cXN
         5eW9km1cDFsrqcsNqr7kgyc0K7jIOE1PyG+dOYy618BidxlEIs1OwOFE2+JlYWAqYb1D
         qSGWyq7hohXZnkU9J/76dgWTCgZDcem65C9Gd1RoDSzhUS/xWx3GqYpg3pdHq+WxngiM
         pIFcOhuHuxyeTI9iFtiG8STbYrPgtUi7GYe+JtVpxHHh1vsjFXVSK6CiqD+bQ7u47pqp
         pP0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311284; x=1796916084; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
        b=Na/NFhN3HjQ3PzlT/3c46que11vR5lua+tYHVgzF9U60Ns8lGraQvwGrEx0k7EaIfu
         zxmuZxy3+Z8G5y1vyF1NbNiYwCQfjIOSvzf7W8FSWSMkv4SKaJjE9GdXLZOVNJ4heVHY
         S+oYHyXY7fMh/0JyBBzc/a8k7iumR31SenouPQYKKebyVTOzWF1bO/dc0OuRJbf7WSwU
         sTiMCE3sHsRYRkPSxxBIktQiknosP32QoUDtA27U8rjiQRZbkPzplaVWKB6wrn0oGQi4
         eI67g2ChULYVYphtvBQxR5xAK3e7CGer8OXJGXoGb0xG3T2kZ6kmXCiRwqhPNHFY16j6
         VoAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311284; x=1796916084;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
        b=O0XpY/VQbOPuaDsh/FzhUpbyFGDmWPUYqnTZS64bg6NyU9SOqYOBHofB51RvtqnZN2
         kh/62T6YM2MvFhwzx4+xRmG5bk9Gvxsg+GQzRuEGmR4v7rOYpvl9MtNPArS4GKCO9+z6
         yGQqKVe3w5JoQnJdPlxxlKrclR39mA7kBrmxWuB//mG2zhWmgaGv8sSwVF3y/nzfE4EJ
         y5dfclUgbARj45tHkCv7XH/7s+hzp2F/+s3mvehkdgfM6R/fKNYKxxHKABD9td0njRkO
         23iA5m355i6WlIFzLQgnj8ruRmu+GtS9QjcuzRJJl2sOo421PLtOrYBUIb4K2FS3KFEb
         BuOQ==
X-Forwarded-Encrypted: i=1; AL+hErFNs0kN8TebAJGN8x27oI2X2HInv3DkCjkyX7ZMI6tQrpYYhmwsF1Gt0iAZOqmevy/w/uf7LyDIJJ1RgiU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dayfFPqgboEdtDC0vyzzWgHcQ5qsogrMXvWENyZgo7K0H5DZI
	CHu/Y2IIR3V23y16FPkZ+EVPa3EQqyYDv3D+Rqiqpvm8ic88urB7+hBL8yw5KNhvpbQJVAqPPkP
	QWmD8zo5zdljzC7sPDgdYmBXjvHUKLxU=
X-Gm-Gg: AZFdTZcA9/QvJJZAlmLwo32oEQoaRE1HkwoXN/qINg8a2hdMZOuTidkLYh2ykjMiIv5
	nRDn8PvOlj75V5iCopdAewvvmZlnmHiXSTYQfT4S/9ybeYXdqV1xvzITjCZKXNcBmoMJW3tDHzJ
	3nzjZeJWihM/1BWC2/kS/AxrzrhNJeVc7lfqLpltgCejM2jKzNQ0qDAXlTYoX82s5RXOGWJNQjT
	aWSKg3SAMShFUAoK3AUp4i7GhSk50nKM8aqWwEVL6sHrJg+HP6mWTp+GDCl5oxW8HaDu5o5ts7k
	TGdmlOdVadI2PSXavheMFHcsONrIwiYZ3fXWT2iZ5sNKDtlJd8INEd43O7M3moGntPoWKTBGh9s
	Zo9OPEkWuJQ+e9aLXT3fAbYNeVO5nQa9wic0sLM9X7IgIeZ7oTVU869Thj/vmDbDErafX8CauZZ
	K1D3iY8ZVxXRBgoXa3rEI4NLewz3o=
X-Received: by 2002:a05:690e:440f:b0:67a:5ed4:9507 with SMTP id
 956f58d0204a3-67df4496b89mr12305298d50.93.1796311283556; Thu, 03 Dec 2026
 07:21:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107140700.16036-1-punnaysharma805@gmail.com>
 <43b41d16-499f-b3bb-82f3-ea82f7ea99db@linux.intel.com> <CANw-i3kPwm=Evpp8EZJCs4ckUu9v+hbeg6UxKnUZg9DWUnYZ9g@mail.gmail.com>
 <bf894bacb95bbae42d96892a34783302bab5cc9b.camel@rong.moe> <5c787d5d-ae91-a98d-e742-c0e51258e9dd@linux.intel.com>
 <00a57def60bd172cb2f3a90ade1b1a34bacb95c5.camel@rong.moe>
In-Reply-To: <00a57def60bd172cb2f3a90ade1b1a34bacb95c5.camel@rong.moe>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 3 Dec 2026 20:51:11 +0530
X-Gm-Features: Aa3M54qtHc7IhCpyapQ69u-Cy-4iIkiSJ62aSZcKxSj0JOz-ziUFGJwDssJMKgw
Message-ID: <CANw-i3=qSXYJaqWAkeh_Jprj9wxU2L1Qz253zsHhQeEfju1JCg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Do not warn if KBLC reports
 no backlight
To: Rong Zhang <i@rong.moe>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Artem <temmi556@mail.ru>, Arnav Kapoor <kapoorarnav43@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Hans de Goede <hansg@kernel.org>, 
	Ike Panhc <ikepanhc@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Stuart Hayhurst <stuart.a.hayhurst@gmail.com>, platform-driver-x86@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:58, Rong Zhang <i@rong.moe> wrote:
>
> For this cycle, I will submit a patch to extract the really meaningful
> type value, drop KBD_BL_TRISTATE_TYPE and KBD_BL_TRISTATE_AUTO_TYPE in
> favor of KBD_BL_TRISTATE and KBD_BL_TRISTATE_AUTO, and refine the warning
> message. This should also supersede Arnav's patch.
>
> Punnay, if you are not in a hurry to fix the false positive warning on
> your device, let's wait until the next cycle to see if we can get some
> more information. By then if we don't get any useful information, you can
> mute the warning for the 0 case above with a quirk table entry for
> ThinkBook 16 G6+ IMH.

Hi Rong,

Sure, no hurry from my side; anyway, the warning doesn't break anything on my
laptop, so I'll wait for the next cycle. I can also test your patch in
the future if you want.

Thanks,
Punnay
