Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621435;
	b=fPTUY/fJH3p/VfhDJwuT4PqjA9UaejuHLHKKXNzJVgoabppomZ9GBm3oNtAAXeqB4lD2
	 KnES3AbsIjdeY2+Io06I3MlCHR1QTs3VSGfcLDPgiJzKymV7RNMTK4kGjib/vGoyn88SX
	 i9161nTE2weIfG82VfBEYSE6DW0S+igmM2ICc+IlkDRDAx3tRkd9y3tSKnTfT7MMltRoG
	 sTHD2ApMgBaMxOTLdvGSUeyXYqZKD2EQ8MvcMa2mJgsaqKF0A6/qEIX2MlXFcr3dCFZgC
	 M0Ejut4w7jPOmaz1RYmCdh5kdrwc/ZXlD/idiy8Zcur8cozDlBKULBQxwOlEOqe4bjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
	b=NcjfZ4poGcscweVUDBUc2dyvKapsvBG34ojLuSL8oJlLy3wy23ZByFV5qSyn1OpNv55P
	 qPVVeq9cJw6qr57LC35E/g1q5drtcMYbAAUsfZEGpMaoqg/zEDXvHlwssalpHRtQyH5LM
	 66/a8hh+vMs2gJUV4sjPEhbB3R7/KBrcdHH0XpejWUNAYTA/yfiiSqZA4BVuK6kZiGHiy
	 W/HiWebqp9altEHK+QZLC4InjTb9oj0RTepMQ4ConKCIcCQa/MFGigOtfUb0MGVBp2DgL
	 PB9w0R1xm14ggI9zxzWwLyQEckQbhnd9JF2Z26riiVerk+8DHcs6EBrIT8grr2JJsVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1rYLTrQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B068D606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B068D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1rYLTrQ
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5365f9a04c5so27038321cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621434; cv=none;
        d=google.com; s=arc-20260327;
        b=WhgucnvtQHxQ7RbUUhT3aeazpPLBkLJl1/lCXBFR6SYix8m1iRYa3V5pNyGEZ4v5gr
         +gik4u4yjHjRKMVrp0EE6KLclR4KNFv4Zg5AE02Nel6zjwn2W2lfZ9I4m4gKF/5ewF3i
         G5MMkDOkGhNAagSQyNhUvVWOi0Vyi8JaA1sUD3MpghnNsG9vbYnoXRbElD7eo/qz35No
         ciQPfF9x0ICEbtuOaO6gnsFWIHjuEBR48wtriqKeoCWUx9UY3SMdhfD2WWTuazqm68PK
         vaJvmAdmq36RSpSOwnUdn/VcVmh65OoUaweBoT+MS9FDse+Zaj7PGl8UWHCph77aOe+H
         XEkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        fh=jIHYyKSGnhu3iTKUKm/IgNFlsH7h7p1Yiod9z5yaI0w=;
        b=D/IOB69U/YCsyfYGJ9Ikd2DGQulmx2T08ZvGPOCeWTmwTgErVL5dAL9My4yNP3+893
         iHHDtQrbYATBAKfT02lRGxGikM/K8rgOrwfjD4fzWu9SqDq9XMu3gpSbFd2swQsj8HG6
         /f1Cau3nf0NFLN1CBndO1fP/ccu2nOfc4QVB+pidm2A6DB+Ka5hMf4cJx4BLOTxMLsMv
         2RNIFViXrrRJGqQXN77wGL+Uy7LOJ+aeTuHdJul0GVwgVvOnAhUtHQltit22+9X9qbyg
         TloGMyJAUPJFpiDoo2rfdspj/SptBF9RMhnTXh8wAaDhOD02mSl4Q/u0nw6iqxjYGFuD
         CUYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621434; x=1798226234; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        b=j1rYLTrQASR68tH8rR6dOaGnKq72ljF/z5VQwfKmKrohich8i+ADK+cf5I3ZDxKSqd
         RqWeXszfYl8khdYEVdAAg3uDiLpfb0vreJdydpbL+Ae4cTBgULWRRO1XOpw/lnlGQWwI
         bBUbckvPuuXhJSt4cf+9jJ4RXJ75Z8dJ+8rKm0455Jdd/YXX0oG54rHMSWDXYhSBAxnZ
         840QaU+FpfLQcb+MBt/XpYtP3kxTxW9x6N2Cvs6qNTVvtJGYRbMDVpT54pOqe3O4MrIc
         H9cqOs8k7SDA6/HxwohxKc2w1xmk2Y71kTIMkOc/ZmL/QYcY+duuKT8uSv1bZ6Mx/l1C
         7aLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621434; x=1798226234;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        b=hRQEewVe6tnd+FK8HBgxnr7VZVoqh3/n3C+lcCHqy8zD8L/d2AdBSYS79zGN2dmdTu
         sjtw146oPn5EMZuNkH1nrLVYnrH4zcXDKdLE2kWxAgkYdIJ2KJSkQGLuKZDH/XJuTD+I
         LzCBqYlrkC7YN4lIqsO67mTCKqmmoA+8mkEKi8HyYsiB/WptP9IKvoWwLykXwlw9EZ8n
         vvqA58doMxNUnQAWc/giD41ZB2U+bGoOZeqe1JAOCbZWFLoA9M8Uga9e+X4HjS8HQin7
         aPA3cOV67OpzHiVI3O5+fMeJ0jJxAdilPdXR4a2N1eKlTGj3spuVjJ7rotqAVWGdFoyI
         umIg==
