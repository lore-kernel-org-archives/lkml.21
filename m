Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822839;
	b=PQNBPn27A5wlWbKpu0ADHO8lI6TmRsNumjBNK1Nts2ZKpMsOXfWUuDJKDL0zi23NglcN
	 Gko6Cxh0iZ/kJPK+UFuaBGEq8kEKkJ3Jyl0t1yRsg8TfhrzQIgTrNquxSoR2RZvlFABxr
	 2MV0T7aAAzv+J9hMkGX60nv95I6XBfsUoZnnbATpdt4BZZks2XnVaJcaUJQvioW+UBFMI
	 ByjfO0gp2xnB/3YQSNj6T6IT/PRcQJVuctX939kFotXRLOxp34fDLi3LTf6rZUrMzUNog
	 h9oD/7l12GiOtrp5O2L8P0VMHPBvJxFL4LFoM3l3AAI4C+/1uOouAIvvSC7Wf6CtAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
	b=b+SfOVeTioreakn5D4ypNJOMIl1givhQZodhb7K/xjSZkBAXDBwm5PwSvOx75fE4K6ae
	 QY1p8Z3mrllfgPtSClu56LpEPiDCbVawlSufL32Y91FFcAUanV1yx7rPXWKttKQHgOTLn
	 AetkW5i0Jc7fYX/V3rCNMH2StFEdWf7tP4so54EacxagSkGCl+apzkIxz3tAsZtyJYf7Z
	 3/eMg3npzIqaDXzcuQvu3p6SSWUfoYIQUMxgt9vT5UPW3pGNBDSmDUIvVRgiaWJoYZ07f
	 NPDW3OTA0fahP0CWK8yexe4628VNy/ymEHTAoBihujBQ1+1vKpfZbl3xB4dG9zAB4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7gNobUl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB95606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB95606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7gNobUl
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATBb8010231
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:27:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3ax9mn/ofTf58q39y3RkDNLG
	6KLQ7HcJYu0WopzqAB0=; b=mcsIl4MOM9h0kKWbXDCsyo640+9WnYSDq37zITJd
	lj5ScIB1SGAu9m6hmck3LMH7DzxdGdgPQHaPqFYR5JlbF03L02ruz0XKDPIH7rRk
	Z/8D/IkNJznkHgpxGGpft/+x9w0G0vEG3qNP0BXYa912UN1TGdorwgfoH1X0w5lQ
	+q/913lbVSJQB88y3UtggpHH9/ZgUOrsOO1WjsjRqeaDBOq9ArYKikAl2oOMlTzR
	JDzbdSLfLQnOzBYturgUuy3HW/iKDolMKaLNXfrG11Cb2Jiy3YUJ7vfmiamBka38
	z3hZvqcpE32MrQVn6whKWSHhDG6L0fUCq8PUhK9o0iMAgA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5918m3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:27:18 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5c33529so599969c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822837; x=1797427637; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=B7gNobUlWuol+n5d69t1knDjq+SBo/TxCdJEa6dqtG5rLOh3Rykw5J4C+lelNdx/aB
         bZj1oYVP9Ui4Y6fenUR2tYWQsOWz4j3Q4oM1JG7cMNYasdmiTCQlvOCsRVvoSP4THJoj
         WKUimivGMCEAZABE8vXCSRRnT5eqtXziMUoF0XwGi5NtJPQbZD78nrogm6u5jJmHy79X
         JgFjVjM7SfB14h2mWMO3koBDwuY5LXryZu9BVeyjvfKQg/+HOIqynpXvlRTeajN+cve6
         b0jnB9HEc7rjGffGsAcDbRBDFq8SswNpPv6eK4bF7B1Y7lgoP0p6pU/1K64mSMeJs95S
         6XBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822837; x=1797427637;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=hj3vEIvH9nCZpibt8t9duglSiypdmBMSJHGNzlmLzZpaP0fc/2wIkhTgSEcMCswp3X
         or7KX/6FOEwZuGaW1JAKhbVq85D49HBGjaB1lEQedXpOsSBh71S7iABMEFK6Pl+L9/K5
         WAzPNb2WF5WVEHevqLxq7eVud69x0nNHBYJy+gZdhueO0pXFc4Jwzj5HFXg5r8kJ3xH9
         gk5P3ZSaplZTZaOzAzfvg7JYR8g1bfabUFoy5qPzorh3D+HdpGNHW+RqLImlgWRWkJNK
         SPLk9ABeqZdPIX/CNZogQQbx7J+GHNr7VT9a3BntGcwa7XoEjbZGJOwJKKyjkwXDbFan
         W3TQ==
X-Forwarded-Encrypted: i=1; AL+hErE65ClENQGRDXRnFTXhpHJqeiComJ7UCfrgMJ8/G5mng71ZSZxVcGRRGIgTRyUC/9af0OyhIuEXi0ydi+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IHO5DyOPsA1wxQhHuMFkGTksDm6RK8DLEf1355GJ+0Qc7jpCH
	dSi9eccYlkdU+yUnQKBx+qawRhpvElfx2+9m03lgq6Rrv8M8dB7Xs9MOhFC+g/IzK6oONvCGXbw
	rQTokqWZNOk+Hl5kE1d4tIhooP8Rbtaw3mSrHblosVaDHtBOkyS4FxD22OI/g5WbVHDg=
