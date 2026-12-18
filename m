Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621537;
	b=Rv8hg/piNx77Jd10WQwdXK1kXnA3C7QvzBCtgH+7/UNdfnepI/71PtSS++NdzYlULonT
	 fuuG5lHgjAMpqu12pyVs2YDX4KIF9UYVlg7fQA67C4UMpMZgIhd9SkGG3xDQAfJI9dXWe
	 G8Wo3+Sg3PnluwasrNtJ7o2BV9wOtv9V8hAGG2slDoWlklVJg5gfshA0sSxYPiDMEEfFo
	 q3K0xcx5MGOvY6QjQPZHnj7zGoA+pSu34Q8I7FNNPSKXdmw95fgUl84adpXjsNCqWhij5
	 QtmZIVYdSJF1gyBTmGw/23wnse2a2lPfsmFjkWT2ELdQkzYH5k9kyiiwhV83RkAu0Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
	b=OjZ+3TumJIwJwt5Ze9Kd8av8Ua+xlPxbFi+cVm9UcqkIse0XP0lcHOZKQ7MfONTPvfzf
	 YmLLab8445HgmfJpaiLoPvzByBfC0Ovm9CJuVGLm1CiwkwrY1leHupN2uXP1bKov54qkx
	 aHydJnDecKeKF6F3/UXALFmTfPy02Nav9zQQSbwyO/oGEFRNITVlMKDYO3u/6Wm+P4tuP
	 yTdzaGw+21qu6saxGN6Yr62f69h1kWSE8m+1GNSVkJGqDo6TXp0Pwt91ktQSpInkLDlO+
	 4HkY/B4h/PQ/4RnEIfwNKjbMaCzMHJHDEGvHrtN/CZYa8AlHrYWYO++NutVzA+FF8pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hMzAEmd4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDC2606A688
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDC2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hMzAEmd4
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fc7e8596fso27164191cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621536; cv=none;
        d=google.com; s=arc-20260327;
        b=spVKn3v/SikTW1CKws8zF4fywqLDTSuY18MAkei3f1jOJZEx2P6jEMoFUmA5cUfP3t
         IdwSyih2PoX5LFB6y4nzH9qBnO0e5RVw1bZnrIsFGg+kXRFzbybTdqtMkOww9dwfjVzV
         KW9ZYZ5do5lJxma/P6pymVzpWrbEiQ9QbgM8aofcA8CcSTyDw9mgvmNqn2YM0HnFkFjn
         SdMXNC5qS2xkY2newukhTS1iF2z6zPk3Tl1YvOynX4nmINUaTrTclwX/3rO0pRKUPaWk
         /OabScCSBty2ACOVpx0kn/oz3AUTr929R8Q3jbmo6epcnpxg971ZZ1T9SyVwSxnFirlB
         62mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        fh=P7Zy8wYBeLVqsRABmIrmRhopzR1UWHe8K71Z+AMEOVY=;
        b=mi+7qp2uPEGPf16Fc/rILfG5C1i3lrfcZ3QmTmETpXkISW6s/hcyc7Sad6vzYG6EjT
         IYNoBYY2p5Q+IyZINpjkV41ALNHukMF6PbGjotVP/U95+l2xIv/GeLTG4lmwB011s8i7
         u6S8JiyvQPBDuwxrZ6n498JnlvosHB+31VdXvK1QmqniwQQZwTDs6rVuG3MjgzdhbrHd
         IyKEGBbO4WIgB73xDnWZ/74Dw2E6JSdXe2H/MAitY7IJrycIAlSuWK4ukHkii1uUvxBU
         YhjbDWrLvk+HveelpZDxL45oWBzqHK+BBX77EKv05lR4Ljs0l5VrVSsHNYfh5ndcgC43
         /AAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621536; x=1798226336; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        b=hMzAEmd4MG3GK2nVyYBrRzzHJD1zznXW799+GU51D/T0bIK/Ljq7q9Mu+53lDlo3+q
         mI3vvCcJn6nEAEOnsd8BXQrIfkBbjIpfQ93KyHQ2VYsgHj6lRajafac2wb07SaIQV9ff
         dzUOUZd2guioueDGe9lTcnsNfGOkDUxjTTeBuCq7do5PNe2d0q2/D+yarZWt0yPjhzFW
         yZqgKuzOjFb306bBqmdojDEw8rRLwmvNLaOmO3TJfXWXffAveVb7WEeiELrs4ly7ckoy
         DnwQ3tAqGeZb0C69pN+q+sBOC4CRQbBWdL5qKFXmPg6pPdX3k4LBXFz78qegsXpbHmzn
         6wYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621536; x=1798226336;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        b=AOlbMvoebpQhsIz3yUnlkSFc3/l/qidpt8fUGtAecR3KTJnvEpYmBRPzJpErxcUqfH
         edgN5xGdUPXa3r+6DRPZedlxGsz0tMKqJ+I70IetX4dz/CRqIEh2tJHVm2qryTwhrFzI
         ONeLHFmPQts2AUjheaUSyGpejAu5EayIrrWaZhDmqMjBALA/d3f5PGLRJETTVJ1uJw5e
         xn7KhxgM9T3t4AFOfj1e1JijDBTbya1sjye9nkYW7xL1x5UkebezT7U8pR54qHO5blKz
         9ddGjH4KEqJBunWOIkRblHFx7NF4rMfiedz4w4TljjjhPmFQcO5Gfp0Ofnk5AL3VVN9r
         Y6DA==
