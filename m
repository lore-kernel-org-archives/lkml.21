Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621334;
	b=ivPNb9ScZ4+k4DL4xUtKcuB/lr9ai+3S1pZD0hsRGX3DokWb40EZ9+V6IzrQ6shshwT4
	 mJH24qlQ2oGmWTp3Wzj+NSM+DpQxoGyrng8f6x9I4SLSMkV2oOjlOUiG3u3FjaZaHjVKv
	 mpnLj2db2pDR6PsYQz56pXbs5TW5p2EMzsstnqf+t4T7zZTtUz/qIPMJqDyjwQ55He4rA
	 OMDR/DRpJ9cwpLRwhR1YWmlLRld5HeJG4H0MxzN3hPaLP8Hj8LzdQ58JToMeIEzUQgEVo
	 h5UCi0Z2D0bReTZxN21JM1TJtRpDMznwxSe8fz/KcKiHeZ4akQ6XoGuVD/5pEgCM5Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
	b=uEORD0UOg4cx0A7gL8tFaRN0KtgtkGBO7QeO4Wv3BYi84bUW07ARMpc7wQB0CNZKSjvf
	 QezWuvmq62aZWcFPnFz6ffaixvdA7RrODd+1ZDN/kIaNIeS3ocPspheIjbrVPaStElaOz
	 /NOQzYsHJ4+B89KGlLQTyMh6SGSyXSi3x/welqAC1yK+b4H6yAwTXHvqDAHHOXxrYiG1m
	 qUWMNH3uTILrj20W1jBQIwaX+6O4rODaQJYBKN5RT7ACc63+B+auisVULKd/HC/ts59JK
	 iM0AG3MgisgL2tR61e3OFUbVK0qrzzKqEISQIqkLfmYoah/uxYR4I6ohxDGQd9c9lLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rh1PaUaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7536606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7536606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rh1PaUaW
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213922de73so29645896d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621333; cv=none;
        d=google.com; s=arc-20260327;
        b=caUsvDc4tV7vD366rO3JjOKSPIVZxOk0eo6x68d5eb1TuO6titBHbUnIsLKCrUZLPr
         fsWWt1tOFUO/dvXz2Y3yjd0eTVq3qk0jHgS5erhtBLlM0ZnDE3CW9BDfh/RlaHTC6FNg
         KRxvy6H6Hj0dr6n5lBRPFcJJ0jhqkco55i7kB+yjurwhSqNVG3tgFfVkPsM/+esG3y65
         UpliH8BpkTkHh3hxyGdQS5uYLszCG2VjPgF4/u0ns6jPDjB03JfY3zSKlx+hAXqAOm2B
         F7xRR8PzzXG2A997SplF7SGs6jW4CvKVL0zkl3eCPuHIx3Ta1kvNixJCT//Usb3nKfRM
         Hxbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        fh=trY20iJNPLUTme7hBZa6VW0lk8uUa0g+3p+8Ddi2PL8=;
        b=ST9nOkt8xL3tjyJWAqy4cT9zYUBiwatafJHZEM2eAyjWCLJcrS2bdFb0NEkOEvyaKz
         4FEEOxiuYZwfCMDLdeSWDL/AYSgHHU3Ic6MQJ1dJ+FJJGT/6PQ7FMO0mwTCjMiPvkU3q
         PweJSy2M6g0HANiKQVJ7KJbelFt9ypeovAFN37OVrjNLo95tDDw9HFaHANjdMmNU/7rK
         L6vMff+i5917DSWlKOGnc1+/W0tOKFKbPtdCEetOGLtovv+rmS9wMS5a1cqcOqLNit4S
         9xGDpEnQZa0qi8KIQAEAr3FfFLaD4RCB0bwrz7hc3p8WJ1NXuXQyEhMpbp0x2o5cHK3r
         /oWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621333; x=1798226133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        b=Rh1PaUaWEs9Pi47oVAfHvJG9/9J8UIb4xniO0bbx7EJkgf9ZIhwMNw7w8MxVHpEaUz
         mpyTM0EpgiO9wz3Qnk2y+HdxvU4M3jdaYJBvdGxwpGbXJTiN9QXaO1weCuDy1s2Mogoi
         OJ7sRZv64ZpOKuuRAZGtIwkA51/XCkCo8jmIg99xZb/9gfi/TvNYLbZkGiejLTPLSZbu
         TrU3XcR2CFlw+Kt8/NWfR/hDhcPXOPhT1Jo/14xojb7yv9Vej2+X6cVwyDyZZDKbPCu1
         txB9J/qpR3ioQ3rwcCH8MlozUXr6Umr2CkA1HkLKjvRsgeWWzJ7UtmrIRWfWUuasT5GS
         u+3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621333; x=1798226133;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        b=Tlh5IXaqqIP1tTb4eHRH4otpL4yO34T1ZdLc4QSKK058tQC2pGS8Zovo5ioMeaZSIm
         mqVnezr8zWSRu6Xt/o4+owdfQUnvzk/LzPYMXr98M8ngUdleaajj/INxTyA9g4mJ+EG7
         7a4laA7OqnrrZ1feBTIWfqiwsPLuiP6ONipCC2MHAsrSjWS48xPoEbSPDLQxg35KYRRu
         MTMqnPFkG9CSpd5/MNJo1nt0zg7XSEKfmJlzVoOgSYHDEO77rGovgl4pWuq0Bz5/BD5z
         nrYgUNqcXpX6Wd/bQgYuf0omdHYmvDAeucuMjixOggiuV4ZuroaJ5Wb1PCTnJGEGY2lm
         Ne0w==
