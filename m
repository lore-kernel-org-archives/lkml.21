Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795914867;
	b=1+Fov4uMiPorhLeZ2mnrAbACrt4ZJdF34boSG0TOQ8SJOugy0nyntv8edJd5+76KdIvK
	 KiAMsIYz7CIe2wbQrGX9WYOsktx+ZKNrZHUOXwjpRQ8m/5WkBOgvgV02qR4ZTHy76/qK4
	 4aEncayZtvARjGb3Me4zl4kwJfzscn8gcrx9mMXEdB+Vi8t/Mc/PuYboUV0mqJcb+Qh7B
	 V2EySDMrmqEAsYmL6VPzgf7OFcPfjGapmfurKReGnemdptDS4l8z9DwZTpSnf11Myjt7U
	 1+lwBBNFmWs86lH7DRSScOJ6BrzWUW1pShYefZlkIdcU7C6u6azdjvxyTuVJ9pxjVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795914867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
	b=Yodqh/V04Ls0u2ybGYAXqJccLf9C3ivFLZiCxqY8+NFqooq3LwYYwEsJbCtcC8eRzPUh
	 rE5bil6ciXKuyIx3YFMfyUOLVwHk6NvWH91DCgGH/Ivh6jqXoHHmIXUX1jmwRQrt4SG56
	 IutW3Jv1aU6aHeYoqP+a2chL49NVbiG5Rw9878S4bmGnj9x3ZvqZbQk8YQK+MdXBQqYaZ
	 mxyoa/QS4NLiidq0mqMF3IRJEGmoVx9/Wy4Q9RfyfJrAxPi86VIN543ZHuX6VijD1GmUs
	 HerQTf3n7fX8SJlgZi3WccGnGzvszOR5atpJeTKyZsCQTUEVXtZZDDByU9c/lpoaQsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmwGZCw4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E640606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E640606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmwGZCw4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b467581b98so87640045e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795914866; x=1796519666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
        b=pmwGZCw4KnqMryFZ6lR9fagY7l3fET5PmArl5uOMap1lUxAUj0n9pVRMTlO9PFwuZq
         yff5sDCydswRuxxyBfR9kyWIHeABNsDW/XUNO2SOPrl0sPzzSeDwh8H5e194Q0Jtl7wi
         yMwdF6YMd4kttSbbCN5w8kPYS+SH+Ryoh72ry65+92rpez8nopOopmAEvWOtXo4Va37/
         7v7w5az3cXd+O2fNMwyIP0nCn1pbPs3v1E7dcux9AEdwmBpEBPuYalajPHJ1hozolZN1
         w6ytGiGCpxlEPazvufSAewWUqvtU5LvxVyKetTAlwI1MMv+3IgFfITGVmjBxJuZJ2jtD
         puVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795914866; x=1796519666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaoipX89hVoB/h8jH7GmWq4A4TV+4eK9hUQuNQb01nY=;
        b=DvHWmGMH6FKZngRSqjb1YI7gBo2qflDT9K0jDM5v3F9uQVKG/BsCAPtIGDJeZrwp7b
         fwCduAWYuwgEfYLpsNWz7E1Gn6qQKw5hY4RX2nwbD7c1u2QXtGbz6XkLSQFv/BE1q1z+
         GPFtFBJgOGmmEXOEw5Lk0bvkRCQxY/W/f3zktHqCVQNfaJjv1U6CtqVbc+073uREj6kK
         8V85WD88VTHKQHLVyPiSb6ssgN71d83+Rs3DrEiK70zRhDk8DMpgPAf0vTBvK/gkc9Pg
         73kOttOTiCQgN9JCaKEulSnjEhGZsHFWiLvu6/H9ijnyDIfZxlrM1MwL+X/v8ZseloLr
         oCvw==
X-Forwarded-Encrypted: i=1; AL+hErFLtggKkkYor67Ay+xD0jcPyKoFm4v+nab0k4haqg28mlS4xCz50973JKA/SmqDr3ZpwSnbkyWNGcNGBFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/60YG74Xg3ivwWO5UksH9ciaG2Pyhbd5JCmAsPMdleTFzWzaXh
	xEn3q81OYinZlCJzRYdkaxXVgLbVK6nLJcJ9MBFSAz3HfJcZ0BH63mht
X-Gm-Gg: AZFdTZdhEe/6l+WYimr2mYyYpqb7JOaT9XPoKZ+japgJV8rIPBtyBw1oTWuOqrjzQJy
	728CRF+K6YTUunSF6uYn0c3/CKjpFKE+l1k/VSBG7gW9/daiENKAsuOBEhIVYnUKMblNIZTg1/w
	f26Sz1uP9sdJ8LTzAyti7juZvbvqVctfiJBNIP4Y310EgKHshZEsNH3CHbRCmUxisWOzdbd74dR
	dwbQxZh39qJZ67CA8knijtT++Y3jj8ll/tS4IbqktuPXhnkUr71Chf/uzeHoF+l/voEXeePBc5+
	5nF7L7g/RhUlOE9weXytDyqmgF4ACXAGk3LTpuyH3PEqLH64HmT9saZBECpchoZLNo72xDRIb02
	61+TfI0o/Q11thm4tJL6pb092TYvghy/rrRjmwiXRtPn1R1GapT6Yub0TYVqxOIekrPPtPKFxhw
	oxYLZeXZIDgjURiOt0ol4jte8X/VEPrz46vvz/VJJBjssAbQ/pC3w5uAP/MtMDAmlFcpsx7re0J
	aW1yAFnnBow8kvBiJ28aS2iKAscf6ToygSIi0N5n//OGhbdswnd+Me6egt0LV68DE/Si1Fqmhpv
	eiwy8SEyydtrRVlkS73abuS21Tu7B+onzgtF+50uC28EClTOvVBZcUlHoYarScqKSFrXv5IEANI
	=
X-Received: by 2002:a05:600c:670b:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bb88922df3mr554005625e9.12.1795914865840;
        Sat, 28 Nov 2026 17:14:25 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm477160375e9.3.2026.11.28.17.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:14:24 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: Re: [PATCH] drm/msm/dsi: skip dsi_wait4video_eng_busy() when BLOCK_DMA_WITHIN_FRAME is set
Date: Sun, 29 Nov 2026 04:14:22 +0300
Message-ID: <20261129011422.1009919-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-239188@kernel.org>
References: <20261129000502.983904-1-vlwwwwww@gmail.com> <sashiko-outbox-239188@kernel.org>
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

Thanks for the review. Indeed, BLOCK_DMA_WITHIN_FRAME arbitrates
command-mode MDP vs DMA rather than video-mode BLLP, so gating the
video-mode wait on it is wrong and skipping dsi_wait4video_eng_busy()
unconditionally would risk triggering DMA near the end of BLLP on
other video-mode panels (and dsi_ctrl_config() was renamed to
dsi_ctrl_enable()).

Please drop this patch.
