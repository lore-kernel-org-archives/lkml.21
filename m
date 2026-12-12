Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117471;
	b=gNGntWd6+LnW+RKyn9GNBgCyBweAt1DWfEm+71iWyYgR3ByTgM3LaAA6ZK3mDjVW6JrL
	 D3sOSzKHSZMi0B3cr7ImIXf31Od/I2mZvklB8yPEniUnbB50NkApQUnj/rbj71mAh7z9Y
	 LTWbKKoXgcEXATzFS+PoTyimfBWt0qNHE12L9St9L8YUxWDC9o4IPEg4NgN+iPG3lt1H8
	 AMP8V8AhlkwqA3utPhaZK3MnZcWkLy5SI3B727OrK+hDT0PlN1WtiSkK4V0Tuv+E2kdJB
	 sINyqcsDeseDD4AAdeclbot97m8s2X2SHZpkhP8zB01tUKhhJPsDdlCSe7CpoviSvtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
	b=tAQMXvkRblN/gdKCiDPeFHORBnqGQ94LrIWpdJ3t4p2/Fqe11wH8Si4uK5twB8Z++AIl
	 OkjnwjEbUhRp4k6pq7piB4ApHJk3A1sZdoUkz8Qhgmz3hgLkobrTcrqVepi8FOJ+eYE7V
	 oXiDoTVc0oTSa0ruevTF2VIuTlNMoLPPwsKVRcgjVZFklcjPJVBL7HeHf0FY2ILpSIOya
	 F3bLIouvaxJPUWdihpi/IBNSM9NzDLSysbeIZ6HPeZjxSRn8WS8j1Z83I4hvcZaZCEGsP
	 3fl+2jtaOLSYq8GJ58cww0IsFnUFCui1eeHJ/YkH5yUIdOJMYAL1C6zymBUg0ysJ7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnHVjK3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1FrRYOS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD51606A334
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD51606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnHVjK3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1FrRYOS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTk63101184
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=; b=QnHVjK3PpoANy80g
	/JQoPIz2NYBY00AYe52t/kvoz1NTSgYGhm+py7tayS+ncFzfp+qJmZzpHjn/OA4B
	kjrnKuK90rRoxlKOsQt9IEBsYLzCxkMIkX65E3o9hPRtLFUEIDizLbvkyAdFYghV
	u3LkDij3lddHhX2joCDgl82SiviPZZOLFqIEN/Mn4/BEb+6RNCuhjFh12I/6/HnC
	KqOm/H4q1+3F44M2NuK5WxQ6mfXBGbagnPkssAhclbfLpTwfF1Fp9B3iS4YWI4hJ
	t1/7tEyYphj5WuRWwr4H73W3pB+9OhJYxH7YoQI0sJkfGz1wY2+2zB3lnWAwtU9s
	C7WibA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnsms0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55daa76673aso60783231cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117468; x=1797722268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
        b=Z1FrRYOS8cajb6TF3i3rh5TyoVJRU8FT64V0loowOapMrx8vkRQi+dz0KCb+3+EW/W
         82W+KaNYnV/xbRAXR7MYxMc3/nPZWQVzDJHMjj3RFqnuL7axSqRzSjcQ5NBQzgYObvQl
         Rs1lEZ/UnBYp0ofHydhKbtqst3dOraWzMWTV00xl72M0mNlp3YLuBY39ONRFeJrEYOTA
         ULSFRR5kw7Ha/e/Hn2FkOmOHD+USCzJ55U9Aw+NvybfuQbuti15yX++8Tn5EoQ6RttNg
         MXxfjTc2juoo7Nv+ZNo6PJbYLFx+Grh4wBW+okkjE4vjHb25Zb1ziori/MjoeWif6/+M
         wY5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117468; x=1797722268;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
        b=IIZxxCZoKHrDg92V4PP7m4p4bDiEYFZV6JCdCf96sMUPsW/+kx+ZIaeznzH0aAbDM6
         L0HZhTqqswMK5C5AG2TEGJSR5cNNsUKowIaRS7W1tSLiguMr4jPu4dRwtyY0bepwU7Qf
         R2cg6FtsQ2JMUAs+iFXiFThBNcobg0NS6oHPAgOpuir7zTbQkpwac5z0X894aVnG0S4e
         R9Z6zFtF6g6D7YWKpxp40Dieo7FozyXG705NRnNEZVWbH/tNuPGjFbc2X0GSf4j6azrV
         uqx5fDfeJMv/Mwza9H9gzSn507/SwFgDgnuYlb2YJ6eU44yXRzXczQFnhy6wCSe0Ehdj
         J5ew==
