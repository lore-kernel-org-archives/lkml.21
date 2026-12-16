Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428306;
	b=yBVbAcoa3ReHMGm+cNAmujTQwYb/9WHAZnrqQKSjr2rYym0LzdtDEItnUfRsA/brzRJK
	 V4Mqng/JaqB6fA8H9MsVyZ1Y9wB/3/xUr4X+iKv3IrtQ7obedYveG+zNOJiyi0d274hKV
	 yKM0vCut+YYiQGm9ktf6VMod+J+mdSWQqYuipnm8q4fXHYFxh08UzxxOpeK2acO/2SLzH
	 CgpJI8YkO4SKhmwOfYIPBuao46ApSl6YpDvEF7ZexcBCLrsT+kzDrcH8eg5vPKS3zYASw
	 AR0IFRZBGp5UX/8GCosZ9BOyZIPxvzero/edtsOATPrGdFC9/xNZYhtUduL5hdG9nBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
	b=Q9Rp6yjb404xxllOjp9wFzBSg/+Y2/A4uzvaO3EZ2kNk8qNLx3uX/pthcNn2WRCL7Kbr
	 Yhk9JH7y0QsMu2g7sJoslzGT+lDVkgurggQkiPfFzCutv5JXq09POWMajngctb7UvI9Tc
	 RMKZAgdHUPBsgT0wvp19VkHJoPPisA5sE01m4vKaG35lIzhGAIo1lQX/WgO2x/deotPmy
	 1KdvU89GY6WlG+uLuIPTo9T+fdHWFT/POBOg0POPXu13glx6HiiQr9khyN6KpA6LFrnme
	 afxDouLCOhBYL2PYqZadAj9QRIS1smtSb5/gA88U1xAt7iHi6af6tQxnHT8tp7xzYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMdiLPvU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pv4PqsLH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1509B606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1509B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMdiLPvU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pv4PqsLH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLxP258930
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=; b=NMdiLPvUZvGbRdMj
	MRPqJ3RhCnCh8IdV8DW4Jz6mF4N8e7m0/2YBRcyv/iBt10Dm0YFaCh/7/6AfO83k
	4Hbqt144ATVyhAcu40pf8QCvYh5y66kpOpaLRE6xK0suXU/xZxcGmHP+mZkmfJ87
	HPZbXdnmAG6N1IKA6hFEVrGtrZZO5chQLQWadX+zVjcsOdEvf3WST4d+/l89wl5P
	kcmUjVs+px2+TM/Osl6QyD8jbs5ed6SLD9UZ8kxLhzvBwww9jCGjqOvUQVyCeVNh
	UGYrRGBHYMNYNBEO9tHBqTWlvOYsFjwULf5ttmQ3ko1USSIQIDuGEQtxlUW0yDnZ
	smJT3Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gykg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:38:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e38b1d393so3754485a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428304; x=1798033104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
        b=Pv4PqsLHcYifYrDoXaN4HjVZfGmBuZh7QGm9s4Uk7I/69/YfnNkH+Uvj/UZkTagPxR
         MlvWGnKSl6nuQHK+JNwXza7wf+tO8iwt13adXBEaP3TIOTmd7bL6meLzfqRY0r8tYOnp
         pIgIV/IZZGOAhrLCqHYfAt3xmIRJ1jBrolws2aQkuiAeFD3ObNffZ4+YQK+trZibivtV
         vc2xTlzw9KZVnHP4qqD9T8L4S7osrXXdb9WG9WD4KeIA5zFOQuo53SSAgV9KDjeam2Xm
         pPd72J3uKHvOy8N0uWeUZ66ETifhPu61vCI1Fv088iABGquuu+NrCgUIdcV8bsCBY5P6
         pgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428304; x=1798033104;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
        b=ZljDVbeD5MqMn3yx32abI9Ea+2S3AfHw07AUZKsGW1Q0JVQ05zYzR7/EQopOhyuxTC
         s77zDXpQVdy7tDnwAuVbil/ZjROP84CcdK3m5w9yAkAjwIF4XGX6KKHAE2xryAybH/k2
         Op+P4IvdN7arbG/CJUI5NKGiqpqWHpoyOGpYu5oSvmyGErFI2jbQLTY9xlUK6KtNT6Md
         hxbu1u8B7BPlc8QD7yA72UX1Na7QHQwkc+dOC81VfGY+7ZhxT01rJIqOX8M3gzMRPg7t
         lOhJ+AkVw19JT6WgIaIOgrvbdwqPKJfZvgz7HcCd49B1JsPeCXW9WG4jD6Mq65CzrX44
         /4iw==
