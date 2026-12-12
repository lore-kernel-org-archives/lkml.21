Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117455;
	b=tbKlxD5kYZGFOqkSPlEjFvHVE3LHWKEn7o4EYBxQbvVxYMoYfiMSUA3VqOjZ0FDzJud5
	 mSIoKS+1QU4/nVueSI/QQChaUz+gO5lA9y4rDDI8Qlpa+a3+OWszhfGj/s1zAQjq7y47T
	 XiFmaWMTAacaifIZ6cxMqT4Me+H5v9Ubvcy2LSvLkcZxxyk3AtsYUQb4XbNtHFH53KaQ1
	 t9lHQYUTZleTPOsWF44u28E/R2jSCMpnFtKW/M4M0W8uz3a52hulg3VL4ec5DXJv9GRG0
	 W7wkq1uc9ThupgfVirkQbmYeDaLCuBwEbDPix3Nlc2VyFmaqtSVnEToVvYFx0HnAVZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
	b=DLMc9TcCu1uL3Prph6V/TuKvt0MfThA6Bi+WUDdhZ4x3Ije5sPFKEF4KK9EgfXUHPCFl
	 Om6tuQpRJXO67LLpxGbCrLdxFfckRo9pJ/z0H3+JzMuPX2iLEVL2pxP0KIzPDN3wcu0sw
	 PVMn+r/iodJsR15kR51ItL6nv0SPxlw1dnC/sWAWXkYPATwliy5IQ1jAE5X8dl7ayUEEV
	 Vuv4x6xkmtoAxmQbG9rN221DXQk8NDETDduedlpJP+aj6tpXfg+T4VgNFTur+xTfoS1f4
	 vmUulfnsAH+pmWLz2shIWRufBnPTsFL5mNarJFIy1SXckA6z4K9DHtcAdV5h4V7P6ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KOygjiEe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=isWC0k4x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2D3606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KOygjiEe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=isWC0k4x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaFMB2221860
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=; b=KOygjiEekqbfpNIU
	YNhg5+hzzwtDgxGEENzhnxRVJv24HvfJ2brc1wIsUr3RimmewAWfo+yPguS99LP5
	tpFGcjuFMOZ53G0AzOJDiFYI3WiKL73xOVqzdGLqUD8uSI3uZiaoQVyp+MS37vE4
	EqGanMvWJwRe9rlU7dCx86yqoQEkLOPHawOyxHa9Kn/niU7CRPJceTLRPSO8Xrei
	qZJnI2E8y4NO+LAHJ7xB59Vq0D/+XiF4NPkO7xXmPHMf5Moez+ONf7kxT3v81dLM
	Kt/mvMM6V62sDwh+yb1F6aDgFU8RwYD5dxQ02BapXgdTyazxA8sXPLDwiKXBc+87
	Mkrg4A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhmw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so27571011cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117453; x=1797722253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
        b=isWC0k4xKxItPtW//kmOOQrFocq/a/hvVIpfZRaUiIwEfJRwoxKPsiSULkLHsvTIva
         PFjFGPWY8bvQ0/1NGFCY5eaLLbccKShJ2nRETkVrCbEGWAkZNjxv0JFi44QeiVhOSZoX
         sTZOYH6dmxLUfIrcqmDyozgcdhFU2K/I9X6JHLQZqUX52ucFJTQdR3xCdg/yw8xLzDXw
         7hROX5dYQZmyfaNmuVxIMbzM2X/0IALiDlImEwJOdUrfITB4yVRaXbQITj96JiLao221
         Z8s7t3s0fNwbfhVLn9nvRzhO6o4S7ZM5/FBbMUvb8WUJsESwpVXZ0zzqRnYVZRqQszdV
         BgpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117453; x=1797722253;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
        b=R9hi284jdlwrSk2ARHIj3+hgBvrL1+hoAZtPvWAa805zmI4+7L+Xa/GPiJeqx11Rkz
         dybxoDP9IpIEh+DFzX1H5lvG+OkeMis+8kqEgf+9WdlMUD+sjT5n3OCPWXIwey5dAsz7
         3zo86MVHfsullIjcfnjkFg3xAXyj/PPAndsrdt6g2VLswVoG4Ifbn1JX3szrQiVW9nwW
         iTJcjGbwTOzBukVQhFtCt5ePrTMIp2y0JFbcCUpvhY+kbP0DPf8+9TpdV/VYeczkpWRg
         XWHD724WxRb1eIWpym526yXfAJm+qtXvP/1VWV9JncHalN1jhaJ7Oozh2yNZFYRKzO+Q
         cm5w==
X-Forwarded-Encrypted: i=1; AL+hErHza5Z/SkD03BzyRfS9E342NVzh7lTSK5tK+Je4CMhCQcjBtfadwcJrnX1nj/93dRiGsWYNeXgC/5+xqdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j5Cp5NHRZtOILvH7K0W5CpTbI0dbilxNO9ZO/5iFO+AtDP9uj
	HxwBNsXv3P37oGnhoEmG5UY1TO/dWPs9uoj7YDYz8G66PuBFHfRKL5MLnarvgoy0MGgr+96fotc
	xSx2NKSVySYx0DH4/WuIXNAPR045x5i1lBCIkxml9xGl0RiOIIeyyZ4iiGsqcglZLz3I=