X-Forwarded-Encrypted: i=1; AL+hErH5b0IdIsAuw9Fw87c9k6smE+QtZC/9eOA3z2Faw+mFCcslA/A/Iu5OCKnB6IDg3NGbj++p89rojuDNO2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uJAG+gjpyFKOV+pKsQ6q2C/468v4VQiJ80xZNtLCY31x6K3fs
	uNFrRKFfMbvXSRQuJ6BV5QsluTKo35yN3tTllkGWCe/9ZzwoVLh7jh3sIs5y75wtxQc9+BSmsX/
	hRud5XBM9dbijBA1MK+S26m+uc69gRAIoN2tiukr9tKFt7CtqqCnF7qUkCguR6qNW1fQ=
X-Gm-Gg: AZFdTZfmboyZAoDUFlzYQWZDJvwUv2RjT/9P/0tsAg0BFRsA5WYwGyzdRJaf6n31hoy
	KvJA5fyst4kA1X+QhyDCdxXkwr4syZNJPvm1zCaIi2sY5cLIu3FjS8stqLb/1p9OdOQb32nfCO7
	bIIcFig2wBT6gmZaxyanSz1h+BHZN6ldrXsRfGq8AWo9slkGicwUkUmSeoo6Vs9RlZ/dvm7G9wj
	We+N6EtDUuzxCDhGSUykkau9FGVJrK+hdBHwbuTZPMPEDwtsFHhBjwK2ayJDjnzWPE+FpAuPKQX
	/cPlUJsP93fwvEuXOR1zMLeuYJ+0Fu/zeTxE/SUD3jLAltaRLJT8WHkFQr64BJImjX9RTz6C/U0
	5mbeQgI7ZDuzbyukvH1QthNo0+lUGOH4AyyuVySv3WWFdeTWbAz96HYmkwZyD4VKQGiFngOO3Vj
	4vMLDA9xydWHi00dFhCp00zja38W1vu9IDNpPEZHZsdUBZmqeoFVx3g3TL0dk6Xg==
X-Received: by 2002:ac8:5fc3:0:b0:536:d47:82 with SMTP id d75a77b69052e-55ea9c99741mr45138981cf.10.1797117468607;
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
X-Received: by 2002:ac8:5fc3:0:b0:536:d47:82 with SMTP id d75a77b69052e-55ea9c99741mr45138721cf.10.1797117468224;
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Archit Taneja <architt@codeaurora.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Kalyan Thota <quic_kalyant@quicinc.com>,
        Vinod Polimera <quic_vpolimer@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 00/14] drm/msm: fix the error handling of the KMS init
