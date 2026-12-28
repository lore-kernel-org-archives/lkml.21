Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798486377;
	b=aRacfa9d54Lq7oKlStGWMvRYbwQEwRha8XBih6T/RT+VeZlomshZwrL32Sf5dO5FbsL1
	 2B6ii9rZiLNEz4L5+Cb8+c4tX2NLer9VroJgBFDTuwTLyD/FZJcxKSW1uJxCTAfIsS6G9
	 gFgbA4C1+ka+gtbIWXlpQNTa9N7G84JwaSxjN8rUE3ef1hLKxW9bF5+Z62/6CA7Ho9Oxx
	 3AtI76rMAVZVHEukM6GlSqgz5oNDTSg2ZRJEaQIeERgrooOb5OVqEtYMmG+bJE6mdB5rs
	 /4PXX4a9kPtkrbGjiE++E6Heoj5o847zoHIur7Ir9GFBySn4ATQXcaKBYRYWFmgjYvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
	b=hadGVffpU5P/K61/f2AzYYQEtYi+/W4oewNFuHF9A9MD1uoJHErd8hEL1KLN+vQP5Vus
	 lvHySLQHIOjc5mbFOdOGTLJyaxOwDK4U8MaWrbgmrLe9QFLWi0Bsp7oYmdOIeewjL77gJ
	 Cq/YdMG9mX+TQu7l6yT9BFpDAWcTcOoRpjTJ3lKG9J8ud9+TFpXYGWybOfQ+iopZro7xx
	 NtxvccXak6P8mhWu4TZJln31y+SkrhnVfBFEHqp7BfZWkz/s+eA6geuil3Owa0NeaY0LA
	 MBNZqQuTwz/V8FnZYRMXKConMPesT3stvRnXFpbljazVaBIDExQOVFOwqamZQJOkFSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oMQLFxXX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F222E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F222E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oMQLFxXX
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8e3244f6cso51065717b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486376; cv=none;
        d=google.com; s=arc-20260327;
        b=CZfA7rOGftwCBrcOagN63gpGVfzDbTLP3V5qJF+djaQI/DVgfQksGkwALMrHSWjy9A
         e6ApQ7XjrBaQ7+StND1insmcwRoBXf1kmH8x2HsBgGFnNvM0GCKdXxl4YZoa/GpVpAHr
         P5rO/0HChGyqnl6t8fhKkhPnAYA17ArRyWy3YX4Onw2wcH+Ap47LTdmiTzzV3RsW+mED
         4w/a+ZDBaAjVtUIuWVsu2E3bREMwTMiYYm+S8YF5Buc5XmqnypftHcezEE8NT9+3U1eG
         SCqTGrDUNv+WzxZnzWXjaIFs5+QDroEbV/7sc8KTJ8KqkNdb7/C9Vkb5jD/g/Y0wnzLO
         egAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        fh=EuHl27L/6xMoKAiWYm1a6+7+fvDnOCoV9D4Lcsj3LFQ=;
        b=podUTH+tzQvjA82iWwonNRss7HTkbHeZtovPeo6zuRCXIytkye+vq1PdhMAsIDDtQU
         aoONsfPVWg0P3r+qfF120SThd7gwbuWwQ5RM9KUfE8Wk8RRBEPEThF2LyUNP1VymboGC
         RelOxpfsBfMjSYeLUzS7T+k/hGIPL45mUXjj7XUpy4Mt9M1FLTMkjCS9xBmkAH/589IN
         lXk3SsSV8bfWWtuZTDTQO5xCBXZ9lyKyAl82+aDvL36hgQLrwJffaQghrdDr50j9ZDI7
         bNpthxlF3HEVSkLclSCQV4ReC8qncWInj+aX4M8cck3v/0jYz7PQgoKpWockyyqEjEY4
         Cgsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486376; x=1799091176; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=oMQLFxXXc9xzLYMp21uzxsyQIHi91w3gsbL5OvzJFPEsNycG9K4al88INP6yY6CabC
         IG6NydzxE8Q+THB5nhZlsjzsT3DXRyFGBqi732rJefcshhSguzV+Sjcl16Aze/FNbHhw
         7Hx32RvI+JYbEBwNzizDVcfK4L8yVIZl8R4gwZ5RUJ2+ANY8AOcy8YmT4Om/5USG6JSx
         DLC98ITbFcVZtR5wydsVjPIkXOLma2XsEmpVEzV0oRHXSjcjqw+IFLI50qYxbKQioa1U
         Khy8BTA583ZZMIq+D5Za6N1BsMjlu6fguwtMW2cG8/XcP99ktjct1O+4nKzwfIeiFHsX
         APqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486376; x=1799091176;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=l+nSnSw7CC/eVd+Pzu1cUxrrsxCO/u4wIJT3aCbaDYWM+5jv3ky8wAU8gDA87vHbRx
         jROSIlSdBZQmWRoFosO9itWc2u3o1805FOVJ67gcanEO8g+C/DkVBY6d/26/KECVe+8D
         hnlc0rIm3clthP2phs4+IBQnbSFtMm/pjQaTWuTUcRbn1w0PTZ+rYeABekiS+kxKOci8
         O0VvLFSAyhuxqf/UiYkATkdJ51e5Vh0DYgOlYRN5xN41EZkXX33E8rbo8OebVJ5SNC4Q
         i/Rzhw2LjH+hWLrTMqQjF85zRwAwL9/kukt6ETEdUCBSD57l3Hs3WwsmjpXcvU/8yfZ2
         WDHQ==
