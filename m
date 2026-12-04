Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405634;
	b=t7yKP19UAzXweJrNh1MnHRQcv1RO8idz4sbXljwdA1kk5X3neNlo4X+qIT8BP7/AsZMt
	 JlNRorcuyb1GfUb0/XOOCiJuDkkgr3OLQ8IrXX5lDK3fvdkbHVKmq87TznVuud0i3JQaP
	 B/0hLBcpzYPR1vp5Bl7X29/9YNlOhclUVlulAcX67sc0YjJlsL0quBV6TJlFU75k8DzvK
	 TRAvScsGAymT6mAOj3fjbwJQxQiJ/sYxw2XOoL9R2n/nV0+O7M03+bWMbOWTz+1NzCN6Z
	 fpoHRH/AxdjOkNS1bPwD8T58ZjfvnI7vcpa3VUdze1OPOT7yirQ4YUIaQjeFpNHQpAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xwvLq9FdrblaTUZKbNeHbostU4SMfcBrHbtHMM1GzcI=;
	b=G1hF6lBA/V1xTorIA4qucfxmxGdbe/6AKEYNdZneh7LRCJcN2mqwpuHAgArXCLntgxNf
	 s7flq4BBow8YcQOeakDvJbp/kOEXc0DwMA0dA44nlVzlyXX/Fv9Q00I58U2XJDLFm80t9
	 ky1nlq3l6gATkFkhcoRGvfQqWZjfph2mDvEnS70O9EGrUxqpz+rNy/MXNkFfAay/C86PO
	 BX8j+6idM5uxWsM8obFvhdEVHaRpRcKKIr6OYOq+s9cOs+ajAfBY3kbhwNOq8slEcKvbG
	 uBbBFmR+Q3svXmwV3ljZ2Mf+Lv/12v1zAoKgQhcMdsrsIx7dy6CXs5c84PKXYm0NuCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNqJH1LV;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4B2606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNqJH1LV
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a06e79e152so635887b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405633; x=1797010433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwvLq9FdrblaTUZKbNeHbostU4SMfcBrHbtHMM1GzcI=;
        b=pNqJH1LVjktwfZW1HmYa0+wXiCzDP2IUZsugossTySQWsALxuPTzenu1qC0PxPHwX6
         Zyt5Dh3Ruru2w2CkPUZ7QGGI55HKMQgDFzc53iA88nSOZIXE/UQpqHBuq0eHoALvKYOq
         /JeJfFNzzRQP1Qr4p2ONYmr1T1amcE9fHxU8FrqoKxP9Xtdh9he2ULbPbp6QYlsnIX2A
         iFdtScQ8ezyE5vlB9MWQ8v+AcD5sXZt9MnWZ8qKE94m+ZxmcIYNUIIE6OaFTtnLCJXyW
         2jnuxFRGeSgT4YgaZ1IM4AfdKnKHopgVEywk/hNafwhhDaFJIl/iv5Bfeb2FrfCkT7+U
         YVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405633; x=1797010433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xwvLq9FdrblaTUZKbNeHbostU4SMfcBrHbtHMM1GzcI=;
        b=MI8JrzzJKb++WsuR54T8RzDVAegnpr7cYDNo5xzHUoCe+dZaTBDlGHANwVLkSB+OGt
         zxVZg8Q0p1Q9XDQLJYg+ZkddsUFo+yqbJl58quckLWNkLUTMF68aK2B/xNX/soGx4cTH
         XK/SumFhnjx8009ah2J8ePhpoUCnnOcvcMITRQVX1LK2vbziHyydan/IdrrmiZ64/KaV
         KZLo+1+Y1sO+E6kEwJa5aTE8xsW9thFkAmgmR4ZILrmF/UVE9IkY0+KEYgOwJJygcyoa
         icqQFiPFdqhojY1mZVacIu/2fqQw40Cj2nm4SwCT4nF0ytM4N/SFUaEqiSA+4NNnA0Ri
         pRcg==
X-Gm-Message-State: APuU4Z/QtObU8J0za1upMvO1CCr+Ga3/sIwrYqxjme7u+5WQd4LnRuQm
	UCIVGIdCSi2EJfrEC1qyZt7Cfo1s2vb1p3U4LwrFBoiSShZNFQio0aLa
X-Gm-Gg: AZFdTZfCtG0cElv9JrpSi06wEfrfXWDSW8dRHe/vHF+zTY3h3Iy6UFrF9n+1n68GZ9r
	b7aXYldbQF6VPWpR2vFD4qglPvQah8DUbXAkbTUFcUnQUimELPskdA2NDhIqennG1qrYnyQSkt/
	qXyZ3nv2kz818WM8UMUm5+UYfy/wLXlSUhjYnEYr+6imQ/2sj6WRn7DExrvwlFH4OYRC2RvPiGe
	YuDbn2nVJ0HTUSFsuArWepY85OHVspL4bOUU8/FYIJ25TzqSN4JjPZPi6UVjcSbrNjgTQz8Rnlg
	JuZT//RPdtkt6b9U1inVFbMNW5NACHN0tqIHq98ggKTUFh7inaCirRAvSXGrIZ8vXgRipynbHna
	t3ZduaD8yt7hjrRwpgFrezxvWwC0vGFBXnUyTzojsKga1177SJ0rXTsepdv2pd7ed+KjsMyFa06
	ksp0x36wm+m6zkVJhs7qhkQ7L7GwUGjX0qiWNiAAam6xI4eYeYcRDJoh28jgCPjJwzBvSxmFRnL
	g42FgRWdpxA+zriBsvMpKdAZB3/lbvOx47zPHZ1AnskIoQ0A/o6JI9u9eDcfVkDhTb7FlDl5HPn
	+9LRytqmYTOSvAlq6sgbYv5G2E4Q5jJSD9qLJMKUvgNy8I7RC+N9
X-Received: by 2002:a05:6a00:94c8:b0:88d:3f61:20e9 with SMTP id d2e1a72fcca58-8de2e9c1504mr2112467b3a.48.1796405632825;
        Fri, 04 Dec 2026 09:33:52 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de130a15e5sm2022049b3a.40.2026.12.04.09.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:33:52 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] sound: Add a generic result header
Date: Fri,  4 Dec 2026 17:33:11 +0000
Message-ID: <20261204173311.2983-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87y0a5ro3p.wl-tiwai@suse.de>
References: <87y0a5ro3p.wl-tiwai@suse.de>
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

Yes, that's correct. The issue is specific to HD-audio.

Sorry for the noise, and thank you for taking the time to review the patch.

I understand all your points, and I agree with your reasoning. I'll drop this patch.

Thanks again for the feedback.

Best regards,
Sreeraj
