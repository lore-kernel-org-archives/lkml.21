Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937020;
	b=quzSyW+IOew3dpy8nXYck7y0D+0aTbNLZriNKezcLNNN8H+obKrtcz/pvaZZsJ5Xgg6i
	 VOMVkQUSLpeyDBNad36QW1H2PEKqdWgao7v5JDs5y/tikdcUilttZRzY12xWWqvI6ZUBW
	 faOy6NFZIWT8zH1KRbu9pQjBl+aOGs9yfV02u8bCYYWk29MHVQe5qWgnQ3sUMuQ6cQzn0
	 UFK+R7IjnsXDBgQN60eKdlJsoJYPExTghoYE3Rct8/muHIkpN1i7S1LTu0Mt1pLbI6gje
	 vrKQ4hASqTFdEhxA5jBP7DGykgQfuUlFez3ZLGVoRDM1r2mnpglqwC6Sv067X+ftkMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
	b=398uuSwc+O6eWhzePfJIQf1CaDRS1+Lx9jP+XYONhwtLdaze3h8CnedycRrLIZ1SIcxP
	 O3TIyGwAC5jaimG4PWHkkOJrWHt/WokQPEO7A3nNye+sZHzoxQaVuIKS+uBRT9s8JhfHN
	 MSXlI56lvjXQD4/KmtNpwp0bJXNOiejHkZFr2xs9OL+3WpS+g/XahJFQcVveLlUWUlefB
	 MJI6UolJpzwgNJtm50JL7GEmH6B4L9N9ovUc1CaWUNX7zgefT/uyg7hyqHB6/5S2ygA6N
	 XgI2Un1n+4dck7UvkeQmZ52/jb4o3hULHS7upDRzrGWDGdCmQTnLt7hH2IODYCLSPgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/pNzavy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A89606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/pNzavy
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so94967e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937019; cv=none;
        d=google.com; s=arc-20260327;
        b=rTVgaZqSygbhMfCJxoavmwh1nikdVMi+isRwN6LjtHUDDQf1U6wmoGYEjBwb7ZVL7L
         USCxlRRKYPowCZ3pNuqqMCCPmjkpUbf8tqOSzH7dF8E7gYzV9+LXSgq+s589NzPHOydI
         gqvDY1n95pd88CA0FJVE7tY3lZNFHS8jf4PF1R0jDvdJ9dhFTof2jIVEPTIZqcJQJ8uG
         6ZHrzNcwm/v9+sl53Ahrl7Jdq7WvrlZ9vN6bbF+1qD1Z+UTiDms6NCG1Nd3TT79WA0us
         M2fWJnGLc7fTr3ViyMnN4sGxI3GK+SQuSCWHiQVPnYaIWi201r52JAupgL088vU0uuc4
         TZ2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        fh=t34aEpJ/iCkZXjj2InPAfo83ZLHhmps9/dkrtbMqO7E=;
        b=A6R+UM4O7QYoUqyqtkSOaBt2cSPU34pkKBGFTaGq5qwRsEaZwoEiDqEy8WTnkRILX/
         IBhWiWPanQO1vidUwVq2BL+wIr5I4dfFjjEk5DMOCIdGYVY8ah4j16wZe2vbI/ZTl5xC
         K6qoKzS4f7e0AWiUToOTI/PwUriVa7PIl+6cnCTttZ+jM2nLGFK6r4Zgwt8Rd1JjFvVF
         JZFy/AW8LGWU6Q/8jpb1CPjC+LtLhj14LmW1YpQ/ei95sffhRz+u2CVLyOgg0bWGmlo8
         PfpY1EnWBiVcPY6/1OXZsfHsfniVUtHc9JtwkDzM2hWehOF386i1KrXCpoECfDaGXm5X
         w0zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937019; x=1797541819; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=p/pNzavynpGD9YyZn4rihvSd9kw1/sbaOKsPFedMUxRsl//mQA0YuzeJL2UkUi8Yy1
         TDoW0iEpKo1eZkZQy8FgP+4pcnln54Qt48nt/ga+8GANn2Mx3aDXv93X5oxsqAjGkjeh
         VL//l2mtV+ECzWQBk/M0SFjmHNxES1Ilv5OsGjFlSMgpx4KsXE55IN2y2XYapK9sp4Zw
         woHQYSHWArbd3V410RfalrPOhw/WJmqSMIFusydh8gVo440WUitGJVM+Udc6FDaHfLTw
         9vLYQzsXOscUlU6wM/vfZ29yE5WFNe4aWz+Af2dzxOF3uiFQcZm9daw/xX+Z7FyiIFvE
         sz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937019; x=1797541819;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=GJ1Vt4eBV5eYUHR0WeOc43mIdZlMVddi4Avdr6hhrGjIkMWuucgUDdO2MWuvFuP/pM
         wfg+cVShi07AB2LGIRL5uFgQkZUxNlXKcBAhH4zEKc53xoPr9OcllpZgOjscTuJ3jPTq
         N12TI21H+r5BU6wKtdd/pClR9OFcBFHLYOn9nGEnqJVTlODRRT+nLMXeZSI/EMHDGSiq
         kMbmkc6j/Xnn3ixtOQ6zHBkqjS6XNTsbv3xCgLDU8XtJuSk/dq3+Cfyxsp5j9ptLBllQ
         va/ohYH9taRywlaNYov4vOhkRmsQeKXnJD+a4q7AO+AnhSfHLz+V1GdwpKbHNMiVm54T
         6QuA==
