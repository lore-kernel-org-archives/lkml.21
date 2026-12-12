Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117521;
	b=SjEtqeFzYOu2IrfOTQwZ8/b+vZ03dRISGLtnceBm1fW/++YFNjCFa2RX9nkgVmKw+J6c
	 tNbPJKul6TW3By6tKsAIg0WYEqsl5XML8gRwgTZ/5RLlVLEoJVrD0/rsquosT6QCWABhJ
	 EGzvHop+AW5viiZa5XJQzBEJjqfGxmkGqNrbRa1PkdTa58ssd+VO5Lne5NoqtF9kh2E3s
	 CtQcrAM4nz2G0fFY9l9Gt/UzaA3OX7uqQAkI8pxQcMo+J46yDQJQlOlBOKjdHXt3l8fFc
	 JAbVcMVdul0+YHlKZBNFb2f4DKlmrqKAkfm4A23rk79Xe1/1qJRaAUBaVK2QSl24sPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
	b=Fhnxh0/rUrUUVLuZoUZW2igWjEARjHM+Fpwujjhu2vuwmY0a2mz79h9kxLDJgA4HgX3V
	 iuqnt7EcSUFHWN3kY6W3fc1m3CK05qOEgABZBXl3uYeAdFzYc0R1nQPbVk4zNCrTzQknX
	 m81ySGPwewiY8MiHCxr828qn3oxdEiRUTYo4W04Kv1EgGbEahwFK/5iaJe2Wk6UkENja7
	 fWcG+Aj0TjAJH11Tu8/AbbYoso+oRKwoOuYFlbmZXaGo2s3dawymM1882bUBL0ZpnKqH1
	 xGR+R0t7lV2BQ8OgiQgRdITVtz/mN2kEVJEOAK+Wt0M7sSP7kU+uNPisfvsxZGbCIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C0ftncvT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWsn028O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721E9606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C0ftncvT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWsn028O
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaoCc446157
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=; b=C0ftncvTWNcrh9aV
	J+5VePh8ox5Vs6mFaku2B8+jexuuZ54pG0d/Y5vOTkQuLDNcQsZ1l/3+ZO27VpBN
	HtbbfKd/vMTtWqUX68zJu9tr2bsTfKILwZijR1juKIVTl0FQLpXv+uDm69KRPnZb
	nSt53K1poy72F5/2e7zND8IuviMwZo3SChnLE9F5sY+715nB0CGtounNaW8Bf1+F
	/RCC1AYSMH5Jr6vcuVxgNG87YIPpR1dxt+igHqcglWXMofxvAtoEQZskPi7VOXFG
	Cb/hmhrtnsq2bGImgjzhKQswW9gXjVyVqElCGOWuN75bKHgQUNvKBDkwVX5JIBkF
	ZvHigQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1mcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:40 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5cbc838aso58125671cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117520; x=1797722320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
        b=JWsn028OedKXCzR887JNxGhsV6jLVxaPhnIYbLb95knne1i5gOCUsRa5mn00Z5FH+R
         WHuS+21kpjqXPJl2qqlmK8n6KVgPcB7ISqi4H6C33vqvlYTtzeQ5wwliQ3WjWzQpSkmz
         iwX64FerLrA3ZsDvuDaJUUtrVckrxRkIhJWH4fK8um+2AT1YtYnaWCvlFbSl+CRfAZ6o
         1Md51Zp0n1Xmk5MxGZ86c3AZM/HReO0ujRVRmQJpkCKfakoWCdoBwcrjWX6+tWPm97Nv
         S3RuV7IU6p5EL7mqIyewvEG1QgZ+/S13LqMvk/jcYJEAPq7yi6I/Pe83+WR3l3DdnXiS
         XlRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117520; x=1797722320;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
        b=h+zZmY4dPOAQp1uTHoNuqkKSgMRdARfyz9yVrRpxpku6bc86ApVywNbc5CeIhvwJE9
         gXMgu1hWXz5BZ7OufCimsXaGIPmL6d4+jgb01G1WVfeRMbAseAbdeJ9z4WNpODt/nn2X
         CQTTwa3zV5DHooithCDFKXLVOCU8XFoR+kBie5h9Saum+IKuywomqKxiGWNLuSvAy8Rl
         2rprxan2IRSvT6DKoTu+cQsfYef/oNEriwDiWv0fNOP6GO4B0W24EocY8lbsqJeKUnwI
         /Ar7z9SGBUSgu8TQjIZyId59tkh7eLPJlCo2ONjho5zLlyOHxEsG4NO+LK4WGpP7zXug
         dnjA==
X-Forwarded-Encrypted: i=1; AL+hErGc58a6AFc7xkRsFR9Po8/RTc7o4Jn1T4GC5QyOXTq+vS5z4+Gh+iVVqwqu/jt7BPSY2iOXBu0owdbmjYw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gxeXJERMp3QmLyCWv5KUhg0oKW7Y2OuV356U8X2DxF1LVdYxn
	PI4cBZ8Y7sUrAFKf+MtAiQ6SwV/gEr829wXFcFTiT1SFNib6l65KqJYM4NrmzKED4pWRxlfLbIG
	bigPYy+o8V4PTNuDSTO2Fke5KsXO+1eB4zwiop1de9cZh+caMufdTQ3FQiBz8Qc4zrGQ=
