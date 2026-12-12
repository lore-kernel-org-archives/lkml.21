Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117493;
	b=qNjru7tCcV7K0DAKBjM3YWxwJfek3AeuzAp/Dq/2Wz3HXvuIjM0xFoNWOlKd95O6u0vf
	 Rug8lROzzTexX19M4ZE7bHnmT4oILkHinVh7j6eOPvDL2oy0VcfOtxgyhYaNpjCR3AV/Q
	 NvrOp4i5gobGjKF7+cvU7wo5zG50b8xY1Ck/9Ur76srrKfrpULy5EE9zR2rzCQdPLJZwb
	 juhN/bPgnI0ANSRX4iOAh53rustVVnVS8r69SA4xTKoglF6vjxpZ6klvgUh6bwgpsqgua
	 3u3k4Bv8AxGxYbicsGUIqNrN+f2B66AGjMBWiZjH11uUFpF3CPOKezoy3zH2LXQG3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
	b=d1lZicy7kEGc8vBArHI+Yy/Z9B+zp0Yrm9sxPidkVqJkiP1OmvZswaJFTnm9dtVUixxE
	 bM3QWAviQWv6esvIF1YnzbYSxvbVdjmY/L3GCONvhKJsIyNxmaUWWXEUd/28xjqhrP1hV
	 /DJiEbMSeND9bRgflSAPOKwe/vcvVd/SYh1/2VSzX7B6yTmkiHjaH0Q15q/W7UZbYJiV3
	 dFsDCiNt9Gs4jMSWAThkDHVeXnYAlZfed7/mNYRvXZG+CZaJy4KEOs1ETc+Toj1c10ZEo
	 keqf6mHlGtp60wUL/alRFuC8dv6Q7/WlyJpeCV2BuQA4HoEAsgCrFyDX/Xj229uGlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JCDMeS94;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPnG3ffN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA976606A335
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA976606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JCDMeS94;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPnG3ffN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaW0C2773734
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=; b=JCDMeS94fqOSGBK2
	cmhWOAmW9SIQdrn1zleL0y7HnoY9Kws6rDcukOgJdmjihmvjymHpEvemm+m6N0yl
	lYVCOAmbJPAmx3Fv97TwbOXYUs7S5829PR5bgul811LSXlmRrELBa1D66cl2UZXo
	BbAbjwerFcQQRIchCuo4JanolzDe//13b1fyzq23n7HucwSaT5kBp8GiIp4IKLF0
	WeVE7IJ/uQoJ47NDYZXgaaRyeIUGVyRurrW/mp66QtWFrygy8ChnXyx8C4/sV00z
	CD8Q+fgTwssBROIlpHNG7n3aE78TUElOSRHSj8bq0BDAlHj/cSFD4SHRqwgPoIVn
	/7YAOQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqsm3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:11 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso37513101cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117491; x=1797722291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
        b=VPnG3ffNJZS9Ukg7ovpLthcbEf9iWKDi0x6ieVkkskM3dO8iqFh55BV0YhJw/J8EOp
         AAErq0LJWu+q9FAd5iFJ1xyJ0ErUPn3ZLtvB+ZdWE4b3tzV0zTCMi/qPNh5Q4AmVozet
         HMG7j6XruXQuy5kUvRlPvHBgbIyIZKskWBzpcvLT4rJ+/1FsVp0kb2qQVeGvG36J7lkH
         /nnHWziP5xAB/yHteOKXrVgCwVyABh4+De/+RNY6pOu7p2grvKfKub0AFeDQUEWMHADm
         +gm4lGbGncz9sy1ElVG54N/Qky7pFMV5M+kWbqHKaEmqgLYy/Iwb5Se036ZnhjK1cJfy
         o2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117491; x=1797722291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
        b=anAXH6AVs+tzS4KUPs7bcnQmS9PyLtLmrBkTGeEvsY872TLfPh29k831kkWWwheGrk
         Y+27HP1jawG/uA7JY0LAATmpEsaA/lJTHpAL3TSqCCGhVK0aq0m8CjiJpWiURc6u2rhB
         q1ZjE8CyKi5GwfFp/tYpTZpIyjLnG+ZP/j1Na8zd38/lskuOsOuEOGdjE5+iIu3UkVqT
         9ybDAoomOBVcXorUK2Uj/dmGzOyzoxfVwcaN479ppziL+ommkZvDAHjbHG4v5Pveyrdk
         CtTXjNcX3kHGVi182q1QPcFlJ6qWEZAemQpaSsbKmAQYXxZ/nz8Mi80xGsrylnBo1o7I
         njEg==
