Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874175;
	b=Z42/pT1y/Obq2MawS53EmoY1+Q2TG7RGfCn5XZIobDg53PmC4+9Bp8esU++uqRUCH9Op
	 CnvaUYXiBOC++HczM8gxZr8SFqBNp4dB7qFfuZhkUcUZYKEOj9+DTcu5uTq21x5ROR5P3
	 FrZzNMCcyAuU/s8gWhao8Ny68saeTbc0d73qQPN98QP1FWZBRd7U7asRw5Q605mVGA55z
	 86e6vxz49nbQ2Kr6dDx7Drftt1HUoNfFisZuycW2ewXfZ8xFRsxkNDamEYfn3Biabw5kU
	 pvhKF5EL4eeJ0e0YRhjtc2oRWwsRw/nEJtFYxH3wOx5KwNT10+DwwJLIefXentC9BZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
	b=sF4S/4cicu+Ly2rXvYzpWWNj+P3StWZJ7kdfLfI/2CkBQS1PtDQh0L2h9kzicqbqWmnj
	 s94X8xPq8xRCITzpKodSXhw5WLGKWVzdNRNx5X9t4K31ntXsTIDSmQosw4yfmeYbq3h/g
	 wfM3MqAiMP7aivwqn9rxri30HiAiddXjgzA545uVewPcgBEbQI/NdAGVK2I20lZdelyuJ
	 /29RfCZibtWkfkL0HwJlB02OkKTXFPc6sp/Djz+nIxvlr9ZZy9ne2KJvl/FItmTsHg3sZ
	 /TRZbrUrsAFuq1y3DXfQfrVchvaNnbWwWvCNM4qL3PxYN1prh+KqH5AXprYLSBvJuKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/1SPNI5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFE1609315A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FFE1609315A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/1SPNI5
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1836287b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797874174; cv=none;
        d=google.com; s=arc-20260327;
        b=GT3hgatI/tFcB4ryAeD9R4i0d+SkLEnvIeEl0uaiUwZGXqVCHMIQywo1K/bzXcde7Z
         Jei7fvGhRKIH8XO/PP9aEkWvAabfm5qoAWVRS2HCCae5K7pUJSeqSwOwXhXUzfwW1owo
         Fwt7A8b7ocDPIZL1gjeDrYc5gpda+BZNvHE4JNjJE7Ve8AyIJQc0yavXxUNfAdJRvV+Z
         Nt051PlBsfux7QqpsYJ2ddvbNwVfQKl1yiJjn1hsZWbejWyILU+Sl9tEYtr6Zd4A1Yp5
         gXIsTKuJ9yXzFqS2MtKlX97rlf+Iqhduiu5wfYutR48ESbN2ExZqT2dulWftutKLlFe6
         eC6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
        fh=xnbu7uLFxje3H1cp9SBKreKoGL7mOw6raCbzSy6pHbs=;
        b=ZueOPZfpkP+8iRBPUA/ozzyffSsj0os4FUhCu6Yr+QesihX18vOXZURKJyExLTj59Y
         C+YiCP6BLBTh3/x90cvtSZXpvTs2LU67hwFx3vMoBSmD3A6E/8Pqcqa4aZ7RpeEGtzst
         vQv/iBkfj2l2nOK1oNzGTTnPFvLOAZaEjpAP4/SqRhAGw05fjcGwocPXfPMNsRIShQc3
         IesADUSwBdZbf9ILqy/tK5/A3KBkdeEACB8a/xdo8h2TY95VAb0EwtYU5o1k6K5trWQJ
         FcW/RMqYJ0LcN3/VcZcuB+NN24AI1WWeXuiRwbygQubo6RzG6DjtqneBdRybgsAmsEGh
         CrcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797874174; x=1798478974; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
        b=h/1SPNI5mcevzNSsI1YS8acvKRidDyNMG8lHXo4lxFSjQ5sZzvoy6YamctnwzRINhi
         VQ1HV2U20oZBa99DtL03PAb4FlhUZCWxZWqV1+7Ib4DY+wecS7EgprIozJf27Zg5sUw5
         CV7cQ7ZA3XcEfn4ASjXllUs5Dph3fisnXV5pIbHkzUQCdFBCRXuJP+wx29lEXwK0nozP
         bcsM+xX0sF5QLvLLGGxXC4F59D6GaayLuaTg1vzkuUn5r7FNCww/d/yHpdt7tYrrha/P
         FRF3OsY4ZRX83hDXuOR3L/rarwRBrvyhNwJX/a7v4TawgJLn9KF8qLDKU14Dep9vgg1I
         PWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874174; x=1798478974;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
        b=lIBTLK5n2nOVS0HcU/bgq+M9hLLMS2MCHDGY2gLd8x51IT9ulJINlMLFWbISCKvIPr
         F7XCXnf35CA1GLuk6pI/7z4k7F8SJiwAcKUvoSFFLTmqGgwokhJgXtkO+A/lZlLNIXwW
         2DOxYOshYShN8D+APkWmZ8hffCoxs6qtLpf8M1FDbG3LEDfSVFrlUW4fFk86yev5It1Q
         M6bgOZBfLf5lh/wObWO3LA1eTmWC1EZuut5qQdRZwsobji3EBK+a9MJU50jjftjgFu3C
         jc3IbAIu2uz+7tM1QwloAWAITAUWsyP3gpQHkdQIi1G9cvxshIhUAAWcnlV5xIo4pRpq
         yrCw==
