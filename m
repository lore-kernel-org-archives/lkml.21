Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647711;
	b=pGB2CuazzlQedC38cRD+VODc0c9x4/aDEAP7/rUvWsPsr880PBG+huvMnWtYUOQsvMGN
	 3aiArfC5ttdsNb0KDHDPl4NH1u45AIozb/oPWJ1jqnQXb1U9lxz9+XypMuQJSJ3g5yu42
	 HrbtXh9pcyfXQAp9/daH/Db0G0zQUiuo1N2bu7b93mTCuLlhvzqwlUtjRWjMVAcGaprlN
	 8iUlss6beKr4XbFThSYUn/SLKDrwz7pfM8uPWAEj4rGt4jthU0fCGX+MXqkAJ4exLQT7V
	 ordujuR3HCimAf5BmApbKJtjIyBm81VcLplRYcxdf3fuVkLW+5WFesST8MHi0QebarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7080inmHBBDQqKExeQ+STT/OvtMFes2Gj73tv16HATE=;
	b=LoUlxwIjDES8P7m5fr6Dg4neNiUlPDSXjXWKvNvBSvpKpw74GiiwlHR/okWKYaDa2rgO
	 QUHyK3F6OAwZ3BsS9YEYf38VWnF/sJ6UU+tsll/ycpXq8Poi1ZCiuaqBaRcd/yodPxk5V
	 WSrJlt71oRawR3BWXOKiiR11t5Fut0TE6XtOUWs+Vz5MxnOScR+hqSaHqJkq8ucA20neB
	 Ry8gw2cY4zsBEZLrr3CiFBou0RDPwdvtjALrj+hY94KAsJREveuTE/Ml7RmZDRokjCohS
	 q8/G97we5kpBNntMzm1/AuONEk60l4xVEMlhOX6KCmA8AJUciew6tvlAerUZ7JG6gGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zriqHhen;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40579606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40579606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zriqHhen
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3acef9307c7so27510991fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647709; x=1797252509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7080inmHBBDQqKExeQ+STT/OvtMFes2Gj73tv16HATE=;
        b=zriqHhen0XlxnlzC3HNitiWT/OgIjE/8h16Qg1/hqImOHwi83s6WDMbNI+vsvZ4jGb
         HJIVbcWjfiHdAkEjKKOxw4Gnh4QEmvqM4/fx50TGN2MeRAkED/KbncmfpZF9IsdpcPdL
         D31nZJ077odgLm7EkgLbS78zw18jf3kDIGSQpmQWwt7qYWtLCp9cyaLP+tHc0zVP1Pi+
         dYL7UzlyFkqprbLNy3HmDiA86/2xK4Q+AgHCi0JpWBOtdqu7B7pBokY9TVWOwHugQsJb
         POWvFygcpZgvY2shyuml7j0RqfILD3ouXOj0DPAkJFPScAKHRcz0uhIFRgnSsUodij6P
         UXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647709; x=1797252509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7080inmHBBDQqKExeQ+STT/OvtMFes2Gj73tv16HATE=;
        b=y2xMo4Veqoe1ntqFD13yCRR2Zpd08fxZjHli3WpErUrH9jxop692V0mLmCqnTUt1M4
         2DsnlcTLbJfe1BomHOZMq32mQ39Ks18GPgJmUpSy/E9HT3O7Oao9zOmn36UdILT1lqnG
         S24kwy2b6lSTmt2GfZhJjdm+apV3TCWSO4Vv4cFhv/nKwQ9km4cymbQF1cLLJoJbI57m
         Lfh+PZ9iRrG6Q0wdHHKQFnGM8DF00AfyzCJz5MZG89Rs0eKiwp7EQvU31DFjnX3rsY9G
         6OvETlwnWfycilv77s1bZggr6PviWKJW3Tu8y088xZ+iXvYihIOkf2FHD7vtHTgBMSeY
         AOXw==
X-Forwarded-Encrypted: i=1; AL+hErG+xcRF8NZOUw13E9t0jWTlGiRWWBXkwRNbwOcdLFfMBRMvEBxbRYuiFjbzfKy7bfx9VDOixq3QKt63Oq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXae3qKdv1JYsdWFXWPFPCG/3A/Gek+Fcc1mTJQksv1fiFzB0K
	3dx2EoYIdstZSEojC+vr/jZW+JogGPUMaJDF56vIi7Bm859BDFX2DEtb
X-Gm-Gg: AZFdTZdBYfo9d3kX8vhfNDSXlJCTbvX9F8AChA4OqD2EFgnm1FnBn4sfkAlCfTn7aR5
	1RRaQ34gsWTEJ53ujqoSthiLS+ZNSIdbHLhFTiMUimxwowl6sVhHGGzCVzcfrXKeSKp3JnnNX9j
	cBuMQ0EjX5zS4XHLWV60eYhyDMwDyEh62/nbEpGa3gYFdXleFid5cq9LgSF9+5SeBv44riqcnSx
	D10vuub290xzFFzjc9HaOuA8W/w8kNLU6a1YlJcdSOL9dZIZ/+4xzqH7Z3Mu+Si5v/TgHv1heh1
	q9jgwuiJgld64wxRArOdUA0xciIpuUqmyKOsR+QYaOC0sXxw4XrXM9lNYT9oN4c8avAstbFZR3e
	8X3AKpJkcfWsYZ9qwudJglQJEXQUs8tZQBOmR/BEYRlK3eIwyNDal/8DeBYPqtER7uJcSN4Uv6o
	cgi3vJGOgI4R8DYSoW61oyjI7/AbHH9tOuZvgGOu1Ql89/LARFyLltQtTCydTZtU36nIL0q28sZ
	+8/+025N7iFYXu6UXTvQjW64F6otvVO/39c4j8a246PILG88Y5F2eDeZC7H+bpNaNAU4e5Y7wni
	VxThZvWB9bQ6XZ4/QXdZG1STARlO6P644osnCmsjU+LDzWr1XRliJn/jg/oWYj8fbyNTfglwBZ+
	HlfDw9Tin
X-Received: by 2002:a05:651c:31c8:b0:3b0:2810:8c45 with SMTP id 38308e7fff4ca-3b028108fbdmr6489151fa.10.1796647709264;
        Mon, 07 Dec 2026 04:48:29 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b03024acf3sm3533731fa.34.2026.12.07.04.48.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:48:28 -0800 (PST)
Message-ID: <2df8f489-4749-4ceb-a60e-c50235cc1473@gmail.com>
Date: Mon, 7 Dec 2026 14:48:27 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] devm-helpers: Disable work instead of cancelling it
 on detach
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 02:54, Eric Yun Lin Chiang wrote:
> devm_work_autocancel() and devm_delayed_work_autocancel() cancel the
> work when the driver is detached, but nothing stops it from being
> queued again afterwards. devres releases in reverse order, so whatever
> was set up before the helper, an IRQ or a registered power supply, is
> still live at that point. If it queues the work in that window, the
> work runs after the driver's devm memory is freed. The comment at the
> top of this header describes the same window for work cancelled in
> remove(); the helpers leave it open when the source comes first.

The helpers were written to avoid problem which occurs when remove() 
cleans something, while devm clears something else. Problems resulting 
from this mixing-and-matching described in the top-of-file comment, is 
present regardless of the ordering of initializations.

Problems caused by wrong ordering of initialization(s) is another issue, 
but it often causes also a race at the initialization time, not only at 
the clean-up.

> Use disable_work_sync() and disable_delayed_work_sync() instead. They

I didn't know we had these :) Seems I learned something, so, thanks! :)

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