Date: Sun, 13 Dec 2026 01:17:29 +0200
Message-ID: <179711279325.3092400.13635867136347554963.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX18LpPU1O7qsA
 0O4XrkJtyYd89O7znAHYlWknQUK3xVn9jGvxhTzz4eYlK7SzViy30IdB9zCtF5y5gjqn1Bh5a35
 OJN9Cht8ZxNUN0ZmmOx7XqMoZsX1bWS5W/9Cq3E5i8Ivr3aT8oQsYUO9YHo2dKskc8PZp458RgX
 1XipBPRJjAHGihv44tWtwIxkLXgi671BAz69gwd+8sNiQVWGPqD4bPMiPAkbwS5xEJLbydT3kV/
 IVH1NS2t9tMKq3QUh5x1QNZAqw1/2TfRIZc898IJECtp3bGgTodtO8Go8WMIbaZk9N4Lzb1K+A/
 dR2KO3birq4ScUOZGA2pZptTZnQ+OWp4yHLFlkutDs5qyHml3vzFc6U3liiDWWv93MHLjhscvMB
 U/dZOd7kxSvwpKi/JBHvrEzUMybwZ5DFx8t7ex+v3VxtfxmmhoRGZIlmC/xMDUbr8sAls6cFj7A
 0DDISXHXXUSuBJykDlg==
X-Proofpoint-GUID: SrxM5jkk7lDQIu3DkuiTn8CN6mHTVxEd
X-Proofpoint-ORIG-GUID: SrxM5jkk7lDQIu3DkuiTn8CN6mHTVxEd
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dd61d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8
 a=37jTGJZ72J9X18cSg4sA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX6xpHW2oFt754
 pe9EqKkozd3DJA483m6boTRAf2vTgttcNp0KE4zCRTkuUS6KE3by6Xv769dBf33lZvzHI26wmW6
 xpRd7qldXiLhp2uh2JMc+Zcxx/T5MO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 27 Nov 2026 21:44:13 +0200, Dmitry Baryshkov wrote:
> When setting up the KMS fails, msm_drm_kms_init() cleans up by calling
> the ->destroy() callback of the kms driver. That makes ->destroy()
> responsible for tearing down a KMS in any state, from "not initialised at
> all" to "fully initialised", and the drivers get it wrong in several
> ways:
> 
>  - dpu_kms_hw_init() and mdp5_init() already clean up after their own
>    failures, and ->destroy() then finalises the global state object a
>    second time;
> 
> [...]

Applied to msm-next, thanks!

[01/14] drm/msm: fail the snapshot init when its worker cannot be created
        https://gitlab.freedesktop.org/lumag/msm/-/commit/25d34a64782b
[02/14] drm/msm/mdp5: forget the hardware blocks of a previous bind
        https://gitlab.freedesktop.org/lumag/msm/-/commit/965f689d1d5a
[03/14] drm/msm: unwind msm_drm_kms_init() on failure
        https://gitlab.freedesktop.org/lumag/msm/-/commit/cb59a53567c8
[04/14] drm/msm: order the display snapshot sources around its worker
        https://gitlab.freedesktop.org/lumag/msm/-/commit/25018d976cc8
[05/14] drm/msm: clean up after a failed msm_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/95d4b0dd0d19
[06/14] drm/msm: let the kms drivers clean up a failed kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/6ed71d88730b
[07/14] drm/msm/mdp5: unwind a failed mdp5_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/525d702a3576
[08/14] drm/msm/mdp4: unwind a failed mdp4_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/78f50aaf3d28
[09/14] drm/msm/dpu: don't tear down a failed hw_init twice
        https://gitlab.freedesktop.org/lumag/msm/-/commit/1d856f1b8a4f
[10/14] drm/msm: tear down only a successfully initialised KMS
        https://gitlab.freedesktop.org/lumag/msm/-/commit/1dabe23f94ae
[11/14] drm/msm/dpu: clean up the self-refresh helpers on teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5d873089cc96
[12/14] drm/msm/dpu: unwind a failed dpu_kms_hw_init() step by step
        https://gitlab.freedesktop.org/lumag/msm/-/commit/ab9c6c7c9267
[13/14] drm/msm/mdp4: disable the vdd regulator on teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/ee9bc9eca416
[14/14] drm/msm: drop the runtime PM flags from the KMS teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/79ece3559874

Best regards,
-- 
With best wishes
Dmitry


