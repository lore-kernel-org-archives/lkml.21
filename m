Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019472;
	b=PH7ldB63xyC1pes9Fs/C4U2QNX4R2z39dRwWp8ldDa+yagrWZ6z5RNP0TfA0yJm2h2sV
	 vSRt6UuMicdJ7DpOIymnCMUcydDNSOCQ6Rc2eLiXQEQW2RFMRXEdzsymMu18cwmCFgDd/
	 YipfN5/X0JXwM8ePt3dDpJCygixIlS9QBAnhZsTfLcJXmBX7FqWuSlE3/UL6ZKY36N0Ge
	 75RaSLb7BbTuTK/BYcvwGpoTFvaIb6jxzYrBQv6PMmRDBRTcW70Ggykw1vHk+T79yDiOw
	 avuMFGULvAPHYbXDU7m2k2XcqLWKDiGPVpSQlMyX5uX8WYCDICTouO80w5+TFe03G3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
	b=vK7JSqSnFYH7eOJ/VeW99B3GeVYHlrhMOK/1qMlFbPiUHU6geLYst81RdBGw6nRtHS7v
	 epIyD5Hog9tiQrLHdH6WcZy2cuKvFH8aFSLNxuq4S5mt33rVIiyIOdXv4WV4QbthmHaDh
	 6UxaYpqKpySZ1sPkk8YqTxcEMc8eL80H4beA4bdKJEj24nRDV94AJpHXiITq4FlQIqjFp
	 ov3G6ABMjZySu5S/mLDxWw21MvGPZ4YHL72A8pfZql3VoayvYs550Bc4pHOgCe5O3uekc
	 bKt/CubvgH+WAR6FW0WsKsGXNaPLCFjDIs7coxPKCu0VpQqP8V2eDHfb7juw6AA/+Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmKXMsZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F041F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F041F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmKXMsZH
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6767d92cde6so1455325d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019471; cv=none;
        d=google.com; s=arc-20260327;
        b=ptYzBIm71rPHFl8ylhnuh+SoTWNNCZt+eApmZf3DQDRYZfJJlYhxSMZhmH0JZsS2IL
         HXNxhLcDFPyovQzu+LMW10K/kRe0J07rm5A7kzozXD55gjoOYFG8/6rxfTsXvQQpHEB1
         5J1E6GcewaeFm8nRtamWW2jaouOgjGra343C9KZnPV3iWGG8rZ1qXbJI3b9aKB8l2eGF
         MDA7XAPgy2fNBIUi8yOePyhkbMSSXrgZ3W6FMmVqL9GTay+0jBFggzBpWVoGSCxywdF9
         XmvLWdXzU6qwIs71IpspGx/GNBzSLppZfdnpC0Kc0lkLhjBCswSazchI143Aje0puj7m
         DBRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        fh=7gtXl6Id0UjyoLMFVYVsdk0sCva46xmLKNDPBqOEArs=;
        b=XcZEGfPIJop+NWtzTuzrfnvo6UKaSf9T7dymbph4/oafd4RrgDL9wvmgZJIszUe403
         fikiZ6B/kFqAroEplseN4V1+x9PwZZRout685ysnqcPwbUytjpA1+4waTS+l13F+K+zs
         QHfWmvkm7yhWembY9lKWVeQrvI1/m2Rp0XtobcXO7TE1F18x8af+GhxZ0GthPcS3goA6
         YNWPj16Jg+kvFHlPkbIojBnUTPh256mcSIlHpShy7RmCFx9Q/nZUjin7WgmKeInXMcNp
         tK+nFgUL7MDh1x6IzIdhy990f0J+622DTy/m7/5xxc1tQiiimLRNRn7Upz194ZJBog0Q
         8tEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797019471; x=1797624271; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        b=fmKXMsZHzXFJgq/1D4k+uBV774iRQWcbRVc+HyjbqHmZyu8I1KWZ4Q1/8fSzZQo7Dr
         Id8n41sUWI/StNc+rXq1LJ/2+7xO4Sqzt2Kq6aHJRUoIwgRQ4Xv0wIc2jk+3kOfrulIm
         gQ70902nDmvXM06950YihosHd3+uSxgQWfUbs2ekItlZBSBqno2Q802djP8FKtoXdilH
         K0rBPLQKu9m10PWW1sX3wlMWPhIOejpMzxBL0aBpPbovqRPbuzdQZFOfMPa0HAII4u4V
         iKOgAmzUU+OEgam18UjRTnerSCVVMqfUkKd+15ttOg5chFwe/bv0Jr2vOWu0lmr0Wpdj
         xfkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019471; x=1797624271;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1nRU1n9aiaGKBadNcQ/rFYtBJZWIITi8yFOJ4RppRHQ=;
        b=NsDfkv+BTf8SJzHa+ofxfvvN2cdVu7ygXMM1I0X9IXFOS13HcGs83HaT2egBFH0Joh
         UtP3TaaHxPiGvyFpPUDWampKZh9AcC5JUwxV/ETI+oqkjcAu0WVo5rEMoUjd/Hu3gUmo
         HKSaiSel6HYEOQ/cwebACEt/mCiZFM7wz8/u96chvcA2+ladoJ2JkztwPlQ7LiMnRafB
         Dp3AM7EgRA8Q/B3UGjCVTc34s0PQe2S4vEHoBhDhVPCEvLXy6gK61/7x/oRM/ODjTLaD
         bKkHoCteGC1veAwkML8T9eC8DAGh6zhjGvNnv6D19MB46DiXz2iEPRzTxp5FjSRwRGFi
         XOqQ==
