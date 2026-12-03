Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326612;
	b=LflFJbXRna9ZqqeVAmygHjhwUV2FFXmhxSIlSP3uJc+a1EnlKNthHBbrFtsw5Xo0meUE
	 yHrE5X5xmLjb5wFq6pa43k9Do8iGY9FP31uS25bAsd2p0GxFk9nHdQrfeHtN7FT89uwym
	 qVIuFbl57heYl0jEMutSGlzj6mMMi/XD3zBCRJ8ZdFJiohNbWmH0byd2lmTEZrY61UQf/
	 VeCv4pddSNH+61fRHfcRi3ETxOANy+mq430L7Z/Rwk23373j2EjuJfJEot8F4aR5XG5Ll
	 7U12G+poDSRLAofmrKkHvCm90sJ+r7vTvv9WnjgCGu34ZhosR/mWx+KReeNLnEcWRyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
	b=0uq0K9B65G4FnnUPrkgMKbIevDrRbZkIcMV26EwqaCgAhjlcfRow9A4AvyJY/cy0RqyO
	 AnkfBlo7Jd99eo7GHRUyy1buFHoyyDEQ/opX+vtdDOxuHZ/mEjwy5lMTD4DTT01l+gQo5
	 02m1zjWSZIpBft2V8rQ3ifq0SRoldPbwJZcXHCapMpfEHUlVzaO1wM+8Lbb7pj+SS/9s8
	 7W9hEWkWBT/mbG2ZUOlS9PfiiiSuaYIZZ1aqeVwmxC7O81uSrLi9K3+vlQXz3JAQ2UpTd
	 yfbLM9zvfnQAn2zgFtV8AgEUoPih7oGtIE9ZMnonehYo9UlDWzYsgNOPyUt/b6vn3AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=exTprx2Q;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8028D60A2625
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8028D60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=exTprx2Q
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4aa5833c263so159525f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326611; x=1796931411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
        b=exTprx2Q11LK7GGlTZ7O+rYSPgmbhFKxxiEHbQYmlfmHTPJhTi8nQ1h/LYnLH6/aG3
         +dO0KF2Y7nzgGJMlAUSvN0wPrA9pyKoI3FPooui9Mr6aLNioK/X+kE141wkeLh6CX2eZ
         AMVxlYTvfjnr8HQMI9a+16TQZ+Sb9+dgNfnyHa9DEfquHQbANlCR3oFOmWkgRYeq8rAg
         Sm6wfOy0YZTXNGvqogeBPNUomozI1eX+pqj4zy/OJFFczRl9oYkux/DDj2VlpHG528Aa
         gC4NQMTjg06oEpVupA9pO3HXM6Bc0MEQT+T10W/aImk1ahe5L33McWvWymDUcyLrOvCH
         5BPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326611; x=1796931411;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
        b=oMficPeaFvSEc0Yl7KzNiZi5Fay3feUtYvrloabwnXLyOy6J1jjPqbRqWxV47aXSns
         Sry1DRsMz8DyOPzCiVp/qV6YzeRhpKxbQ0uT47l6VcnmqNZjA4HIv4Po2bnr6bGDUv1t
         i5XhfUTMkaPKE7ZF3o4KTxIoO0FiWV5ptdqNQPsPDdg+BM2ecQ9SCT/ihgmamvrWHl/Q
         UZPMijj1xB7/QG9nZbIqpotzRhPj+M9SYuMfDaY97RH8iIKzc0haqq2yQ7XqGkm7380t
         UnyGyA4/Qp0yJo+k1iGPWtu2GEGL5C61aq8VcZ/SG3AmD+LcNhtgQxq3utt/h9N9cVWn
         fUPg==
X-Forwarded-Encrypted: i=1; AL+hErGTKnr3nS0IWClLGL5OW7JyKcUkJYlPb0DyyVeFKOS8kM9eEP/XpZ0kihJoGkR2nDvUs9rv4KCm1ZU7uO8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aH/qxGa0S/a61Dg7sAVPfgFmtHFNNyVgMcm6KQmkHzy1IBmaX
	8lwpkdobZoKaPuEBydAnRLsIgCVVjJAhcGP477WvpSGdKiLhlGVG3EevrVRFJwDIt+Baqbmam0u
	JYMa+
X-Gm-Gg: AZFdTZc1PUGI4GKcevIKDqn9+cAv56rVKuvgmbicMKR8uYtRgE5jwE5Xv+Qt6rNRUOO
	MGD7jASGJzKPO78a/FlLjnUT3//LXN/u87TsgfA7M04chpMIpRBPzgUgYaDU/+XIHvzpW6WafEn
	qrBqLcsZRkPkmiAyDe3w7jNe6+zjWEgvUuGrgf0Ng2IdCwnHtgTFtPNbwdTg3AT2LKJiFqYtGoX
	/P0w4kVuvlzY/cTLBQorx23hjQXlOClLUsQgyinvkhoRtJJ8EGUCM+d0uZoWB3GgY14zt/IHrEN
	yUhQsIAoGpqEYUS2IlPeXvUiqKl8d6c1pLpUaTjYOXDHGrFgqm6VvRtl5zEQ5W7ztEUEzyw+06J
	HOYMRRjW9MY/PAMY4tJT9KUEixxrgGiNydXEcyC1iKEZ/HVPNtobDyuYTRZmLPFWc4GZbTc1CpC
	7oUtOOUMHER22/ztjx8eXIfJz/BanVyGCd3mAzFNkRSHaAJFFuMb2xoQMiwqzmanUoN14J2yfEr
	U+mWrt6uf2eYHFkuX/Mlnt5cWivjc3efyzfCMQ8gNX9Tb1JJshY/D9yUyxHg/Y7rt0kuuWl1crh
	lTorP6koFwKO3Yr2uITp/DsbfOO3ojK1fgm1jzDGctr4N6KaYA==
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr919847495e9.3.1796326610851;
        Thu, 03 Dec 2026 11:36:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
References: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
Subject: Re: [PATCH v4 0/2] Add support for the BOE ILI97680A AMOLED panel
 of the Motorola Signature
Message-Id: <179632660999.1541542.11754613581696231926.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:49 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 23 Nov 2026 00:38:33 +0530, Venkat Yadlapati wrote:
> The Motorola Signature uses a 1264x2780 BOE AMOLED panel driven by an
> Ilitek ILI97680A. It is a MIPI DSI command mode panel with DSC 1.2
> compression on four lanes. This series adds the devicetree binding and a
> driver for it.
> 
> Two things are specific to this panel. The DSC picture parameter set is
> written to a vendor register on command page 7 instead of being sent as a
> standard PPS packet, and the brightness range is 0 to 16180 over DCS.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/2] dt-bindings: display: panel: Add Ilitek ILI97680A
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/188876601fd211ea57c8507634410bdfaec7cb0d
[2/2] drm/panel: Add Ilitek ILI97680A DSC command mode panel driver
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a5646fb87c1c70c9da9f2f173029d5b6cd4773cf

-- 
Neil

