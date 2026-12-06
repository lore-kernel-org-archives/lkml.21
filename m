Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562525;
	b=Jw1wAPkDh1BtJthoK6OVX6LrRIVzSzVg86AQUN37KlOQWvFMaotR9afSqw2MUUDWh7I0
	 I1YZDZI9VBs9GHz2qZ8KCmQ2lWBPs0bFfMYCi9JU02MORB118K9LXmbnfvZnNAAGkDPTf
	 eNt9DDoy6kJ1NhuIxybXuAYOxzRVxnj9QZ4ONzqnJe+nI1w+0GMCQEVMC1VAUTvrdDjOf
	 HoIEYzrdxOqIeLM4Uo542SEmx+HXQmvc5o9DjEHjBLJ7Yrfwh5HFhFvxKl8U8RNjbn2eO
	 pa6CJ5oesZc5Lxkaw6BA1ULAdWNisd4nae1GJvKMgE9SySxuCmZQ3w1AJOtjuuyEk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=qdom9KCX/xH3FwwRwyFZBrC1X37qYzHD3WvPg2CeuVksPZsisRG6n39bgZzp4bERBkF2
	 AZ+cB1GOC9JwmThwcBfUbNC2mQQBliO56Wq2/Orp3G71vnZEIuibY0jNTPq/hmhARVdQd
	 GGo2CDpe/JjBftTTxzRESiHQBl2f8D2E3ZKwDKVEFdc2PSJkCBzmovxXEu/mjYeUw+oLW
	 I2pqstTQJngZJz24jDGIdYwu1HOsstfpRBuKGAH5aa7aodmRRY2skjBEKLdw6PNSQY/V/
	 e47ZxNfJMWpd0P+1cCPPdAFLCLjbBLaLSWg35BoNhbbsLuP9k+TsiQeh9t0cPyRTWpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0wkErku;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3E6606A338
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3E6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0wkErku
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so3667716eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562524; x=1797167324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=m0wkErkuwq0P8OuUTrFutKQ0LDeFuIaWtxVuTXYbbBGN2zAapCm9f8CoKqSwK9HMCg
         gKRtTm5Pp8ombRbJpmxOp7bHKFv+3r18J702gmpCd97DKPqnK628TbrXfVOvmgAE0Qeg
         wLnh2lnBnjyLXIm26mpD0oqoAQLbWeM9uHgFrMCiKQv29pQWpvyJ2rX6nbXY416RXCoQ
         q8W8yfiQO9pkh1UWY1lZqX/tzcqUU6vxmIzJDBmubtT67ZPJSH+PP8Q5T43+zeJJsexr
         7PKwD/YA17wXrwx+CLiqSRPaynaemSFCmezzkwEXc0YFQNVUuGBRU3IH41KjOkNQzbKR
         g1Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562524; x=1797167324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=K8xQJyvEFGldx+xk6UkKEwIZW2ihER0ZBugRBKZphnWoSn2KIhbrI5UU8rKJC86QPk
         kjB0r34SRCJtRf3MKupsz4xCBVZrxH+IJjaL/ibEzOhbsl2xpDlZp1La0iZjJnTp2GPJ
         JL0zfrlFdkAVYMb+frO3cYxrKVQwi+UrXIrYBPUztMkX/CgcpZMjpuAE8ZVuICg4mz0t
         h6wVFJxJpb7ykTLwarxTwfC4WqRMUIvu8mzME9I8ag2dWPIjMvVhDS9m51nyuaD8xqGy
         KRRvTUD2VDfdzAxGsUQQdwSn81hoAZIVCiJefgQyea4QJBpopv0lD/RASrBR0jHaI6Wx
         6QQA==
X-Gm-Message-State: AB4q+uFfcoqFDCS+4nBeMkuXdGj7vdR4u2Yyi02wBpNaOQhiMqn+XawZ
	xJ759cK8GxCVrbTn4Iz6zKAUYR7LkcuL9gvFfuArLpsRBbeYguM5Vf9Z3ZldJw==
X-Gm-Gg: AZFdTZcBtUmvE3I07tTJzWQhQ2awZL6NnrxFlw1ZzAD851f7bjAvrwZ5B+aiPk3LbYb
	XbeXOjIP1CKmnmBWgH+SFDk1++dopDY+ptMguduy7m4S2L7uDJW3d8QvjVOzMk+CR/JTKhaOSbE
	Bz9V8+w28tHOCbQL1tRwvoY7GhgnFP0VEsuozWx2pYCGS92cHWZrq6aB/qoqxnPj8NTR2n5XFfd
	ExtJUkQK1dict1djoxIofhynYGpGl6Ql3x7UEjipMmrnglNTMI5ThGNtKn1YAeXVKdhB5TM5yom
	oujp/cgKFX/mG3lWkJUdVc6NZn2elZy/Fm+Qr2VOwszzJMDIXCzD93cZbbd5c2ZIRbhKX2aH9bd
	yZkWBo/KCykBOs/Pu3ZIPBocI6uMl2ePgZRO7Ld5YryFehHZH7EgMibbJOJPkmevEgHOsXtLpQ8
	0PEOxvehcYbBJv7Vqwk0d02WpwXtBtVP07VXxDGLBkfZNPJQWPmPYiOQyIdJRkYtZ11Z5SA2nfD
	9bP4xMtLYyH9YFWtlrnkb+ezj43aqgUzlsuxOGiINWEbHnp2zBCobDklC/QegjrWfBgXhjFeqDs
	1czLEkqnuKzhEh2Ou1hm70UpX3Q2/kwNkAfosA1Z5injnAs3rQ==
X-Received: by 2002:a05:7300:104:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3875216a3cbmr7645650eec.27.1796562524331;
        Sun, 06 Dec 2026 05:08:44 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm33348308eec.25.2026.12.06.05.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:08:44 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: hda: Validate codec address before executing verb
Date: Sun,  6 Dec 2026 13:08:21 +0000
Message-ID: <20261206130821.2740-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <878q22sm0b.wl-tiwai@suse.de>
References: <878q22sm0b.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
