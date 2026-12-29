Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546054;
	b=S32KNFw5Wp61zS8gqhfbPtOg9PnTZzyaXrS2kydjs/ZMlCLqelTzRpANkpvV/6+mYS58
	 ThCpSrte0MLseK92Qe2wzD2Qer1kvRg6qF/vBvTxag2k5C/r3nL9LXf5WdGZ6zzTa5VhI
	 QlItnKQbvrdMr7sSdyoezpDQcIeLIBOjlbIX6fMHcff56388Tk8qmT4ohKTK7xUJYv5dD
	 05IJKx1qMJZYqQiDhG1db1yyvPSlX8LYgRxLUIPtJVnTSd2qG/Gz+JrDEksft7rokJ+kJ
	 ADcq88aCEbAa874MWjy/J7BoI7n1Qj9/ia3sGjQWsLs0Kz0OBPXuZUFpFT7dVtRclZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
	b=G/bJUiJ5g3E/1zukQgKODi5M3Qv2z+v0VpMg6M5A0v8JN23/spq90ahc1lTEfT7ZQggf
	 RiPqhqUdYCXT+0KJfy51iGZycy3pzqd374qhYevyxRo4qXNm7UmbbElf87vov5rbJKrzl
	 NElgyiY6JADXhYgZBMJZ0eIaD5niSJ2hw0DmpS4uyxpYz086cms3OM2FrA89dvJbv8Djn
	 VKiR1qdaYMSrNIvOErGdLtP1C9J8j5E0D+HS+2C5GMOL5BXi+/fMsvQC2VXOqBnXnLMUP
	 /UdUpetdZj0UkUcYTFa+Hal9f8Y1jC/4Mmut2ZOstDvL/kL7TGUI/W7lf3rnsQO6yMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKeclBYI;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7D3606A685
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7D3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKeclBYI
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so4829160c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546053; x=1799150853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=YKeclBYIXhzSMmcvCwsVjkazJIbvVferiQk5OuYT5eJJC/+i0lqpztgTa6d+xX4FJI
         zyD7qMsxCJ/sVTWShHlZvRevd3r4RQQoMlIhaKOHugZAg+QQVgkcWPvvQv6Ly74RLAdW
         aoTMN1siE1gzK062iv8mu1f3XrjM/1LYdzsOoWxg2heDntIg273Hg8qBaDLD5WEvgRix
         QG7zfStjuEu84PXSKHV0NILQ9+tpVxDk7tyI4uzO772UNCrFLXyrdEFvM05lxfd7w4LJ
         ie5yQqFsdPod0r1lu8BENvotQV7X/gEIMmFzoi42Lqi/89J54zk4uMl6Z+55OINPOoCb
         8b2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546053; x=1799150853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=RAArLGlJLTQl/Dpq/HodzAgdzGFvRtTZHTcMbp5y+zpaZYPRvB3qP+U06Hc/TM1qns
         NIjQ4h+y3tQdvE9Nu+IZllA0Ou1ovqgWHmsiJXitsYIT4F3TmfZTvRv90n5PdRM5e1R8
         JOvUxpwtfeVlMMMo6HxQN9j3U0AkSK7IkRI1eop9FTlPWpiL5DXxhDaUQ/lseOLAFZEl
         Hu3w23ET0IyfRRQMMmQSEfH7Bp/dyzLjJGPL2LlKcOHl6FYX835xuwWRf2QLggx+4bZE
         yj8MfocJaCyov1Vmri0Dg+HVyAIoFD6ZyL2cfvYIlB1qN2affmx5ZcV/zF5FhviyMXY4
         HyTQ==
X-Forwarded-Encrypted: i=1; AL+hErHPMt9+LybTT4J6du0IK9UIBiUCW+pMOUayVVtZRvkY7jvM+UN2UIvhsZzRXVAAqsisd8VHF4l7a6znGlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqN+C2KQykZX/vrjLW8ixwsezlvyOQmNVIGYzFdw6/dytNcpEX
	c86TqBzvXm9BPx2Nfw2IoL0wLdcshaiyTUTj9LRSjQrHOcEZr0CNHQRc
X-Gm-Gg: AZFdTZeeVhrzlgZNR62PZ21BaFHCZK8jgpFpnaXJmILF/AAJyciQt3IUTdzveS20Xyd
	v5SkIb6TemtZ2y/NfZH5atg/ORG+AF5APgJtvzA+UhuS88SYYsh0w+SxCRYIwuXg+zB8mZqVLP4
	4R/GSObxAp+6stx94gZoSovIIhbPWMGp26cPqyYWZ79FFAhv19cgnppk/V9P6X5tc0OlW1ZM8UB
	eDKzCwnA8BcJclQvZPKaPuuraXXd8GmW3Ccgv3ZD/oNOPm8Ejl4lbDi9eSWYf5DJFynVBuKjLRi
	xXvBdYOafQ/x7DT0QhnjmSIDeQg0IQtB2ckw1DLJWgclEqbtXK+JhbedfdTtR8qpjHln3OXI3Mm
	5wRIkXKDi4JCfeeRIkpgfEsg/J1noUScMPd1N0Nv2NIbHxqGbuOVQOPWOJQaYOqFP3/pDmRDdO0
	5tlo9dmKVa3qcZb5PcOrycQLGDP5YuaiMoWHlueVSOOYCXKXO9XwiRMwxoCNyJKhzxViUgxQwfo
	EmFsZFtpzDnKwTlN0PFY7ojp+GikQejXywwz9ElRVGiwDrJv44KGfhQrV5a4x6//k6D3e4vL84Z
	e+1nOVWBf/I3FGD6B1+uoxEYIipYQP9iBE1NjKl9rs32Yhr/g2QdI89JKMLaJ+aR7gwX9+oYV2B
	W2X52Y25y0VqvqGEU1KV4xbgs80BG60Fk+xUxwwXnL5iREGsd3j5lWsS6krZwuHffIMB2tRYmta
	HzYeWugQUDRTU65D7ZfodMEdIk13KSbxpYCmA91x/1NnQ/aAqQiLxiVwsavVfpK8Tm5zUDfbr/C
	6CAxrAetBoTDHRC8RmYe2oARYrXVnhaHXq8ZPB24snn3d73jQKInB1lZAPgNmDc1rB0h/83nVyw
	6bC0/MyCQDWGSHlSNg==
X-Received: by 2002:a05:7023:c9d7:20b0:1c2:7fa8:3186 with SMTP id a92af1059eb24-1c9b96cbd2bmr20051105c88.30.1798546053353;
        Tue, 29 Dec 2026 04:07:33 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm100891236c88.8.2026.12.29.04.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Choong Yong Liang <yong.liang.choong@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Coia Prant <coiaprant@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: stmmac: advertise integrated PCS interfaces to phylink
Date: Tue, 29 Dec 2026 04:07:30 -0800
Message-ID: <20261229120730.1510570-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com> <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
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

On Fri, Sep 18, 2026, Thomas Karpiniec wrote:
> On qcom-ethqos with 2500BASE-X selected by firmware, this leaves SGMII
> out of the supported interface bitmap, causing phylink to remove the
> lower-speed modes of a switching PHY such as QCA8081.

I see the same problem on an Arduino VENTUNO Q (QCS8275, QCA8081) with
qcom-next-7.4-rc4-20261213, connected to a 1G switch. The PHY advertises
only 2.5G, MII_CTRL1000 reads 0, and the link never comes up.

With this patch the link comes up at 1Gbps/Full and traffic passes. I
applied only 2/3, and I could not test 2.5G because the switch is 1G.

Is a new version planned?

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
