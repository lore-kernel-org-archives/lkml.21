Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621370;
	b=pYqNSJk/WKLqM4aEAhiOO2omqtELD+itup59jBf/V6N6IYhl/QKX2jVdoPhitH/nhRVJ
	 BQYh+o1p2G/ugtuYF7CLt+faYgAbnbnTh9f29y27LIT4zwsA5pftoNZ86/QfcaywOerqJ
	 s6i02CEYA8um/gDwuhUQ1hMGMwjsz8alFw0nM5/UxEeVBBYGsIsoaoPhSc+Vqjw0KDhGS
	 Zfi3r6tgJzHKcb9DnKbD4MLoMfQ5GqBY1rMBYxLyPXDE5E9prE2yDn17W+W9aUL+XOkVo
	 evEkHvxP54tQtZHoAX3W7iXj3YzgUWXAIjeOEFMGcMiV1xo2tOp8voAyd0VFBs95gsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
	b=uFWXG90iofDkLcdnLX9yCS0hksW9VjK1sNO5VntGb2zyMpWqGNsBgFgUBbt0MuBhdW1o
	 vucvc080MhcNtynrEl1p2N0eK3qjr0F3LwW28jJWcWtL/VjZ3u4IEd1fPYaKPfLOgq2ZQ
	 jRLAy0QgnNoMLhXZvf2Y+D8bwvYoLL2QIwT3iHaxlWYVnj68XVRrnajVmxMtfEHEANgRp
	 eGqZd0UYSWON4o42nF+9NMmkmHDe08ixENKxx7rYDCmgOiO6qV4g8NWION/UjshGxVsc6
	 ZQ1Lb2Uiaexmuvbr59/V9M16oSphhcNGbALmpnCYWQVpmc2o2M+MSKAdWFcz154d3WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H438j+0K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B045B606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B045B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H438j+0K
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55ade1de0b4so21167701cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621369; cv=none;
        d=google.com; s=arc-20260327;
        b=dLuSLqdmXDTgCTj+KO8wJziJTpox3qeOsUxZ7HLEulbrJcy45f7MvjnbSB1fIIBb+A
         fvBXFRHzVoIrixJTRBg1heCxNSlQyoHQ2rIv2aT0Dl0vHDisHuv0n8Kl23KNjR1/LMBP
         YAdWhxbYnkvVUYZJSi37p2Yg78r0eidqMjonrQsGutodV5fwfow9m3b6kuTxGA0ngpxl
         YjrEkB6NMT8UpLvyybgcbVVRhQhj+i/p0+AkMJKhTHwn64PyvU/fHz7NIjsWeEPl1X1K
         KcQfsRW7VTeFhY2wbEzuUsgftBI1UbhoZdaLAdsSBjx4Op8hJ1X838DX5uXQAU3BulVA
         LghA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        fh=gF6+9O8WVhuMx5MbtwPTXIQpc+t+ky0ya400mEMvqwg=;
        b=XBvWrlspQeN5/tfE6s7l+xndexTOXL/JL09dHim9WLgL2BluQ+2rAdOgQjpsqWwFmt
         q4B/ArXIhET4q5hupz+U9hRPyeByRzv6DQAVQvxS8uiuBtRsBdZjVMpmPbrJY8xoy4uJ
         1fepRF+TrYDWm8s/ockLH25LdwrdoHIDkBlNXXdKoY5smHw4BeX/8IJsfmm2jTqhsrLf
         4VMLtEdYTJ6p8S7dw9rbzUiutA4OAiA2/689n9oskZ52OLlTZtgHnNBO0pkyMjKxACHT
         MT+ErFIIArEaXjOD/2PMT+z8CW/Z7XI9brz7BbF+p/yHXleqVN8DOAYohx2FAqn0xn2k
         A5lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621369; x=1798226169; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        b=H438j+0KL+nhQD+Ur9+GcGZbHs6qPLyg4QMv97tzWYoqLYZG3QiAIjuanQXnSHCupd
         qn5QohFPUBbrmIRorXZEjpGf6cU5NMMKdet3Iz4iIlLfYpQ9MrV6q5a7lOB0dL7TzDnb
         7OhzdAFJtbEWU+vg83j96BVAehEUPl9tTSCbbHQBTn1772sVbNxpiBto1E1ldrTM1Rzg
         ZvWVhgJzq7QMUWa1JQAghWbGL6zc6WZqxLpb67YeghZ+fQmHpXfcAq03otUlDbH2SO1p
         Ip67nZhiVvqIrOXoEiCBDmHGu9io8PtBX8tAMWlWYzUs9Ev8ddImkpQDXRH0o9Xk9U8f
         zRyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621369; x=1798226169;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        b=wwwBtMM4zUxjh8PIuL1FpvSWBsPRurySRJew3wOl8Xe3ARrgezID1FTs3taLTvzoc3
         obH9czj327yvuxYk+1pedVe9k51rYDUN1MMI+0fYOBm7leyx8aGAUF1niDBer19BDxYF
         XX44BwZU1AhZ0kDvEk1n86At5Rsom1VtlZBDv0Yy7HIExrZzT4OiWlsi4iwygTWM+0Lq
         Cv41HHJRil1oEg8ylF2j9fNW4xURCjiGe9QXhBbHsnzUCR2Qvl1IaoRsYjD2mWrxNQ8n
         GmzmtZiUJYEStjcudjHnkLy87MrYZ5kGIWV1CwXhy/X4OgqM6Xttta9g5gQ7WB2+82w6
         Fu7g==
