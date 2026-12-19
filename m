Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653047;
	b=vU1ESU7RXJ2ZHN27WSjBbkifHtHSLZMXnhYveCxY7HvdIJxesYqg+vHvYx7avz7O3SMx
	 PSMBQ+fxFQ4lkXd6VJ+Uu1zPR/KtRqyiZ13c30jHgoJfnOUiXVWZGA09uivE70ZTjydgI
	 dnDwE4i/cwi/hDrEwgpcX4A/UdgUYtL9a8R/HblR8HfXqy7/CXWlu8zYaiPH4HJ73L7MI
	 Buapx/R1nN9mYX7Ysm23mYkytSTu7CE0rdZ9CH3IZ7uAXIUXz86IjUHnJDvwWsuTUrciz
	 v+ZUZfS1fUTq4WWfWkDGZ4zVo0ctyUYuw88/39HO9bBMXOpOTDE29c1GvtyB52O1FZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
	b=C6jOe6kQ1ke7qwv9F+B6LVMYBrsU4b8HA4Pky0tLEeZYHDwfkbajYt1GKYZkpcD9HaQP
	 GASJD1KC70tC9jO11I3sAs/zWqxzZsH683Fko8f1zdMc0SAFEurDI0T7Y06pQvKs3Sknv
	 B2HvH1rrDktgHSXyU8hZkoHenp5NcbMcXChZQM+moqe61eKcoSpg2bgAJfkYEQg6tzdBB
	 YVLEusn2ggan7PZeCysSEv0hvf/UtbmUzzFdULQ5LGZrWorc4f/PO8VXiyhrBldYMXLO1
	 jJZzvZmFEEz65Xqps9wbE80qjC9s9q9P2TcraurfF+x0qss/7oshKTxMRU4qnT36VRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zH9CsS;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89161606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89161606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zH9CsS
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso21511255e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797653046; x=1798257846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
        b=q9zH9CsS5nzkCOamTln/6eeSH0YN5MnFTsGKkSRWF42ebvh2QVnM6XqM42ADfKcqtX
         RDeVglROF8lD2+DGEvOWYyDT6dNjKO0cPTkYx7q4Hfipj/G3a4bTOtFCdZfD1ZA6ipPK
         w8M5cj4xD/ZAIdxikkfimyPzqieSliBK0nbXiIjy1BPZ0CeXYKqBa9Plm8/825nCwyd1
         bG5h7xpDghCsZQZ5FDLAgkqMpd7AfkKjEIl2DpDKpuKo5zbd+vIl119w06io8wO2IWse
         YxJ680aAwCucj+0sGhTWbjZtfI7X43u6vBjK4UCMQ+prenKICDUoG0VcecrxM9fCWLjr
         a4OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653046; x=1798257846;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
        b=UdvSVKfvAZ8tHg0DZ1KMajvygSjfohT9/ss51HirVo23duC72DTmL4WQHWomfJ4EP0
         B7AlUWoNiHu4+d6H029QYX95EAVQbjiki0VLlgjKRWXUkrK+9mzL8DcoRrGpyEXy22+/
         Tg4oa1i8FaA95Pt8J/Vn+O0DMXkXLxWbvscrEGcNrQYMMzS42FS1foU8pwwQLyyU7cCG
         0PjZUPhlQN8tnKYgbskkLhV3ZoKeX0vydVwswYVUJJKhX4XnXGDnXYBNcC1mRfV748SK
         hCNxJvzzEZ9MwwUNTwTppHgZxC9LMmgjNDsAMUbwiEcmo6/ZB0hDU9b11HjBP49VC3kz
         wYog==
X-Forwarded-Encrypted: i=1; AL+hErFRJ1GNOIsriXFbLH9uNOmdIjLnvmLZ5ISjrXJdI3lwsTVzQwHjR2aeXdoNF+Oyo0ljY2HKuUPPays2GMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU0fAWeejucRhSi9AHAyBHz5J7oMdqr0bXpmC1aEr9Uj36lVNi
	JdHY8ndUHUW955tIOxcFT6YQ9ttMsBpdaW6eb4NJw7ylSZhYzaqODJUD
X-Gm-Gg: AZFdTZcRC9eisSS7ywnanyyfG26grq9MPZZjMC3u9YMnB3UcaI7vyQY2kGehK7VM6oM
	3FoRnjWlm8C9+KbmXbobNUAiv/0LaZ/D/MKKCarrDCtQZja6Myn2aapwPLPRHTDRGdpuCDWsf/r
	K/T0APEWBQBC67JfTC8yA9pyOw15k+8GMIud7qhzyIrdqq0zxx59Wzm2SpiFb9Bqo+YL67iIVkF
	zs1vXfxVoVFNOeWtN6+EUlneZOSDDnFLF4a7bZOa43A7n0cyUHcg7HQCYU1Uv+jP9/6W2x0ldgE
	aPuVSODmFsU+8au7Qp5k952VMM2LS+/jnvdnGFBUy3RyFOOYSEnqzor9USCnsJnPqE2vFAMcNt7
	gWy19RFoKR1Y/vYC9wpYUfDlWOsRzgMr2opsYcIkT19+WR12e0KQB/JlVMnrXBpWrq7JZYVdS4B
	DStjwySLeJfu9Hrh5iQqW+Yq2hnUhX7bMhlmG8gROd5AsdED5d+s0bn1vOookdPS3sMaFVCZ9Zu
	YZ08+nuNIP1gFVIKs3LIu4MI3YsAHAZWAONPZnS48z/qdsSJY4d3NOOSi59Ex5DPCaQyf9H7hXr
	cN295mCfAIh+j2YmEQVVOaJvn5y8onJH09Hn84Bu7swQQs14Tr7Tzr29IsDYFf92f/DxuiRpc+i
	wR+RH
X-Received: by 2002:a05:600c:620a:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bdb257f83emr4651155e9.19.1797653045679;
        Fri, 18 Dec 2026 20:04:05 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e31sm1309351f8f.1.2026.12.18.20.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:04:05 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two
 CRTCs
Message-Id: <179765304166.22342.198252049800504252.b4-ty@b4>
Date: Sat, 19 Dec 2026 05:04:01 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Fri, 18 Dec 2026 14:26:06 +0100, Oarora Etimis wrote:
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
> 
> [...]

Applied, thanks!

[1/1] drm/vkms: fix CPU lockup when a commit spans two CRTCs
      commit: 5fe591913550e288e3f19ef56d22f50481b397e8

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

