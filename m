Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293416;
	b=kLzudfEfC3SBgP670XQOOpTMYHPCa1fEF7DJtm5MY6RISx6bAuGMVm1H6d9LdDcuSkde
	 6mrDG+LZ9k+7d4qzEtuznCWxhGeOMicRH8PXzgbcMpCMLY16/4pRnXTX/m1rclRo1XZfZ
	 0genMCnuyoCn/FLx7PgTH23OnfW/BVTu8atJcOk2aMPpdPlO9DmksTtlKfmPPDnlK30BM
	 ooI8HjNl+G1LFfz2lfbPT4GpBmJOrbmQSYW6cleDHC9bl5pew0pz/bIA3r1uFsrifSWqu
	 IjLlzQfA5WKK1S5A/YDzRvWDCH5OAyV6T6KaHMAPVFCaXPav52GdMZ2WxIDPbjzy/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
	b=plILLPEjiu+KGYJMK5pGX3QznUWDauPNvrzzvB1TfvXA3fOV6bszgjBHQPflQQsWik1R
	 qi3sHLszOeRKnjshoypNbs6ofZvl/ItOEsLvEzCctJwa2wsQBhhsbV9stm9wuAOFNv4oR
	 czlCD2jMRb2kxwnALjkR8gY/12p7vU3+WQZldIhBGZDrhd0sJmbQDYVwnJSYJHLVuVcVx
	 x64Gvk4geek70Llqf/MpwL76s11HItjAfCJwLH43K+nApbiQ/fgPmjP2RzA3o5AqQ12Am
	 Wf6Rul+9jJYLz3RxUgujM21IL5nFsc5pwHFFsfJlJ0zkOO9MHhKfzuAc6c2K0gaSQIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATHvhla6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaZzYs0t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B00606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATHvhla6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaZzYs0t
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6DQq370209
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9BF/jqtm9hIUyx/TkteQctF2
	pz5Ufh6FTSCwIm/Brq0=; b=ATHvhla6XL9fGUtpc7TAljcmVvWtodz4MHwqvG1K
	JyFCApKXjR7Vu10DaHwWCef/WuDCtxALZPLBZsUyj2rYYlKFgJ1PsiqkM/cT5bcV
	0XdfkZST6uHtZEOwR7hAT2auruFCf+Rt0IOuhZoz7KAmd6uLn5AoALWkRxSn7PJU
	NfhvJbUIXbqn9nOx3DD6slTR7Xi1OC6twVcFY9GFm9HjtkFJ+Almvx+iWG6dAL7c
	DjE3o7ASlHrXf6/1yKzKkkAY2iDlRgk6gkOI3ihplBAhZhMgwPk3pbc7FsgNmOzr
	BdOM3O8AvqZNTzPbSYdL1VWMSkfulNFQaFGw/SgOUcOXHQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9rp0f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:56:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953314b4437so823754585a.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798293414; x=1798898214; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
        b=ZaZzYs0tXCis+pf3lT7iufyimsqiWS/s8rQYtpJDoFqf3HMEYyjt1eNfWCj/fBj3x3
         q6DqBr2fhD9I2ZlP+HxPrCxhs9qMigQaWCb63Vs3vOHAG8nrjDhUUjCOubS2+P4cLNNV
         TDf+Mc5KUqbp9gj1T8yPM7wWVma38s8vlKAAlHDUDu8VnH6ZV5WHa3/5BxZCf2oQ3m1V
         iyynP2KG/P9BmuO4ZBdVrxfY+0in3SAxWCTlFSCRP62n9zak3BYEFEDg3vXpmwqwKWUO
         Kex8umiW2RSmMNvLbo+iUagl/PFBJe85olpnSbi3S4HqEA3NHP9uNNz2zsIWqV3lYAQr
         yMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293414; x=1798898214;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
        b=GV6ji4LzcGeGhjfVCr9+PS1rRJh3p8PZ7xsBh+8RygqAKxBWilzFbr7DS6jhg7LYoz
         AxbRLZh0zbTknLUIRGWksU8QdsUSFkicJ7Q16HEQl2QMemF/XnSRqBonnXRxKDrOAdqv
         9VdAh3t92a7bOG6k+8o7/TGg9shIzvImFOG2vZl07Ala1OPFHMWiIhBXiBXPijtiKCDy
         pnZRywAjvVb59Z6sP8bGtFyGlh1oZAF4LSTH/vvb1snE5f0ns+F9y/Dh0zNpGfE6e2DT
         2oQh2W6k7PWYk4HWLp9o5Fl1iGhB4fxI1ZaLXurA3n8786xw/aX7emT/jT/rxrve7OqL
         W7Og==
X-Forwarded-Encrypted: i=1; AL+hErEh5cN06SVN0roaSrLIeJWHLpV9kW5mOKDKjWMgsTIL+I8BEDALboQv8MeZqT/UC+0J5P6f9x697Qml7SU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwmVTeT/nBUsQzGpHsW0guPqj7umxciU0mQHnryZmjr+0XIeNw
	D5h4FHAOQJ21i+2YGCtGesFhWtCewvPTySPO/xgSN7D0vvjQaeHoPYcx5a5QSs646yQEX3pyq85
	8UBDjSBQ57zFMr1+sJB9mJHK3qO4rfFYMfECN907x8u+TGoueT0nDFuSVsgREWsNruIE=