X-Forwarded-Encrypted: i=1; AL+hErHwZjbI0Ljq7ljqzuXlqQP+lGOl1476cvVmlrikkm72jm4a6v6N/KSBARbPQx6B26cAXfEtmbpopXfDdEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAvTyut1D6Bcmx+FSmbPuRAq2qbyQAJdidksIw6IEex2DnZd8U
	lpPmlzNpwGYizwIfJ4ItGLD+fa2BX8O7yeUuA/4J+bt8G4l+N1+mFgxXIlPm/80Sc2zw2enNYQF
	D2O52FYIjWqo6ELIp8Hr0m2WrNe7PWABrtGt7HDqN
X-Gm-Gg: AZFdTZdTyTwZFz/fenm+KefgKOofaysQqK2LFb4vDsAUZVBKnK6q5DJGxxnD4l2sNvY
	Ra1kw2DPChcwg4epwzbJ4pnM5cvpLaL3EAe9Bo+P+V9poUoeSZdYGjLEx/u4l1QpRFdcUJ7QaO2
	b7ddJEQhsWjj1BZllVb5g4891iodNplLu+xutQWPS0HR+vl40KIstzyb5dHekAqc2rQVjX913u1
	dQ8CsnmOLTLWHdgWlHn9+9w4PHRQPVA8hYgRwjiAry6loQGPRCZfChxRODinKq/wdUSlKNKv0yh
	sHDtEj/G08xD5Bg/Nm/JlzDfnVXlkzWKMSVh3T1u7I7RZQi+xBSO1of79u0UqzmugVlcF90SRtR
	PLjKW5fHfVNnzoKKhxCJqrOhRLmY/vB09iF/pdGCP9IGzenfQfTXnnaxUrbW7ttyJdH811y54Vh
	/9ma/endnUCw==
X-Received: by 2002:a05:622a:54f:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-56050a518bamr105772871cf.56.1797621331016; Fri, 18 Dec 2026
 11:15:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:30 -0800
X-Gm-Features: Aa3M54oVjv3oTeO_qFoiAEG1XlbvlNaXLySV3rtojWSZa9FSW8hjDwFdz45puAE
Message-ID: <CAC0gqY4tNobosg=g7Tm8EGGgz0C9itGyOQwc2_oVDK_TF=ikig@mail.gmail.com>
Subject: Re: [PATCH v8 05/42] drm/tests: Add test cases for DRM rotation name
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

On Fri, Dec 18, 2026 at 19:27:54 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Verify the DRM_ROTATION_FMT()/DRM_ROTATION_FMT_ARGS() helpers.

Looks good, covers zero, individual flags, combinations, and the full
mask cleanly.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