X-Forwarded-Encrypted: i=1; AL+hErGO3o1Y16qWLUQnyWMi32171zzqLFgsqDCkxNZxblb34R6E3etY7XgiQ6ovbIq9wU5t7maMAvWLBpiy6ac=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSzRMYUUlZWlHeAIB4i7BCtyGZhbZsF6Wf22Hy3UdE1L6sBO48
	heydV5elCn57Q6gjF+u/+7ofWtUmH16vURpq13iHu7VQduALNvSN7Jc6rGnR28eb4/N9fY3/M5g
	N3tF508XEfPd7JfQ+52gAVLeMaDv6Gr7nVRm005Oo
X-Gm-Gg: AZFdTZdUvycuWJJGSzY0l/zw+0OIbVpSFGqaHiqpx9F/ydZnd62LMNtRav2GUaAYnPM
	yPFLW0m7HH/H2CW7bujG6SVlR8KVvSPrzvLbapMD4tqpeTIhqD8CjSMWE3lFoNuOoYYugxXvnkQ
	f0XZOHiiHrX2DS0GaPUxUeVXbHwpBBcs21JtqkvTRDojAy8wp5mzkEjho+GE63YaSfZr3CLn9rc
	ZvXWft6XJTqznHF0YcBJYh+OGK4uuAWpmWBSjm6xnUd+SAZsrYbvtO03VduC/HN8f7YepcYNnpC
	1AzkbgTvcSRaQs05k0ZL8aKD+FJ6Ki5mj+z3ijmrm0Co7Koawmrbfw1t9/3Zq0oe+XwNhhKpegN
	l8uz9WA90mh2S0HAERrUQ1GcZVweIha/ZhPKImJrXTMDduyMeQVFFpt/+X7sdc6WQf09/kkkLB0
	cY/Sg2KK3xfXHK6bX0LLqZlTgyEz7FHaE=
X-Received: by 2002:ac8:5e0d:0:b0:560:52f3:4896 with SMTP id
 d75a77b69052e-56052f362a9mr105899581cf.18.1797621432621; Fri, 18 Dec 2026
 11:17:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:11 -0800
X-Gm-Features: Aa3M54rJEtOxIORyELmpfY8SqH-C-cRbSkeI_4ZF9M14r4zukzxQcJYQW_bv62A
Message-ID: <CAC0gqY6bKx1cKgLnsAi70yi-uAaPZFvMook-wSoW=3G4na8qvQ@mail.gmail.com>
Subject: Re: [PATCH v8 21/42] drm/vkms: Introduce config for plane color range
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

On Fri, Dec 18, 2026 at 19:28:10 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +bool vkms_config_valid_plane_color_range(const struct vkms_config *config,
> +					 const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if (vkms_config_plane_get_supported_color_ranges(plane_cfg)) {
> +		if ((BIT(vkms_config_plane_get_default_color_range(plane_cfg)) &
> +		     vkms_config_plane_get_supported_color_ranges(plane_cfg)) !=
> +		    BIT(vkms_config_plane_get_default_color_range(plane_cfg))) {

Same validation and error-handling points as on patch 19: reject unknown
upper bits and check `default_color_range < DRM_COLOR_RANGE_MAX` before
`BIT(...)`, and check the return value of drm_plane_create_color_properties()
in vkms_plane_init().

Also, could we assert the default color range values in
vkms_config_test_default_config() alongside color encoding and rotation?

Nit: the four new getters/setters in vkms_config.h are missing kerneldoc
comments.

Thanks,
Mark