X-Gm-Gg: AZFdTZc+/3e217LOGGY/OT21PjSnY5fsWwWVIyb0d8wu/mno/4T0Q6cQGj9cK/wyALx
	NDbFm4r6gLQi0GRo79Dn3M7TN8HsEg6m0/fHFCdq7BtlY1FHP8UhAGG1zthcggmq7CBYR9vR8mg
	OUqPw/pqmGSHZGEMvY+G8csAf1N3uKs6mgU/QCKQESMeHoQbnu2dKN5lAplCj+RffGWJE7NoQ57
	VjUsYDDwZfQCvWVlNFu9kMyMPW/10iPTvz2UgLJ0I4P7Lk3nJkwROaTpVFhUeZ8t5Ps4ZI67rym
	1VagPRkpkw9nlFctXFr9/OrC8QI49RXFsT46SoTuUhTQQWT3wDEqij5CPjT4LawLrVUDWqhzBht
	ty1dul2tmBrmdiB6jWItqFsTxU0jy2ZqSQak8gB5k+hwJEubv/vj0NO2ni5byqEAcPZjM/GJYuk
	+6Kq7Ic/7D0q+KUw==
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947445c88.1.1796822837374;
        Wed, 09 Dec 2026 05:27:17 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947424c88.1.1796822836914;
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm9627645c88.3.2026.12.09.05.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Date: Wed, 9 Dec 2026 21:27:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Jani Nikula <jani.nikula@linux.intel.com>,
        Rodrigo Vivi <rodrigo.vivi@intel.com>,
        Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
        Tvrtko Ursulin <tursulin@ursulin.net>,
        Francesco Dolcini <francesco@dolcini.it>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Chaoyi Chen <chaoyi.chen@rock-chips.com>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org, intel-gfx@lists.freedesktop.org,
        intel-xe@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH v8 6/9] drm/msm/dp: don't take extra references on
 multiple plug events
Message-ID: <axlXKDfj34f_SNVp@QCOM-aGQu4IUr3Y>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
 <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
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
In-Reply-To: <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Proofpoint-GUID: O2K8NakSt6cvpYmP5mZbu34NDhrzKCpA
X-Proofpoint-ORIG-GUID: O2K8NakSt6cvpYmP5mZbu34NDhrzKCpA
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b195736 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JkxURQyaf2HWDfi6YhsA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX90ZJHo3ZTVXa
 AyZSfRtxNzea/3GzkYmZGCn5p11DMEABEixHPn8uSz1oJaCM5n3hvOA/ocg5BzGfmYZBWxkCBDp
 ckgPZ8/GLMmJahXoOgUIX5D/Im6nIug=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX0a4EsQaRgReC
 HjIZyVWbKuvz5r6O+ss0SPrKNczEPsIbaZR3Lup2bPLFUgDkEFHx523uaZZT6fhznufEOytoWGP
 jzNRoAhIUM8T7VJdKykNRXryrtAFaJ8eF6WWdDWdXnixjaZdv4oigy1aSulLWlny4u4BuAfotc2
 PD2pYiYw7/llaMreUzr0RbGux06hBIaCuPYFcuWXUFHBtP6Onmg1l7rlerB877NidMFy3/PO/wF
 tzJVbPE66vYFYgdc28NSdUkrxzGLouzM05RVKjXqZbi18bUiOVhl7iuve/yTc1mbXs4PJXECOsP
 LvBRkoyT+WXEqslUIhdURZa0gJDy3pM/7G90fdodRBSwnxcfZpx+d1lPGVzedZXROGEb/fJpTAF
 Ckwrnqv9WaXE2xsVoQBfHb/RvIPo3kkXrOXo/WDelwYUR5qA8epIoK3uAmiE1DAAX7nL4HbsvVM
 jr+3EZL91GjnLnXKmrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

On Sat, Oct 24, 2026 at 03:35:22AM +0300, Dmitry Baryshkov wrote:
> The upper layers might signal multiple sequential HPD plug events. Don't
> take extra references and skip all further HPD plug events until we
> receive the unplug event.
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This change landed on linux-next as c354a5ff0cef, and is causing a DP
regression on Nord Ride/RRD.

  [    9.540062] msm_dpu ae01000.display-controller: bound af54000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541255] msm_dpu ae01000.display-controller: bound af5c000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541290] msm_dpu ae01000.display-controller: [drm] Using Transparent Hugepage
  [    9.541751] [drm:dpu_kms_hw_init:1193] dpu hardware revision:0xc0010001
  [    9.718545] [drm] Initialized msm-kms 1.13.0 for ae01000.display-controller on minor 0
  [    9.720976] msm_dpu ae01000.display-controller: no GPU device was found
  [    9.774131] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.827722] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes
  [    9.829897] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.879727] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

I just sent a fix [1] for that.

Shawn

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/
