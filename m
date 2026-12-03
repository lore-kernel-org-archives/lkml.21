Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326610;
	b=CEjQWrex4iFgElymndXrprHPChL4lQB+tMrE2SCkQIL+Y+la9He643/rLsrHvQfJpVrJ
	 qE+NZTEzDX+Pmt2JDAGAvU0dXK5H84L8GgrJQK5U8b7QTsX1+4Zg5qMk37wOw9cetPa5J
	 xJDaFwMpbGqAVdXc9BpCfWH4S3pwntlwUQxsVKx8DsXwc1oGeMgAfoceCqA1glTeBxiaG
	 RYIzYOt4xYWmxjmyksGz+4u3NP4YrPB6M6T57q54HyCtfISJgcvTsMaXnUkI8RnoGyAk1
	 3++aHLQqUk2+rDM7spLb3y2cKAH2niuwRdlhe7qlVlL7yipHZ7IJmkEyqVO4xCXLOrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
	b=mdDbdofhVYOjbYinkThXG873sXNNIa8juunvM4MaDcqgh563/z2JpXqPit2jAEnSZLGM
	 afnc9uOwVpcd6YxmM8M0xF4WAxbePvzsyxXbGrRzAOgESyMoQ0/tpjgR55XLpjwW/iiUw
	 9xStgKEeUhH7yOLHLLv1QZQs+bSukuYG4IEMHUfOKCjjMdUsf9yqun2dVW2u3M5YK31wk
	 XTdCcVfFS8gV4Cz//FE/UQeq+SUQEvYXDqiaWIJwPGfuePrYv9hVgiQNWGQ8GI9p44pGY
	 M3Xn8vVPn1wI/vojhPOqIt0ufnzIDLnP2ipbCRQJ6F/7fZs+jBICBb9J7rXaamPdR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WbW2CdPW;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFADB606A69D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFADB606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WbW2CdPW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so845125e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326608; x=1796931408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
        b=WbW2CdPWpyMxQ8fCl5UBauQuwMCOF0oXHdRSuEWEkkobdKf0LQgK5f/IGxPiAUPTl7
         C7djk1eLYnPZN3IyuwgWV7ZDa51v8z00XH9rJsTMm2t2NHLrE5djzTZGo15r6PPgyULr
         /Sy/rDYdTd7StPCqgN5i6hrnR/R0aB7MIFYR3NdaWrxIotHF3FSa5+IEyoqtukfg+osT
         hOXJsQFA9E7RIxY7fZ/MnzTFXs3e0EiRsvLovFqtpfAbnSHhP7Kv5aC/Gg+ES8s+exaM
         jNX5Z54cPHqJDqRcxvayv4+hNx9KfoBkHr7Hdgrg88zV+AulqGK1JBBQEU0rJc6m7oGS
         b/Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326608; x=1796931408;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
        b=N2CIyOnV/aYSiO3keyzsklT1nr7TRoLaagTwLs0ZedpLPri/87DcOArydayUbdIFu2
         6OO6Me1KCkp9GwwAR6+GhtkZ6VtJJDm1kTE2njpZc/Wf/16niMPy3hzOur3yjlJZnYAr
         nBIoU8B1iGWxCgGojQHJaMjXSOAA8/NFBZceMPXQJVUolHCr4mQMpPGJ3VguBSiKzBq1
         h42zt6gJzz0sWMv1s+1aeOAkKT/ymhldPgQ0L7nJfWexZoXbGk+IY/g71SrRbyVRoSwG
         fz3pG2Z1A9e+ustMZ6P2wsIP8NB3Pun+8RTLmky8BPKTXAlM1u7pSghzoVYxKk3M+kBI
         h0sg==
X-Forwarded-Encrypted: i=1; AL+hErGsomqRrtl7gm92chS+fjo3PgoF2FaoIGl4hzLInehzdGelGivxLALD6kqjUDHXSh1EKfjtdZxjD2myo0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z95VM+wguDroJWrue93eCKpNhXFAgy3JSFu/90pePzv3WQjYMLc
	VkoiN+nsZh9SQx/wXBfpU7Ce6tqfSWWHKmF2M8Ih66hZRClk6vvhUW8RITZQXetBbcODBQY7RHQ
	Dq+NK
X-Gm-Gg: AZFdTZfucDYwKfM2dcjcnRpDoFTQU0wg2Mvr+mVwYMHBPptKI+VKgk3Fz9weZYofdjR
	MdRT8PfoJJVH9a6zyW+a9vcIZ4swGFZSSVPGcNtFf6xcqztFq1ta+SoQsaD7qtNFFz3nmtkQ30W
	bIaU8JuceRGBC/VBGwMe8kGh2YDgBYxAPW2g2FeCnc8RwbqHc0qz9toPZl9PSkWk5QudnBRgNEX
	wOycZUBZ/H9wSig0kALRzjps/8lm4rir08/fV2eltE+y6uS1VQLlU0/rSu6sKM4RZLe23y7wWVi
	EfZ01CIQtbcijX98skfk+OJdRtZFZ3jsscau4XC4/nf1OPXB3eOZQleQogLC5rXlBuJZuyQT3xA
	/An/gpLrN53qHKSANnHYSC4cw4cb7sQ2KEZPbn13qHgKby5lxSJe9V4wtOcNWN3DaQo+eCznKXA
	sruebXekU5/p4UH/I75k39GSU3gn3xpyAI09aJ1Q2PkCZzaexZe6udeXheUHTeMSSx6NstaHb9q
	XecmyJV8se3vnEgTnspaR3VDOlAa6MJKSlUkpml0nY+YdaXu6d8Cc4LZ6e+dAZDsZNLpQtOGw0V
	ZtjB+bC24HzWTprHiQvoCs8vJVZx6fzNcRjWo4NT2rNO99SBYw==
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr906558735e9.7.1796326608236;
        Thu, 03 Dec 2026 11:36:48 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: jesszhan0024@gmail.com, dianders@chromium.org, 
 Hsieh Hung-En <hungen3108@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 hoegeun.kwon@samsung.com, human.hwang@samsung.com, dh09.lee@samsung.com, 
 treding@nvidia.com, andrzej.hajda@intel.com, 
 dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201043357.2064027-1-hungen3108@gmail.com>
References: <20261201043357.2064027-1-hungen3108@gmail.com>
Subject: Re: [PATCH 0/2] drm/panel: samsung-s6e3ha2: Convert to
 mipi_dsi_*_multi()
Message-Id: <179632660754.1541542.14872427041065876162.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:47 +0100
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

On Tue, 01 Dec 2026 12:33:55 +0800, Hsieh Hung-En wrote:
> This series converts the Samsung S6E3HA2 MIPI-DSI panel driver to the
> mipi_dsi_*_multi() helpers and fixes an error-handling bug in
> s6e3ha2_disable() beforehand:
> 
> - Patch 1 fixes s6e3ha2_disable() so that DCS command failures are logged
>   and ignored rather than returning early and leaving panel->enabled set.
> - Patch 2 converts the driver to mipi_dsi_*_multi(), removing the custom
>   hidden-return macros and deprecated MIPI DSI helpers. Patch 2 is
>   intended to be a functional no-op apart from error logging; see the
>   patch notes for how the command sequences were verified.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1930cb5fcf6ae1de638e7132e6f61f69cc7c7ffd
[2/2] drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8eac55ec6eb82134bec6231d255d31b787b69c99

-- 
Neil

