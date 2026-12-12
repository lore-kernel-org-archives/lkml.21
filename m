Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117496;
	b=k96eYgCVR6UCK19S1cgNxsuFTONSfLUXT5haTSjj+kwNnVFiXdUSGS6c5sLAo/3b3i2P
	 3ZLdeysk9KHZJ9b+YmxuVL80PeEqQJPgqPLka16mAMxUNZTrnILgQBft+qZ8FfafHLqSN
	 wSWLpmbCdOU4kg9hSeGkgw9RflHYHSP4sNoRM2tcuR4nXdXxAiO7RGnIIQgEfg6l9h0BX
	 OxOIPJDbOVZg1Si/lyyB3wnoVHeH+Ma1jAuy/tiXYhagmo9NQ+KrLW8EFWM5I1IUjujaZ
	 Pr/GrPUu4/Q8nOvinTxjwxs+ubm6eD9vJyJWrAO19g4q9tOOaKDpnA4w5YXcuyjn56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
	b=TsRp8C3Rjq2c+HR2kDeEe69ZFmfdVOxJI0o2lTK38UVCQXi35lgVX2jq4pSzjNYiivEJ
	 PVkscRpIn76IkTT17sKA+tNxspP57XD2HeJJGdCA1o94PTNn4ziLBA6g8V4QkxY6DWR62
	 KrMo9lcEswlfEvalbJR01U03TYdBMKiQdOaLvZvrj+Q/LHW0VQLGdWIPpo4u2spz4Iphg
	 Z8LgNb6srbRTs5c6laQZAzXL0UvByDT9X3J2gJ9l2MrOABtPiwtLkHAIvvStiAR2Z6eGO
	 bLU6W/2jsQgrZNSvyVPIYPK8YXBUE3hev/WSju2Pm/JwaKPLT7cCXF2RD9E8Kc+8HKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M68Tu8aD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0sCrgsy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714B9606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714B9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M68Tu8aD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0sCrgsy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIeAcR452927
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=; b=M68Tu8aDTZuFrOXj
	ffE6t6ushEJjhm+S9rJePe2xdkDovOqW2GGZWBjWjApc4mZDU7TbYb25LFmmdGk8
	Gpd+4nEi1wMEPR6HzuGtidkIgEeh//BlmLvNaaZfsTiGJRx8gRvgXLVuhbKsvbHw
	WCjYvCdb3ppPnG63qTTGdnSiRSDCl1mW6NqGkrJiPtutejZE3e7CIpRp+LULn7SX
	TdG+IgKRCSxTApZJhQdsOrn8+DvrDp9xUBZc1LpsvZR6cy4X+jf3GrdYipMpQjBb
	JEPHrq4PqHsZIb7hEmr9/NpszkWoHEyeRyH2plUGBsru5lGrDWkFgc2zoZRQrT+8
	kKYGYA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1man-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:15 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac9b7e31so8043561cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117495; x=1797722295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
        b=h0sCrgsyBj1+a82US/XqjedV7UM0fLWIRdyWH+cjZlo+V3f4uFu4OUpCAIYZ0etlar
         nubv+oVxNQWpwEIQSZTCuzEn/Ogmactr4+XFUPHgMc3KFVkXULp1wCdOawVzFrNG5YUQ
         OQKoZDqUl8cb/4vTzvzemj8nLu71z+VvFV5crZbDSgVwAhaWtwd0QfpaNdH9dbW55++U
         dCC+Ql+33VINuwOpz76YxJONlyNrIQ7HOhKzMgk24jXxl3L3wmHd9ejVwM0B/Kl7pHKh
         66mSdpnUQiLGrEwDZvZZaXC6Ii7W0sEQLuefixNN0leWM0eQaq4iRyVx9UVXSC+ile1c
         EC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117495; x=1797722295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
        b=fl0KklVIWjGUwUzs6qM84dytv3HreTEx8GkAK5PqlvAcCrywMvCdllL2ZFbBr84B0g
         yeIaDBuWLSG+9FdlDO/oaQUCY+7ZkmuY9IQWdx75c8GV1WncqKAAODrShpvNSCdQ2LME
         rAC+++aRPgftQKVvIsES4+rf/uGOegh2N0Etx1LulIsvchl0n4jE0lR9UHSJ1nbNlN6U
         oxShvEblpu3ZkJ2qoPpzj2dWnHu2nHmIeazEJfHouplYMEGk7e8uHdtQ6TWmdrI7xYkz
         zD5zw22UedCf/u213YxD4lWZRWvchw2jBxgDHGcdSSmQK3ruZTPc51YLAaRY3Qq6mLQK
         YDiA==
