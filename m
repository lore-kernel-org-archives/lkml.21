Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621383;
	b=zuPk0K+Lu8m8IkVStnjvgeZtAS8cyMWt9oKRcdMS7jJ8pGhzlH1+nhfxdh7Y9GVF5FGB
	 tPeI/LpzJtkBGEgwx9eFM/flBEXX7xwrHNxMH0hEFWQrTcWMenK601obgXx4WnuIDbdPQ
	 zrEPkvCreVl+jGXzqQ1aJ+02lN7w2bXLTOza/wX7c1APvArR+JU9uedYgP28B/xO/puQc
	 lSkwYDGIgQSiToNpzSA22+GphkcGJTXNnNxFHq7QcbWBjH/BW1NVP49Aqa5kBv8CqIjdU
	 VYJhhJ5VL88hD6Cz5R/AYI/Kq62jHcmXqULIuRi0T+S/AycYOronrUeqC2QdiQ8Exbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
	b=gWi5N+VB4csiY+4Af3MY77+bP6H3nxoP/QwTtZ7bA0EJrNjk6Cj18iQ8KtNkoj3fJtOb
	 ZTmnJeYWIRWvx3mVCHb5SSphej27hiEw1xrcCOZNZlK1oaRIegmgcF/cLu3cCfvY/mg3Q
	 HgTgbOi5Q/ON781wwXZuCsqlCunPCXrZWydsvJjdtzWHLsTWqbppiIHAEKPGd0iqEe/Dn
	 VFuE217MGGXKpcZ21vsv35aWs+9Qm6KCwuBKz/CGGklXmz5STKElc9bL00QmXW/JMdkkH
	 pZIjGHpUeRiLQtuSCQ+qrdedbXBc6ETtiuVErQCIOrwQpX0eKr8Bvl5Z3llMc2XyevQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pE6VTi6a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60580606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60580606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pE6VTi6a
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55fd7f75ff2so26275481cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621382; cv=none;
        d=google.com; s=arc-20260327;
        b=mrhP0qudP33N6OYaXR7wcXb8J7Z/ViyphQC0Z3rVxB/URXSFFG4Lu0XWo8KvDDPd19
         fq5FCzLv1AwxyT9pyreeszk2e90MGDucrzA2Ml4R31wP+vX/AuVFcEbtJ5yK61GhlkCl
         wLZpGS+q0qEwlVGOlUNQet3/uqfYSVzxNmKHTFRm5w7Pv8VWoukZXPrZVd+TQWPnAfgg
         zbz8qNYc/wpFXFWlYWf/0YHjAXJYwxOUt5n/o3iiuVLxjbSh4Zaq1EGkcjMYoD59k4SX
         mqcGfVjkZzQlzdf6SayXG4ymIGdqFXFKHFEPFwndcsi1R8WkvxO7DEoznMYWHSZXRySc
         6QOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        fh=FwBDPuNNmsM+8qD0Vn5/pGSw63HtXQxZ4bEG2iaqZHw=;
        b=D2a1XJ9UG172NtK6K5z8Zp7ZI7+WUenFRpsBhswnCRjKiKyqHH8pJZ5qFyWEIPTray
         vcI6CVQMSvOi/sXyTEe31ekmlo/50vdhwFtu16/VFi9D81rWY33ST8bBV971+r2YIkJz
         yMh1mk40Fwinb64xo9HUCnRq3k88vcJfx/3qkX77iWR67ZBmClGf2XU0PdnOUL5yhH5Y
         UZhTUb/maTrzogOB/RNe3iwOeOrCpdRRJ5pCBdfe22OyFQTqEp5S5altvVZAKdt8vyv1
         VXImJ+IvlUot3j3IzU5/CZUP3pFEgpu5U2aGjhj/VNaZGsew3W0MhdgQTX+8oW8LU1Ga
         cX7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621382; x=1798226182; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        b=pE6VTi6ahBpUKQbueB5XIOwQLPk9tpkLYPMsvu+bkTtRKlcL3H5EudVo75MmFAEgnA
         4tBiVPyIqp2etqKTH0aox55cpuglRnTeHwYpVRTkfo1DZXG8sXRSf44TVbCP40hnCFhq
         GTLbaMMmOAwapBjgBXtnsDtoIaEgofDdKt2ssxmpYVIEc85qkEPEwyO/k4X5M7y9DiwZ
         E4Diy0aqrprMFNsZ+B6UaN2PQ9CjJImzMVK5eozN46KJdehO6r2HPD0KFPoccNpCyD+k
         GgmLAgcbInfqoaPL7bCXxNdj9YaF6I2azwnfYADsSFJu4S2SNZZ6COkPcMgZSue/O60x
         SvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621382; x=1798226182;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        b=pUHPmpEFxCWtvpV+gQFrGY/VG0H2EYBQl5l0OyPYezfsvK9j6p9kP/tyQjJbKTO8j/
         q1WmY9LOy6vywSv23IAwcQk0+JNkWQ8s7txpEa3tdvXEi5mTSlF9yC73ofazNhOr81Dt
         iKJiSeTTOJWyDmDQXyubpNfWOHVod7AZBTuXIq5ThpOzwoxkJeSekqJj4oovQD0b1aBM
         BoaCQvxhCQKhTbwi9BQN3wqYvs6JDS9/MVAS2ITOhpaHCk4rCXcQjYftXTVvYPkhjoWx
         s1llOf4sqYfkYFfz+vm+q6VAGiADCieBFhuoeuYfZrWw2zvd9NHaeGpiKfHwU0GtIqaH
         Gehw==