X-Forwarded-Encrypted: i=1; AL+hErG8TZHMHwXA1DEozFWQE2slxAxu/LOFKwzrrPJDSgW86Q6r6gzBKmlmFCQpEIGFI9dj5QBJgSlDTeUsNts=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyCe6/EyKMqWVrUzvSNeB3CzWg/OnhRJiNNG0xAv4MBpSK33t4
	X5TvVgEYNU8G0CHv+Qwu5Q1TbJLTOEVJaWPc+6Jvle+VoPB+Ed9nBQdtCm4RsPmGx9GPHccqyFP
	EqLVsDOymdz+FQGhowJHHnyfWFDHoPsgvvkvSBvMLll3ltxWJQG+di+fIm3LV/yaMPk4=
X-Gm-Gg: AZFdTZeEnGC5xFUulO2KtPq76wSVeKR/tNuU7XJVyQbB5YE/hL7ewqBbRrg3oBXxmpU
	LYLV4r4wSRUV6dEjswLxo07A9wL50XLC7iAcQsCLwvNxdau/torgAZ0fBBBgspJTHTwJXIuCjti
	vttCrELZbc5ZJtzxK0C+brBraH76dpvNCslWI1EsZqGFogrfe3dXD5et8icRpUfLzeWpdYueTYt
	t7Yf3Lj3lq/3zjgiYundP/nTBlPgavWrzQJMemL90rTMa3tl4gEZUaWiiDTE8MmmD+/1L8SWuhL
	JN+KGLPcC/hOPyKfBjq+yudl23d/oDS2SN3t87y8U3HJTdfjij9pntgTvsx/nINoIDCQcJuUMK6
	owxPNtYGa8v+eEX0NYNYSpRaLL6vwAakNkmZEcLTEN2pUIvRWlqimKBz13qe0z5qfRHsijTBxW7
	cLtVHZ4w==
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id af79cd13be357-94d49c05617mr413502185a.4.1797428304108;
        Wed, 16 Dec 2026 05:38:24 -0800 (PST)
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id af79cd13be357-94d49c05617mr413497885a.4.1797428303622;
        Wed, 16 Dec 2026 05:38:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe53b4e6sm1083537a12.22.2026.12.16.05.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:38:22 -0800 (PST)
Message-ID: <58ab300a-e5fd-425f-97b5-9ca26cfe56b5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:38:19 +0100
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
Subject: Re: [PATCH v3 05/11] drm/msm/dp: avoid synchronous runtime PM put
 from HPD IRQ thread
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
        Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: f9vbnToRBwLpMM1AtuCe2xvzPI1Alwri
