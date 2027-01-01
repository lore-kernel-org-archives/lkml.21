Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842078;
	b=5GYNLrvXWM8qK+Py4qLJ+xzgkhaT1IpqJgWY/yD0KHWICw5n2AiOHGuC/LcyBtqUbutx
	 BvGyxPSXTjMuIVmhbAKoroqP3+BOlOP3kIpqjWWOC4uZZjr8thFp0ECQ+AD1SIlnwpFla
	 b3IejDfX7Og8yMxMdUUuOD9Gt5Wpvp5VjBhdmLnP+9FEP7s4h9Sf7J/pYjT0cHWHkBtmE
	 KEMhdjSplq52UG/I7Ui7xnB/igWvyC0uBbM1x8hemvNlVUwWuVE4cGxOt1h+HVxtBRrUb
	 qkFoGt0kKNYTjVC5RUv2Ut+AxBb5rXa/TWHRLkUg1sSLlcRGHD/axwGt02JE+/l7mKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842078;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=etCW1L0dksVl/f/QvuGWmFqBh5lG+TmZvEIZnAW0020=;
	b=BnMyDgU4+BCbROz1VmkhE60Wp/k5ZdlwjlW3VXUj7QLRQ0BlmDMBnTGb+5sSQVWHu8pk
	 MdXxbFmGiFcvhrinbUyWxy/4igu62PeivsTVgMkdTX5o54liSrmswMIVX3/PwCemGhDeV
	 Yylf+UloDvDfMylLvBGp27Ct8C9dvfkEnHG1gIkQ8FmH44N6i9503FLgVmkyNaiF0wE7D
	 DkyungBQHaHu5X0E6G/MalWJpLIIhIUeCD3OykclxmT2Hv4sj09CRocxHBxefNRjPNoCs
	 P4JEGstMazlQZNxYIOpauST3jqdLd2dKWRFi3d9zuQtuPsJtQJyiT5AiEndOousDmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=KU0WLLTY;
	arc=none smtp.remote-ip=91.218.175.73
Received: from out-73.mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811C5606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 22:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=KU0WLLTY
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=etCW1L0dksVl/f/QvuGWmFqBh5lG+TmZvEIZnAW0020=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798842075; v=1; x=1799446875;
 b=KU0WLLTYnjCBlaA1ufMejC2m//WfPvw4oVU+9GkZsbCPQS/j6WywHfV+LEyz586UtkKW20Ov
 NJmpmzC4F62ehYCZluFzEmb/bw242avgvefOUisX57LkXLsrxRPt4YGSpZVZTJ+3jNMQDQoTgdr
 6h4v86fu6QOZT9uPI9LAtYl5SQR4h8HxJPyaSkilkFrNHqEs4FLF1luOms2kK8nmYueMhSD80qT
 nCQ+yFa0l6U953SSP+Qzje+DozQnBsqVjhXQ7Fm+a9IpKcsIBwIAl97l4Bfu2dded2e5H5m0oud
 dkQBDH0hF0FUEO8V78brtKMpEy+Xi1HuHcQe8VG6Vinyg==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 82951ee9167faa88;
	Fri, 01 Jan 2027 22:21:15 +0000
X-Mizu-Trace-ID: 82951ee9167faa88
X-Migadu-Flow: FLOW_OUT
Message-ID: <30f08421-1998-4918-98fb-64b59c982b2d@packett.cool>
Date: Fri, 1 Jan 2027 19:21:04 -0300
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
Subject: Re: [PATCH] drm/msm/dsi: balance the PHY interface clock across
 runtime PM
To: crimson1984@foxmail.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/30/26 9:27 AM, Sirius Crimson via B4 Relay wrote:
> From: Sirius Crimson <crimson1984@foxmail.com>
>
> The DSI PHY driver relies on pm_clk_suspend()/pm_clk_resume() to manage
> its "iface" clock. However, pm_clk gates the clock only with
> clk_disable() without unpreparing it, which keeps the display clock
> controller's MMCX power domain pinned even after the DSI PHY is runtime
> suspended. On Qualcomm SM8650 (tested on Xiaomi MIX Flip), this
> prevents MMCX from powering down when the displays are off.
>
> Manage the "iface" clock explicitly through devm_clk_get() and
> RUNTIME_PM_OPS() callbacks (wired via pm_ptr()) calling
> clk_prepare_enable() and clk_disable_unprepare(). Also hold a runtime
> PM reference around phy->cfg->ops.pll_init(phy) during probe so reading
> bootloader PLL state runs with the interface clock prepared and
> enabled.
> [..]

This was already fixed by:

5d803e181196 ("drm/msm/dsi: fix AHB clock staying enabled across suspend")


Thanks,
~val

