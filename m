Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823435;
	b=e+/9GVHH1sf9Suov5eeCwvZHcDTmd/HsHAvxMlbNB8WNCMR6MPQlJm+q/8WEbpZrAmC+
	 1nV0H4U2LgVGJJI3pptmyXUucY3hVih2i1V41KLCbFFHGdOy9ELlCuLxDZgnz3X34VzZ9
	 2Vx0T3osecHVmAaIa7iWR0XLcAnDjSnygFyzYyvHPZ8G3HWc6cO2wt8cEUwteniSVH6hk
	 2UuAA/w8fPGwogper3tYFXaua1Qsa2RxtMaRpf5CnrVuuF+Yq+ItzsO8p+x8pnFvSI1Ze
	 M9u6f+gDrGc0boFrZc2x4kMiZ72gpqqckXHh7JOfA0M+HtmjvNPpgnc5Zcm/pE9NmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=GWGThoe2ROuLxLxbS8nmDv1r71BOo0WhYXujZzZx96A=;
	b=IAFtp1Ff1zLEwqLyKLbunIlD3M0O1tVLHwQHx/vsmLOA1+7TnR76forHwJDdLZ+uFjtJ
	 xJUdSOb52eUlNIA/61R8AzEYlZnrMNlMSuP7APuVMRjS2Ph+XGGTg5MlUH73bszoR/9Xk
	 D0l5AViZuMTWYjv0PiTqiQR9OHfqm9fDH+B64g15qouLKTkOv9uZgGVWGRQZooLuniSod
	 aIIRWpumKZKFZNLpfWt7XKBSGgC/k4zn0ottKjWdS3pLajkRypyohJ0WMAe+iLrWfIhoa
	 XXDvhL5wyoiNePOe0Tqirud8rrNdR6nH8T2zdYhDzlSIpZL5jCFgcSkhgCX/dDjJlww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUtgVGzx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98221606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98221606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUtgVGzx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so809757f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823434; x=1797428234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GWGThoe2ROuLxLxbS8nmDv1r71BOo0WhYXujZzZx96A=;
        b=tUtgVGzxAKPmFczozMkkaYEVAsUaW5QG2+skTyhvGNIsXZfY9ytZp0LLY+TAr0wD0t
         pIfi6a5WK2XDSqEG31sK4dVpIXx5bAK5eELj4E8PSQeEEdIHx6MyCtdkXEB/MNzxTyRl
         GpdD8DKxkttaUXBXGUhm5qlKn5vg8qV6KPO4Ifi4qlzbOgy9pEfMa/khf5l9061Tm+1U
         PmjWNW2h4tYIaz28lLLeVicQvz4nNN1A57e8w3BLj8MXQKD0lH02uaQv/2shST1Cq3la
         9UOhGkMwNm4RzJPsKLeLtc4pmQActxG/QSxIH5jMY8SzGXy/9yXWrRANoIzBMRjMdgG2
         pxdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823434; x=1797428234;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GWGThoe2ROuLxLxbS8nmDv1r71BOo0WhYXujZzZx96A=;
        b=jNwnvyANdY3GZKRuDL7dN8ZV7W4Z0eKM2qvAzmOYUYy/lPRswLLiiVLxZwU91E//SE
         g0g4nsvpMrKDe8DVIXCgJsmU/EZxLCorNZWYPhZMyisPPGuO4SAIMYPYRyKsgXmBJeAk
         xmBAmnw4ofyrWfm/DLYxBYogGqwvAPJLOyzcj5f6bLcrlV75bnP43Cc8V4mhbA1TlkDn
         Jq74aseo6vGjZHuQrxy4pHDCS2rssOTVDdpzx64XOk+NL5McA5ff8Y/ZDuZNgD6yuUqM
         LuAW2bhcDNP7fmmxTdViCHxHOKSopZ9YO9RHQi5qa6iaQZlr9YDCh7C50IQHTvmrLIW5
         fuqQ==
X-Forwarded-Encrypted: i=1; AL+hErGDDTEv9D1iTzcbxh7nFFAVvkIB8o3b7n/aPB0MY+IsQPyTR9y9w1gsE30jCHk/lODvRjXp86iI/+O+39E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpHDHoGBNozfx8Ktm+N/gThV/wVkebPaM9oCHEtN/vjbbdrxGD
	dcRrcmyFAZ3hJaE7cG2KwjSIFfscjcWUTZ1cmwnUxJyMbpVowQnnwWMi
X-Gm-Gg: AZFdTZftdbzghsd7MqWlvQmlquM0p2+IO+e2ys328MfXV4kRivhqgz9gTGo6ADCM74g
	IA5s9JsBCGNNCL+tXJmZDJ6G47p400Dx/24J346sHKK/4r3B9jLkVMhHhEYUFBpTGcHcaUo+Pom
	Z1G/L4NcqRUnsKQlUcKpH1c6dKIgtwEaZ/WGPo02YFSGEGn/vLW8fImt3lOn6dfvR5n4Yrc0yNN
	TsnXxDfDiD3G4BUsZISSBpqsqNMV+l//39XFcRaOWy9W0E/k1/GBc4Yvgy+4rohldjV7jdosuf0
	EhkewSWjxHO6boL/XwNQrsWaaRQSW8Cbk0r0rZjF1xFJYhfjrW2/6b88T6znAywd6ouieUQEzQt
	RhpIQoJQXydBeRwxlJgQQRJb4Cf/ENMNOBMr1eg+NcdFbdUZjo024f/s2ZkzJJm7H/8zhZycGo5
	5fzGrkQdOmBr0ZYbUbf/nrYJYUN8I0Svs5ObHoFOzaFGyy8FrUvy4PARkHMhBnQtld5FliXoq1Y
	AAOGwEOUQoMpX1msUZ08P1UAxmUESr4eIExxlWCOqtxZIPtwA0ne1o4xHMBHXAT2eB1ZLFlPeff
	DbvFfw2N8PldlzX/LR+aCEnZthBt5z0=
X-Received: by 2002:a05:6000:1cf:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4e04d345afcmr3835617f8f.54.1796823433585;
        Wed, 09 Dec 2026 05:37:13 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm6372336f8f.48.2026.12.09.05.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:37:13 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Harry Wentland <harry.wentland@amd.com>,
	=?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
Date: Wed,  9 Dec 2026 14:37:05 +0100
Message-ID: <axlY3HIZC25cC6ii@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179682289807.2752957.14542667601623158033.b4-ty@b4>
References: <20261209090712.478143-1-oaroraetimis@gmail.com> <179682289807.2752957.14542667601623158033.b4-ty@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 02:28:18PM +0100, Louis Chauvet wrote:
> 
> On Wed, 09 Dec 2026 10:07:11 +0100, Oarora Etimis wrote:
> > drm_vblank_init() registers its drmm release before vkms_modeset_init()
> > allocates the CRTCs, so the CRTCs are freed before the vblank timer is
> > canceled. An in-flight commit can re-enable a CRTC after
> > drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
> > then runs on freed memory at the final drm_dev_put().
> > 
> > Call drm_vblank_init() after vkms_modeset_init().
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/1] drm/vkms: init vblank after modeset
>       commit: 45fbe4a3df446c5beebba91b5c4cd2c377e8c7ed
> 
> Best regards,
> -- 
> Louis Chauvet <louis.chauvet@bootlin.com>
>
Dear Louis 

Sorry,please hold off on applying this one i found problem, and I'm working on a v2 ring now

I will send it soon

Thank you,
Oarora
