Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599787;
	b=pCwwLPeOjMD659jRtaDYIrgo6j/DavQLNLLVy50fddqDZud+pVfWejABr9wgxA0Lrcpb
	 Wse7GnvkqofQTdQ+YCMGYKB4Pz3NQDgKmGzl8Q0GCpWN0MA4j9oqG7l5yB+n/+jF2S1jG
	 /8bq/DhS9g1t/QpSHgbq0RlKZO06ky90dju4vXxGmsR+8S140MtaQbVTqyVWEwbNYqNXB
	 mDlPYawrFWZ2zdO6X8zwv9seLUO6+jARC7+S7PnYFfcW+lp9EmGqsA9iBikmv9CF27Y1o
	 kGzSU7eNzIYjLaNZ+KlJVJGuC/TS0RH5NffHJTmNmL7ctPKaca/E2sZ+kRVcMxAhpEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
	b=sqJaWukJXst65KlNcK4IhszM5Hu5lsPqy4yg55FE4NwjuWYauJxu9EkTUECKMvKmxpTc
	 rBgObBsuyOzGCO3LAvzA13SY4f9FAkHXJEpYN0XVBX8HPEgEAXqXzzOxl2btv195KWGG7
	 yPa91Roqm2fEISnTdewv2w9LApvQaR+9vCo6xWnQwu/LaHzLP7eAqvTtJxm01/3Xz32ri
	 ja3eaCUQAq34PajXf9D1o8+NFFfes0tdU0uWd6vsz/qMcEG8yV0fEpUdf4isfXMxp9Ttu
	 WxQQUDC2d8fInxqV+NpAAsQJHBxW26EXyYG9cZ8W7KDxKpn89cPmjTZ4Js2Kew+nRVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZ7YstJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43AB606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43AB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZ7YstJW
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so4205174a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798599785; cv=none;
        d=google.com; s=arc-20260327;
        b=ndbAMGLN9PRhtCZX88flh8rRBGFgJAi7jLdgYiOpGxkWnI0xIKHnTdI+T0W4uzGoNT
         O0PyJcO6M88SqHaRRaq/ya4KTiVCeVpiBI3q+Qz2q7qDZXwljucnwfWdTbxF+BPomlEe
         /REObtwlDtyxiDWhYpuc+bthTScNHS/yiqnebAV0wINzWKQGgQatEZhYXWslQx+hCplg
         PxLNUIUHIhDW7T98ZwzNDCg716tD4VK1b2m/L3Eugdamv1i/aqxw3BCBak65Zr6j5Lxj
         H5YXpFOJT+Xync/mQ5y3NKw/eCg+BZM3NdHq+g1VV7N5uNlGZPUO05IZgARE8I47Vl+h
         3hdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        fh=icKPYjzQ+mfwwjUKINCIgbXPMeIXDx4mW8ErK/69Rh8=;
        b=crGoA8hSFBWTGoNx2ftc0twLOql2c0kuJC/gHkA5A/yYiSIBnD3XvNF9XmkLgpRcmw
         3QaHOOODtpEz0c3QoeBly8QKXa9P91FkqoyjynP+R4pZ4ksGGsvH+mJ1POoPsDWMDlBn
         30p6kAAQ0LcFbqyi7OtpddPIk0E6dSdLSBFWeWQDw6MisBnwNFb6mSxV36KngdrC3CzJ
         k33BcyJ1Fn8KvAckCv7AMeW6lThgtPQtU7184TptpIdw5Lc8INj2BrsM4BZqYH7LdCms
         UahBzCVh2mdv5LMUhuGLqbeEUXffWIhIVS7hkinIK++pg/rs+yu7aue0mTpNQyPKZ2bM
         M6yA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599785; x=1799204585; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=cZ7YstJWA8WNdB5rFe2SWjpspzHfcNvQPIR1Mm+bRcuSjPXtEcZSaYWg36VW6XUAvK
         HkUyyflH5T5gVG0X4K7niL5vGbDGUTEzyKUCt3YHpt3bYhb2Lgj15kexrF1n1L7Y/Y7m
         nJfVvuJSvvk1WivsLE/W2tccoqNTUqmOEvidITiac/nuiQTCV6v7EDSv5dHmHgo/XDm6
         O/hO/eBLzoHzBrOr/5GaH1DQ/XoW/TQzw8ium0H8JtA0mm+aIVQEzSY/3rUeZaJPRiC1
         NV0fovdGFaT8sQ8ilg4XhrQKSHPoc24fLbosGcfHKZpJY6hCp9rM3aiuOuB2rwmACrEs
         Veew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599785; x=1799204585;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=0z6sqLBQyvLu5NoCv/z2UeE9JFrvcrtwxqqr4cYYjSnMbvGPiSaWjlHMswePH+19Lt
         7eCFvzry5gNUVaUzjG5qxXGfEGspapZ9IfPI2K715pAt8THsbFJhy5ilpZwZeMraXbHK
         L0mAjOrJZ36QzKTEF35g2ItxK5g686wfNEELp+t8AnvweAcqk4NTzPMltDI9Y3B/BuDF
         AXK6ml+k3hszI74Z1aN/qqmnssqHbc62D6eMayVK0bZJFbZlYKd+xClLttZ0Ut5Lv21r
         6PcbC0IXVkxfflt0Pc5Q+2Ngqc2h5rFPCAC+s4gXKzygTGAMaGAjJu6NRbfyuGM1v+8O
         fCtA==
