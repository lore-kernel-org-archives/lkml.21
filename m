Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621530;
	b=XVFR/bhBJurRRWcGiyDiGO4s5Q6s8FVTpKkpCS1nGSYcc7qts7oMHT58nxoOSsbp0756
	 kITmYeiSM1SF8TN/ePdrawc02LzBIV+QSmZbbHkAmTa7I7zffnjkLtSMbClTUrwTSB6nf
	 tdg0/k8Wvs1g0CBDjzCGNxrMhzFhMK/qycvnO9f5JcIC6wqurVQNduIve3hX8xfDY8d6S
	 ncKZMLTLJ0psnzNmrXt2zyE7Hs9akU3AOdTD8ZE05cEm3finoPUwx4x+I0tIcg9ujRuyg
	 2PZdwM0ZpftRH5hLnF28IkWjTBUopRE+iV0YKLANLYW7UFsgJnBvQiWFAMvFp193udA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
	b=p2k2VW/ycxIrghnlY5Te0DpuWodJJzwYSW5toAtttXuBEvDklM8E/Pet5qW9nniKT3Fb
	 FdpvdjKZyYUCC39IOZDzNSEp1JxR641HMmvc7r9uN3C6aXctqHdx8x48Bwio6WRlEDT7I
	 U3MfjKiErOrCcuVgnRR3+GjHkAovk+1rnTYEe+rMcnci3aQSDtM2+FYyRNXV0Fw00wJ5i
	 7oZJx4y2fpkj1oGUJ+ouoxS5n2sUFakOKxLKH/s2tqfrXNtkXo7x0du9+0AJ6uzI0WNb3
	 5vYsgtLKohmcacqtTP2CxP0HxF6qhH02FTxJNVNkPI+FMFnE/MyvE2lULBFgeVgfOPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZBgtFx8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2797A606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2797A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZBgtFx8
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56030093250so33494431cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621529; cv=none;
        d=google.com; s=arc-20260327;
        b=HkPvpVk+7H3rLHw3xr5RfkmB1ReBd5GbzoWL24CzdVVxtN1AQslqZiwC5NymCF0TM9
         W/paFV9TmVux+GLM8R3QY3LV31+qkluG7LFqSzx5o9cSsDT3b8etUybSyYpMifEcv5sR
         WTNsDG4/mOHmZb4Aec48CA3Bxa7Q/JZJHCfTONbyfgBu0bf8CNT0f2UEFTSSy47V/4VY
         6GNGSHI2PeuKC/6JIRN3M+/QDaYwh014WyolTybRjag0w5w2j21dXJFCp7wGDU83Soxx
         FnUDsXBpNluKDvzX/mj+nWHG1eUsacmRtvSUzVLqp3r0rnTbSx9Q8V93e6KsuFYFPvJL
         OPnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        fh=Za3hnKOvl3MyYM9VXLsl6T4xfPnbiTzsCp2KraFIV+w=;
        b=B24KREpUnC0vyZ1ctoq1UZEocDvoSUnR7kfWb1kAYg32+ak3ktJcyPjg6igUZAy7nG
         8G+fW151buA2uyyY8csJVPbcNA7uxG+tU+cIPzs1hlTtVO8J4dkaYS3fL2zZGSf9gyg2
         OPtfKstAMN/f8N/9Vk1JIRNPZhPi0fMNpDGk74/ASq/ZFlLXi6Od0xI8MEVH51WoqUYd
         XA+9M8ut/ahENVLok1skNPPG4gKGCfzfp9kvXTCuILGNaleI9g27FoaccRfdDDIT4E9m
         /RpxoNddgfIGmwfRowinnGaK7MOLL7PJGVRSSGNHVz5igrJIc78mls0wLb0aXA7jEVIM
         R0Fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621529; x=1798226329; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        b=GZBgtFx8CkdyfFXug/LL8vTwri6CMqGhxyMQQWcFfmewH0uwEedj7l2ukpVY0XgyR4
         pf+Z+0+JcNYgwZ53y1/1XDAayjMCzGXbPhQXwin+liVtxSEnwu2LU2s27IgzyuHpdF5P
         OwQrVt7E5SxwNVDTHziQkoe1xvnxDDfAtyoIpxytiLB5tlwsGFO+Xj7KKREbKqo3VBBn
         +DTMpyiRdDJXyVV26hih8czhP5z0GuRdkQBv0TwEACHQmN/qeqRb3g7Pm4EzR3qQ2wC1
         FRl6B4/ZhxD5RwYcvcNKoNF3ZVFqX2WH1k6gjvh8hCt6mb7CPgtKSR7Ho39VlM7GH+AJ
         iOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621529; x=1798226329;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        b=pO9ErVsp/Tv5yh0LFVExlwGUSgbdc9Xv7KyKmRbAK4PfzwB1LURj1yXUHJaG8gdqhw
         C2vz5ljen/L0L5nt/Ujl86h77/M6/WtikyXkiQxO2WrhOlXoVTvfAH+OFdyzTw5STF/W
         VLfjKKuL/83IBd0bjo1PtLWVhx8jtS0x3tJGNDBfeYloKZ6u1iQYdrCgUa7OxiNGVNKC
         VUMULdaitw+Kiclv0+3nXLJ2TE3WhLAq6ZiuvuIhJpIvXF2WBAID7WtmO4MxFK2t17/K
         bpbYVJhFcIULLpxHALo9HW8WDXoNWl6wFRAU0Wjix5caQQ0NQdohcA+7X5ilEweWokjA
         c6nQ==
