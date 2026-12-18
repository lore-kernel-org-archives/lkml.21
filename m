Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621374;
	b=ABZxRSz+Yh1tO62qjNKdnlO7HaD5bLGOSh//RyxjyN6pD0s+y7K8zVtqCy2N5DRs4Sie
	 SM0/ZdYH933vbr6g7JAz5tABUJckrLEzY2ihsYKEPmGaXjWDBE/elGrtUkPuqqctb0Tnd
	 SsGz+bSqmFIXo9fv2hE4xP1/rfTQi8GdQelIi0mH1EorHACr004rTDGwd7z0TG8+ru4Lr
	 2ZGqVzDybr+oiNDQTIFGRReWioxyrri6vq8rF/agYiLrWnSghty8vQDubQPlHv59tPIJG
	 vPhRK1qJfwJE/xWO2ZqoVGJ/81vLM8EgFfjPxjzqteoo4eljzZDjk9TqQXUZFbP1JRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
	b=3MNbw3Kp+6Zh6hJ976BjHRv3pSZ6PBjfqudOt7OiKb8JoZb3c1pdY0yZockX1eBD2sj4
	 S68yEWBjLkJ5QeE2bzETr6Yl59bc6rSeB3eaDsfUTrehiO4M0g+dVPZ4V0J8aLtL+gmIO
	 9lyJdUDNzSkSU8xWYp0B14xgkNKxsfW7bpTzoDJDFVR5vCWjQWDQD5/EH2apVY90BgPWS
	 kP4tk7ctrndGZyiMI0hrD0YGZQtzxx4p6d+TT00nmlTklsnm4yKUnKu0sI6Ku2pkNTHia
	 QNIYyKUTn91vwABphYtBans0PF7lXaQ1z5YiUGEfSoB0gXEgSD7XyQ6NxMbJBSiAbPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IRqj8OuX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08819606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08819606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IRqj8OuX
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93a40a9a01aso125175485a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621373; cv=none;
        d=google.com; s=arc-20260327;
        b=EF/qIIzHwxIl7G9Rd7t8DIxe9klJIyr8WR0x0zUX6P6cGe0OSTFKhESVnNANjBISIr
         5fNY5PcKWXmt35Mli6yL0O66gCW2ZHyi0P4Jb6zom0uvL3ML2I9np1g6UtdDN4IFyGvB
         bbmrhHrEPztgst/d9nsu+3YvR97tKeCWu/4gyvCk/vrjmvMtWrQdpYuFyYEmRn2Ygqb6
         mVQddFO8PKo7yuEl12coOxnKQMejfCGG5qP3lcqEuSGe9GC6VcJy5LmCnwDGWad5kRCo
         qMFRoJf3psDjI2/NzaaYqa48OOGxuyCFzFQrzl8Qwz07QxYub3+YqkSr3ibhqrCnlkXf
         mxFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        fh=npnsCcD7xConbs+7yC9rwHjO+Op8b8UOLys7O1Mt6qI=;
        b=MENULXoRYUdQ6DCUQe7tfMtjDjbJSl2GzuTrTgRrYgmxFJv4zS4Nbchgfbo5Zf9/1w
         1W1WCudqontF4X1EiKSEGmVcrEaUji4ekI9/NL6vO1n1SOsSqKcedlU8+DV1g719FRhY
         mqU11yvAMmY1IjQ2ff/QWldzXBgZ4shGJqwLKgefBQN5c/hjDXEZe/a+c9yJ2XIB2xkb
         5wTHA6354QqXVv55L8iM6QRi+m7O8j1rcssCRQJQrsAo4zb0+KrgGUf4j6G6F0SfqvT9
         DrH9p5zdfTgGTEYCgp1729jvMgT+wdZfWwnPPB3LJgYKJj3qkt33pP0jyo6mMs8XIUje
         y+SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621373; x=1798226173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        b=IRqj8OuXt1uNVaq7oiAAERTiwJ9t1BBb59ZuNjfLmyZBHZav7hR67GeNnvu+bp2s93
         qxo4Ijc2xbmsiJwGffHcmOqf9tHmswHcsZ7oxOmuDomJqnf3BurgX8m0s0/m6n4gMSF6
         WvcQevbwloiQm2uRrZG8xke7qxQIWNnXgvedNyXAjNmRIlyL8eyt6jtGOAchVEpwbpEZ
         nQgwcbsfLqH2k6s0B4QfpoxVHlktNhRlmJbYGmt9N1b1KMn9v0+wKk91yyOUBmeJylfG
         tNA+qHgE58Ls6JrgzqmKugFy5jhZCuABEtzlEiE/I00YXm+oKDdbBdPDwmauQizFF9hI
         c5wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621373; x=1798226173;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        b=NoXrW++u8c79NdzQhShRGVLsJaSHd1AWlu8kyq0j/wzEiPmfTej7ndiy7Jh+zk3fAD
         Z2/1X4TXJUNbz8M4AJYkC7GJl2uvjUSP62IR35qvx11YDihtYqphu0F3MZUGczs8KcRU
         AeIPrzzJ6pD886osRghbR4JetSVJrjPgbRYuPMuk5pTrmYQvPGfFbrFGz+7ICY2QpYuV
         0Py56Uv2nDtE/yVVbsjh5EUNbU+MNy0XmrzRi4ahSygw3JtQBbayga1vLSVtWRkcJfnL
         PaytdvnmTUft3UrZuchlyvZGAcJ17KLwD0SmeN7g/E3b3QBGGKJ/bp2Jyk8UM0BR0vIf
         1o5w==
