Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621322;
	b=oHebmxR3p0lkikJEnK7wYTmujWwBgOYWW25eMM+2sAXsVvdNSWJwQULsGvDgNKlKR4Xh
	 NWaCfDNYhrhIDrzDDhAo1Y/0/afJA6WBg6pBlkxZThnR0Q/His+gzhOsPB+M7B40ILcAx
	 eU4YihG392zkko7mttHGN58xGA3YF6lo1PGGmRrrCJhmTgmWYPbcMSRj8gSgV2EnFAKYv
	 hZxX9WTQT2nEOzUS3RsiW9vc40NurbxR/akMCahMTtPh+/5WotKImbViSiP3fcU1ohOpu
	 WMuK0uoZQT3Oltup6znlrkRt3bn1fmcx3cyCLH3g5N9LnVCXmjNZRlj18PcYYrgt4vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
	b=pSuuWnvBE1m9LIXDF7Akd4eo6R7xXJfr34t6kq9l06v06yVWkZ3sBePkQETW6Os5W0bN
	 6KL1/iANK7J/+JTix4OTOxZxybrOm7p9kEcn9Dr4+HZ7T9e+e9IObmcF/UWAUnv1l2sVB
	 ywkHBYzf4EIGk4hn7GB+hGc7qafqIyTsKNm6Mw4Id1X2IBANpP+0hDWDsh6cmG9uWNqXW
	 x0wPAHjVcacpYWMLkrKVBIXOd3ot4Qm1TlXW1oipMUH4swdM4YFFr2DlATVbyjxE0LeOx
	 q6ZC1D7DOuWDxIYZY+d6kIVmMPo1ZfAvn/kSQNDCCmbomemrkZWYr8u4SchOP4Zl26g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ks07hWZT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79E7606A689
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79E7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ks07hWZT
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eba406428so25692881cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621321; cv=none;
        d=google.com; s=arc-20260327;
        b=Auv5HpxmLXtf/Fbt0qwY6ySy0GEtkCy2XG46eMJkQIlIYSQh4odiU8NVUf2/n0zxi9
         uV2DtC+zjr1dOlTn+2TyCJdL2PaRLrHehWtILoAZYuUXL1bNISf5cXUugYjfWXm3AIKp
         dBhXoz9rkI9apKdU6kFMaa8VepG/MlaNaHZCTWeKNA0sOz6JVRDchk1DTXPDtKC9DVlq
         QaoQDUoYjiHypYELeY12XFJM8AA0niEGkNY7Gu0Twg0td+CTgIKaDWeeBRM1l34k/FFD
         cuP8RSR5XS+R4W6x+56BuOjugd4Uuy00oEj0HX2YWAsua+SjktfDyA92ZfRRfXoNvXvW
         Tfcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        fh=Ak+JkPi27StsDjavkbIfZvQ+Nj4nm3I3cj9m7xYhzK4=;
        b=mxBZ2rpJ6uvX8vNIQKNs6UVlNOjB8kcp8UcDginHcyFeLDRTOHRhREcSbEQNnkDIcB
         epMiVENSpfeAn9+QKe8Qc+Sw0R34lx/IsCBHEqYZTxcebcVmxEErOvlCC9NDS8yQ+jMf
         9HnskfzvyLl2p95wsj/QpjGbyicy+/4+cEnAhaK04XrtUSCuDaPHIZUYsCZW2Ejqx3mo
         idVJhARAfDj6qcgU3i5TfAMi7qDojagFnCX7Hsq9c8KnloItU8K0L5ELNbU9DBy2z40M
         2WT5MbVgXV0hdfVYkMH+suexfvkZFn2e417kdS5xtCBuWXyhmyFhFmYj3Y/ognZTqphB
         NnNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621321; x=1798226121; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        b=Ks07hWZTDiFGEJh8BBfMDNgtyvRhOg0v7vbzAoFT+2XWkzLZ6X0OJKJbm6yuN/XPd4
         ucDKwCdOx8E/cBFIzl6KlSMT3OUAZ831U27qiA/HegXRV9gqlAvW5Oy+sidkHd13RFfH
         PGP1BbwVZJotrXa5uKNWbdZRd3ACaLreYs5l5JvfXpkYTv0rhXdvuiwakVKh6LeOEucz
         RLACoX6P6Fwg7GMQP+quz4h8RJUXT6cnYU3JosuogEBnhJ/7LnUJSA/FRhyZJEMiniMR
         qAvtYvPZo4faaG3IRoSXVXpE1yKDaU+Z0cwidqgImeKMjpJiDlC5EyKVWx8ittG48cgC
         2ZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621321; x=1798226121;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        b=xK1lgnLK7YTabGPTaoedAKmPEhauyN5i2rtm+6iiKK+qGjlp7Rr7mzVH9c7a8QS82x
         ZG6iXWMZtUkSqTu8nJ/8UffnoShEprvfQ8UYy5dw9xRMwN2HKUbdVfSeTWBedvR3aDYU
         gouUxw5f8ziN2iFYN21GAylxvwTNYxxT2OQtRgy/PQbYKeZMXX2QbrN7MVmUGwgj+4b+
         0+xVct03pMgkHh96S92+rj3lvzWBBvLFT9pl5hCmk97LxR9zDwLtUqiimDq7Z+HoMedg
         JhmpnJdQy3PMwF3wFpz+ZKQtB3orPB7cLmuttNcimeisi2xj+K/GnuoCuSZXycTKT+/q
         jmgQ==
