Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201653;
	b=nc7FGrzrd+mhtU/Al5fYSpRoiEMzoF+g8vZOBLIPqeywpzuVZIxKFX2ocWFkGL0D2HOB
	 TSX6hFnopU4kiAyrnsXz4tsMpDq+rjqVdG2XYxO9g2GFlydo+SaIepbvrraYJxctdnZ8n
	 EB0PqSIlcu6ig29EaAdkgpNdStMaDWYt28hutd/WDHIZd+5E21Ujqum8QgG3ebIjPo3Ts
	 eNU2bKinIm6HmMor3xB0uXgtM1n/ixowpoRo/ApYzEHbjuCh+R1TpClpCHMU/cdcZzB1h
	 deWXgOXmO2asGfXY86cm7h1v1Bl2R8lr9xASNv2zECeLBc6h/dPCx4+p11WzpG7wing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
	b=WBEq1f9RydbJqaIqMIij+z5fGdbI3qlF/ZwLwM6HCT0rzLDHfLReR3yUAgZdPFX77yQm
	 qoqcdunuWN1tLJer924wvrcedx3ms3cbWCoJGwdhI1NLxsi24aEgBO/nZpUYfMg+EWLEM
	 vb05Py2qHJ5nGSeHqpqWQsTurq2Yi0pPBg925zW05M0Ug1KmuTr9FsTbp/dWf4pLfablJ
	 MxGIggIrVLlDgW2L04SXqn3ydtExFzYmZawVecvwWp2Rf3eNZrGFgUPWHBFgNAUh16RyY
	 mrjP6bnQv5T6aG8HhRwfH1tyPtiEB9oAou+G0SsL3PY1+cJIAGP4i5OPlt5kf3S4gbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="cb/XVQ2C";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF70606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF70606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cb/XVQ2C
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55eba406428so40043221cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798201652; x=1798806452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
        b=cb/XVQ2Cf0V35hL4pd/R9SBxfjF9CLm7XYz+/VFqjl0fVfhe21+M7fGmtAt+b2SmR4
         V8ApkXWKqr+3Usqhbjbuudb8fbg7QF9gdI5gWT3e1Avha9bOG5Bg8G5Geo499eFXYLGu
         mya6CRSIj6ZhPBY6GRYaWPQrXLLhTS/QoU9trDMHIzTwANBqQwyxXqXmoB2HeOY+Ac70
         IymEifchTzq4UxePSOI1eQ8lZzlRUUtQFPwv6GvHG1JDdnmmnoKQZcVBePR3pvubD350
         yv4Th8BVHr1HHSqDGlQ1d/kj+aZifFHTwMy5E6uhkzix/Y7/WfH8RyZk31ZXJejqodJ9
         W5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201652; x=1798806452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
        b=zTNz6+xBvCO5JexPH4iR+eKaHJS2wM5Ula0O1r2UA7V7d7I58QkhxCQmvgBQDC0OCh
         plS7H9Goz4cJHg1gJUL4/Qp/8u+OGCRx6PL/I5IEAhBl7yBK8BmOSt7aMBNDfQNG17jR
         r/mhAB+h6DO39LwXpA/KxGYWq04ZNR/7zPfKVQhDZW6IsdKkswgovhYwoATwRuqxzhdg
         i71SCMcM/H918Z33H8vt3Rs75DDBdORHwklhUz/V31GlQZwJaxcFdk/82YLi6q124Hr3
         o0vWu8DZc/do1T1dmpHecJq/a/4IkurA5vySrevp83P8ZnEsZ4Dveve5UpkayZXrtIHo
         0swg==
X-Forwarded-Encrypted: i=1; AL+hErEQ4qQhVaaEmHFMo6ehNNtH/rAt3mBVwG+GPYl8K6cQyFL00foM8/qE6I2BJCBmMa/E84gql3Zv/loqHdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGbfhSxs6nPv5yHSg6GzTt0Tzb1bEOxk+RCmv+2tDwqQ16GeeJ
	ax44/YkQDWSXoHCbnSejfF9zcp34fJN8acOtTs8K4ZPFxICQeVk9Vpic6s489Nv0qb8=
X-Gm-Gg: AZFdTZdnZviwjNd7NEVSikXzLv8kBvD0XDMo2Vktqyel6SaBNeLDDh1gE+VMGT1lXXr
	UrgSOHLCaTsp9vpBE5KVFWraCoQVGOpc3BLoHTiXvCsL4h+sAdIDG/z5ZT/VjuGh7oQ2DQVoMXt
	snUskbko9pAjcwpawr+9KGDLmrbXJRDWQfoKs2T97OL6r6dngfJhQMCuJt7tWeEMm2fTFnOaWf9
	E0GI30RfIeHc0wbrmRap+dSvF601LNhj1nay/cfhOLa04WhL4slVg4P38mf8GwCGkVsUEdSqIki
	C8ZsZksZtqJe3xd4FVoZcidBBrLDB0MlbkGuYA/Z1MfTW3E/jyzGk5lyOQbgkvPdIdArQg7c3aK
	1ZlxUC7Lq3IN0L+iihnKXE2WUSi1oxPbi1lVlYlvsXaed5O2Ro9dCS2Z3e8mC+Wqjts1Cq1v2Ic
	VlglXpiRaKt6+ke/Nb0pLR2BjbSB8fTGrqV2egGKU5iwGFN3ceAvLBhbbM9xOwfCAiBRhl3xQ51
	lqySNtiHmXvmttwRLNPlRuBkWGGQu+TdUCEGnVjMXaiGYH8s4R/P87vOC7dUDzLJaxwu5CpFuZg
	TeEBihNN0eblpbXyz1nM3zP1b6E=
X-Received: by 2002:ac8:5a47:0:b0:560:45f5:ff39 with SMTP id d75a77b69052e-5608f0b2bd2mr187382681cf.0.1798201651786;
        Fri, 25 Dec 2026 04:27:31 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm157588336d6.6.2026.12.25.04.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:31 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Burke Cates <burke.cates@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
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
Date: Fri, 25 Dec 2026 07:27:24 -0500
Message-ID: <20261225122724.9187-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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

On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
>
> Burke, Liviu, what do you think?

Yes, please -- it is well worth getting into 7.4.y stable sooner rather
than later.

Without it, an otherwise recoverable DisplayPort hotplug hiccup turns
into an immediate EL1 synchronous external abort and often leads to an
unlogged hard reset. That is supremely annoying when it happens in the
middle of work, and on X1E laptops running stock 7.4 external monitor
hotplug triggers it easily.

The fix is small, low-risk, and has been tested day in and day out on my
daily driver across normal use and 12+ organic -16 hits.

Best,
Liviu