X-Forwarded-Encrypted: i=1; AL+hErG6N8bwvUoNzx3eBZOg/tSNw2FFRHWSZfMIe4UZpgCt8Tvuz0rftb4pss4dwzbO4f2hiS7oiS5+0o2j8W4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELCaq7NBNAO+64yWrA+gfk2A2Buqr5K7sk0xip+xdvhIhz/pU0
	hxF3tZrq5VwBvpBEzhMov45OO4KC4BAvdumUykRkSFvRVel/Qw79dkZ3Qm0lomjr0pDUHqtTkDP
	lfoWY81BBhCNfzYlrsCs+ddb4phsy1MU=
X-Gm-Gg: AZFdTZe50Pj4LAg6IPkSft1WA/tflKW6BQfepSM6WJTA/Sh2euSB3QyY49l05oka3PX
	Vlubf3q6aLDId5YiENugzGtEeGw53uIYmXeYs31aIri0LZ3yXvQlQMV4YoEsiKz5wSBPt1cRn6d
	qxVexdfN8qap1M7eCEHYtBZO6MqryqfItxbVIIujyn3lq4TMTH/ogVvQBWKAURNjx358c/oLIE1
	4zvoDZ0TkTynv9jDqSOzgGyrgtKSYpUJJppECbC6+D1X5h0Cw2wmkSLqlwv/t1iD0y22DKE3Qtb
	myaymcrxrx3hFnT6s6e6hF9oJTLvHP6v1A5/glpS/pFfCNshOXJUNSjrqdbQ+V01WPH+qQBPnNH
	osoBcqAD9NfefIErY4bQ5iHHlUwB+7aZsMsbMBxnFMf8647hh9M/R/pcH2P3oqDgGBdh6Bmi7wU
	U9ahc7ijwmpZYte44=
X-Received: by 2002:a05:6a00:2d95:b0:8e3:8263:7cd8 with SMTP id
 d2e1a72fcca58-8f246085a39mr6888073b3a.20.1797874174342; Mon, 21 Dec 2026
 09:29:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: John Mehawej <john.mehawej@gmail.com>
Date: Mon, 21 Dec 2026 11:29:23 -0600
X-Gm-Features: Aa3M54q6xWAf7XGbAKal4VkbTr2kJePPnO02plkUi8oXMhjGp1gtYMsr9t94kcQ
Message-ID: <CAEdMny6Uonw-scd-vHecywKqhJYrD2tp4T9PerxumzyE7PtWcw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
To: Anush Veeranala <j@gnu.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Scott Wells <gscottwells@protonmail.com>, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anush,

I tested the v4 version of this series, backported to 6.18, on real
hardware.

Setup: Haswell i5-4210U laptop, i915, eDP-1 only, text console with
consoleblank=300, serving headless. Jellyfin VAAPI transcoding opens
/dev/dri/renderD128. Closing the last render fd ran the fbdev restore
and relit the blanked panel. fbcon still counted the console blanked,
so it never re-blanked, and the lit pipe held the GPU awake.

Before the patch, closing the last render fd relit the panel,
bl_power 4 to 0. After the patch, same test on 6.18.68:

- Closing the last render fd: panel stayed dark, bl_power 4. The
  restore still ran. The log shows drm_client_dev_restore
  returning 0.
- Unblank still works. A console poke lit the panel, bl_power 0,
  and a forced blank darkened it again, bl_power 4.
- Real trigger also passes. A Jellyfin VAAPI transcode ended with
  ffmpeg closing the render node, and the panel stayed dark.

The backport only moved the files. v4 targets
drivers/gpu/drm/clients/drm_fbdev_helper.c. On 6.18 the same code is
in drivers/gpu/drm/drm_fb_helper.c, and every hunk applied with the
same context. I have not tested the v5 split itself, including the
fbcon blank-state patch and the oops_in_progress check.

One request: please consider Cc: stable. My server runs the 6.18
stable series, and I am carrying a backport locally until the fix
reaches it. The bug is old and the change is small, so it looks
like a good stable candidate.

Side note: My apologies if you received this email multiple times.
I was struggling to send the message as plain text via gmail.

Tested-by: John Mehawej <john.mehawej@gmail.com>

John