X-Forwarded-Encrypted: i=1; AL+hErGFWYecEzIcjQhmD7t4ZTAM44zWbMLSISXBN/2XcVopjsGLvofoe37IHpOTyws1dWdWXUB7lfmsShMy/No=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh9FPwIDwO1V2TvANdTbY5+n1kaOpel4h+986Fd5vt37fjkRkV
	Q2nwrMT/6lSZwcAW2Boqfhe7dx7Hrj8zTsMvyiMfMsKovLOrTCfPaJJEwu6xkUotE3TK5cYyIqN
	gAd6Kj+jhePR929rwfsoeWWEdIcjF6qE=
X-Gm-Gg: AZFdTZe5yuVWcvILbt3UrG5hhnVcuBvnDZmeNpdMh/yfmu2aPNXA2R8sNLv2oKxiITW
	7koHkTe40rQZcwHlXy0XD4vZQMosBo7IsVEb/PxluebWvf0raauvzXAkN1xtdCD3rJOnN38LYBY
	0mAfaeSCJXpg+WNttFz5jRg6e93jKzeTo6bEtllg3C4CdWoFjm0iruyCOoyC8c+MYsqyB25k93L
	XJjX7tbIZSdDrNhbXUVoGl+8YUpcbifAhFuPkxxu8zvKrq3XN0+CYO4w+zc+VpnpjNbWpKE6X13
	U5UkF6UY+73nruToCHQJQcuuXfmqnWyZL7E88pN2MxSEYivmsHxtcRVvF+umZMghonZLBdimP+8
	se5U6H+ur5N6gexVuT/rXna/phDLzVPLZaifpjBL4
X-Received: by 2002:a05:6512:6c6:b0:5c3:99e3:2e94 with SMTP id
 2adb3069b0e04-5c505462de4mr106732e87.1.1796937018457; Thu, 10 Dec 2026
 13:10:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com> <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
In-Reply-To: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 10 Dec 2026 18:09:41 -0300
X-Gm-Features: Aa3M54r8Tz2TcJulIMqyhXRTDHR63FayAw9HAYODkPqjOKu9RUoD2ulBH7oQoTE
Message-ID: <CANxzQdEKDzRo8C2toWaWfQSXVPcqjy1knRrSRbt1Suv3sJKBfg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
	Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Are there any defines for that?

No. apq8096_init() in apq8096.c and sdm845_dai_init() in sdm845.c have
the same numbers as literals in their rx_ch[] and tx_ch[] arrays, 144
up and 128 up. I can add defines for the two bases in v3.

Thanks,
Fabricio
