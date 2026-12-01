Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133383;
	b=JhZYm4OWoWV034H0ko8CWd+LZOaSS/Uqe7G7uOWxhk/obo1wYbjiZnWXjBFKYgEr7+ns
	 JghAxbOYtfbU9KRB0HiA+AUsNfCnWMAhF+alNf7kwnsrWc+RYggLhkZV8J/V52gQrho2w
	 FwGuK5QWTT/mrAW8yRBkfFd2iVMUUR2X9bkMYeqXa8r2Uw44+CMd3Q57zLrpeiQu7Z8/q
	 B2o4yzgByKtwoMCnd7RGAWi+GTKgpgy+TYNNX1U+LK2jKDNTD6JU1iJF7PMEPckB2N4pR
	 r02VtfyPimUtDm1NowNXILrhsexP9BIJd3yEGVHMCAexw9sWoeM/qZ5fKy3CDwHTTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133383;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=QetXP2Odrb/1RvzE5d0fPHVCWlEm827ABUoqaXz0MHs=;
	b=vgTQ53jAXaCBJl7jXbQKvbyfr7GPLTcNADFLPyeQemlMlMu5iojsUBzbf3o4Im9CfR/P
	 hnT7NmGFsEUsKdGkI86uY4ljr+HGHr6/HcopSH9GsVtLwYrBSelAgfwHZkE1meaiRc4NO
	 91Uh+EmKqQAKpaBSqWBpgGpcHF4pz2KdoC0Ys5cCmx0DpqvGEZdeDYZcTx6+foULPvn1X
	 DQmD298hs3oS8T8VcTZLCKbhnd/TPAGL/tSsTi6tDbuLDoABrUtXizzpbOZzWVeNJvX5W
	 ekB6wwh8c0wtxr02ca9ulacY5Vg+3D2/34xP/js/ZYdUXCrtzL03ODRggMARsMa62tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gOe4jTf1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SN5gH1ga;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7787A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7787A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gOe4jTf1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SN5gH1ga
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796133381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QetXP2Odrb/1RvzE5d0fPHVCWlEm827ABUoqaXz0MHs=;
	b=gOe4jTf1E9YwsilcX43VX+BE5GlAwW50vR2x0Olo9a5KFv78IgQe+LTaKleV3oFQb+x21M
	aX/ZC/ZBYanfIj0eON3iPBBbKjnjKanT9uVpLDnmsC/zx332UuF4JgawS1BaQhQm23uj0p
	LKCj2NOkBSdUpsivzBAorzjqGEKWvA0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-542-zt7tv0QAOgOaU93LGVhLpg-1; Tue, 1 Dec 2026 13:56:18 +0000
X-MC-Unique: zt7tv0QAOgOaU93LGVhLpg-1
X-Mimecast-MFC-AGG-ID: zt7tv0QAOgOaU93LGVhLpg_1796133378
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4aa0500c979so7321677f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796133377; x=1796738177; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QetXP2Odrb/1RvzE5d0fPHVCWlEm827ABUoqaXz0MHs=;
        b=SN5gH1gaLHHQQ5ZWExlJc/Fe/YR/CN4tPFvVe/5PE/n8PQpaBQXnhXOCgwo99U+Jz7
         3I/rbIDbsGDWQWzEVUbuv4BsKKB1v8v2AWoKZKE5bKhSfWTAChvAp0f2yPmDXrh8I1om
         A3Wu+qT124/fLx1hlUNhfVRVm1+AAkNP79pEDTndG23uMMNSdrle9sNLrevUlSAMWKUD
         /UZqSqFG1bDto8PGubVjKKNvYA34lxqKqyyW2WQ+yUOLHi5lSB9UYe2DtmDqv3sHXu5K
         1wbEb955tBAtNfmELcSufj70eF6/fmGcOyjymeea8wTwzhft6zIvjmKIJZeuDIy1p1bx
         KBbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133377; x=1796738177;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QetXP2Odrb/1RvzE5d0fPHVCWlEm827ABUoqaXz0MHs=;
        b=ojRMVA4ziEpPJLuHxyDs7zHQw8whNMHbAESUPUaVgkptXJMlys/Q9KxHgmVpgr+WVM
         2eXXeUi1wrb+QBStYL6QXngu9vC5ZjRrT1YNztxMrn0qqwx4PlVeNAswjG5o7u4ZgyZY
         URQXPJZSBpvZgt5hqW2lEj8L5mBYgMGULQ9IufR7lPxJQ4GAf9V9Oc73g6ciTA6F0AA7
         WKa14RH+79NFQJphyMRIKaVwJ7bcZJB5bZw43FH7yCcLW+dSkp1USLFfbRhYAZ1Cov5Q
         uKShQWr4WPM1YZagOKMEDqtYyeWa8EZtS6A3YEhCzDstflj/fsSu3ZouPsspow6CePiq
         dVMA==
