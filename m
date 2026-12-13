Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160949;
	b=T7BmkBx+KR4hkfNwiFsO7bjnIcaUHA9z2llgcgO9brxZxq5TzFjFDUygeL9Dy+o/mnN6
	 BcxCFoxI5BGyFRWuk5LpydqGqTFyyrjHhDfPC8ON1YbWaDVssbxezC4z50TnMza2NayB8
	 7g9zF+IGZiCt4VS7XPKxV+0a6pNKZga8hs+XNUcxiHAe8UGn2EmysOVnuiyETjPUXf7nh
	 fbysK2QKhAJIOzEM0zrEKtr1/xEqbq9HLFyyxF9wNKv2n93WLC4cJ+WycWT9R/ZA8FDN7
	 4e5CzAyjed7ukfg0Ncrjf4XJtogz5rrYWG/NJKY5jyLqO1iMytZzWIi8niCf6wyNB0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
	b=JqVojrUOREz9opdGFCo4YNqsFMegy1VobCxO+t8d/DSUNUAG0p40bVNmv9218qZ/tVLo
	 G1vqdgyBJzNjl8yt1YR2bl9f6Yhp1zREklSp3V5oxKEQWV3G6x7TRssrvWvutu1qwg/uU
	 D4yijt4h5jtKeIvOctxm3jREYJR97vrQH00P3mEUtZjUIjcV9C/OUiFXw6QWOqe/LRwhD
	 AY0wmeWMgyHrvQgEVKIVsAZ0r/h+8RDiVj2h/efBmvPIhigI4EW6wrwEAxe1oM95jxdlX
	 JRVPJ6tkFxfmJDnvLO51NLW8Pu/C3/OIJPY0pQywpNnXZWHcyalU3SOiWf3odz6kMaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/Wubo/y";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A445E606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A445E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/Wubo/y
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so4481816c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160948; x=1797765748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=J/Wubo/yG2+h5WOcu0RURbCH+T9dnfcI5clBkhid4zowFRlJfiLXmDsHSKT6NM0DUJ
         Ewx+oO8Ru/LWKyKVDvidutEQI39Wn+ONYHPv3U3zWR2dD0tw0otzyxVVT6RjUsm3ojdi
         J1DL+z65t6fuGvRP4zqT/ipf7w5Ee0LysnFTgz+3Y7i2aSuwmxmJW4yO+iIWCcZuxwXZ
         0F42Ss+LZjIUEJfBV9vSOfCxD3JZuUO1s+Z6qGhcoYLvOZUnv2aKwlLqQnYyzTMooo+Y
         jKgQwGK0tcHPhNr9xy2d1VE/PUkqVjVjtmHo2ow2MRk0iLAdlyKJi5Mcuhb6uKUh3mAa
         FEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160948; x=1797765748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=EnujqhP07+gmSCfRs3yQjtDIY4sVFiTvpbwau/OQFHRwpqGhzPqhTlV9tYMLroE5SC
         lPr5l0Fch75It6IM30jWUwjHyEFZHNCExwM7zBS0DU4qV221Y+rwr3VEvCdV70lg/pEW
         5u9apyerFZQP8b353nalqMj8i2l3GsKJhVMGg8GGvc3TPx530QqR3S8fbQNWHV2Ajtxy
         iMxgq1PTfkPL3n8xmNVjxwQm5cfo8B3z/iPjw7vENuKiMdYzaPronwcCRAgibJ3LVbxD
         Hvmo0wj1p49TPCheaZRZZeeBlAD4nAJJvOibpJdqq6nmMo4QnZKEzNIvbkHC5PoHC62+
         ThYw==
X-Forwarded-Encrypted: i=1; AL+hErHsGtj1XCZ/n3fwxaH+E53Hyk4isVPwFLMxUShoscBPQOhmO8s9SJVrpcSbxOtufRxiY3Vn8RJaoitx+Rk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2f2z/50UaRlJXzd4ilJ3Q8LWQzi+IyoTNNLbhV/QV7tCw5fsk
	ff0zC1OiZcGYpzb77QX2NnyfqOSCap1YSt6X2DfPB+8DqqEKl0BBDjw+
