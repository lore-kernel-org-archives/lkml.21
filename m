Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244821;
	b=GCGC1o4S5ft0BnPa63/A6j8QeTJcHlwnISx9PA7mgyyIpND1cvxyk+FurASlacdg3HAK
	 Yq9+e5IqxqX6mHMSOgz6KkVVVUN+ipTLrdR/m3sU9wLs6a69il0WHioVKzx8pVH6DJAhI
	 gexUv/3n0UYpE7ho53QrickahIYC1xwKbbIfcbj9PJHqi/XYYNYonlDBV3N6U4YnQggZC
	 MbFuBnJnsk5FyAYGoaj+59k7dulsz3ealfKOpBF8LDyBAXqcsd6kPOk9i8yQVtc7/oHQ6
	 RXihYX+Igs2/0aWCvAGruntFSFu2VbZaieu+qVM9xTOl3zcPLBMiDvbFFKcIy6weUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244821;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=IHE2hf806t/mJeQAgxh56rTVbVNrT5lUFEGOASsM+Ac=;
	b=BrHALs/y4UN5Ag4v3C+Md5MWyolkWML8UG/AyAx+PDhShWDlzZ0eZe2ivYy5UvmHiZGF
	 90B+g6wpEWGSjNB+NYthod5GMc2Le7YxbzNUmOO0L9Fh0N8T4r7HV7nM1+P1vTzkKKzdg
	 5b4t2gsYNcvz1WOtN1lfI7EfU8CCim8eDGGOa/IwVthJpsBPNR0oVNv2s3ITjwb6u30HA
	 km7iz5kvINdnHo4GHzmqHHprtmSVRuTqct6eXJRyxao5e6YrKdDjKr6zXs9YyoWDd35zM
	 wiIaSQBRLI+vt0OOUROk4SaYBPiDkOo4nQzgF044p7ZHO7+WuoWOonBl4W1glhnjzjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SVkDgPOj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MwIor3MZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9BE606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9BE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SVkDgPOj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MwIor3MZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797244819;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IHE2hf806t/mJeQAgxh56rTVbVNrT5lUFEGOASsM+Ac=;
	b=SVkDgPOjsSDe0nuDUAgf3LupDiU0Xe9+qK5q/QDKO7Ij0CtzoSO3Pgo+dDg0XNDtMScDEV
	+tTTTsT+AoT8w95STmXgdQ6uF4tKF3tAHLm2LwRha5Av1Zj1QCaTsC8GmSXVZJuFIN9pcj
	T+kFs0ve65sn/eJMF02ZIxWV/H7DgOs=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-207-_51kBbmbO6q4xXz37nU-uQ-1; Mon, 14 Dec 2026 10:40:17 +0000
X-MC-Unique: _51kBbmbO6q4xXz37nU-uQ-1
X-Mimecast-MFC-AGG-ID: _51kBbmbO6q4xXz37nU-uQ_1797244817
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-492b5408dedso1706552f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797244816; x=1797849616; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IHE2hf806t/mJeQAgxh56rTVbVNrT5lUFEGOASsM+Ac=;
        b=MwIor3MZDE7nSwxnrc+4DFrWHlnGvb8BvulcNUInTOIlRQx5AFHtTTl+QZVWpxpUVK
         v4Cc8vc5UKgkBi2ulgsJD/zVweQ/vkcShB5Sva1a/xjaA9fPTVfiXpP1JkSbe1OaHHfq
         B5oPFlOEAQX40vcat+SY3PjSF7I6rEvgdgfzTa6/tI6VN7UTZznhd4qfznf9ptlU/9VP
         VzbYPHfWnwdaJn1QFA5dCGGs0eidGogOsacM9HN5eSEL5ZvKXzGHRLyyIdFX8YU7eg3q
         hqDEuV65QhW7+sEbk1CzggFWmzsXkihrNMsIGjDyH43uXsEY3JjKWLJo582itK/boj/y
         TDmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244816; x=1797849616;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IHE2hf806t/mJeQAgxh56rTVbVNrT5lUFEGOASsM+Ac=;
        b=OIPUm8FXOAjNVd5pYWvUgPAd/uhjLnKx2oXojHZdryUhNCPXOBcY/4s1sKwpHpzBVs
         tDSaJsX8qWPBpMjsgmhFaHyna3EyColMpcvOOatgtDAGl1Stzu0Z6uLkg8HGzEPsNrtD
         fqtYq6/5ftMDyqynUrxZ7PAjw5oB8iqEQ6dzqIXcGgNA+7FHNQDiA+A0Ak4WrDG7nyGT
         Rc0TXVUxPqrhG0IySTW6tvBeaaQvGIvdbEoXLXU/AKcd+n2yKkzJ67NMx7fWwLymEgOF
         7JB0VXoZVFbWBUTVtkniqzTsyq8OQUahit17n7O32Wgv9nig8iiaMj0CK898t8ERI9Mm
         2Ebg==
