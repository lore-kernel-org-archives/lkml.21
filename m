Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117502;
	b=5pRf9rd30WTTV/n2Lm8viRIMb9zG31/RaJe5HGoOH23Xdb6YReX+xm6lnuuqPvTZxVan
	 cBt/MaGl3ES4uIpl8rWZoUy1hcHlluozUEANcF1cpLqL8v6WbnAl1LTfdq8cgoEP+gnJ6
	 Y06bP+RIuKT6pZ80AUUWH8EjeOd+Yh3yYnISoDsNWDIGVxR6UeFnIg4MPHbg9jf6pj05D
	 v2ZYi7WqRKHNWLYax9Dj9lHI4sY8INtauz/ORkwH+YCbo58N1EHMBuPVXS8758EQJpL/1
	 lccW27O3TsUWp4Ja0NpCD5rsrLj+CVJONUFauqpona+6F4M/VYaEciVhRaeVQ4yVuKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
	b=yCRN3u6h8bVNxmysca5k2xKxU2ORb85qyLtKZKW4yz/2fCccSWAJZxImmRMwaGH4SChV
	 W8MGSnnjRRL2W/vJ+GBFLUhSKoV2O835mfRxlLKWkdrIlU1i+HFLMqxiaEdJewsAXcVY/
	 X2ep9uUoPluVDgjeX46tL8Ea0FLim+4G4hchZI/BfL6eoTth3vDpYwaqKAzHDC2s5sSUr
	 QhaNJzH9bHHnS0qTKNXjU5iatqK4C0SlncvPszT0fv5OCJmkAZ+tF2yQBw4cvL5uHTqe5
	 KlGmHQsvSQh0GidbCUw0lPXaBD4xkbTmRCVEntrqWYRUARaWZLg+r3VtcuwQUhtIptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci0687GQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Bp/T++ug";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941EF606A681
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941EF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci0687GQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bp/T++ug
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaKbR3859597
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=; b=Ci0687GQmOzBEkAG
	ce9QdCDphjtEJ36X9YK9UHBlHRHTCIAEa6VpOQr6WZxtj9w+mLNeEhg+NKl9HBdW
	edkgci1HUiVQXMa6/obnMfDDW9WEh0eWsMJ99c0HP1a4L/vKi723wd3MHPVOCSzM
	2n1xtky+WELhCAOWvBUj15i5Kuh10NOrumVxv6ZH/TY3O0c/XIk4grVWR9odpMgH
	E0e9caGtYEmw6tjnIxurINi7vqUET/EKKAPx3+Ksi3s9ebZJkjU4SESi8SCMQkzw
	B9dAOmUcfvEL6QIsY8FxYgM0huTLGQiPWkN7bmx5k15kPMsvvXPKhbXn/dfr10WW
	zgJsNg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9khp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:20 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eda8eedfeso1968611cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117500; x=1797722300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
        b=Bp/T++ugGG4LCL0gVrKLRCd5u86aB/fRrXJXCxw6DcB2JxRIFYw8YCgEPbDJvikIhY
         Fgt+mC+Mqlk8Z0S6JC/uxSp+y5en8j3ZNO1RpIRneN+pra65t6Do7EBJWGAqmd24mhED
         +ZRskftcJLu+eHUViSR666JsmRbp5kk8c2y8iUuYbLM8a96TMaZhXRGZ+FOMItyqPVBk
         cvodMUEfZVw5c6mC+JIbKsyBX9H8au2ecvaG+finQRjoATNVqTKp/5XiFjT4t3EwnJgK
         0cEAaHMFu4G5v51khDhHcTijAq6QbmcDC31Tb8rnPWpfQbrO4BCm9N/MPQP+hFNiB6ps
         beHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117500; x=1797722300;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
        b=jJzJ5xizK+DV5mu6DufA1lq08edTPg59ub+rfmRL7dM2thGFFkaKusVQfHPVNQuBK8
         2sYCDwMKGGyAdulKSSm+O4HAB4xqwjS7XUAQprEClOk4S49xxrz7bZz+ZmlHsTzHqtEm
         ZV9uTRz5mB/BClaNa8nIKXdK3GXf5dRIJ4mgoGJBzFD3H/1A/mFKc93ExRZYyRHiFmlr
         Vcrj3PLidLnlYJoRbaLWV44NCmheDLr8tWUCHIgk2ppHIBujHVC3xfm2Sc4kkZYs6MQc
         s5/872sbNYOm4ilAJpk9O8AMfXnCCFyoYgNezbcgRHMBlvbDMS90Q5jv9gEPjsBOH3dh
         SqKw==
X-Forwarded-Encrypted: i=1; AL+hErHPzXxn6nRDjwyG6Tde4S458lnnb0PABjByfMLbnC/NRxND63bO7iYYn/fQVQUw/SC/cGqH99mU6m1z5mg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1U/MV4En/bQ3YwrRt1kVPPSqQxZF3Fh/cJNx3GiRHu/u9sgw4
	jiIlld9Nd4or+RCYzauFP1qqsMKKR3aZkhsd2dzYTZv506lmW9ALmyAEPyrpnJb2wQUpfBmXLj4
	fXRKVGaUNXN6Uyr27nvx8TbyWZ7Lr5RmjiTnULBRipXQ/hTDcm5235vG2wDTHNZTvvTs=
