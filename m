Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239439;
	b=RKydSgFq/JKQ9KWtJXi4W5HnjpdIecCuSbqo0QFaBmOa9gwM+myXahBeErtPflsCIteA
	 OWn1zjAWPz7rMH/zK29wNRyb71bayAXd+9MmpHp7YQLZqvincvy1DeYdsDtK7c5+1VSfm
	 PQLgjHmellH7ZSn/GmdYsHY2WRlvpz2Wg3XyEdzmQL9xr7UliV8+fXKGJ5TIr9n9bwjtB
	 2ZJLxxdpNJ4fY2InSqLZHw8D2a8jdyeLkTNIlEvlLA8GbhLpTySpYVTC/OBtCceBcAzjL
	 HNQDUNVCcYSAlycxOWmmkikkOGk/ZVx1c2lU6NanymVxcbcjEFvfm+GlilV4mLS53mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
	b=F4ZR6zheshOiXQQDz3aDo5g6UX4y+0fRpg9MyX5hdI0RVNSecz1XI1yn3F2WJwlJl0II
	 2VPUqel6QMCGBriLK0xD7gQZI6pwe5VndS9okWLF34EQFYyg9xrF5hKXLET7/FtBmTf6b
	 2SBHeCc650C6Dcy3Mtzy/Y3gzftzWN2HK21YUkR4WCidD5yIR8fP3W9a30JOD82Ipsi27
	 ZoUGplc2uMPPTFwPF933WqrUISJ2QePug9OYW45aOav8wbOai6+rCPc97/fhHMBgC3O6Z
	 gRFMFB+MmO9zGmJeNVqLROr0J21MyG7vUuiJzSg7TqEf+JM8EwWfB99BNs2K3aKX/Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gm9jBz51;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5231606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5231606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gm9jBz51
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so112559465e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:23:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239437; cv=none;
        d=google.com; s=arc-20260327;
        b=Fr9nUVIdK102AXjwYR8PyJTjMRjiw5s+NRx01aJV2G9ORxDc1jHl/36Ky6g2XrIf6L
         d1HzyzbNnz8QklzDmyZ52VDGPU6zznCz0CIQLavqWjDpdoVyjLuFDMEyoaL/HEACRSSU
         nfdllQYaHmKWIrr3G2g3Pdp7EVYrd2+NEwobRXm5cjKZ35tTagu356ia27ACZvf+RkoU
         1sEjOdXbxSsK7QTEHOE1pzsbUasuYJbwhuvC4fVKbGUnth1tbX05v8ly7z3cLU2tqGYO
         YD9+l8vOyiPIAUHXAa+Mt/1uFQpohggjCBZu6yxJUJEHJq/zwpmopyy+a8rHpFz7tloH
         lD6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
        fh=26+xdnmZcyglswTax/yDFUYajYiR1Wa/gMajZew83Jk=;
        b=f+hDXLRGUUFteyWuE2DddgrThkRQskejm8ylAFatm9tjbjs+iW7OV0YgtNwhSExhdW
         UL3uf+hXnCZ+UHBWpnRIK0tVDn4a0JLHxQO+s5Rh+LrU5sG1AdrSOmhpIRs+m96Chd6e
         sLfAgVam0DZPCBxwag8PW04uKV+UH1xPfzxfIV8SpelWXNdIiKWb+7RXBuT+sItEa8WB
         aUJUJ+11gUEDSnSsn2Wnot7rL0e6RPTtemEJ5zm5bMX8ZRT0q8G7je3PmdL3tES2j1kI
         sXPhbQeJvtWAC7MHe4nq8CesL3+ePHVbC9DA+/B1FSVKfX397v4bBiHlZghcUSNudznF
         dthw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239437; x=1796844237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
        b=gm9jBz51hfqW8a+yZyg+XjwSDi9Buy/kKCu56h7+F7pQxwpMps7wrgepej74sUUVBy
         3iqYaNK2PHOJm6xrtZhe4WK/qetAvZqRKl1bueyEhSO4Yg6pKlmsngOHEKxHGlPO4gTJ
         vVnzZOyHaiECL4LDZtC1UDcRre1c5YEJRPj6fcSNq+ooHKZPd28Avu1Xh6ZH7k44PU4I
         UJUWCG+Od1yTD1iGkcSYp/W3phb1iDje+ukbudV0nU9ufJ2pb3ZMs4ydOOMhh8SIf2Kz
         lbpMCZ2ipfJjM96XbiKpxT00m9Ab8SY5hzTmImBxfLJCW7R838PmnEcV4NARiSwEjq3j
         E2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239437; x=1796844237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
        b=jZiAt/o3aVPTNgXxF82c2j9AMVgf4Z3Yn9cIPwaCBdtlo6C339tryxxTufFXoJkVCv
         jfdZ+cVA4/QtEQmFYHHB1KoTW/u3B3BxWAgiR70L2z/ExbShzQ5pp31Q/UaC730gXhlp
         Y7K08laj9/D7oCPoB4ATtj+AFdi+OXHMmW9Sy6+gC+dOasYe8e6s1c9nEJcU9kXKGqOc
         q3atIZIGswp2/EFrM0ebu3Y/Q00+QGnmfdtepchUdEiVaHcnfqBjB0JYcslz4PbjRJPy
         wHfeeu2GuIO5H9IXHJ1zmU1yaBCxvbU0dC6EYU+ACU0uy4hG8KUb4RG11ATfM1OKEkae
         qPqg==