X-Forwarded-Encrypted: i=1; AL+hErF7oBbARJfA9IyezOPG4NeHB7Z0zIw9I2N42gFA59j9zkhLQmaSDV3o84zxxrzJJnigZELUrBqVszwGPgI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WPoSSpsp7M7tPbWW0aLx69CmC94L1PX5Jzlmv/QW+7GSxDB5f
	Rfo7MFChvPI56oOM6uR6jILRG4Lz9OEWVwaJ9tQ3dYG11nrL/iqL9pHQbwW90RY+Qz1BIaRegwM
	gOMEihZsbAPKQKAKsztbNbmXyF3udtBsv5fxNfx02GZBITYlFYbQLi/NyjD7jUOtuZ85ygZMSkF
	c=
X-Gm-Gg: AZFdTZcD9a+WYb4eaky3uVdr/Xoj5uruSC4OtMFSqb50Zlz0lGs8+l8wHw/xyjUkj/t
	bFgHzDWLIq/Gv60AtySAbEdNu74pOFE/u/Zjq5oehKVM6K73CL7BAwt5g+S6OhYaXj6vhVSIU+M
	iU8uw6i+KvLDqVjYmBA8b1TpfgRYlTw3qChPLDg0kbcRirsE0STBDBOVnqDUqJ0U9SyIAivKmEq
	rcJHHyY16MBh1DcGbuBgAqwpAGJKSaxfbDdsxkQtnSF3VGJ7UrSjvqZpaHIg7uS3uidVh1FTSMq
	sRgdaIAiNytOxIzcMGfKSOtAzQ5Gi7I1KxqYKxoRUaE3VJyuutVPnVJYw1h1tj6ZA835Yjxxzxi
	8YGwF7frDlsuiVCxPpTfiBnWxK7n3ADHabfuuMdR4ofrYTNi0E/QG+WpEAtXpEzWExiNw/m+XjT
	jWMwmQq7OVToRZl9glXlJj5RJ0v9wq8SRwRvmAXwPpo0WhipVlx55Lp6m73uyCTw==
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id d75a77b69052e-55ea9de20b5mr44168941cf.36.1797117490683;
        Sat, 12 Dec 2026 15:18:10 -0800 (PST)
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id d75a77b69052e-55ea9de20b5mr44168641cf.36.1797117490267;
        Sat, 12 Dec 2026 15:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Michael McAllister <me@michaelmcallister.org>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dsi: clear the DMA buffer pointer after freeing it
Date: Sun, 13 Dec 2026 01:17:38 +0200
Message-ID: <179711279324.3092400.7708651581086411150.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
References: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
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
X-Proofpoint-GUID: XDUqpEGkGC4BS_tjgijckIwhgjLmoHmV
X-Proofpoint-ORIG-GUID: XDUqpEGkGC4BS_tjgijckIwhgjLmoHmV
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dd633 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=e5mUnYsNAAAA:8
 a=pM8hvCte8YNCTZOXfHwA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/Drq7EXFFl2C
 XtsLd1PX1hggoY9dGUhsw6xnm2UhBQFHuUxXBULB0FsKQGYFjnF7JEEAgdwut/C7+BPM0yJA0AR
 oM/aRPulzUP2K6uF7eNKvHcODMD3I54=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+0i1bUDz7LsR
 JLpc3IG85vIpnMHikh/hKqJDrKO6B+2cBHwkSCHxXg1y9HhN6PbzHVwiv1oThUR8xNoLuBZH68A
 Hzg8C9kKBCOTfk2IN7Dvu8VXXGByZOFxgfLq8Z9Z/2xuYEe+RUgkmOuOtQ40j+UnOoRexBT82bM
 zqfxMsbQOJ5BLUIXPE2x4CMFO3W+EJZncSu2rRS770uoFFVZ0xdVQPCvJXI2cLgLBKfw8FNPL9J
 pgpFj1Yge4fmnyPXh0QDDYSNwacs3FSSAIiffsGWGb9Lz9br4ZUKjB5HRILt1gW3dI7xgbv/h/z
 bjziltGYA4dFagREpFi7Az6oHQsqysYto4VG+wsMmhNGsCS9fXsMbUm//TEH3pjqFXOH+DffDpM
 4b1F/F1BjAOrNJ9gVKStcF5Y1y+1OhhlL7+l9DcP/UmVZq9KDClfzr5F1P+KxrVin//A/1RsvHS
 G6rTzTAAvlrJBRj2tLQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 13 Nov 2026 15:08:02 +0000, Michael McAllister wrote:
> The DSI host survives component unbind. On DSI v2, freeing the command
> buffer leaves tx_buf pointing at freed memory. If a later bind fails
> before allocating a new buffer, another unbind can free it again.
> 
> Clear tx_buf after freeing it, as we already do for tx_gem_obj.
> 
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: clear the DMA buffer pointer after freeing it
      https://gitlab.freedesktop.org/lumag/msm/-/commit/96534b514f32

Best regards,
-- 
With best wishes
Dmitry


