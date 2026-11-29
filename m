Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923231;
	b=Xbbj/m5H1VVfFsrcK/ykEVnGaYz4xj7tmnPgRqyVcTRYNEl6z9UDk44EQOq8uWL9w0mN
	 57VvwzRMXFIqhc48r8QfnCMJKBVqXVT+A5KI+3zWuVcBV3afQqIjU7LR1Jmawd0guZ7pq
	 qrE705QoQXUqhZ6aqJ4m5QUV9KBRLLOx50KYG2+LdhCkZqTEyNixjlh0nIjLvhvu0K0fG
	 f1VBGJCayjjLNRPm+sxnq2btQnGlvHID1RlrDlVNLPLPWPxaRx0LiFkBK9hWDfcgap/l5
	 i9z4tV4iHoNjrThILY2bC7M/EBknWtGI6Hgk7VhgZgS8izYNW4qerQHuwYku5l1HeeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
	b=c7S0jyKgUwodoXKK/qk6M8mW/aQEz/nbRIm3VLfPycQBofkcLHPpWvdgPhPJ2sNuMQuA
	 qmF9JWE/MatKtm/CUvCK7sx0/nnLSTrbS8GgfeEY8DtcIbuMMHoCXB3rEP53BF0Gva2Lb
	 KHU3wklOkWtTKK0rqpBz97oFU7NYKokFeXxwExx7Yd/NDTxkv6D9rKGO22189DvTehe2S
	 fj1AgMQ9d2J8OApdM1ha2XofasEqRztmEuuJx9UAe2PTsf5nn+R/14nOUP7eEgUwveOS9
	 qGQpIahEksT9FV+VuZCCMlJBQGL09WZm3a/eYyUlYmEcRcRO+rtg/JGRS/cAy5xsf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I56rmfDT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9025B606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9025B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I56rmfDT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0G5Tn1454292
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=; b=BvWwo0E88hc4fWrd
	FffQ8OjK7PCoZiFcBEo2t/WfN5dt5J7NuWGTTpe1BF413W+EWbcMSlGCH3GN6ZA4
	OGca6N1s9/KvqAnjSmqdo0W8QYWemYjITsc6Xu2vmwpF+ZSPIeil/ug0R31AyooR
	wcSD4imQdLZ/1hDm7VkR+WEhXj8ZPrCnwpP2mn/uJNxfkPnBhOyBdK4szxolnTeT
	e5vLepoB4nmUUmsEpReJepZezjvIJwgItPoZDHc0icAa7nuvhqFsDrhY4+YuR8nd
	9TqI5IlQ8wIZz6O2euUF+XGti/GBKlBaa+ApeDTSt7EpryKY9pz0ZCgZ5yPc+Iap
	e0ZjuA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89a1yp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:33:50 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4f7d6b98eso135546137b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923230; x=1796528030; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=I56rmfDTVfGLeVE6NSrJXxjEpvuEgNeLBVNLAp8wAa1FVZl9CgB2/uINc+H0uohA17
         BvIR3IrW3HOiBsB0ATvRYR9r0Wv0Vzzk3RKufgH3Dc5twSY9zSu9Rez4VkdXNE3UJBMx
         On0Wbbe03X26brK9PtI4bedOkqoBLrgjj8+js+jT0HHedg0t2OFEJN39GwUIX5U0vRAg
         os/p8A59Wdi67zRxfvmBlVSKpVEIV7WH5+bu8tKaWD4cEr8bNj33EWzOrae8XYMMMZ5y
         B95rdtSXdLeIX+RIYhQqDpVPNlTc4BuosFRcWdPQL8xwOXUyD2wdLFapAnuFu33ggjEv
         zbhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923230; x=1796528030;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=XkaDDUWRfhKcGOkA5+4K34uBcTu8vs54DZeaSJgSO0/9IlfoNLML6KhCUhCfJe6x0p
         FpsNY1O1Id8BB+jFM0ZfeffH/rrZaX+fBpjB3evaUQhO1wZ0+vgRBVR+1O5nZWTvkNH+
         tHD3lf5G7hgpdZhp9SisF0xrmdt9v0Qno2GsacSBWTbKUUOCdrZAXTM6f5DD1hp1CjRO
         3sjCrnhmB5Hs7FlxdiLz1gH93v8Uhb4j2v3iCqEjb10oAE2mr2AKlLhBvFUP3Ymw9t6d
         6OTMhHhM04XIbJx9oi5ptr/Heyw1o+cm3z8N7fMa+lPzZR3+kmoyJD3cs2Zt0wdq5pkD
         ekzw==
