Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427101;
	b=x7xmhAk4teShK90Dtmd41ql31otQNtRzgyRAF55N50gAKz9+7GJHFIhFCmal7UFyqduR
	 1KSo5IbAfVmzY7zDxtazBcjWPZ8jAPc64iwXsTpBwyOzRPNrNLJ9ANP+h3ALqDWj2GXOT
	 0SYdLysllAju15CBM8bgo5OMTTB5biGkCdQ08t1GH33lArv0JC4crZRTu7RQUuKMHwqRp
	 PN59rS41rxrfFeBBClvEqx5xDl6RbCbCsCf5/Nl5dszyNXUmvfdISYRQScxZsLSS6QvtT
	 nDTv6Dmdnc4Urj/OEvrRIe/L+Xj444IUsYZrWJ9Q9iA/CDepbAan/0lQX1C5tAfg4wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
	b=i9bfXbepJGlEHdrKNBAVMmj8utbBKIraMyMdQKLTvBgOoKCuXrf8ugdHU0FO0ii1zUnn
	 cxgpQ4071B4ZMuzuiBoJVzCxsLwAHrhN+soVtFEMSdQSCcjaVb2l+A+1Q4Hi8Lz46uhQX
	 j1mrTB83LedRA3zj+6StfcVigRUVxEzwce9CC4sGmd3RktKCoiN/sZQr3Vvy7zNQqzEGA
	 H5g4g7Ko1gakZoRkmhUB5u5cW6Gc+eu9gp6irhMoPQ157LnV3DDPOk2WP/Z2Bqk1dQDZd
	 tEyXUO6mvJlulJnGFRZpzDQpZScov7Pv5SqSti40OGSnl2o/Q5nJoPQBQqi2cTPfAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL2spYeL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRPg8Pqj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5108F606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5108F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL2spYeL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRPg8Pqj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHaX258828
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=; b=IL2spYeLX6ighzEe
	aBhQK31n/t3V7fq8zNryLUjmFTT1yqqxyiqWGLTeouslsbWylsP4zQXj4OLb2Dnn
	nVa0ZCEosRhGfT0hniXeNyLXhX4oQ/xpnn3MZSHGyrgyx1o7QvsJo2rGU8YY41/j
	e8DMfLYX35dA3ydLDD+Argy28vECYUuMkeE+opdgIJOd0ahsVxgimtp8nXyCS2YP
	P6BFB2DivpCFI6ynIachYWrPuaTPRf3d3wx/wdbGO2AoUe07pm9uf/TsSKTKaC5f
	ZWjQk+bkqEdb72HeZ/i6gU1D3Gh4LJoFuW+VKvdFGB9AmHmd7vfYggi0RZjm0WuR
	H9J1Ow==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gw74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:18:20 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f587d5a2so3190496d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427100; x=1798031900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
        b=hRPg8Pqj1ii5sMv9uTqFmHpI3bHF2I3b7BwPv+1y+iXGueC2ft11NY0UXTs7pPW5u8
         TT9B2irmeKFqZ2qW0Qsijhr77iJobYPW51ehn/3pkzOmQaREd4/n80fK/73risPwpsG1
         pi2OTaVqb9GfB9GyuNAUq/XB+BLdx1Yv9ecjddwCL1D+suOC/OFc0aLfOXroLP9kIPrG
         Y76B1ejfVYkOm7H8wMTrV7avNwWOSzhUMlUw/pcE7NpFVyzuNmVNqSQFW/25eKk8jhrY
         rB4HKBmemyUERmJG4YKkKjCX2vCPQtZQY7VgFjpBSs20z5JISxHifNE+Zt3wbvF94qJ3
         RIhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427100; x=1798031900;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
        b=OxlhBW6eWLbLf59tdCYC6VvKDBExFERUsgnfukCiTm2D8CD5W8evoy9flk0xhAJHrJ
         00LJNM5eonSG22yRnnRZ3etqxxeBpAyb3jshdPk6tzWyCUfGA7IRbSJzp4iIU0auT8Hv
         betsrYJyJZ2GSHRr3+yiRjvZnSg+H3xnupPFh/JkAfeggv2aF95YqAOPMcMUUrj03hWG
         hgUwtAWOL2EH7yOuQeWCJrq3UJU+b2vPpIb6CwaQ0qvxNraDaOUk5iiHqF6jn6QmYwig
         fwFXslzRjB6O+/a3jbO1he4ZJOMXs1UpkIQ1xRxm+/VnfG7CRtpUlbCfn58JsKAE3y2W
         tA2w==
