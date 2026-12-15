Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377914;
	b=VuBoTUUSW0BlG6SWB8xFQDPRY2xQ03w5rttJ8IhapAIIFcTi6Ncjysle9aA+uwt51SzW
	 jp/RqTBnOyKrM2zR2hW9PJ27NjSYP2dk/DMbEGPQScpToVDL8h+YdybxHHEbmHv0aIIVq
	 BCDQ1vHjUw2WLdiO/hK5Nlodp+GOnDC7UF6I3Rft98zJsv7pC0x+IPsuSz7B/4jAwFyu0
	 PXaa50WFkgyXAUQ1Str1ymqdYd63lNrGpvTJaSqr7o9gVpL7mL7xjlQk4lAOEDvf+MmVN
	 uYclooVs5S2uMN0yEFitOa3S+/+A/oSNqR1u6ekq6/fgFAHizjE2AXobuYmT3XgKUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=scFfDW2CdocLgCUNGbUqVckWZLCWQGTo5LVFJL6Ob20=;
	b=VjRVQMTpVL9+WXXwbWhgYMwyO4GenNwEBtBGj24qmV2PaTDuB+SDgb5q+mV4sNx5V88K
	 TGV5oijD8wusKHhNShQ9PYg28/jAMHvVIydlX+I16VLkhNo2+ll6FNuH/cwIwGeZZXj5+
	 sOU9SWaoBJ/DYRUUxjpG8vzpyzG6/pen0PxxN5TBgDdYnig6UNzjVDEkjXfhCXowx220C
	 ksx4Bpd3FnYnRKPP5L/ZhZLlqbZdAEgfmPw0qVftFTjTBDOnbxwR6rIiOk88HL/daT2dS
	 ETTU2GjzNM7YjymsE4l9x8j+Y7BQ7STO0TMrgUsZbC4d+qGtXcw39+Tij6UeCCjCA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=esXWihL5;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BDC606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=esXWihL5
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so639167b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797377913; x=1797982713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scFfDW2CdocLgCUNGbUqVckWZLCWQGTo5LVFJL6Ob20=;
        b=esXWihL5XUIcSOFCod94qqH7qiP8oI5qordeR+sgy2AuyEYMAK6avTtiC5OmkWmXIG
         ea5UiEnTmCchRD7PtyPWL8vjyz0eh0I/AYjtgDiI8fo2WwXND3H07/EA/sPj+sP3cQ7+
         SWiycLs3+lfRTzygZK1d8Z+dRI1ybB5Mn+yEnCEuWr61oIplo8bt1A/C0h4qTiVlYng8
         E6c4DZbwFx20V+doauxrXKPue5yGKVGFuosByaqFh+qc7NqNB78kX7DLZ+tZiCMaRIth
         pNnCMLe5wh3kduoOBAWbiTtaFHJ4JX+C5mygnCHASzCvuq4DB4GXWHJlColDgzZfPlK1
         UK1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377913; x=1797982713;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=scFfDW2CdocLgCUNGbUqVckWZLCWQGTo5LVFJL6Ob20=;
        b=gggZNL0E1Y1Rzqi9fcxxDiLeymZI76kvtAP76fDeIJfkysBd5FGVPZTaFO2JiS0/Z+
         UevYiZZ4G1/32UnRd2Y4qMc0L3MtyFBlG1J2sogTN20jTpibAoBmtSUHrIBHgh0VbXkz
         Y6IIsG/fsJwTvBbQPNe6/yMBAuGKCStTLB5OyxKFjKElWLcMcv1q96CTHqkiy6O8aMox
         vDiT9BlYDYBjjuMU1szfNqCEGttjjBEHQsunG0XyGqg1/HY+quyfiYiP4AaEd6fW9Ts+
         0qb2ciY438RV2etQubXb3UFPWzzeAe2VTaJzbLbtqW+wnh1WrIW8tjWebZd5IeW49TEB
         4Akw==