X-Gm-Gg: AZFdTZdungERJHRmYWsRRnmTlWInkc0y3jH4lertVAydpfokz/tBdwmbKMzvIBbtLnj
	KYM5pQ8GpcNbIlSaCRG+5i79VrzW/qxwXLF9iLutJ+5QzdudgawtyLSav6YDTD+Y8Ah/Q2gVE6j
	AiJds6Mt8Gao5aeKX8zSJBADwwJhBb/atip0Vs1IDzxztHRNKraryBU4W5GRSQqOa6Rk6PQ7fh0
	hRS4eQV/dH+7qt7CqeKl3aXMO43wYb33dIvicHzF/rPK/BLinoM/sFWqmBgsS51Nl3HdaTES52U
	Md2QTVSNo6+us3Csb8B91OyLcAJt7NvZzc+cpH7RE9esJrw0BcRfBiyEC7e/8wfHhx6gaUW2482
	p0+sepcNKIkXH9XuWKuSdjLrVYIsS232Nz8GmBOE8d6gMHuP83I1gMaHHwf5dITEghXRSp/LQEJ
	7u83aaUZGfOWe5bKktcrQ6Y1ENkXl5NlClIVF5NitCLRHmBNi+WVEh0CmkEE7vRw==
X-Received: by 2002:a05:622a:60f:b0:55d:84ac:5791 with SMTP id d75a77b69052e-55eab5db889mr36472831cf.62.1797117453439;
        Sat, 12 Dec 2026 15:17:33 -0800 (PST)
X-Received: by 2002:a05:622a:60f:b0:55d:84ac:5791 with SMTP id d75a77b69052e-55eab5db889mr36472511cf.62.1797117452943;
        Sat, 12 Dec 2026 15:17:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        mahadevan.p@oss.qualcomm.com, rajeevny@qti.qualcomm.com
Subject: Re: [PATCH] drm/msm/dsi: fix AHB clock staying enabled across suspend
Date: Sun, 13 Dec 2026 01:17:24 +0200
Message-ID: <179711279339.3092400.2861362503203561022.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261006-dsi-ahb-clk-suspend-fix-v1-1-67da848e1b0a@oss.qualcomm.com>
References: <20261006-dsi-ahb-clk-suspend-fix-v1-1-67da848e1b0a@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3GNlrfgZZyrc
 d5suDeEr3QpYGYHbOvhL13GwjOLeO50nW5q4fPjNm8v0FoDQ3dbJ4auYabTUDNnB2rF56aoyI4S
 CxFR3dCOWxeXeHa/bGQEZKKwTuvNoUwSX5kNtl/UOHuJ7s9lPniZTEzFuvD8shiJe9yOJ2OTmeA
 V5Me0ilwF3ZTDMt16fZQk0pzZkiJ4AHW5JPb3ekyf8v1jHDf5olyAl4+hmzVlUFxKrQl6IpyWNi
 oZjHnRtp6o4pAMTnOE1tsDseVv5RfjQQJRjeLwzme86JAZ7iYZTzBhQvWAJfjR9iC5TmQ53y8nY
 NQUpxS8Zn80l+YvLK2unsE1nlAdmWiiu8VFT4AGz0XT6phV8RaAtBGAb8JjJVvF2Jbg3m6wB0ZK
 J7QQ/GMf8yNE55+oqmgkoMG3pcf/DjFD1Jc4gigWoNDd3gPqgFB7WzYiLHnXzPCkGMmpyku2J0e
 Kdb71l7Bltacy6fDcyw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dd60e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=1S5FFZvSzEafHnh2aA4A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: zquCttRjyFLMxEXbD1rlRZKV2l7qVJoi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwOQLlxjFuzFq
 TYSu3JRl05g0YUG9Ktmrio+CYv/3fE108yJgXVpMASK22Cxt6xpju99+K3CSwiyZ1MfJ0B0dI8d
 /zFTSLiqL3OEQIoibVdp4ll9l/dC6Lc=
X-Proofpoint-ORIG-GUID: zquCttRjyFLMxEXbD1rlRZKV2l7qVJoi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 06 Oct 2026 18:43:53 +0530, Arpit Saini wrote:
> pm_clk_suspend()/resume() only call clk_disable()/clk_enable() for the
> AHB ("iface") clock, never clk_unprepare(), so prepare_count never
> reaches 0. The clock (and its source) stays reported as enabled
> through s2idle suspend even though the display stack is fully
> suspended:
> 
>   disp_cc_mdss_ahb_clk [19200000] ->
>     disp_cc_mdss_ahb_clk_src [19200000] ->
>     bi_tcxo [19200000] -> xo-board [76800000]
>   disp_cc_mdss_ahb_clk_src [19200000] ->
>     bi_tcxo [19200000] -> xo-board [76800000]
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: fix AHB clock staying enabled across suspend
      https://gitlab.freedesktop.org/lumag/msm/-/commit/5d803e181196

Best regards,
-- 
With best wishes
Dmitry