X-Forwarded-Encrypted: i=1; AL+hErH19Pd9uiMTHqMk3KgjLeCGSxElh8X1Khptpsz2zTVgLDuymlPl3q8c/IN7G9wM5jVM/uKoNcjrTQx3sXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ8q85pgRYy70iclfN3ypTd7yTHBHioOA0cORa4lK44Ptx2ANd
	Ca76+WlZXYu026/ie8HndjV7lyMg7KQVSx7pSCUhfgJUAKfh+9ld+kuNsbLdUQ90+fvQ5JuZ5JB
	m+26+r7Oo10t68EfOCiigCkemirfmudBGaEBn+a1v
X-Gm-Gg: AZFdTZfupS2dkXhvOOJSstMvchbucUY+WDQXGOsnck4RxNZPxb+lULI1FpLekGPE22j
	RH5vYj1EUTjUZAm15U0rzdnD9XyEPXxDTcAKikqF1dZKjzxeSP803LvHxwYewgsI5ljPvR3236U
	beqVOivt6izNx94r7JQZAHiHoGfGAv9T6U78DtWe88QI4wqRPjUSTuW/pAQjAPqNNLCDvTeBZgV
	gHBY1F93gtZHH5HBziK85X7YMitNnthiUAw/C8iDDmjK1a3DYAX97q5BqEiVbpJarWsZ7P9w/q5
	NCrxTsXNd7frJqi47kYaeZqzlVIxPGRfKuAbJNZGpmJsGF3KAtB3QYGioSiBW4fDDla76Ai4cyf
	59Jd7mGm/BadMkfYZIzn7u8gBqgJDmPxUC0kcKwwwnSs8VCp1dxQC832stCW+gXCHyC00HGZp9S
	LJeZEAsVK8UA==
X-Received: by 2002:ac8:5c8f:0:b0:55d:30e6:8d8e with SMTP id
 d75a77b69052e-56050b36620mr107540091cf.62.1797621535025; Fri, 18 Dec 2026
 11:18:55 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:54 -0800
In-Reply-To: <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:54 -0800
X-Gm-Features: Aa3M54roQLS5nVMuChopT2bwuMwH4GlKqazdzA0Kf82TEV1sQEZNjNcCE5JPSGo
Message-ID: <CAC0gqY6a6kJHaLjE6b=78j6gpvzLJv-aED1YT3=C5k2-TYd2Yw@mail.gmail.com>
Subject: Re: [PATCH v8 41/42] drm/vkms: Add connector parent configuration in vkms_config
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

On Fri, Dec 18, 2026 at 19:28:30 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +					scoped_guard(mutex, &dev->mode_config.mutex)
> +						ret = drm_connector_attach_encoder(
> +							&connector_cfg->connector->base,
> +							possible_encoder->encoder);

1. Even before the device is registered, lockdep tracks lock-class order
   globally: taking `dev->mode_config.mutex` here inside `config->lock`
   registers `config->lock -> mode_config.mutex`, and `drm_client_setup()`
   immediately probes fbdev taking `mode_config.mutex -> config->lock`, so
   `modprobe vkms` will trip lockdep's circular locking detector. Dropping
   `mode_config.mutex` here during pre-registration `vkms_output_init()`
   (just as before) avoids that edge.

>  	ret = drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
>  				       connector);
> +	if (ret) {
> +		/* The release action was not registered: drop the kref here */
> +		connector->cfg = NULL;
> +		vkms_config_connector_put(connector_cfg);
>  		return ERR_PTR(ret);
> +	}

2. When `drmm_add_action_or_reset()` fails, it runs
   `vkms_connector_static_cfg_release()` right away. That callback takes
   `config->lock` (which `vkms_output_init()` already holds, causing a
   self-deadlock) and drops `connector->cfg`'s kref, so the `if (ret)`
   branch also puts `connector_cfg` a second time.
3. Also in `vkms_connector_static_cfg_release()`, unconditionally setting
   `connector->cfg->connector = NULL` can clobber a newer device's
   `connector_cfg->connector` if an old `/dev/dri/cardN` fd stayed open
   across a `1 -> 0 -> 1` toggle and closes later (silently breaking MST
   `PATH` for children of that static root). Checking `if
   (connector->cfg->connector == connector)` and clearing all
   `connector_cfg->connector` pointers in `__vkms_destroy()` fixes both
   (or under the snapshot model, `cfg->connector` goes away).
4. `vkms_output.c` checks raw `connector_cfg->enabled` for static
   connectors while `valid_connector_parents()` checks `(!dynamic ||
   enabled)`; if a static root had `enabled=0`, its MST children pass
   validation with an unset `PATH`.
5. `valid_connector_parents()` allows nesting deeper than 16 connectors,
   then `vkms_connector_build_path_property()` stops at `port_ids[16]`,
   logs `"possible loop"`, and leaves `PATH` empty; enforce the same depth
   cap in `valid_connector_parents()`.

Minor cleanups:
- Check `connector_cfg->config != parent->config` in
  `vkms_config_connector_attach_parent()`.
- In `vkms_config_connector_release()`, drop `parent` before dropping
  `connector_cfg->config`.
- Include `port_id` and `parent` in `vkms_config_show()`.
- Use `%u` instead of `%d` for `root_connector->base.base.id` (`u32`), and
  check the return value of `drm_connector_set_path_property()`.

Thanks,
Mark