X-Forwarded-Encrypted: i=1; AL+hErHVmyaxtarKnTNIs8Umca9uW4W/gdraRuA2w26YRF2DrjTvwwV+tDxC5KAgx2fk8C6omTG8ZwqjUq4qjqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqx+1V2SV8Z7slGJSRCFqML0NvNV78WAR0exSVu0hR31Jd1lDX
	008iFfKTfqVUJHbkyBg/G8ynGiuQMSzkRFXBr6pWgwoQ1v1uqBSZ7jdwk7lUBP6kEWjjZriBEiu
	O2QWImLS/WZ4BeZAnX/P1dcXQ4GduhIoEi5xMNRSn
X-Gm-Gg: AZFdTZe9nyKccTuOD6QYn7EW1HNcisMxnLyL30EnxQlPILVzvyYyOOQsiAyaeMpvWwz
	2/wwaFiwkhAe4VjpEFaH0ooxQHKYvI1Zz3QYAP0SwxdcSjUopLDJ2Zlt8vMjuUQeci9nFXwQnaq
	VeWOeszlfN+Ea1VMgsT8+qt7h02Ee2KD3/4tihBynKrkMp5BQlsRC4wKMoR0OicuG6o1bU9cow1
	RJEbMtdCe4HMyzoU1OkCpFmG7oaTDCjY7h0IVrbqzxFDFiRAKj14EIldE6/ducIBigDuHNAQTGo
	HcFP9f4EQRcrE66Ywia+b7q2VE1XDJeh/dqdn+V7GSkB3xUX+OEHdDRoVZY0f6G4C0wPKsu4/zi
	kyIP/SgXUp5ng+sN5mk76/ChxhNchYO398u3/J3FCmh+73d1cDXTb5WFLCAf2Yfl1u3PN8ux2OZ
	cD1886d9dmQg==
X-Received: by 2002:a05:622a:2b43:b0:560:50a5:eaaf with SMTP id
 d75a77b69052e-5605d08a563mr57492871cf.66.1797621367711; Fri, 18 Dec 2026
 11:16:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:06 -0800
X-Gm-Features: Aa3M54pD5ngL0I_ot2nzj1WRoYRv1-DYbL8TKXgNa9MmgfPuBEeBP2YIw9BYKow
Message-ID: <CAC0gqY7m5hYruz7PW=z_rcQKCxy+k8A2OUiXimvZP-c35OPWDQ@mail.gmail.com>
Subject: Re: [PATCH v8 08/42] drm/connector: Export drm_get_colorspace_name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:57 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Export drm_get_colorspace_name so it could be used by VKMS

The declaration is already in include/drm/drm_connector.h, so adding
EXPORT_SYMBOL here is all that is needed.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