X-Forwarded-Encrypted: i=1; AL+hErGNLnfNQAQzj1zg+xWnKv12bb8qjy9a/MYHOy5nQ02nywA6D5Krd/nJnKrjqiFaqifC8C3/91Nambhy/j8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F8sXcVjP6sBjuklxbDFDiWOCf0g766NEpA89Uoho3Kl/bILyE
	waXhZHcKtJQ+lewkuTb8yb7bgIcYNjFSQhzQj/PntBRVv3WG30g0ouBxN6S75DyD7G0p/4Iexqm
	isLiB2C8/S3f1wY0SACi76Errts8faDyYG2R/mUJJIRoCZJc+yqigfY8NhY3Y4c3/kXI=
X-Gm-Gg: AZFdTZdM6MlPtokCUQJ5ih9J8z7tbY8JXVZE3pQmP1/UktFTCZIrxh3G2lawQjn/Jq3
	dJqBMSKwFVkTQ1nub+lVwEhM+hZahqtGIicnxFXlSJKjkOGravwqio8vbidobQ4kn/QS0eQQ0MS
	KmDU2XsjwVZJiFqbRxj1yIRo2/Py4Yu4avk+YiCT0bBc7RMXsWQMjW1VRvDdL8RhkvlIpDhjcby
	tSDuiUga3Txfw99NdR0cZ26+PanavSjU4Zfd2GHOTIuyuviQ7VO5bG3h74dCWVFx3bzW90MKUAW
	jMu4qIV3Xl3Zv93eTWXoCn40oysKW9Y4FNuko4/cuATif8jJ4LV0sYuzV3TbOWMum+Mqw9OMBHw
	AVclA6u1u2U3SGDVES2my9GJEEuRwbCO2Y/4CtSoEg7hD2dh8opfc3tNO5lVhBbrKcimTSpS+Fv
	xr99eSVf4T/Q==
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472497b3.9.1795923229705;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472337b3.9.1795923229226;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm110791247b3.39.2026.11.28.19.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 22:33:44 -0500
Message-ID: <31bf13bfae6d7778f472303bfe101b32.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
        devicetree@vger.kernel.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 10/17] drm/spacemit: add Saturn DPU KMS pipeline
In-Reply-To: <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: RES6xKv9P_1E8jWpMye3JVUMi8R4FN3T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX+gY5wdzXopea
 m8+jnkH9zSZtz+KUxd00BO/mbmavj6IcAljiqdN8YlDnz2jaUlsezATYC/G6gjzONqONOpaMfga
 m2x9gkJq6HqpI73oK0b6peWEpph6ekE=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0b9d1e cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EeVw9TY5Ke_yehSuVZUA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX+dcdqZ2Whb4E
 YIPYU09HvAekGklgFRx4X9nBTpl9AlgKt6SkSjjz6mOIUsr8sOH/LqT3zO6emiLvdZxRtgK7J/x
 YdC4ZhaKysPt2QzLfM9dqQ7rl7jScsmsyimjzA7+nREWy0HE/iTgg/m6V1rv5mEbosGOYerIMpf
 NBiOsMmUYhYgWaH0wQgCM/wckrFggZuz5mkyhKq+bTf0qmimskh4upTTwwqz1TDuLWKrq/vVBEJ
 ZBWElWaja4F4eM8KRYuHXV3xbfurD389MOjFvKz4D6rnGWP8WQCd58DH+8h0fbWsC34DLWZ1tr1
 u+yBVparUIugz3zFHVRPEDj0pAoUqxue2GXUf5/zFs39Nb4OaX762NloslB/1pvjI9MGl6naxUr
 Qdqk7zbkTqn7LE8DVq7gVDJ2JvZKzSuBrK6fv/tgyr/DIcGXpUCmkC/KcYmaWw9e64+J4bQWxBg
 q6ZsJTsTMPWBUGIpegw==
X-Proofpoint-GUID: RES6xKv9P_1E8jWpMye3JVUMi8R4FN3T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290013

Hi Cody,

On Sat, 21 Nov 2026 15:40:49 +0800, Cody Kang via B4 Relay wrote:
[...]
> +static int spacemit_drm_master_bind(struct device *dev)
> +{
> +	struct spacemit_drm_private *priv = dev_get_drvdata(dev);
> +	struct spacemit_crtc *a_crtc;
> +	struct drm_device *drm;
> +	int ret;
> +
> +	ret = aperture_remove_all_conflicting_devices(spacemit_drm_drv.name);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to remove existing framebuffers\n");
> +
> +	/*
> +	 * Bind-scoped, not devm: the aggregate can rebind without this
> +	 * device being re-probed, and each bind must release its own
> +	 * drm_device.
> +	 */
> +	drm = drm_dev_alloc(&spacemit_drm_drv, dev);

drm_dev_alloc() is deprecated. Its kernel-doc in drivers/gpu/drm/drm_drv.c:
"This is the deprecated version of devm_drm_dev_alloc()".

> +	if (IS_ERR(drm))
> +		return PTR_ERR(drm);
> +	priv->ddev = drm;
> +	drm->dev_private = priv;

So is dev_private.

Guodong