X-Forwarded-Encrypted: i=1; AL+hErE9ELSpFS1vDQoUNZYgAcIE5sC92+ws4VtFW4HhmHD76Dn8T0Y/b7Hyc/YZm2o9EfwvdyH7HWfXoV0G7sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwtPpKogVzbrNStmzFmRQ8EPZ3Ug8YZ00BEDdhChmXnQnfO1ZO
	xBEjvPGHg4IFCqkoxslwnJv5fSqpZSZ5+1VmlxzCzr0O2+KnSE/yOwwE27OgHv0FkNryJXblR10
	A7OuEeCPgT+BG6TEwKQJfblNQ97sr3eMQBMmPJajG
X-Gm-Gg: AZFdTZc3ABx7TdU75gr14bWOGzmsTXoVUADQDW4b/3N8N1h4WvP973jbAbTOe0vZE3k
	peVUrWRTFgTebEon0iMNWsj9E8LVLiy4Q62QbUq8TWsB22IMlJfrOrDy5Vygcq4pJnHGYPg96IF
	7fRCScAz/VDTnEmQJaQ3SBQMVksepZvUWt/Ed4CxEgxjM/pJnL3k099SFNEcfx9dRFNmvE7T+SK
	NUrZtmvOEJiBEkptqV9K9Nl/5BmHDsTL0HdYZ68RdY3M5f3kqx+8SSimboPW8wFQo6zf8O8iD7w
	k3dKODlSkGtHdeQlXhF8Ce2YiWFsGOSqEBBBga2VDTZsmKdKQWxsr2XEKTaWDza45wpYwNqjUNE
	JJKsfnYXJxsVSHcMD2pi9gvxMzXr5m9tn/m5lbTi9bf9HoAfNyNY4T4X1KTQdnqHEy3I2HwWINo
	IKT17y67CDpw==
X-Received: by 2002:a05:620a:280d:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-95159ba930emr191487185a.1.1797621372210; Fri, 18 Dec 2026
 11:16:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:11 -0800
X-Gm-Features: Aa3M54qtD-WBMmznXob5VvoJY7eXu0hsvxLr9Oi9fsceVqf6Cm4oT1H09TdFs0Q
Message-ID: <CAC0gqY7NbFqZG7UOCHagFASDE9uFafdGUay8h4D2sYTNK30XLQ@mail.gmail.com>
Subject: Re: [PATCH v8 09/42] drm/atomic-state-helper: Properly load default
 value for rotation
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

On Fri, Dec 18, 2026 at 19:27:58 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	plane_state->plane = plane;
>  	plane_state->rotation = DRM_MODE_ROTATE_0;
> +	if (plane->rotation_property &&
> +	    !drm_object_property_get_default_value(&plane->base,
> +						   plane->rotation_property,
> +						   &val))
> +		plane_state->rotation = val;

This matches how the other properties in
__drm_atomic_helper_plane_state_init() load their defaults.

However, drm_client_modeset_commit_atomic() in
drivers/gpu/drm/drm_client_modeset.c still sets
`plane_state->rotation = DRM_MODE_ROTATE_0;` unconditionally. Because
vkms_drv.c calls drm_client_setup(), a primary plane configured to only
support 90 and 180 degrees will still get forced back to ROTATE_0 during
fbdev/client modeset.

Could we update drm_client_modeset_commit_atomic() to fall back to the
property's default value as well?

Thanks,
Mark