X-Forwarded-Encrypted: i=1; AL+hErG+IQn4mKpzVuTsyN9mN1P3efDqmYchGilCzv+8fe3SMOa28TwfJmPHne70ECA/KXm6u8bW6RB++5iAk4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uER4Qg+ebb+GketyHSVCllhLzegaNKC258v2E4gNuKLpYdCCN26
	mCRZPlrT7TCETk77yikb0BMVwov8p5G5qFhcBI5wBJn0sT6elQxfrc2/d2rud/K8ESPSr6nTYM2
	mNGHNQCXLdB+0lVACc6Ji9IMJSMncRmkRNXVFXBFDS8Pk3N269XOU523hs4sL+fzW3NnE33mhgH
	M=
X-Gm-Gg: AZFdTZd9u06V/s+W3bpdMqNeapXid5H3jM6oV/CY5wudfX8mYTD6VGeaV4Ec6J66flz
	LR+fusbfqYtsprwkaqCSod09Lf2wLMVhyGlPTEFMFOpvZP16ApWs+kwxPmKAOSWq00SqdKrZwil
	o9Jgqr8uxbpom8RSl9U0B8GjV9NCL1l44nLH9FUPaYfqMn80AFeOmnV0Pf05ejS69lIjZ3S86uP
	5c4AbN1XqCkv8k0MxERdm2tLL4QpjvnvVHtEtRwPeFwCV8MBD820PgjbAgD2HVmasVfFFmVDUKK
	3cPpx6Wd8m4YejVlFbKz/mfF9gXE1k+b14WSrqXy6/0bs3A+yIgzMWdnASGt7/fxzUEezHIKUn9
	+240qR/THqE03Rl5hc33uDR80MwlI+H/bX2LVnO+2gJOaLs4UtNniJux9DUl+Z5968Nxngpum9g
	N+aEGDpw==
X-Received: by 2002:a05:620a:5414:20b0:94c:8f16:c249 with SMTP id af79cd13be357-94d41c336d7mr404406585a.0.1797427099394;
        Wed, 16 Dec 2026 05:18:19 -0800 (PST)
X-Received: by 2002:a05:620a:5414:20b0:94c:8f16:c249 with SMTP id af79cd13be357-94d41c336d7mr404400185a.0.1797427098917;
        Wed, 16 Dec 2026 05:18:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1859963a12.32.2026.12.16.05.18.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:18:18 -0800 (PST)
Message-ID: <ab58764b-a3f6-480c-a7cd-747e7b24a723@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:18:14 +0100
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
Subject: Re: [PATCH v3 02/11] drm/msm/dp: reset cached link_info before
 reading DPCD capabilities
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
 <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0b3UtDFwHPGzZTe-Pds4LhKRb-xAhsDR
X-Proofpoint-GUID: 0b3UtDFwHPGzZTe-Pds4LhKRb-xAhsDR
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228f9c cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=yrlwwkQUulXYprMGPzgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX9AOawVeQLza6
 ZpoLIbqhkE3+wOmZW/FK76LbXytCXXJ/u8lEynGNIxfhjCL+Ro/5ofgQRoyFZ+IKxwU6tj/0H68
 cxeJJL0FySD7o6NtclzObZhlScuvp5s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX/PoRgfntf+fD
 WgJx07SgLy3Kxfb+q2uLM85VE+csNUtIbwUM6HEZ8ys2mC/0e0B+0m4HQUkKUobKKLlxrkR07Fk
 yX7uZ+oqZ3DD+NAfzLZ/mc4cG4sllLygc7g6Zi/TblJO6/M40o2aW6pZGcxEDezsWeGBJZ0gXl/
 jS1Jg0y9xRj5FrT5IlZ/4YZGfzha6D8KUJ2sgq7SLKGYUYKZwg3ojoHpe2jQS5y6YB9NO7ZbdNy
 hVuW+3QXi49xnbPzWKbebxz5UBukv1zo+rZmOB1+1SGzI0eMbDNgBefrGuGI1yfTBRIlpS5l6ub
 P4GKF2R+dmbmMvEgbSyS9fakWlpPBQzaOEluev/r1JvenF9Eh0gA0sOQjOfZCGrVY5uXG7ucSQ8
 ZrvcIFY5fnuHwwu7FdzDip7CVLgfIGjTT16vmtD4B6tgE0fzistW2cBNBmVGRTXXbV5GQpOhV/R
 NB66zujIHsNu0fnyIdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
> rates table") guarded the drm_dp_max_link_rate() fallback in
> msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
> SUPPORTED_LINK_RATES entries take precedence when present.
> 
> However, link_info is not cleared across hotplug cycles. Once a monitor
> has been connected and link_info->rate is non-zero, unplugging it and
> connecting a different DisplayPort sink skips the fallback and reuses
> stale rate, use_rate_set, and capability flags from the previous sink.
> 
> Zero out link_info before parsing DPCD capabilities.
> 
> Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
