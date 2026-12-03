Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326611;
	b=e2z+8uI0PjD/SRjNqscj07PmXV0rxbjhyVwzQcWzZbNsUKmX8YZJ4eI+gSpPnV38TI+e
	 FI2hyDNVevRH4GM4T4Zt76LImRC4ceZuABA8uo5GzeoZw9wAIW82JgdTbBsC/SRzRlhfD
	 Jss2y3HqZZ4O+c54wbKt2t1t0vKEaWyk+4iTW7nXXaBOWyazwyUAfneCxHb1mUzmFZ4MS
	 0F1K26spKfrhFz7S+/U/CpQwND+aaJuAAFVpirl7B2lYDxXdS51YGaUwipNAMPxWqcoXQ
	 TojigZzOKFSvRkGmU2mKKsLm6F4YHatlwBHH5oNpPQRl0zQv6pEiocRAtHzv6LT0VDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=e6q/wZsW15JiMSY5LsHwC7Eyk5wcqer6J61V1gNUJG8=;
	b=HgB02JsyN3YytachnUC5tOTD+CvFAN03eF9/Q/yzQ4XPFmoP6+jnabs2vxYsHUxCIlXe
	 8/IYPHXkYeupUhDh5Jz7m93CE/s7XkuEwqTygfoDgv1mWpBwixpjfL5XEgCRPne4AOG+a
	 3ueFH2sS4gx9JapCZfNQjBDhwbtUs4gHQDcTxRVDSAEd+9ydH6Bejo7MndXst1W1nEvB3
	 9/oPzCqA+3xB68ERIL1EfBaBAXSIvqWz2soJph1DJByBuSSuvuPHx7qiCAQjk00k9aBzv
	 GyYLI0sjFBPI9BriyV2zNSQX9UCuL5t8t1KPSiLiCqYiwWi4uPEJ9GgfU2duCDQ1Hxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gL+xvt9d;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66D2606A6B5
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66D2606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gL+xvt9d
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so739185e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326609; x=1796931409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6q/wZsW15JiMSY5LsHwC7Eyk5wcqer6J61V1gNUJG8=;
        b=gL+xvt9drmaEstcS8xW5HyUVfWTowrxPpSC8OyB+tQmeokb4V+UhjGznlZmzlfmUrW
         K+Y5Lh/Fe2DG8Zqdj7h1sLtfxh/CYBTldIvyxeb5bLBM0sWiwurgYIkUGT7aUidz3gjG
         eVdTweFo9l83HVORbQkYBaaN8BMm5+kajMAtXGHFta88+B8uxNKb4XInkXA+s2yV4WEa
         MMEZS62XWqbMESf9tnKcvshMkptTj1gn56Si+RzoSSWkZlDWRfvqN65A6xbS5eXxujnj
         gpoaykeC5rkHOr2VurMJSbtD7ntgJcq2bDLxq9cVS35somJ+/DwERD8mb5MbE39dxuTd
         P5dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326609; x=1796931409;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6q/wZsW15JiMSY5LsHwC7Eyk5wcqer6J61V1gNUJG8=;
        b=QQJXp3ZCkAA7G73vovIFswD1v7Se4jyXGKC/5ATVp4h8E2cUeClrXVNgQxALZJxlTS
         5niWNC0i6ACCyl9PZwLzVXhH2k7ylsgcIcNp4LyPJf3qm1cbxIiliUMAYv/h8rSpJcA+
         IbgUJSqv1fwPd15cHh9n8Z8GhYjvB/yaO48K4c4AcUbXirib+MMBQmend9NXBvVOD+/O
         eBt3w0AhCS6gNXUbh/+3wwvOq8F8KAwUuq7qyOFqaj02S/5HjPMsrYfU3aWRhGXGkiB5
         KHeCjertbZlW1bCbXP1s5CKhi9LpYGst6J+DNCjXxsxRB7jhts+BSMHEu0BwuvDyxHoD
         B7qg==
X-Forwarded-Encrypted: i=1; AL+hErFcjSxM4MljMa/6Llxptjz+LwqU+BnbqLQ3UK3PZJSMcp933JIwbMVL15bDu8L5gRArBWbR45zPp+9QzeY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JPE2/mG3Y1MWibz0MvLf0cSMcISXfxeOucyZYiwvLN8m+pKVp
	K0pmXZwEStDCG5kiSs0wCKUF8X6wgGTHYubcIov37sLpzPc7L+bZ1JEKzcylP733lZqPCl04X/K
	dxmi3
X-Gm-Gg: AZFdTZclz8G7ergm3fNKTeOoSIbnqIXEbUavOwqltZxCyy6HRW5bhvPvIHrDauKGnPb
	J/bKghqrnK0J3lcqKj/AXsCD2COmVnTkhEf2gs3VnkIeFLNfBRxyjvz2HluWTxw346gdHjxj32W
	bZ8AclEXKURVpvGqUPQOaGPmlZUZpYCtIzfHaWxM29tnt6Nt2P7Ds80POzzNPr6VaIWy65/zcHQ
	PCq53gpkV1NFXrKtLMzkkxRT4aGDNrMYMtRzXEZX+CLqVPeUHl6B8xt3hSCYFeku8cxLVG5jglM
	6of5TJyQPOV2b3qQyb2HLzg88zggIfYcddpcpCtP3QohqYGmBTBjk4TUWquzP+4FY4t8JBPZ+2O
	XrKDfJ5usId7r4+pahnsRHSM/A0n/iKGQUE+VjhmogufuetA07zr8Zig6G+mexIKVz5UAhsMZZv
	AnAWV85GNYi76ZPxyiqqQtNj0zkfPY8uC8smJ/yv0outw7HMkBwIpD7ayWhNEJsxRPx7h974PJZ
	jb7fk55zE9dYeAzwlkganzfAink08uJNWZ2jcSszzq156+4KCbfYAfJl5FtWyKkaMbPOW0L2+hv
	int4rSlp8pPBH2E3nywYLzmGwTMOtic8L4RpYHvxpf7fC+L4AA==
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr843008435e9.16.1796326609073;
        Thu, 03 Dec 2026 11:36:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com, 
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, David Airlie <airlied@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
Subject: Re: [PATCH 0/3] drm/panel: synaptics-r63353: Sharp LS068B3SX02
 fixes
Message-Id: <179632660838.1541542.10856268164617313064.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:48 +0100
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

On Wed, 02 Dec 2026 11:04:20 +0100, Dario Binacchi wrote:
> This series aligns the timings and the power off sequence of the
> Sharp LS068B3SX02 panel with the ones used on the BSH products.
> 
> Tested on i.MX8MN (BSH SMM S2 PRO).
> 
> 
> Leonhard Hesse (1):
>   drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] drm/panel: synaptics-r63353: Fix the last line of the display
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e3dd92c806fec753dafada1aea60008460cb05b2
[2/3] drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/bec8a39c855357393953ef754bb430f4e578802a
[3/3] drm/panel: synaptics-r63353: Fix the power off sequence
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/3979ad7d3c20448f7f38c1e78f33dcf7846413a0

-- 
Neil