X-Gm-Gg: AZFdTZf6hg+CFu65hKobPTh72Hb+cQWJ/Bu40kyzQDdSkBynmrvjIv7N6krJTuyHZXX
	IvmT/Ff+1yol1zU8pmKpr6Qz4E+V3idr3yqXOrdllt1WX1JrLwUqhZrHYmHSNijDQtF/iHnXZha
	TPeITlZU0F+EmGl/UDq29+pXfRAM+eV9YQNZR9Wz5s45YhVpsz7cCX7+/0iNuYYKUhU3/eMXTlb
	k3HN4g1wosH2+alXsAKUdgJ9xUkC4CYt4Kd4zLtqPtWgjJue1zTxq+edrZGgSijvuRum6Ed0sQZ
	jpgTF5FXSvGzbdeaNIhUaAkUG3J3A3r7vnzQ/rUFPxuljsbLR2Fma9JBKtk4TOEYHXqkJMW7vlx
	XWsS+5L65aO+wvYEKauYybTYnur66fCrTlxqZ/PD6C+nIXTBTyG5TQybknSvuk0346QaXam4UgK
	g/0/dimhPn86AK5CFZ6suiAXySxIvRkll0ITkdCuIjRikbhIYqQ1jqs2F5e8qcTA==
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id d75a77b69052e-55eab4ce71cmr36151941cf.10.1797117499945;
        Sat, 12 Dec 2026 15:18:19 -0800 (PST)
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id d75a77b69052e-55eab4ce71cmr36151461cf.10.1797117499512;
        Sat, 12 Dec 2026 15:18:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>, Ishu Brar <patches@brar.si>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/6] drm/msm/dpu: Add SM7250 display support
Date: Sun, 13 Dec 2026 01:17:41 +0200
Message-ID: <179711279298.3092400.8110778865130649021.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/6uC9H8kpx3e
 Bm+W98khs4XBDybqqNm2YTFHzSPJObf6KELWaImK99TTKE+ju9oKotIzIJ2DJPFKQscJ7ZQwII4
 401GX0TyZ0pC5LVnPgDdn8DqU+YeTe6iSwPUgTU3OqkI4UQlGgKt5DQYzdttK6bQTE/lEhpV+9u
 PfltD/Oun1jhjJ01oJtE6SLv+Ms+glouM7zkXPuNhslNszov4ZBdD9HYVeIkJ2dKrEn5Xv8v538
 iPolaH4T/81p+zyhmljiw5l4S75c0hBMTF0rTYGTDYBkVoj2CdRZyWHMRfKidvgHD1sXnZorAcR
 Cb3Pbw0m0TrYfPaMmlQI8vqZ2tmLFe8tN/e1begav5BFLln5uhKWAFvCuRiik01D0K8q4WM5TrG
 1+sd9R8a3PH1rw4SIU51+JMzlQTsVG7KFGc8fRYG81VDqfiET2ZCMg7Suv7YSni/HVtve/3yvNp
 Sl9UDXjI3WQiMbtx1bA==
X-Proofpoint-ORIG-GUID: bwz8YxG29uikpbHu3jJk1T9t0i1z_JCD
X-Proofpoint-GUID: bwz8YxG29uikpbHu3jJk1T9t0i1z_JCD
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd63c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=hgfVktfFyIJXnftP15UA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+pI+hyhDGUeR
 amRyJkK/6MobjYzHJQ9jSheBHgV8GqLRtedOKOeK/loz0b83gAJ2uFjovvoJXCYCYPaWqGon+h0
 ZvCPR+HQfmLERWbmcF0HOlgcAQsnHfQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 13 Nov 2026 11:26:33 +0530, Ishu Brar wrote:
> Add display support for the SM7250 (Snapdragon 765/765G/768G), which
> has a DPU 6.1. The DPU node matches the SM8150/SM8250 schema, so only
> its compatible is added there; the MDSS gets its own binding, modeled
> on the SM8250 one.
> 
> The MDSS driver needs the SM7250 UBWC entry, already applied to the
> Qualcomm tree:
> https://lore.kernel.org/all/20261027-ubwc-sm7250-v1-1-e766b1e264cf@brar.si/
> 
> [...]

Applied to msm-next, thanks!

[1/6] dt-bindings: display/msm: dsi-controller-main: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/f298dba432b5
[2/6] dt-bindings: display/msm: dpu: Document SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/4597d9ee5f01
[3/6] dt-bindings: display/msm: dp-controller: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/29ddd60cc739
[4/6] dt-bindings: display/msm: Add SM7250 MDSS
      https://gitlab.freedesktop.org/lumag/msm/-/commit/9cfb8f8f5622
[5/6] drm/msm/dpu: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/648a1df608d9
[6/6] drm/msm: mdss: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2f2a52f85f0b

Best regards,
-- 
With best wishes
Dmitry


