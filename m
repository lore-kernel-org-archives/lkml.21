Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621497;
	b=GmqeVJ5zgY0QGPDgBtLipVcJChXLSVrkNXe5eURuxaI4Kp7qn3CQvaxHpAsxDJjs0SEH
	 VtRi04DNjb3Zyi75J1EdoT6f6MOSPACzoFSrwpcnVlFPEcZMl7ZoazVa8kp3Ov4Uokw+T
	 8jvrcUzhHcs2K+mDLsZTzrXkyXUNjZUA1Tek37FDaInfCOP5nl8CqcX+E+OoJh/OxVXRB
	 tbWTjc4Xf22fuuVpA3QLSmbLx1QLUSNqCfK5T00qAnjSB0lP5fCXhFeS1H+LnMVOjPhcR
	 4HTcrgrCFdz8C+EIzIbwwUcnakp1IBaFf4ygjHUf64ZobaETkv6ogCtk4MX6NIwRFRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
	b=RxTsFuJ4zfid+C76QiiFqZVBawURYgzz7pb7GTXYHxy+eA0WsbEnkD9tcH095dBX54/5
	 Y3aY8MZt2/rt556bYv3zoDjBygAgNnP7ru0OepEAXPvOwSrPG6CURZnQezOIOplnnDFOV
	 PmxdVLQZw/a+My9ky6oTMrwBLWcGysY5Q7YX2hLuCkoHxMwLMvlkK63X4ap09oNOnE6Jb
	 ZA6JzOsX7Z6NdEpZNkNmmPB+y0i2+aJKQaQRi6drimxVgF2HtSDbWTOw6z6RGR0kV4NTB
	 ANGrhuqCAg053ausmUrkdSOX7fsWnbza/fset4XEB2t4rDTku2OrLVx4zyPDClJwjrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=idvlQ6UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78174606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78174606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=idvlQ6UB
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56026665960so29603381cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621496; cv=none;
        d=google.com; s=arc-20260327;
        b=B35J7KTkHiS7FrvLt+NAm+Q4FtcWCenTpR2PBFXYrj8QMEKvAbSHI9iXw9MWVRvJTT
         l5Fi7PcVFhZCocT5cJ0DDQfxETniEIhoPLD50h18QWkV+FSN3gF0YrqoRwvi/dUywjSH
         lcZzWVLlmroEhM45iCp+nb+cN5IhOvp+9zOqCmUcxGW0eKG0QDG+JXfFD1Q8QS52b9kE
         UW7Dt0nMD0gUT5TzbPuJw3r7Y0vQ9E43epH7hQgX6BV814YMNOI02YDhsanqf4debylx
         Oq4EgPjQMqpFVr232DLHB/HfrBpkE+g35omSyfsdIcHDm94QzZKKCe2ba5c5PAguOjul
         lDCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        fh=CpuiIIHG5Uw1Ne/1OYl7NDIS9xF+XXR1FRIOoK6vTzI=;
        b=mf0gx4dnFRWju00anl3+fqPvjOoBkqP6Sefoi+3qAsEawjuOrTTcdMinIGf/12hTzF
         ESliCAcHDaqaNo7uathdogXSaYcZwf1ya7emYwIoJh+PgiT1PXXYjkubun4QOFAkly1v
         kff3JeHWO3HEBnfSGwnSPq23jRY1DLvp8acopgYoQyGd1uH9FWTJpFxFsZOwg7mzPnEm
         SIwhkjQ/y0sowmVmSzVfccAaKmGZ3c3mrzuYQOz59Qfx5mSkPabnUyAxB+Dg7geCq2xa
         +6gE89L72WcqZwo9uHr6vLTQEp8cJJLQJIQm8EN6HD+vmF4FG1bu+ohrHnkpEhWY1A72
         VL6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621496; x=1798226296; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        b=idvlQ6UB7mrtMlxgoyzYQZ6XqX+1VrJ0hI69MGJ0IzixzYOoge6ybaEv18IyyCVS4I
         2/u9rEkLVQmHt/jAQjIDf5MNrpAqoqMTi3Lmf8haIUkLkpSzwgQenshRWAyH7P88c52m
         kB/tTHec//8t3VOAvejmnAZyvM87prlgjx1+ahUqpSu1s52lDLDY2Od+R+WOuvX69ASG
         YR6xNCKZNX/DUARAQngLcP5qPCVr+ItQlZSIPXlVGFOij64R5QfzWiUrUaxiKDzSf9nj
         3ekHqUn0qJ/y0xpuCSKz6qy3K0nw+Izu8b9EN83Fl70HeaIQsTjDcGM7RUgd5Vks9fy7
         Wjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621496; x=1798226296;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        b=zW+on/nTclEc/KSO7683h2/anjZKiKeaAzyvBMqod5Q/q15+ZTzYWXN8dq/4jfq6fd
         sFy1gYpalmQjxEET/+98e1ioSkYcC9y6rZgIryCdLXBxsqKyv3YVI7g+Xf4J6fKV5l1K
         VapMkYLJF5ijWmnqbTJ7CaQFgzfbAuz1Vww4bVl4Vj+2cqKANd/EgSoD2XbKOplNxLCX
         1BbSyIdIVjxV1ktHQWiqqaHqR2nEt6iz7G01Lb5iacLFaGUj8Guu44vYQUCF7KhTEcUx
         hmfFnhhz7dlNSNeFriQnszwOaS9DcIjEJpXu2mTAgQyzE6QKCyfRb1C4Eu+AlQJmZ2Qt
         5a6w==