X-Forwarded-Encrypted: i=1; AL+hErHRqMG+GNJilG0ESolxa0aERNpqsWV/rXC5qam4KNojI3KY7Plrpi1kvVxBMkTRRIMsZtXxh9kFgC017YQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pb2A/WYp9dToOE0OPc1RNiCE8lhULxk3L2O/unXuupctKKMI/
	F8keifnyYTo+ua2nY3CAy9IQeKTX8lip2IDX+YWRrlYTV2s4CMT5ML2u3Xee0E3pGh2kgsmBgXg
	bqX556dVeeZeW6e/UstH2fZUNDFlzNu5kcrjtgcwJVhjyzfzjgfqPHVT+XC/t0O0B6UI=
X-Gm-Gg: AZFdTZcoOgBF+uDZIXSJomRdktaZG3IMHdZXEnIeUfypba/HqoFGfwadZ2z8ewFSfkJ
	sLemaYqg1oQB0vEvdW+kz1Yi5TwLkqOZ415LnnN2LLeqFoNCilHXtcAvfcaZSFAOXGCzAef6AZP
	ocriTfrHNXo8mvQ3wqtfHYtssgeDX2YwHmuXRWe5XS/LO6QRCVYv1EPBkg1iEl000BFzHbb0/nn
	fPMauicS9ToGL96QADFc7BAuq3lY2ObHtERfuTVPlVvUDD+Zg3IvnVdbvynYo1A+yUqgFtIXCdp
	cGR4LDrk3VYvbcjyaTbFCn6zGO1QWRBHazNurBYcqj1iMjqSf18fv2URxBBRZIZmp03aPAq6mVS
	UMAjUxLxAmig44C1HyxJ1ZKRhWlqIdWE+QGA3i+QmuE5seg8aG39rif36kHhOLVJx0zYnlLBTIe
	oRbCxzdfAoBKNHNp4yVUIRuULAUGn6N5qNBuWjmf/dtWvx/Fcdm4qMIaEytn6WdQ==
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id d75a77b69052e-55eaf3b0393mr37183431cf.48.1797117494851;
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id d75a77b69052e-55eaf3b0393mr37183061cf.48.1797117494373;
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Michael McAllister <me@michaelmcallister.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Adam Skladowski <a39.skl@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Fix SM6115 MDSS register access during runtime resume
Date: Sun, 13 Dec 2026 01:17:39 +0200
Message-ID: <179711279330.3092400.11797639017104903812.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
References: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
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
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd637 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=JL3phV6UH6-srSLrAPYA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9VBL8zFqL0QS
 zRt4CRqcEhxCk26PHi2vblvLfaJfiDxN92wku0nJR8R8H4a3KHU7SW7W4eBEuvlib0UZOICvY2t
 vFb6w7yxxmQNj3YivdpilCZYko0FOL9WUY8H5Jqa1cwx8fRDuzmB3gGTpvt4P0vjs/eeyUqYUC6
 t4C4h7JYvPRzyuVmsne/oI+qlmQLJ1zOjGbBNRB+NVmQuCNU33D+jkkK+T60MV4dAzFEycyG247
 b6u34WKleNKxqqCqAktibb5+DaiZY/HjJwG0GVDz9vqh0CXGHlk5kWGJxwxUr/vv2NglZ1BtKD+
 zDxzcX8uOaNznmfwOeFq+Yu0KfBcrXq+a6y6iQoQYCSeSbeoo7bXJgFndjORWx6iFJi3s/cnivW
 ClBTI/P3vtmqfEqRQxzyIRGiwbZQEWxXTtm6wV6ybu4sDw6bEj41yb1PxR1HFoikIdlKRoVNeph
 aw3YjCRHt0C8SZYlaCA==
X-Proofpoint-GUID: KX9JLuYnP3xayvnPI3oC5y_WYx76t9KP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX6k0SPTZNJjXB
 tQ3Ia8EAhhAppYA7dQgvR93JTPhFXg5oazWMgbUR6J3HbxqQ8O3CXN0omZRYwnAMvSvtqhLe3HM
 RLqwmO1YzculmnJWTOjYeS0PWD4lpV8=
X-Proofpoint-ORIG-GUID: KX9JLuYnP3xayvnPI3oC5y_WYx76t9KP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Mon, 26 Oct 2026 21:46:23 +0000, Michael McAllister wrote:
> This fixes garbled compressed scanout on my device (Moto G10, SM4250)
> after display power cycling. MDSS needs the DISPCC AHB clock before the
> DPU child resumes, so this adds it to the binding and shared SM6115 clock
> list. I tested this on 7.2.9 and power-cycled the display 20 times.
> 
> Changes in v2:
> - Remove blank lines between commit trailers.
> - Add the received review tags.
> 
> [...]

Applied to msm-next, thanks!

[1/2] dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      https://gitlab.freedesktop.org/lumag/msm/-/commit/10b1f0f5d121

Best regards,
-- 
With best wishes
Dmitry