X-Forwarded-Encrypted: i=1; AL+hErEzm0Cppb2TLhmuxoCsW3I9uk9jh+MtRG7fTKUVBB1ewDFRVFdodLpslY9t+sbB1U0W3wF4iu2pB7Fbsak=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ZRK4RtZyZdgfbVoB+llAPrOwUrHUYY89sXOnTh+y+vbh+owU
	jJQjBXYhUKs5qCpuPSjA5+yYrPAzmlvvcL2uzz1Nru9aIUSySWZ5R1uV3VHtMS7zMNjntAl6scn
	c/EcN/YYcVX3Z+hJMiXS3nIHWzQrw+PE=
X-Gm-Gg: AZFdTZfSjrN+SFsq3MKvRFGIDyW69sWJudR0kb9L750czGAAAvqaQj4yErKPZImhKx2
	cauaAiRYYRagnwVz2zlhjWylHDyQ2FFEPOUkXRkyPQszQV+B0fD1FxfuWfr3VSIHBR/KoOD7itu
	iQQO7UxEztqmSmlNUnHSEf8UUG77rJs4HFM5ZivkOBhZNkRu94mQ7oSPqg9CD5p+esSLsD/lIuW
	ipc72LLRsIz/NUn+E96zIljy6rGP647xRDuZ9V0EkLfIniP6jOKZEcrIp9ZQydDCnYJHAUtMuJT
	vl7LxNT/Isj/6dGDj2eYMWxp7/x0ejytzg+UvM3OYekeEXZ41i4Irkh0IbTViR3Y21oIw35KEwd
	kn3JCnP8t1v9xiZQ278z1ypp5JyLeL+aOREQiVweNeoIPfqmghiokXWkvI8ZpGNMPphc75B/eHV
	SToeA=
X-Received: by 2002:a05:6402:1e8f:b0:6d6:a9fb:d5d5 with SMTP id
 4fb4d7f45d1cf-6d6a9fbdb07mr8307827a12.45.1798599784780; Tue, 29 Dec 2026
 19:03:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179789462207.15228.13611865095687990943@gmail.com> <179856790261.2757898.15253633021806116856@geekplace.eu>
In-Reply-To: <179856790261.2757898.15253633021806116856@geekplace.eu>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 30 Dec 2026 05:02:52 +0200
X-Gm-Features: Aa3M54pX6zYgcfDX3oaiV-rXdureYSJyMcsNJuqXSS4Lkt2K7yIwvyf4t-Wxwn4
Message-ID: <CADv=UDeLo3aiBtDhKi14evQ_BEcAVLbqxKH9Kgt3deKr2yUoJA@mail.gmail.com>
Subject: Re: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
To: Florian Schmaus <flo@geekplace.eu>
Cc: rafael@kernel.org, lenb@kernel.org, pavel@kernel.org, 
	gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, 
	xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, 
	matthew.leach@collabora.com, Hugo Sales <hugo@hsal.es>, 
	Arun Iyengar <aiyengar1990@gmail.com>, linux-pm@vger.kernel.org, 
	driver-core@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026, Florian Schmaus wrote:
> With your patch, 4 of 4 attempts succeeded.

Thank you for reproducing it and for the detailed review. Thanks to
Hugo as well for the testing and the first stack trace.

> submitting-patches.rst now asks for a tag for such commits as
> well, so please consider adding:
>
> Fixes: 41112a787f91 ("PM: hibernate: Freeze kernel threads after image preallocation")

Agreed. I will add it if a v2 is needed.

> An alternative would be to restore complete_all() in
> device_pm_sleep_init() and keep the no_pm check in dpm_wait().

I did not do that because I assumed it would bring back the PREEMPT_RT
warning. If that is not a real problem, I am fine with it too,
especially since it also covers the case Hugo described.

Rafael, I can send a v2 with the tag, or test the alternative on the
affected machine. Please let me know which one you prefer.

This reply was prepared with the help of an AI assistant (Claude Code).

Thanks,
Oleksii