X-Gm-Gg: AZFdTZf9lp1LlOt90oFJisyPJ2wZV+m5Es82FrZ1lqgwoiTuzg/ozqvfFbrUQpP3LfY
	RQJ3/obnVMi9119D+UuvBHSZM3hGC8wqDADyp1YhJSkKFc2eiQsT14u6LtFzx78xbrd9Bdf4vMM
	vrPm5Q5U9GsbFmVNUaXBiThPKklBWgjz/QT1O2ZcG28WGKbiAC8+Sd+Vdzj08WyjzlrFWI6Qdx9
	f6OYYaRgCrQdCK1C6rGNmZL+u/g8x2zGGjW4VqhSGUK+6ItAdJRu3diMyEftG8btlE7IKgKtoar
	sZ0+atFGRiz6owsVyBfFBEdVFg7q0hvswDESW1gGtIFlmqacF55Lz84w8QcgICr/zfg6VWScz/e
	e3fpasc3rajV2a0t8W0kVMaWbv8p9tHIzK5vNZ10Tmjui7Xle4oCzB7HwQ67bN5qKgJdt85Coi/
	kEeXKm/aDsLhKBlF2MlWqEbPPiJMrEa+dEp+dlMjnIovm1a9Dm1koGDWce98KP7KXeYa12rK+H
X-Received: by 2002:a05:620a:3f97:b0:94c:9738:ee21 with SMTP id af79cd13be357-9562c5d1dc2mr2641420785a.72.1798293414530;
        Sat, 26 Dec 2026 05:56:54 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94c:9738:ee21 with SMTP id af79cd13be357-9562c5d1dc2mr2641418885a.72.1798293414116;
        Sat, 26 Dec 2026 05:56:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8c3764fsm1203570e87.20.2026.12.26.05.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:56:53 -0800 (PST)
Date: Sat, 26 Dec 2026 15:56:51 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Douglas Anderson <dianders@chromium.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/msm/dp: skip DDC EDID read in HPD path for eDP
Message-ID: <ylp4axuwuzrggdbohedzap2rctdexx7im73lo5iyc7w474vmwp@ntczkuipxcgv>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
 <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b2fc7a7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=Drk6YhFRgfwyTDix0FIA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: yIz0NBUWtAt3-mYM-ZNAlPN2O-dHdn4-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX0/bGCn3dJJBC
 eu1TBuUUV/BJ1KabZdQp2Hin+uy5WB3IBFfa7B8IahdLM3JNbBB1LaIQHqSIvRIExb5QmTpmQQ9
 k/nLeqetn49kzwkam2WyBsXwmjrSlYSSJlS0PvA94OPcYF08DZP0ur/pRT4xHTE3QUe0fuRAqEA
 2o32FHKNB72ZjcWW/xv/qtleasaG7w+27P3o5+IVxb6kg4zekKr2VqiV9dbV1kHcO1jwBrE3+Lp
 czvKDNg55er4NfjqU9zWo8TvwE60dT12AgAYNKK7j6Bwbw6dRXa31nl9hveXc0MPiEXa0D+Pevh
 G0Ayr51LClW8fgVZbFyxoGO087Di2YsVANkG6JNG8eLWCTRzY9wQweM3rhcpUE1nYUR6Z+39fsk
 wm5UwWybNDgxCtZX0k+614JBhMh2BlN6ru7h7Hz01wu/5IcsU8tp6Nh9zg6xJTfNrNrVMra4Oqa
 vI44IIi8X07sJLFI93g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX9fOQaM3J0Zn9
 qY3iEd3KBqYbPDY8+K6wg+e0ke2ecmNtXFbzJVuBovbSjQJxneMWmnAqId+mXTq6LI0Aq8s+UIB
 GuW6GXkOgK6sGr7eAlkMKgH/a8mVn+g=
X-Proofpoint-GUID: yIz0NBUWtAt3-mYM-ZNAlPN2O-dHdn4-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260055

On Sat, Dec 26, 2026 at 12:31:26AM +0100, Gianfranco Mariotti wrote:
> For eDP outputs (is_edp == true), msm_dp_bridge does not set
> DRM_BRIDGE_OP_EDID or DRM_BRIDGE_OP_MODES; panel modes and
> connector->display_info (bpc, bus formats, and panel quirks) come from
> the downstream panel or bridge driver.
> 
> Since commit 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid"),
> msm_dp_display_process_hpd_high() unconditionally calls
> drm_edid_read_ddc() and drm_edid_connector_update(). On eDP-to-LVDS
> bridges without an EDID ROM (or with a generic fallback ROM) this
> clobbers connector->display_info right before msm_dp_display_set_mode()
> reads display_info.bpc, and on aux-bus eDP panels it performs a
> redundant AUX EDID read on every modeset.

Could you please rephrase this a bit to emphasize that penel's bridge
driver, a part of the bridge chain, will handle reading the EDID.

> 
> Skip the HPD DDC EDID read, connector update, and EDID-based sink
> request handling when is_edp is set.
> 
> Fixes: 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> @@ -307,7 +309,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
>  	dp->msm_dp_display.psr_supported = dp->panel->psr_cap.version && psr_enabled;
>  
>  	dp->audio_supported = info->has_audio;
> -	msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
> +	if (!dp->msm_dp_display.is_edp)
> +		msm_dp_panel_handle_sink_request(dp->panel, drm_edid);

Why? It looks like a separate issue, which is not covered by the commit
message.

>  
>  	/*
>  	 * set sink to normal operation mode -- D0
> -- 
> 2.50.1
> 

-- 
With best wishes
Dmitry