X-Forwarded-Encrypted: i=1; AL+hErFRju6QqPgofSKA+9UMD1PfFmghigxZ+EsLQI4xJc42IZ3+NrypgCdVlhEavUeMch7s1p8gkIcpExFyWPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sQW81TnmmzWLsPBimxLdU6J2BgVEc26Va8SH9PzOWhVwew1cW
	ilJU+2FCM5F5JqMvWFQFhO07uhp2E/Zr7ZzNvfO6IGQunD3eYWjg7QZnf5iRYk2tXUsahGnpSCt
	8+SkVQNO6tb/Zk+k5PLrPfK1eGYichc4JKVMH7WY=
X-Gm-Gg: AZFdTZdlJ2tSc5c9vuI75AgVNnPVifoptKmLk6cNF/gUMrchmF9QpbqkszOSHbKLY2E
	zZVJi5DDJStoWd4G3fv5sNqrgRpvwkgEARQHPJIUrjPwVUOd6QMz4U+Zz31jH2yx7SFQJye2lIQ
	fxKuxcqiN2dYiOxo5X1lo/hP0r++K14IN65c+sEQx9q7IjkFX1Ps9EsiKhmO6ABBR7PBHnzvANZ
	/fXx3uIoz/1AkuqjzyxqmiaY79yLrIfdY76V6dGfv+7tgxwoMEjrXKFrNgzS6zVxdDp37Kd37IC
	JODig7G7GWNTgwpQdaGpnSNo+CfAuSES1JJZvPyeE630t2xja7pWNpRIc/7hQuZ8eSojmE7Z3bW
	KeqawBVoetYQuBeIXMYz0RQUTOdhcAY5YgmDpKdJivoyhVde9wvYqdfh2r2eS2ciy3ARI8EGRXV
	d2uVL5Ze3W5Y7u+VZDtEgZNyQsU+ZXN+ToL058DYF4V0eMHECI+VfRMZnYytrTk+87iC+4EsBAn
	cfQ53PW7IKsIRqAzl9I9x69WUTgGFLPbFhoEyZ4i78xSwq9hTGuyw==
X-Received: by 2002:a05:600c:8b11:b0:4a1:dda8:eb73 with SMTP id
 5b1f17b1804b1-4bb8881c630mr857780925e9.27.1796239436729; Wed, 02 Dec 2026
 11:23:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-10-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-10-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:23:44 -0800
X-Gm-Features: Aa3M54oGKmQQH-f1WxHqEVeJEVcyIISOymXR2hneyRnIV1GuFaq3QGE0f-66-gI
Message-ID: <CANDhNCqe6rSZjdX_mS9C3JZVeVcmM9Wg9S=e8VQ-sFK-YFOUew@mail.gmail.com>
Subject: Re: [PATCH 4/4] alarmtimer: Hold wakeup source on resume for imminent alarms
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> The RTC can wake a device from suspend up to 1s before the alarm is due t=
o
> fire, because of the RTC's 1s granularity. This means during the resume
> path of suspend, an alarm can be due within the next second.
>
> So to prevent even starting a doomed suspend attempt, check for imminent
> alarms and hold a wakeup source to appropriately gate future suspend
> attempts. This also saves an unnecessary filesystem sync.
>
> Failed suspend attempts due to alarmtimer are significantly reduced on a
> Pixel 9 (v7.3) running Android, and QEMU x86_64 (v7.4) with kernel
> autosleep.
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

Acked-by: John Stultz <jstultz@google.com>