X-Gm-Gg: AZFdTZfVAgo+mKEqvyKLSD43SPj53I5qYorpNc+J/k7Ax4r05v5tmHGSpdSdm11Sm6u
	W8drCGzNmMSQzdNAfHGo9Uh3RtbR0h0XQasVolAxV/mJeEmsWNL2YJ9ORlh9NtnMZaL8PedOiSN
	W21OCYE+atbeDQ+DFlZKY32juCrlZanw7biU67L1eSRnCM/VLlMcB/jishpzuDB+Hf9/CJZ6JKf
	IHef9DO6cZWVDihrF6G4Fy2rb3nxv+aiUeAj5QwsGqDWB1G84OwHvkPxrh4tbEQwY8FHyapCWUJ
	Rua4HdrkpLahVklgqTFbvcjgClOqedNCTNyNk8NCgNtJL3tcQxxC0U07wwWNiuzJz3sq3uOlBom
	SHmQ2C/TgxpfdX2hlHohLTlg7FRX6jhcSLNdDTvSpD1ZGejloCSAGe1L6AfM88s4wJVTWjKl83q
	pvbDh+bXxAFpEByddLl6Z1sd4wlBTtfoz6fceckAhlXqMa59Tj+FyiRhhDeZQlUnvv24GqQAKII
	aKkQgRTTcGlB4o6mIvgSlIA7BJhi0Qnpz0t45Bkiv8mhLK+8QavWr8ob9SbJap8m1w9EumDfQLY
	vKDhuL170hUVLFtrm0ApXcei0Gf1vYHXf0Q0SJJhPnL/FizPsgch4A==
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr2596606c88.3.1797160947629;
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
Received: from ubuntu24.lan ([2a10:8744:55b8:8f4a:ff78:50cb:64f7:daa9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm13976327c88.15.2026.12.13.03.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
From: Yiyang Chen <cyyzero16@gmail.com>
To: zxyan0222@gmail.com
Cc: alexandre.torgue@foss.st.com,
	andrew+netdev@lunn.ch,
	chenhuacai@kernel.org,
	corbet@lwn.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	jstultz@google.com,
	kuba@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	maxime.chevallier@bootlin.com,
	mcoquelin.stm32@gmail.com,
	mlichvar@redhat.com,
	mohd.anwar@oss.qualcomm.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	rdunlap@infradead.org,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	sboyd@kernel.org,
	skhan@linuxfoundation.org,
	tglx@kernel.org
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Sun, 13 Dec 2026 19:22:20 +0800
Message-ID: <20261213112220.533100-1-cyyzero16@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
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

Hi Zxyan,

Interestingly, I have been exploring a very similar approach at
work and ended up implementing a shared-memory-based solution
for fast PHC reads.

> - Is the fixed 10 ms default refresh period sensible, or should it be
>   derived from the PHC/counter drift?

One of the challenges I encountered was the relative frequency
offset between the PHC and the system counter. While periodically
refreshing the base timestamp helps limit the extrapolation error,
it does not compensate for the frequency offset itself.

This may introduce time discontinuities when the base timestamp
is refreshed, resulting in either forward or backward jumps even
when the PHC itself advances continuously.

Similar to the current proposal, my implementation does not
compensate for the relative frequency offset either, as the small
discontinuities introduced by each refresh are acceptable for our
internal use case. However, for a general-purpose interface in the
Linux kernel, I think this is an issue that needs to be addressed.

I suspect that addressing this properly would require some form of
frequency estimation and clock discipline, which might introduce
considerable complexity if implemented in the kernel.

This made me wonder whether the existing auxiliary POSIX clock
infrastructure in mainline could be a good fit for this use case.

Auxiliary clocks provide independently adjustable software clocks
with vDSO support for fast userspace reads. With the auxiliary clock
support in phc2sys, an auxiliary clock could be synchronized to the
PHC through both phase and frequency adjustments, while applications
could read the synchronized clock without a syscall.

It seems that this approach could achieve similar goals by reusing
the existing timekeeping and clock synchronization infrastructure.

Thanks,
Yiyang