X-Forwarded-Encrypted: i=1; AL+hErHXh2cF5dr0c4vXVOmOR5uAE6G9NI4lHUDbXUMKoaPjMPwfhA8CWfpZrNTuxNtrK6pq6CnSxVfgyvSgGuE=@vger.kernel.org
X-Gm-Message-State: APuU4Z86ZUoLTQkB8KPfff9y3MKmg7E4wyihlA/Ju0l4cW4sodx2a5Lk
	y7Eqr9o9V3uL+UF9mMEKdGHwFZjv8BuhEVtfUhOwDHVuvBCmZMMSEt54EjX63lA4dgbvTIWqVlU
	CC3zKmBEHQhmtmI1f7lUSbtRC2tzR1dKmvrxp9qYrN4D47Yx2QHZC2hbHc2TqW92YBA==
X-Gm-Gg: AZFdTZdgvT6LxYgms5gY5mMeUWB6BDLq2KetOM+7KQbLK7y3+a8InFOfzxfEvmdwOAw
	RgPFkRrB0QNKibzYSm7l298B0ouX6ajg63JJU0/qIxzLgnSD1u3TskflqT4QVkQN3yW1rLC1+bm
	4HVKYoLTeOTuSEF+mBOWfAIozvwk9Dq2laRpMS7ZgsOCMBStBJxfvGfHsMns4cpe2OVdW4StkVq
	rENtth3KeQY2EFLWB2RuDdf0nAwk5KrCgMir2DMs2bvMGrnSWk8EfPTb8IG37czEZrC0pz4USlA
	b5/X21cy4A0r0JeHK0AOQnxgRjnns8keAMEbiXf1h74n1n4jNwnWg96aWuGA9VLpZqL29zTiAm2
	H/doXp0jcQyEliU37AQGiSioCn8zyN1Q6nxgdjAILWvl6cJr/05XKm9I9dPbkOkrFXV7LeGpct+
	c2wvxNyrR/DdRZ/OnAk6m+dDhqjweqPU1mS6MBSNc=
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4abb47b0f64mr86267333f8f.37.1796133377431;
        Tue, 01 Dec 2026 05:56:17 -0800 (PST)
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4abb47b0f64mr86267229f8f.37.1796133376747;
        Tue, 01 Dec 2026 05:56:16 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm70153353f8f.37.2026.12.01.05.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:56:16 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 2/5] drm/verisilicon: fix DC8200 primary plane
 disable clearing FB_EN
In-Reply-To: <20261118153448.375639-3-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-3-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 14:56:15 +0100
Message-ID: <xlv1zeupp0jk.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> From: Joey Lu <a0987203069@gmail.com>
>
> vs_primary_plane_atomic_disable() calls regmap_set_bits() on
> VSDC_FB_CONFIG_EX_FB_EN instead of regmap_clear_bits(), so disabling
> the primary plane on DC8200-family hardware actually leaves the
> framebuffer enable bit instead of clearing it.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Signed-off-by: Joey Lu <a0987203069@gmail.com>
> [Icenowy: rebased and reworked the commit message]
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  drivers/gpu/drm/verisilicon/vs_primary_plane.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/verisilicon/vs_primary_plane.c b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
> index 95f4a06039e76..c12fe54096c33 100644
> --- a/drivers/gpu/drm/verisilicon/vs_primary_plane.c
> +++ b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
> @@ -89,8 +89,8 @@ static void vs_primary_plane_atomic_disable(struct drm_plane *plane,
>  	unsigned int output = vcrtc->id;
>  	struct vs_dc *dc = vcrtc->dc;
>  
> -	regmap_set_bits(dc->regs, VSDC_FB_CONFIG_EX(output),
> -			VSDC_FB_CONFIG_EX_FB_EN);
> +	regmap_clear_bits(dc->regs, VSDC_FB_CONFIG_EX(output),
> +			  VSDC_FB_CONFIG_EX_FB_EN);

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