X-Forwarded-Encrypted: i=1; AL+hErGiQINMdx2+67itaKaymrTTelCu0tj3R++gg3FL+GHdc6wY0/GxwDkB37xvg+U64MS2Sw62fnjBmIp4n9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eHOILtp0P3Xeru48q0ZEewS8qiZZGyE6q62ij4tNFxLk3iFU4
	0A9mkqWyUeeJYduj+txS2FyxT4wcTOSgKsT9/tEvREkPab/yJRJVg21H3vjwhP/o9Aw0BgESRPL
	j5fMCuyXbbLXgBUinBFurB67QuDhYI0cYl798eejJnJXg/J9wNwu9+5zYi+5BKEzpLA==
X-Gm-Gg: AZFdTZfPeSTuDY6ebH4qHPZletZ4zse/uMhMDZeVMqRdBaDVGAMUqURiIUzylfbcAuu
	43s4nmaHgYe3QOsGxnv7HHYme0erHUXisK1px0mxV1HIm4ZDf5ku8MCTGB0YoK0QYcjyUpo4XEt
	5Sya0FUbR/Zgc5Qvoes9y8NgTwkmGw7ifXUbQqErw6dnSfnF50YbiVT+FmXi0+jHNDmXCmtG6gd
	d0iggNw/ELRRikbXdHwRY9KmafX8wXX35g95JX04bw/hBkc+1g/OZr4dKJwhujLU/wLpe0n0Duz
	e3KHcsI14Rw8vtYTUeBBNBghjuR4QvfkW5GSMSw4jNNDGtmCAPKFeO2o7l/H7uhB9/BVAG4o/DS
	BIjoZxTvhPxA4T0VP/O07bUPLIir6seutUG+7krj9h1uYpNh6zi5LlxwP9ilfoJc2b21xeAmByT
	LLwBPmmKQSAHzvAbqYWJxg0rxLn5suYZ0XnfM6ndQ=
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc3689add8mr101708665e9.13.1797244816487;
        Mon, 14 Dec 2026 02:40:16 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc3689add8mr101708055e9.13.1797244815893;
        Mon, 14 Dec 2026 02:40:15 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ca77sm9169244f8f.34.2026.12.14.02.40.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:40:15 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Maxime Ripard <mripard@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, Haneen
 Mohammed <hamohammed.sa@gmail.com>, Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, Harry Wentland
 <harry.wentland@amd.com>, Jocelyn Falempe <jfalempe@redhat.com>, Jonas
 =?utf-8?Q?=C3=85dahl?= <jadahl@redhat.com>, Michel =?utf-8?Q?D=C3=A4nzer?=
 <mdaenzer@redhat.com>, Pekka
 Paalanen <pekka.paalanen@collabora.com>, Sebastian Wick
 <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, Victoria
 Brekenfeld <victoria@system76.com>, Xaver Hugl <xaver.hugl@kde.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Maxime
 Ripard <mripard@kernel.org>
Subject: Re: [PATCH v13 3/9] drm/atomic: Allow filling a commit with
 pristine object states
In-Reply-To: <20261203-drm-reset-state-flag-v13-3-b09f19f64e64@kernel.org>
References: <20261203-drm-reset-state-flag-v13-0-b09f19f64e64@kernel.org>
 <20261203-drm-reset-state-flag-v13-3-b09f19f64e64@kernel.org>
Date: Mon, 14 Dec 2026 11:40:14 +0100
Message-ID: <xlv133s0p2lt.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Maxime Ripard <mripard@kernel.org> writes:

> The upcoming DRM_MODE_ATOMIC_RESET flag will need to create an atomic
> commit that brings the entire device back to a pristine state, as if
> no configuration had ever been applied.
>
> Create drm_atomic_commit_fill_with_defaults() which iterates over all
> CRTCs, planes, connectors, and color operations in the device and
> inserts a fresh default state for each one into the commit. This uses
> the atomic_create_state() hooks rather than atomic_duplicate_state(),
> since atomic_create_state() provides exactly this pristine state on a
> per-object basis.
>
> A lessee only gets the objects of its lease reset, the other ones
> keeping their current state. Partial pipelines aren't supported
> though: detaching a plane or a connector from its CRTC, and disabling
> a CRTC driving them, both need the two sides in the commit, so a lease
> that splits a pipeline is rejected with -ENOENT. validate_lease() is
> expected to keep that from happening, since it requires a lease to
> hold at least a CRTC, a connector and a plane, but it only looks at
> the object types, not at what they are bound to.
>
> Part of the state the atomic helpers maintain is only recomputed when
> something changed, which a reset re-applying the same configuration
> doesn't trigger. The CRTC adjusted_mode and the connector best_encoder
> are therefore carried over like a duplicated state would, and the
> CRTCs ask for a zpos normalization.
>
> The color management changes are reported through color_mgmt_changed
> for the same reason: the userspace property handlers only set it when
> a property write changes the value stored in the new state, so neither
> restoring a default nor leaving a property untouched would, even
> though the reset clears whatever is currently programmed.
>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