X-Forwarded-Encrypted: i=1; AL+hErFqi8brR62QzzFty8nTZxFLUH33rPby9NdHM+dAFNqmehX6XX4x/Mk3uT0dXVgUMb7ArsCz8iaySSK+YHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsZVpHyjCWQXQoTmoNKus9wZoTUOS67oy50BUX5CY0LRrDQVCA
	6StenIH5f5BGTyBvuAd/LtlTM7KPQENyRg0Fd38zy7AViSsRcs90S4nER6HE9YbL0uPvX9ydRn3
	fYNq57iX/9c0eunxkfOqcAME3WU6i98grQKSZgS4czw==
X-Gm-Gg: AZFdTZeFWvm2G9rA/Iso4nIMubKEbgD8lRjNmKWX/IkRY7KGJA3CyAcNhx1hpTYS8Cz
	UEBcQg6Zup/zPLpfEqfCYjeLySa3wAPb6OvtzPJac1eCD3CdS/Sl2TWJ1nRgs6Jy0XRZjQAkZKZ
	ccNBz6JTHB6xwjHZutBZNzCWVd+9k36mvS+vXAbaWN4nHLa+YCQ2P/t0XUhIG/QoEM6AL3vcZlT
	gVARPITKfYCzHZw3M2mxDSY6fQcrG+bAUXBFS+q/gKveFqkvXAQsPQsybeXXtNN44awpzEhMbxL
	FUXLI+RxVTwU7Qb70NCCRCgLkMUkPr+JOTyhhaJ2U6n7Y/kJjxVaTL1SIUHhpVeRfgtWgklzXsP
	OxKggyLiAK3Ey4TXGwkoRXm6KVOZ+U4Bf8ZJV0BzUcMhgmm5V3XpKP48k7lH64k8+/DkKaSQmRv
	hQ8II+uTSI7z+j3/k=
X-Received: by 2002:a05:690c:e147:10b0:8b9:2e8a:dca with SMTP id
 00721157ae682-8b92e8a12a6mr34154877b3.32.1798486376119; Mon, 28 Dec 2026
 11:32:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:32:20 -0400
X-Gm-Features: Aa3M54oCvsp565dsw2Z4UqhMOSzKiN83hyKZH5YOy5c_69Vb7HO_oKLR2nPHa_4
Message-ID: <CAPGwodo1_VH4ttKz01kQwXF1sA_NeTJu6tp2ybsd+DiJzA0mnQ@mail.gmail.com>
Subject: Re: [PATCH v19 0/7] accel/rocket: RK3576 NPU (RKNN) enablement
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 01:30, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> This series adds RK3576 NPU (RKNN) support to the mainline rocket
> driver.

Tomeu, pending any final comments from your side, I think this series is ready.

Thanks Jiaxing!