X-Forwarded-Encrypted: i=1; AL+hErGAmQxIn6L9bGIyboWiiBrzKDCmVV7H9G6ChqZAyDCXA/9hz4Vte5HY0acb5gfn9UXtX+J0Ma1bteY8XVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKnwMTedcGV/RQBQZz/P+6hIx2U/9QtlAiC76wPbY6QoKzKdSB
	3IsDNBaCSaP5Bfh0wcoz0egH6REZiHCmLeLDLR4qCwxGZAAp9Lta/FVx6rPYCHIG1+DacUNpcKR
	rbVWaA7BbyViAK7feriIUmu05jTR1dqqK+bU2lYEI
X-Gm-Gg: AZFdTZc8hIgXl/xq05WLgLVWRdih309seqdsBNti8u1SUFR38/4ZZkwddk2ekg4jABh
	oEETe/pHHXrswWZ6wv1fLPEmPBiWyiWBFepHyi57DXoXsBMTUHiidC9VOAb3ZxbB7gOd3oa6GHU
	Cmh2YuW2gWt4T/PJzo0K5BXS8myt0zEL3P4CVvAuIIhJ4opvzlS0zXouGHLdGmbPfWAC8e7B39t
	KOCvhjSWFXrMToSJLwAK+6d371QTJk/LmuW4K4v8TvN+CkppgBiCJFqF+QKw9/lwt6E5wKtOfVH
	R35lxtd6vG0VobK8UDXJD62Cjf+epcSOvaHW0TXQsJC+hs5usI4i2AVAytLH6x+gpfcchydYwXl
	jV4GGbf0GZ5X2mSdQov23uATYV2jrJIaP1B5KFO+NqOtp0aUoEZLsqLmz5yRtiu2KUZsM7O0FfM
	k8l6bkzE2Z/g==
X-Received: by 2002:a05:622a:8d06:b0:560:4613:df1c with SMTP id
 d75a77b69052e-56050b13c37mr95072681cf.68.1797621380922; Fri, 18 Dec 2026
 11:16:20 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:19 -0800
X-Gm-Features: Aa3M54pQ4pujNBrGYoaN3U817V4E2dCNhtKMngOUE5lu0TXSxnUsv1VsyI_UJog
Message-ID: <CAC0gqY7HiS43Fny5jotajXZdCopeXTY378aNfGKTJfZx5OM6ww@mail.gmail.com>
Subject: Re: [PATCH v8 11/42] drm/vkms: Use const pointer in vkms_config_get_num_crtcs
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

On Fri, Dec 18, 2026 at 19:28:00 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> -static inline size_t vkms_config_get_num_crtcs(struct vkms_config *config)
> +static inline size_t vkms_config_get_num_crtcs(const struct vkms_config *config)

Assuming list_count_nodes() already takes a const head in the target
branch, this looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