X-Proofpoint-GUID: f9vbnToRBwLpMM1AtuCe2xvzPI1Alwri
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b229450 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=fS2nM5CqOGkhJeq0KvQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX9Wr7OdspapuX
 FKFSzm1aCSq4YMUn51jRY4CzoroRgMEhh9SJWIkHU6BxH6gnwtrw13jpYddtUMP6RVFhe8fR8w0
 qlYZL46d/beY7wP6tFpItcF4JmQKi4g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX3Wg2LLc5u+ov
 DE7qHFPPWnuBtuQD0MqrgVxUMLtNmMOnJX97ziOVcUJ8ZP6bYjcqlUt1pA4yZBjQTpHDnjKIPVN
 0VHBC1RYdPz9B8fUvCbMQNiAJaPabd9DF1SAeh4rhWiSfrTaXVACRTaI0R4nLqzZ2fyVYAQoYlA
 E9WLdV3bPGKMpdk+HA2WUEFj3/4G5g3NDHbKIb2Olz1BvmNhB1oO0zxabq7CHPP+N140bl7w1ie
 WLl624bkAV7/r/np1DDLkerPwGJ0SkzUMnktcKEWSIFo1NRwJMP47ze2be8tUi9eDV3poWldZ/2
 W9IwMVmdHk7KMjtGKmKCRiQoJE2jBa2NNtQzZpG2Ge3TqJJ0XyOQIhpRjVOXzIjpF75PcYjuAdo
 ZPklPIpwTy9TSNIuCt8SWHZRby9KD4bX/eJiJUJn07aCxmto1XWo+eT6SRzNc589ld4WBapofry
 d2dOyfFg+i/gzYJI/xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> msm_dp_pm_runtime_suspend() calls disable_irq(dp->irq). When
> msm_dp_hpd_unplug_handle() or msm_dp_bridge_hpd_notify() executes from
> msm_dp_display_irq_thread() (i.e. inside dp->irq's own threaded IRQ
> handler) and drops the last runtime PM reference via
> pm_runtime_put_sync(), runtime suspend runs synchronously on the IRQ
> thread and deadlocks in disable_irq(dp->irq) waiting for the currently
> executing IRQ thread to finish.
> 
> Use asynchronous pm_runtime_put() in msm_dp_hpd_unplug_handle() and
> msm_dp_bridge_hpd_notify().
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index d522b7d254b4..1b179596d796 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -495,7 +495,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
>  			dp->link->sink_count);
>  
>  	if (dp->plugged) {
> -		pm_runtime_put_sync(&pdev->dev);
> +		pm_runtime_put(&pdev->dev);
>  		dp->plugged = false;
>  	}
>  
> @@ -1633,5 +1633,5 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
>  		msm_dp_hpd_unplug_handle(dp);
>  	}

My LLM has the following comments:

The unplug_handle() hunk does nothing. From hpd_notify() the caller
holds its own PM ref, so that put is never the last one. The only
other caller is eDP post_disable, which is process context. Drop it.

The hpd_notify() hunk fixes only half of the problem. The hpd_disable
callback runs before drm_bridge_hpd_disable() takes hpd_mutex, so it
races with the IRQ thread:

 a) The thread is already in hpd_notify() and holds a ref.
    hpd_disable()'s put_sync isn't the last, the thread's final
    put_sync is, so suspend runs in the thread and disable_irq() waits
    on itself. Your patch fixes this one.

 b) hpd_disable() drops the last ref first. Suspend runs and
    disable_irq() waits for the thread. The thread is blocked in
    pm_runtime_resume_and_get() at the top of hpd_notify(), waiting for
    that suspend to finish. ABBA. Your patch doesn't touch this one.

Making the put async papers over (a) and leaves (b). The thing to fix
is the ordering in msm_dp_bridge_hpd_disable(): mask the interrupt,
synchronize_irq() so the thread has finished, and only then drop the
ref. Something like:

	msm_dp_aux_hpd_intr_disable(dp->aux);
	synchronize_irq(dp->irq);
	msm_dp_aux_hpd_disable(dp->aux);
	pm_runtime_put_sync(&msm_dp_display->pdev->dev);

With that, the thread can't be running when suspend starts, and the
async put in hpd_notify() is no longer needed. Check what locks callers
of drm_bridge_hpd_disable() hold. The thread takes connector locks via
the hpd callback, so synchronize_irq() mustn't be called under any of
them.

Konrad