X-Forwarded-Encrypted: i=1; AL+hErHdTeUEDCAG1a0ddNG76S5NrJijC2iLdin/kNW7HM4BOXGxBEJD46V2TtJ8xyk9ovKq1FEfszYxLGidsnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9cTue3039wb54RxdrmOBLQOoKNolsboaSBF9PWAxK9sDcf4GM
	V4w+BHumaOxUJLfbIxU+BJbwJOjSR+sCgqIeWBsZrxOFC6lOLFJXZVdvVWjZTIrlTCwqFkQqEDt
	UXjdDx+7adv8ll2MdnmpcoY9EN9VfE9c=
X-Gm-Gg: AZFdTZf49YVT/KNN7832bRn+Jv2eELjMwIa05m6SlS1ezjuoyriPPjMem6ln0KVTvGl
	EDCao43G4Lktq0+ExZbAB5Pj49WWEStRVge8ohiYklj9ssle5EcrCNzyHih7S9NK4lEiskwO083
	Mx7wYLi2Wbm37dNEmmBdid0jRfM/P1TTABRrpGsn4FYLGvXxKMoH4uVXqocRMPSvQ3r0AlM73j9
	docLflNacZaTBvCpCUMHD0Jbt0kHfHfaYzYtXgC9ymBJQoDKsBEVu6WG6kSyBXUtUed/Y1fe7uf
	bqwG6roFnrlhkN+Qw1o+fWB+TQ2BmFWyD0rUY71ITqqjjTNz16tOiT5rA2diJZ5YzEbVrpJeeP3
	QBsjNoH+1mWx05tNcZ2Ed4cwz2GCQ7/ZECI7RtMccFI8BbJaqyhLxjnsSYdE/XER3hL8glEqFVf
	8YJoRUOKTd7B25j3dHzm8=
X-Received: by 2002:a05:690e:a47:b0:67e:653b:313b with SMTP id
 956f58d0204a3-680500a39bamr2130581d50.16.1797019470777; Fri, 11 Dec 2026
 12:04:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com> <CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
 <87mrqbyiow.wl-tiwai@suse.de> <CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
 <871p7ny7fr.wl-tiwai@suse.de>
In-Reply-To: <871p7ny7fr.wl-tiwai@suse.de>
From: =?UTF-8?B?0JDQvdC00YDQtdC5INCQ0LvQtdC60YHQsNC90LTRgNC+0LI=?= <aladex@gmail.com>
Date: Fri, 11 Dec 2026 21:04:19 +0100
X-Gm-Features: Aa3M54r1xG1rDH2j3y5t5tNcrhenOEWhYfyDS6RUiDoZA080SjB-5_GeOQ5-94g
Message-ID: <CAJBC9hhuLexGJNxEZCg1=Y=-HB2tGU_FtfEtXCroP3D60CA4ww@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2
 volume ring work
To: Takashi Iwai <tiwai@suse.de>
Cc: tiwai@suse.com, perex@perex.cz, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026, Takashi Iwai wrote:
> IMO, the dB info is a must.  Your argument above is biased too much
> with the experience on Windows, and that's not always what user
> requires.  With dB info, user-space can see and adapt whatever it
> should behave.

Fair point, I agree. I'll add a DB_RANGE TLV that matches the Windows
volume table, so the control reports the real dB value at every step.
The rest stays as it is: the 0..100 control, the table, and the ring
handling.

To keep the device display and the desktop volume in step, I'll look at
PipeWire instead. It already has a rule for this device, so that seems
like the right place to handle it.

I'll send v3 without the RFC tag.

Thanks,
Andrei