X-Forwarded-Encrypted: i=1; AL+hErE9fkHhbawDXY9wzcISjUPu9DyWivY+Ebo0QYCqPw4+Mwhfe3zmlzSmZoXRc8JkiVAdvNz3u6t0u8qghx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsvoE203mepaHE8mTX38K/ZPjCWL2QWVzZCu4DICrPVNO4vdyF
	DJC87XVOptrqqzP1zU6Ce/jP8fp+QH0neleG0ofYy6ATrqSXzPA3Oj0wlBdKlKkeMsKbam+XHb2
	XkX9gQh5wIEGhM31D3Xm1pjBnXY3FFtgVjTfXzHDF
X-Gm-Gg: AZFdTZdZGIAXuPTXV9hfkY+Dk0iLKS3lZxfjlGesQ658p4qgzbWbn9oMbhOep209OiR
	goIgVIkESDGBvVhxjIw/kVpdktXUp26FaNC4Uo3ahO1As18T9/p2GaNUZFIHXEhupD9bOVK9FhC
	uoVNPkl++mByAZ/QcwPGKnBV84xynI1yYKk/mliXZTWhd1yf/PJDcvs+PnB4RIKijJV7Gvh3us/
	jrlIIrEg5kOdZWnoR+zMqoBIuCe+f2WW4OYefQ2f091UT+3eh4iJBahvHPu3ijsGJv4+6kWJ1/q
	aTkEcolcOvrAWA/rC3/ELBDYkivYlWMUKYgttOqBCmPwOXCbEtsyv1l8idBEPfOOtSF9t1nRT9F
	9enSoJI7l5ObcyaA3NBiWqgmFnpP3gNkVKhuiz6U+7oG6keerYNzIcFKGksy7O5LI1TWn89eQOO
	ZAwVY+FEuFQQ==
X-Received: by 2002:ac8:5745:0:b0:55c:9b4f:f362 with SMTP id
 d75a77b69052e-56050afbfc2mr112122311cf.34.1797621494909; Fri, 18 Dec 2026
 11:18:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:14 -0800
In-Reply-To: <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:14 -0800
X-Gm-Features: Aa3M54oD_MEF_KypbZcDuRHmnews3ebuJc6cIQ62IbaRLQL_U-AKsxtxETshKUw
Message-ID: <CAC0gqY7L7gdig6O6kkDFXjRk1aV6Do4TwJd+Kvm4=YArxmHSJQ@mail.gmail.com>
Subject: Re: [PATCH v8 30/42] drm/vkms: Introduce configfs for connector type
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

On Fri, Dec 18, 2026 at 19:28:19 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	int val, ret;
> +
> +	connector = connector_item_to_vkms_configfs_connector(item);
> +
> +	ret = kstrtouint(page, 10, &val);

`val` should be `unsigned int` here to match `kstrtouint()` and avoid
`-Wpointer-sign` warnings. Also, reusing the shared type-validation
helper suggested on patch 29 avoids duplicating the connector type switch
list here.

Thanks,
Mark
