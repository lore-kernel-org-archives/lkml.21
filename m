Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828981;
	b=SEd4NIVOx0BaMtULGo+dXVb4aopalnOSsB+oxf8VMj/xLGcDrQ+UR+ssUXA0pYTEcRfJ
	 eBr4JhkVx/OsSOe7xV1BnAO4PEex94YDtYr/9W6E5NZ9F2hpUbsLnvqJdDbAmYn49reKJ
	 w6AY9rcMx/WkWJV2t+oiPIOwJKN5Hb4OveOIoqLTCTbysyxpNA5VZMLNwXY3IMRONn2sy
	 rPsB6OTTE/3iJpH3mRYKjbFnIvVvqttrFP16yfUEbZpzrycTh0Mep87+2UY3Tu3mETDaA
	 pyss21PwpKO57zTxtDutXBftQbDVVTv2qxZnW4LpyBIW4CpHgrdLo0vE2HazrgXAjdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
	b=tZVNzOjpYqBXIeCK3XhUHwn64ceLtTSzn5Dtt1zMhsAfQFjTGCLYJF+qPXukgQ3+nXeF
	 WixBF1gTCs++pplfhkbrsiC+EjeZ1Ka80jXMagUBcJ31oi2CDSjkdQLEyZfOGqDmsQ5z2
	 +qbOEOw8gQBHXfy17r9x3dJLVwjrm6pbenzTPXQmKDHcCQ0KyvoQJlZLBIuxezK3rcL1C
	 vayGDbyLgpKgENj9lpNlfgl3o/dFVbX64Jw8NqTVb32EBDsN8gcgtI/jT83muRoxsDBb4
	 AtSzoYib/m6zjTRJ0OHrB20VXJgiioRZNbnZomW3frCEM81agfLcoMDkecll9cg2/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C8A606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so9756673c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828979; x=1798433779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=JweBMPL3EpQ+xkBwnDCwFJ32ZeeBGLL7VNURuMlnALPWAr/uFa/spNndUTmRuzXOKC
         7GLFgosqwmIWSJfy3BNsxN87MkuHQnIEfl6eUVJvPv49LGNN6SHcEHevHB+OQdYMF4iM
         /dO9fUHD1cFzfwfrSLTBY1SOu/SblQ3G3CF+79wrg9bpL7VZIJbPFbOHT8gKSdJjm54t
         +R4me4oMSEICJlF8iw1osmw1OASGzszpH4iFsbjS8C0rDuh/+Jbx8Gic5PQ4iYSD3q0P
         IGEkkxuxXW08EjJGUAEnFQO/N2MkJ/QqUDB4SmYPfVSMSGQnbTKmReWmEkdB8K/Clc8r
         asSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828979; x=1798433779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=SeXPWek5N0foEvLLwwAle65t0O/Yo0zsIZRTr7iCB32L76hCxAs/ZbTF6rN7gB9M46
         IjQliMYLXMqHvKn3vVAArv4++VlxC/I+sk48a/922j+Em3rhJdXMyuLXnVbaACFnZTry
         jl/MDGETxkIHKkqWxQyp5RW+CoPuvNc6oMDM891KxcsKg1+/Skh233pFRNvZcsZStrhP
         ZQCpzs74L4G2gSCEZ+8UjoYhb+Wq8vxvhVC2W0Jr2GhPGp8wL26Es7Q+NiT+CPE81eX+
         6cqJqAZ8hVUyZpYD6ydzcjfi88FzrmvCbikEr6L0lFJPCIoJ7FQyaQ//srF1hCThv9PM
         bYMw==
X-Forwarded-Encrypted: i=1; AL+hErHK8eVohz/jLcXm1ftEHUGAcjCLASd2Nhz0ieyfYrdIkiJ1G3AYDo1nli4tT9Ffj/3YMpbol8Gm2cMbQdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9vcvVZY8xzYVF9Zdl1C2wi1HU2hty5kZ7TyfQwzT+MDnxVrag
	P1pEON2HwSSqYrthNWT2VZq0UDLdLVKq1NnN2KtnzRWtzQ7O54KUTpcNUN+ZzIjLQkI=
X-Gm-Gg: AZFdTZfs005HSTyfN5GoCIT/BNq6TsW6KI9cTilZ52uLOINAtvT6IOFN6tSzigOAhuo
	6gCUUYqlnGl7zIU9n+A+6mcOe5nfQMb/LzaHgQ8MOpUJy0h/wMFs37wTekRk+iXL0velRizeoEu
	Epz22p9g6DNVTtKp1WYoHfQPSEG0o1Kh2EGSu391BaInP0pb0/lxXJv4uibb4U0cJ68e2Gjb82g
	VS66qn4YALB96KaxQYE4FTcWCukDVEviAVU4KV4a4BOC99xBrzEHTyZ5ySXiO36sLP9w4BWL43y
	dss5zvNg5B0MH4WuVCFNVW+orVVU4VOkeXOPliTQvBii4ncUVZE02T4uyUeGIrqnsFQB/HFYEcK
	uxzafXDdLa18feBdA4dtSqMMejZC/2mg0ca8lmgUahIOPlnso7J/kQZbb+7lsfdfdL4b9+16rgZ
	soSwXzgUS29pYMNxs7Hm0mzAobK9l4gvbbnGZsTBvqK+gyDvGJDhA3YoaQfM+lcat7dw8bXm6BI
	32R8N9KVLa305xmIAYeG41KIN+Qb+MB6JIjN69HIoKenByyVupu1ku649jfAMEsrtlRbwx+cJp8
	sk02gcAw67Ps7kkyCoRAwtjVsvgdnkOMrjSkx/0E06NnJL6SiFc=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7983:6b0a with SMTP id a92af1059eb24-1c1c1a16113mr5175151c88.7.1797828978994;
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20093652c88.12.2026.12.20.20.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Date: Mon, 21 Dec 2026 10:26:15 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	Harry Austen <hpausten@protonmail.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Message-ID: <ayixb4IASHg-ya75@vireshk-B250M-D3H>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>

On 19-12-26, 01:05, Dmitry Baryshkov wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Some functions may not be very straightforward to understand:
> add kerneldoc to some ones in order to improve readability.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> [db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)

Applied. Thanks.

-- 
viresh
