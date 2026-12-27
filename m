Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387727;
	b=IinNJIrzkWG3CS0Bd2x8DQ68ygOyyPVzZ5x2PkRPyncFWCNblzooz3ztNh0Sea9H3sRL
	 HdaFMYNn3lKb1dG9KhTiLZ3lIg+/h/EjB2NOurI7ojj95EOqYm0MuZJNvdFfF+78MKmbh
	 /F7wg414VxzzpTU+tYos350HecpnMkcNfIL/X+lnMH0sIYtHWMxsWp/NdQtL32sTyvarB
	 Pr6M2PSiw2+R8W6kyxl9v1aI0q0wzMxz0MuNOJWgpzvc5BRRRCtqLvBqEL7Qw0ZuR8Nuw
	 0zgi6oDNQvraRjcNmYT7nkYIeV52LZyJoKdZoXf8TGCLpeKK/KisXR9gChey/Oud8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
	b=lCEVbCVvqL7tJCOqCza1ZERAE0gKxY8a7qXPGzkaKXBNifJk3NTfLhOfhv+Lu9bDsm04
	 zPZl6EwgJFt6EHvpQ6WkRCbHY8G+zTnnWc7YjlqVdChX/b2SJDk2gAhHMLq56P+4KaRWd
	 6YoYo5wMvyEwLEQ7ZMlZQJZFPDGkWQmX8l62ml8fxlc7s5Z+I0HjKO+LPtmwYPvtwlq9m
	 MSgPWBnKqyhd/5QfYgUfGlIHlNF7meo+TWYkRj+fAiRHmKYwL48urcvAFsD5/poE4vYYG
	 EAjv9N1IX+3e/TqzF6d19IKRLkPjsZbHjDvyZpW5EvmKRWE+KHa9DcKT2tOtULSWpqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBTS+QnE;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55911606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55911606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBTS+QnE
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5607935b21cso62616921cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798387726; x=1798992526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
        b=VBTS+QnEWAm7Mh6zKko3tpAeGSmT7VCKHluDbN+ezjrIzUxol/Inw2badpraodrqDp
         5MqDWeb5aoLGFUXv13KFpEhwV1C8zkdR/xw6K25t5xIMXKd5Z+fiyQeAdZGUKolMYS7U
         rRKBrHZVSx4frl8Are37VkCVzYeA5xd2CPHIZiep8i3tIzDHcCt15lvYuEpnBd1QXobp
         b2Yk+ANieEsJVpBCZAe6T6LeT2Gi8hkpJsBasHOGoTv7TfX9Uavi6Z4jsIS6+9kgvnPZ
         XKJTWXkf8jlpOUhWRpBy7oNjtKYbehhGaT4Ft0/+YohloUk6rNLy+wVepOtiu6Kee8ft
         8qIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387726; x=1798992526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
        b=azdppCr0vBtz5IQyRx21Tlhtu3OvSjFAK/Yqk2gM7Fg665dQ1rrXIm0CLPwWnL8QNw
         vrcqiswZPVpz4qUQc0RpiSeUekPeXJesKSYjmTLbdw9eMQtq1HxDo1G5zfoqmsfDcUt6
         E4R0a82+igKvS2b6rrdDfafkIhM3JzxZ47JHGZ7YF6kU+mSurCDbEW/R3+ciDIOsZJ2U
         5IyOPi+Qh8u8zvqf7DLPqexH2U2dcwUn8F5GvmdabTjQXDa/qezVeCXR3Sy6ewYXrVUj
         nRukpvG6/TEc5BiKrdwlOP21JYiAcVyN6WecHe6aJqCJ22CPoJF+aQSdBs9Gl7X1Vuu1
         GFyA==
X-Forwarded-Encrypted: i=1; AL+hErHGZKr0uwre7w+XpYnwGlHnm/7i+nj3zb7a8ZA5FoekoQ0k/5L16QEv9qmvV27asnqhPG0gVmMuSNQDThg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHve1zngTcNhU75CUSTf6XH8lvlscW6zxyNhAuuKj1cf795e9d
	bFULwKTcIo+ufY6//86JMSb3SjY15YXr9kMLi7f5ubeeVN2pzlGkLS0=
X-Gm-Gg: AZFdTZfgSzR2g0oyXow/XG5H/6oUvnWNTKkyshUNeMfpa05rxivOD3gw3DflU9jCfOp
	3ppz44+fZ9oCYLEnmg9/XtiPQOk5AIqQLzBaxp5eq4zCW3DEOJnEjlKu/PhojKZ8iJgWe12PrUw
	6kbXV7Fq5UBrcNZYI/rWi8jj6M/Yqz8XtM/pEayvw/s0caIQhPeHSV3q4iAYJfBethxAj+VPfzM
	QLFg3EhMg4zoc6vrvysvxiZ7gLyPRIoLxqzZAUrQOdj8/3/GeUZZ1o9gIiRGN118SeDn9Yoiof5
	rJQeY9iSkMZuUg1QMHGNF4WH2f8fMd00CIi36rwnPSdM2dVWLxaOKtciCcMF5njCPPqdANtwQ0Q
	5vOL/d9Qi4Qy+xlt5+CPRdcf/bCxiehggoKJA7r4dh8CRY2tUyvOAs8ir9AFtabi+lqI5WuWgyY
	mTQPL7jndMCINui3E7KAsHTKaAXnUgKZwz42eZD9RTb3XwyPhVdfX2rK53TxPCY87djWybEYYbg
	PB24PyD0KgtGbWU5Tcj+yo62vZvnQq1mUrO7/OxU/Dhrt0cwxyMBALDfG0ZllVlq/gQcJcwSFCq
	TKySvNwBP8HYNOZel7sQKksFuPtAgXA2kUjDlhHLpqyV9nSHOzWfsCdoGRs/NvHbOXxq5LsvGpx
	+A8w=
X-Received: by 2002:a05:622a:2b4b:b0:560:86b6:9794 with SMTP id d75a77b69052e-5608f4a1b1dmr291568851cf.62.1798387726118;
        Sun, 27 Dec 2026 08:08:46 -0800 (PST)
Received: from earl.lan ([2601:46:900:b332:36fd:66bd:67fb:f1d3])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm69138041cf.1.2026.12.27.08.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:08:45 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: regressions@leemhuis.info
Cc: Liviu Nicoara <lnicoara@thinkoid.org>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Sun, 27 Dec 2026 11:08:40 -0500
Message-ID: <20261227160840.260172-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com> <20261224232857.5670-1-lnicoara@thinkoid.org> <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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

On 12/25/26 10:19, Thorsten Leemhuis wrote:
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
> 
> Burke, Liviu, what do you think?

Yes, please. It's in mainline as 190629f1cdcd and fixes 1bda647ce61b,
which first shipped in v7.4, so only 7.4.y needs it. It cherry-picks
cleanly onto v7.4.

It hits any msm DP/eDP output on 7.4 where link training fails. I hit
it first on a Glymur laptop's built-in panel, and Liviu hit it on an
X1E with ordinary USB-C monitor hotplug. The result is an abort or a
silent SoC reset instead of a recoverable error.

AI coding assistants helped check the trees and draft this reply.

Thanks,
Burke