X-Gm-Gg: AZFdTZc7ThslBDoYA+zmXQlz7rdpvtpROxal3s/uPMvFBOqV4lcXkze3zhGaD9Ulwvo
	3R3lklzAvCVnnVIXONnAJgv2/dLSTBqLnVpnFP32p+Set1iK9T3fFaUujNG/lrDoUoxKoGTbkoS
	DRSEKMElt0TgV6Z/SNtKr13Z2AZ6q1rcucxFwekd+b6jEEIe35pARQhn2A+xKO5dWWlF1gOPZZE
	ZZ7gvAYwqk1rMuKeIluJP5uv2lRusMssBBxPqidTXjIkP8nEDdjdFU2T27hJrvHEgs7aKDFRfca
	qmA5nT0BEGI4Xzi7+62gNGVoS6RFzduu+qcY4asuhm1G1gedJEyX/kv2JtyC48pEM0ZHDJlF529
	+3UjM8waq/qThmmZusQWae4gHwVTI0X0hq3zDwggGeqgtX2qMDHcSOeErIA7KU4cPgvz3wvkKdI
	dkIKHRPFhzwBhPxR9g7yziTypV02bfEnfVndJZ6sI4f1v9u/NeF4pO1vv7MepiPA==
X-Received: by 2002:ac8:5e52:0:b0:55e:e89:9d79 with SMTP id d75a77b69052e-55eab5c43bbmr42498821cf.52.1797117519597;
        Sat, 12 Dec 2026 15:18:39 -0800 (PST)
X-Received: by 2002:ac8:5e52:0:b0:55e:e89:9d79 with SMTP id d75a77b69052e-55eab5c43bbmr42498431cf.52.1797117519072;
        Sat, 12 Dec 2026 15:18:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Zhendong Liu <yzddmr6@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Miaoqian Lin <linmq006@gmail.com>,
        Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dsi: Fix double put of the PHY device on probe deferral
Date: Sun, 13 Dec 2026 01:17:49 +0200
Message-ID: <179711279322.3092400.12305955065453121556.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-upstream2-msm-dsi-phy-ref-v2-1-be82aab71166@gmail.com>
References: <20261127-upstream2-msm-dsi-phy-ref-v2-1-be82aab71166@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd650 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=oPjNpEVOrg6OkQjzHwMA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8cmbxZi9Cos8
 vmLJnWDTWsJPDdsDepxuc8WZDAZFyyQ8IUy7c3FBqUHZHiSYXNmkZAGBx7WRrh2tqK65nYX1/Rm
 UOnBCLinlAmZVnKSfn61C3ttWxO1y5LpSHOmTbn6kbqzdShgBx2Souejv2FDuBWdLzn4xAg253D
 zTwOa3Qnl2SqSEBA1zZtm0Ar+FOvu2nJIjtSY+9mLfRg4CtFZ5AW2C2f3OblxrtecGxtd02MGYt
 2RVwl8Tk7OcuvNON3d2DRQypNyrU8yCaFw45tfaZxHfqyQk2Lt6NJt6I183iRNeAJtm4seh491Z
 KhRjXRzIIn52cYAKvWhN278ATDcbZHMNPAr4N3MWsg6sOqEUnL4ryl3bJQjc6zdh7fvQAM3r9qm
 8DEASmd6gP59EDbfioSNGou/Akwebgk3STfowC092w8TtHNGuYDML092Opa7LQJ1SWHOUALn4yK
 eTXt3sjItQwANZtpaRw==
X-Proofpoint-GUID: 83OddRYPJfWsA4P_9pmMHf9sMFUPOd2u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwToOHNA7TGjQ
 xzkFu7Vk8/22zKX7lswp5Bs0fZFaE97POWqduqGagDemnJPUQusFcITQIiG0JMZF3bm6kq5F7n/
 4fNTCJ5MI8SocpZupmuhIb/TdREMS8E=
X-Proofpoint-ORIG-GUID: 83OddRYPJfWsA4P_9pmMHf9sMFUPOd2u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 27 Nov 2026 23:24:37 +0800, Zhendong Liu wrote:
> Since commit 6977cc89c875 ("drm/msm/dsi: Fix some reference counted
> resource leaks"), dsi_get_phy() stores the PHY device it looked up in
> msm_dsi->phy_dev before it checks whether the PHY driver has bound, and
> dsi_destroy() drops that reference. dsi_init() calls dsi_destroy() when
> dsi_get_phy() fails.
> 
> Commit c04c3148ca12 ("drm/msm/dsi: Fix missing put_device() call in
> dsi_get_phy") then added a put_device() for the case where the PHY
> device exists but has no driver data yet. In that case the reference is
> now dropped twice, once in dsi_get_phy() and again in dsi_destroy(), so
> each probe deferral for this reason takes one reference too many from
> the PHY platform device. Enough deferrals underflow its refcount and
> free it while it is still registered.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: Fix double put of the PHY device on probe deferral
      https://gitlab.freedesktop.org/lumag/msm/-/commit/0aa12ba88813

Best regards,
-- 
With best wishes
Dmitry