X-Forwarded-Encrypted: i=1; AL+hErEKh7m/PG9yyYiP/W7f90aQQk49+ea0EFibM2ScLloPU0eTpmeKP9KZWRQLb/aNrrzmEDBHpYcGlZFW6Bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAdf6hUtKKMuV6rLtlP1RpmqgGWuDq3y3j5nGyJVWFJL8Seaht
	UJGJPzn5vtBD08SiH+HnJ4sbqXehtT989zXoRFLkNc8I6c06gPGT/EpP4zYfc2snbJb74zcfao1
	H0qWYT8w45qXi1PM27iIbPG+6SX9YW4IGl1+te38+
X-Gm-Gg: AZFdTZeSSAA2M8xaiO1mzeqtqXjyt8dt2wXGHYbNMEml/410FMLBklsozLG9NamvpeR
	d5gLm/WfSXHr5Av9wen8V6+N+8qlgak45etLMc/kzlmMCkJjUls916rsdwbfPmN1bXoTnxzpAss
	dQPPiU3Yi8CRJaKCF7rbwVt4fvmoFxsTWbSrv0k3cH2gTuRqKw8f4yd62FZL2RRKj+YrJ3MMjBF
	R1VS34lTB9ZHfP3wacqA6c2GHUxbCTtNZhwRh2Awz7/q6jJq+xxfVYaWK2ImMtjSLo5J9U/FvVg
	de0nu/xHHub9RCQqKJFfv1Cf7LbyG8fMP/9AOaVNOWIqC3YHNhS0NPNVcS9tDsMTEKs+Kupbkm+
	e2s/SrW+5SXclGctOFW4p8A1hBrFvZa2xTcJtML+o8b5NTRkinYs1C9VasGdEBAXl8XVG+sPVrv
	wFcaCy5bnP9fQ=
X-Received: by 2002:a05:622a:34f:b0:55f:4ae0:e06d with SMTP id
 d75a77b69052e-56050a51608mr104998221cf.53.1797621528408; Fri, 18 Dec 2026
 11:18:48 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:47 -0800
In-Reply-To: <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:47 -0800
X-Gm-Features: Aa3M54oZWyxpDeyb4Q61oRxSR7ZVHB2wUEDVVoECuS3wtJWHzAAtUhf6kYA_0s4
Message-ID: <CAC0gqY41SBrzUXRsecdK90skeL2tj6ZnJ4XfEjHasF+tAmY0QQ@mail.gmail.com>
Subject: Re: [PATCH v8 39/42] drm/vkms: Allow to hot-add connectors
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

On Fri, Dec 18, 2026 at 19:28:28 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
> +		ret = drm_connector_dynamic_register(&connector->base);

There are several locking and lifecycle issues here:

1. Holding `mode_config.mutex` around `drm_connector_dynamic_register()`
   creates a 3-lock cycle with `connector->mutex` and sysfs/kernfs:
   `vkms_connector_hot_add()` takes `mode_config.mutex -> connector->mutex
   -> sysfs`, `drm_connector_unregister()` takes `connector->mutex ->
   kernfs_drain`, and DRM sysfs `modes_show()`/`status_store()` take
   `kernfs -> mode_config.mutex`. Since `drm_connector_dynamic_init()` does
   not expose the connector in `connector_list` or the mode-object IDR until
   `drm_connector_dynamic_register()`, dropping the `mode_config.mutex`
   guard around registration is safe and avoids the cycle.
2. `vkms_output_init()` holds `config->lock` while calling
   `vkms_connector_hot_add()`, which takes `mode_config.mutex`. That
   inverts the `mode_config.mutex -> config->lock` order taken in
   `detect()`, `get_modes()`, and `vkms_connector_hot_remove()`. Snapshot
   or collect dynamic connectors under `config->lock`, release it, and then
   call `vkms_connector_hot_add()`.
3. `vkms_connector_hot_remove()` does not call
   `drm_kms_helper_hotplug_event(dev)`. When a compositor holds an active
   atomic state referencing the connector, `drm_connector_put()` will not
   drop the refcount to 0, so `drm_connector_cleanup()` never emits a
   hotplug uevent and userspace never tears down the dead connector
   (compare `drm_dp_delayed_destroy_work()`). Also worth calling
   `drm_kms_helper_hotplug_event()` after `vkms_connector_hot_add()` so
   DRM clients like fbdev get notified.
4. `vkms_connector_dynamic_destroy()` frees `vkms_connector` without
   clearing `vkms_connector->cfg->connector = NULL`. Toggling device
   `enabled` 1 -> 0 -> 1 leaves a stale `cfg->connector` pointer (which
   becomes a UAF in patch 41's `vkms_connector_update_path_properties()`).
5. Per patch 38, please drop `vkms_connector_hot_attach_encoder()` and
   `vkms_connector_hot_detach_encoder()` (note also that the hunk in
   `vkms_configfs.c` here calls `hot_detach_encoder()` while holding
   `config->lock`, breaking bisection until patch 40).

Nit: lines 147-153 of `vkms_connector.c` in this diff accidentally
re-indent the `drm_connector_attach_colorspace_property()` error block.

Thanks,
Mark
