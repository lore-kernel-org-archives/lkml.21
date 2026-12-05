Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481727;
	b=3JpavKoBT57F5WDsmbYBWDXVlBEEPfl4tXMgNN7Kz1+fAFC7iLbIIDjaiUyPnBHfG1EP
	 2XgsksStJ+8JhVJwxx/lTtiXdCstDFD7G5ekc+jnPoHwr68XYO5j1xs2J5h9yG0kFmmzX
	 xiMTyGVV9J3hr9RACQV2GnEqhZqY5Q46kMDdglZM0aB+B35fkHkvZzoM1toROUHT8TKNI
	 wHYXA+YUDShaRz1M2pMd9PWXN5RnQ3DYXaN7fa4R2uGs3nUNI0zNTeL9fUcRIirh3mbyF
	 Uy7eyvMpaDzsTbwaSD7jyr/5qfpsO0ES5tW3UnZnrvY5MhtAsb0gPqisXUqQeTb0L7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
	b=tQWX+1bU0yO44WZ2L+1xe9/2hg/eh6UBOUom8ZGPsKXTTB3UfLjtLtwxQVKzcf7bxQCN
	 q2x/pF0NNGSDHUD4KUNLqin8KqqAgjASuuKXXy2HsXoxR16Ipnjo6ZtIi926n4PYMAcHO
	 DOGISqMAD66DbU14pn1sxODM/qYB0h3RZtp21lkxsCRhL9tHqZo08AwsjqjPymenAHrrG
	 NfcDMD6bhyocTHdfVE/03DNP6At/K5PiMakFfEZ7v0R83bZ9DRnNoN2hqM2cqJliC5rwc
	 5YLF7x8sOe6BX8vfK63A9gnde9X69EzJD2xGL2ItSwkbYuS1P+kDerihR6+3FN2s3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lHSgyrAD;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87312606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87312606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lHSgyrAD
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92125687442so20763956d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796481725; x=1797086525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
        b=lHSgyrADnurUtiQFyEhKxaurwuJjKMVa/BK7VQvRJv5SQvbmNchPtg/AiEtwqegSs4
         EGtMOTFCUuoJzOcVWdeQ0mG2YkWas8dDeoHZ3b9HOwgiricEC6J7ny/TyHkT6TY5EFpL
         t19J7En07mlmassa4OZayu2Gj+O0nWEC2kdCskqZjPHYF5I5CtfCi3uCezKU36UNP+Nw
         DPB73nWOQnIWUmPXDFYM8JtCp1/d44sHA3C2HcHuhaGK5NZMy37U9NiJVNTHICVu4rUv
         1lsFYFlcQeE71xbSh9qV33RH9HA6b/CiZwCqOpog8iyw20K8t4LoxrsmohAtTgb6djUb
         ttmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481725; x=1797086525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
        b=NMiHcay5cKiPkSGqrZVIk0fkK5bd5oQGj73NVgEIlcgFvtaCYwLCbY6y6QceJlJfZu
         h8TQScOFZihrjsGzRvPCcOGBNYwVdHp4XfPrCH+kFFm/qZSBh1JWoeyPcGK8+kNm0hYW
         hWyX2WQzUG0rspgXQCcWRd+xPlflmLBTcV0TuPMUt6EwFX9PQs/DQaku5lk+tFf4YVBo
         dzwc+pQCEDH9hg0KJxpBe+IlOLhouRUrPgzQY/2fM4CW3Kg6y8sgxxlACXUDsJNMc7fw
         biHihdbK/JwZKIVXofimJKmXlf+wcOWZynKyWgdcoydhVSB5QvfTI5Kd9vFJoQWmIlyl
         uW6A==
X-Forwarded-Encrypted: i=1; AL+hErG7ekhyiBzDRgBbIMKI9syYLRqHWV7aL+8aPRAlEQPJVWKDUbXyIrJ1B48bPqIYMM+js9KPFtYifGh3jWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZaYEMZSYkpYaD6nxL6Nunq/B7opWMKs7jFDCMCOH3SRc345bm
	j5mUc4m+6Y0wf3oRA42XE6N7pOBjUy6x2zxDULn4efN7KPuhYcKsYbzeFgIOcFeg8Fg=
X-Gm-Gg: AZFdTZfNOIvuGYRnDZeHR5G3HwJQ6cjDGCxlpYEsIjFCBKKvCf2j/57DvXb8LFq/m0w
	zZ4XhTikY16Bf8WDzJz/tnlYEDD0Y4GJ453ng/AwZHNXlw6ge6jQzlF9qi3yKxc466oUXetZpZl
	YdSSbx0UfTUIHJ1MZvxMF3/cydSlLye56vlCwfv7d2DnufoF7r6bvC96fc388n9lEBtFEEfi6P0
	rTTXbi7WP+NA+ayEIOc5lXGo86w3vb5Lco0WsTmob4sJfimUpRTWCdAXG+yc914qppiPs8UTo5O
	DXOLUyXBFapaHCYNxDwxLQ9l/aA+5BF5ZF3Y7mqpOUBn30/k3dVlsXvzAAmFxewPDEgXLmpg4Ey
	a+lrrzc832dmlzu8FxpCe9+RXKMzxJ7ZBD07FlaOt7faOKml1P/tfkX1ROO7jJPC2JaOJmJ6wwk
	LArIfNnqsngVuiYbTldw6mQ8e520u1ZHx/g0UGb3epI/N7WwaLgiIO2F5t0SVflMWxeXvNN0ADz
	oIPsoGU5uRlIoWEmb7lsBzuHOTjMZrT9KFRhxbLFfQLQ/OWQXjnMyKvg6ox7iaujywx7inb7Kja
	tip0rw==
X-Received: by 2002:ad4:5c44:0:b0:921:39bc:92a0 with SMTP id 6a1803df08f44-921e23b9c15mr81552856d6.5.1796481725402;
        Sat, 05 Dec 2026 06:42:05 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::4])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm47436766d6.3.2026.12.05.06.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:42:05 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Burke Cates <burke.cates@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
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
Date: Sat,  5 Dec 2026 09:41:57 -0500
Message-ID: <20261205144157.25843-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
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

On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> A Tested-by would help if you find the time.

I am now carrying this 9-line patch on top of v7.4-rc5 on the Dell XPS
13 9345 (X1E80100) as my daily kernel. Normal boots, external DP
modesets, and hot-unplug/replug cycles work without regression, but the
organic disp_cc_mdss_dptx1_link_clk -16 failure is intermittent and has
not reproduced yet on the patched kernel, so the !power_on path has not
been exercised yet.

No Tested-by yet on the failure path, and please do not hold anything
waiting on me; I will follow up with a Tested-by once ctrl_link -16
hits organically and survives post_disable.

Thanks,
Liviu
