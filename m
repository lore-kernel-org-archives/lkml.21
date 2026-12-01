Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123098;
	b=URD4MDXzGFtnsB7B95JUZnWg4tihffpOFLcnjbmCjr+q/v1QmLqGUvLipM41LS2Ge8mA
	 f0BwW/RW4ZRuxxUbL2inYadqTJxShEF3hKJ7bRhdZMlU1jxBUldCX7gs5tys5DIXpmOwQ
	 MgZH0o3zEfz76dyqYKfm/28Azlsmm8wPxv4tz1P/87BAd1r73t7Z8fCNy5mmFVMk3n6aT
	 mO2L2F5nyyi4redq71SRHTdjZMFo1KBlpXycXoBQaiWOMwc44FsmIviy4HP//S/R79V7j
	 P6n1SFlGSOpYMsC9cbMNaWlU6M/P9285hd1mxQyJKahD2nwojuvcyLLbIjhg22lLWbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tNzP2Cbz4pA3Ba7D8KwRcPS2uw0/kyffMbbVrdzRO2c=;
	b=uGoew+ioqvkJm0DLdQogBKoTGKrxI1fCprin4vICgxpXs4II19MdcY1coAWP2wYCcO3n
	 de36AkiGclivMyZkDVihXpXM8bLZZtxSUzML0+wOydWCnxQFWCkh7NtP47ozml+uijm3O
	 giQ7vTeN9j6el00wrwwpD1M3ejIHrNqAtRkD4CCNB+ALEpkjNh9WM1KaqzgqZ9z+13FQT
	 wsfWLxHaOjZ7LwedEAPE+kYHR7GrilFk9O5PHIwRWFTGr0D5frvsLwZLdPP+v3vMK4Dac
	 QhXWaeYDTg0/DDpnMlqQVOHQf04fzYY+ZQd7+mvwodPzf0irmU75NzbUd7Knafw4m3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qB66laHD;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874D8606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874D8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qB66laHD
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04bea9a93so101407145ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123098; x=1796727898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tNzP2Cbz4pA3Ba7D8KwRcPS2uw0/kyffMbbVrdzRO2c=;
        b=qB66laHDqkv2TbhL/ZICdSmwKOhB+Rw7ijt8tbkmlKNnf3oXJXueLayebLQCPCJNvy
         kG7lXZ6/oDltPJwfemcRlmHrmkO04RAoVOn4lqhaYarEPofu3a4NIHUrJHV2OMMRATUX
         b/AQaBVqia1u3c/ufHdPwlGqiDzOeTLWm3T4MRBYfNncwgn1yOIqH5Fbl6LnYoCxeW6X
         boUY4fhBGugIss62ycTqOU/+826f1II9pm00TO1hAqFodTAZ+u69ejWp/wCc3wUIrXoh
         T2GMWyoHl4p39msNvotBfYT/LxSCROJQrVoD6+L/wWT8CroctkNFGxDvGuFMfp/DDhd8
         WC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123098; x=1796727898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNzP2Cbz4pA3Ba7D8KwRcPS2uw0/kyffMbbVrdzRO2c=;
        b=EibLOQkK54dKvD4weMwccu3dMy3cK4PEMKTC5L6mdJUS5JX6EvznnwjHDNfpcG+TiB
         9xp5bPAA7KHvEs2Kwt/RaNmKDc6nNS2Ki0kEC6uddu0m4WccGM4PoV7xBuF+6sejNGWZ
         3YJux/9fZHreGkjyWAXNgudHBnN6ho7vTA72+XPkLrd3qlxQu8lu1uMZcRluMUEPtSP6
         i4PLiwgxnfbr3tm5p/yuA7JfXXvJzcfNZNfwIz8++k2MhB3BM2HuDKAs7ceOhlmHLYcJ
         TbTeaYdt1kysJe8BqrSYvQD8v5RK3VofBc/v3Hxym0eHOMdJMvWaqZPNXhyHrrL+RaJ7
         Hn1A==
X-Forwarded-Encrypted: i=1; AL+hErEOYP0aP9y31YMz3vy4QjDhDoAAWKOJobub+gHjAeqcTe+yMQp34SpqLPw6vd692YNiJ2k5AS9nv6BUCB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wMU/Qbac9twJOspXwsS9QZiZnxloaKlImOqx+2k1Yswr5ShdN
	qTNDkV4kwAWMz78salVTgg1/mev258Buk/XZcvaOgv06dapJ6yy6fItH
X-Gm-Gg: AZFdTZe/VFx+xupqFCV/y8907fkZRsMJlAuKBnjyQCS4uh1gsarGsvZKUFDVD7hMWKD
	XSNPMutc5n8Hl9GBhHb6eP8clK2Ukzzzimyu85FtunsA0vc33BKY54lCY3r4HiXLtpF42grTROQ
	m0kRtDti/ukNESX/T3KyNS2NvG42GGnpDgRQCddOfg/yaaouX8i49GoGL2KUPZWvbKDqFKaYgu6
	Bm0lbZIfRc9SWlEozxYtGOrJyvr3/7MiG9WJnf4OfBLb7+5lfM32kO4twgpwSfIazcZ0UYYnobd
	geWcmx3Yyf/CzCAfgPpewaXYUhWFc1WPqTanzSgOBMW5Nyoe9+YjmLLmnMIC2BBJMzmWpBG+TyQ
	/9o+S3YjQRUN6+4JaiDW5hR2LYpv1+4d6bHzj8/ooBs1aXKvJTZ8WNSxhIi8n9PYEOBMxRAaWNH
	EmQPKFJlumKa4fy4vQU6iDtBgk7q+aQbqyreiAHmzB78nAEEv+coIEc2Lc8IXnF9B7FOq2VRJd1
	1E5crYajZm8ycnUwNnNuwJJ3fo42IZxn+uOm4S8qXzuLoCy0WAU77tMFQYTr++WM4SjFnrDd65G
	u/SnZ8bpxGbBplFPT305giMN5XhgOrWm2ijpHKXmeOJ6rbI3CqXKG4EvY33RYidscVpI9b1TDBy
	Roi+OIxodtLHNysufTt6L37CSXWgJ
X-Received: by 2002:a17:902:e847:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f03f1cf5d7mr387205125ad.17.1796123097510;
        Tue, 01 Dec 2026 03:04:57 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm123705455ad.31.2026.12.01.03.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:04:57 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Melissa Wen <melissa.srw@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/client: limit cloned connectors per CRTC in drm_client_pick_crtcs()
Date: Tue,  1 Dec 2026 19:04:53 +0800
Message-ID: <20261201110454.893486-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261201053831.878886-1-rongh7426@gmail.com>
References: <20261201053831.878886-1-rongh7426@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

As Sashiko noted, the fixed limit of eight cloned connectors and the
warning came in with d81294afeecd; before that each CRTC's connector
array was sized by the max_conn_count the driver passed in. So this
should carry:

Fixes: d81294afeecd ("drm/fb-helper: Remove drm_fb_helper_crtc")