X-Forwarded-Encrypted: i=1; AL+hErGR0ZNZZ3sQNBmvRrTTFtsuBQotYXVGsYtE61OIByR0IKW2db/UHlHADgGVoUWDy2ukO8ouQBhQ1FKA1+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uESSe1NjerdtbvxqNSqYxcGRnJjqo4/m8U/F100wpHkA3SWXtOh
	bqxgjoUTqmB9vBD7il6fgGZN0WNpBzmtHlgUdAlN3QoSQJc1jaSHd5GACcsZaYHx0OrJ9p3zTZD
	10/2DOLS5UF4yYIgGI6icCM8WlpGEgtQGjU57l8Km
X-Gm-Gg: AZFdTZcBk2JkKkGnbhaVV3nBq+tVMYZFCrStYtO4JSF/uuc2WInn8D/x/m3gU/4Gkrn
	ACG6b2BtUkGu/G/I322R9xAbj447vJLgLrKN/hflxMMoDeTYcrd8zqp7MDTtlYKuW2Jn8hk7thk
	a2/k5CkxM5F0hMYGPze2qRpUiKRtXHuJnfxOz8/QBxnHAq2FLvdbfBNWDrXhzzTsLg/6T9G8Fn6
	Fiooy8ACuHszM32OVWh+wHrW/9fFqPjZE93a55aLlyHAcTUQzu7j87KJStxBuNiY00Jc43Do6qC
	f3qc5XYLdfa7xyotMTiWIGeoV9GdHULtWXF78ByAZnC46/adbLm/uQnlw6bvN+E1P293DfB+2eO
	9Husxjzc75Ovd+sS3PfEsPc0mwRd2TT6H6W+KjGEPpKkVRnJGRQ8jCXI921OobvdDzniXiByfIo
	1YdjMLqBoxhg0fNlfzaFaAu3aBwG2Ovy8=
X-Received: by 2002:ac8:5dd4:0:b0:560:4203:6aba with SMTP id
 d75a77b69052e-56050addb3amr110851271cf.51.1797621318054; Fri, 18 Dec 2026
 11:15:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:17 -0800
X-Gm-Features: Aa3M54r0HMyuWZLGf_FHlWyBABgJvpnhEIrQCrvB3rBuLZMNEIwLg_FcBmKYlIg
Message-ID: <CAC0gqY6epT3MCQLB4TupoBJ5biPqbPnxgAmNFTiGQDHQjpJo1w@mail.gmail.com>
Subject: Re: [PATCH v8 02/42] drm/vkms: Add dev_lock to protect
 creation/deletion of vkms devices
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

On Fri, Dec 18, 2026 at 19:27:51 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: edec45ca409ae0ee990ad7e7fa2537597642c6e2 ("drm/vkms: Protect configurations lists under RCU")

This Fixes tag points to patch 03 (a later unmerged commit in this series)
and sits after Signed-off-by. Please drop it or merge any needed fix into
patch 03 directly.

> +			dev->enabled = enabled;
> +		}
> +
> +		if (enabled) {
> +			ret = vkms_create_locked(dev->config);

Because device_enabled_store() sets dev->enabled = true and drops
config->lock before calling vkms_create_locked(), any attribute store that
still only takes config->lock (like connector_status_store() between here
and patch 40) can observe dev->enabled == true while config->dev is still
NULL and pass NULL to vkms_trigger_connector_hotplug().

As noted on the cover letter, moving to a snapshot-at-enable design avoids
needing dev_lock and the early dev->enabled flip altogether.

Thanks,
Mark