X-Forwarded-Encrypted: i=1; AL+hErGNJ5WfEBEu3fNqE7Xh1rwRuIB5WTAApH+Sd4K6dj4kbUxGxGQt/qE6rEnJOhxMix0Nv2gL3kna0ucmRYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvm9Er9cI1PucwmmoYL/FaJ0+y1x/P4Ny/4BG8aJlPD0hVS/4d
	ujeoLF+pEj8OEOfxvuW5JxAeUkL0zyeii5Ye9zuypY6rJgIDZp04hnU/wWqxCU4Od5j+ZlyN97d
	mpnoA3rI=
X-Gm-Gg: AZFdTZdG6FKsPJN+8wlCS9kNT0GxdOecuYnQ0/NtkPl4SiSnaQd4DoxRyWQufUJC5f2
	wQT0uMa1ywfSvDwCux+mzdOJLOTVDrq5ccUHxJ+p6CWlNroWbDeu89Yw7dENEjb1VmykkPa1Lqx
	6uatN+LcxenORBXmiertNBvjmYEF+/+8+zlNhYLjjfZJ+CyTC3Vm7VA2lXzAwQWzWOzk+pTs8y/
	n35ffvWG/rap0zteLVKNWdDd0BCmgTrquhUDPZ158D71h5nvhi4anmPsT7wuaNKRDRN34WxkQS/
	gG/lBhE6WYEDbRYYalTcl0O631LzDZ1iVhKdRxy0r/Q8cKqVAhRxRCfm11jVKfTET6fMsgCCfI3
	vy4q2w4R8v1zbNHo0MgIXoTwpo0+zj1VT4ut+0kO+ZHFhEET0G7puppg0xvgWryCAD9V/GqPiwm
	SAVwOnEAvZ85h6+O8OBPtr7UJVhoK7Vm+Nawmkpnkq4jUELrXiahPS9VGKCewO/dClc1VEJOXdd
	7gcq82BDrJjh+r3+o87bj2HFtIuk/LPa56GBSKM7RQ4PujpKc1i8JXRnowQFkWrCJ9metwjZqqk
	NIExZSMcGECH3X7kUNa6aa5glwoUqxg83wc8XbEEHZjo7XOhY1xG4svTn7mnbbI1v15mt8MRRBJ
	F/H+lNSi5vRY20j/1qOvkm+fDbMiEF35xr03eMo6jMJ+fB0XN
X-Received: by 2002:a05:6a00:22ce:b0:8e1:1016:481d with SMTP id d2e1a72fcca58-8f08c069e98mr503743b3a.27.1797377912805;
        Tue, 15 Dec 2026 15:38:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm3334770b3a.56.2026.12.15.15.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:38:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Yichong Chen <chenyichong@uniontech.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261124055416.1641002-1-chenyichong@uniontech.com>
References: <20261124055416.1641002-1-chenyichong@uniontech.com>
Subject: Re: [PATCH] io_uring/wait: clamp min_events as unsigned
Message-Id: <179737791188.173975.2394398477204967300.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:38:31 -0700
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

On Tue, 24 Nov 2026 13:54:16 +0800, Yichong Chen wrote:
> io_cqring_wait() clamps min_events with min_t(int, ...), but
> io_uring_enter() passes the u32 min_complete straight in. Anything above
> INT_MAX is negative by then, so the clamp is a no-op and
> io_should_wake() reads cq.tail + min_events as a positive distance from
> cq.tail. The wait returns 0 with no events available instead of blocking
> for the clamped count; min_complete = 0xffffffff returns immediately,
> while 1 and INT_MAX block for the timeout as expected. Clamp as unsigned,
> as io_iopoll_check() already does.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/wait: clamp min_events as unsigned
      commit: 9ab21fe7c72251c1deb3c8ae0ca57fae815ea2a9

Best regards,
-- 
Jens Axboe



