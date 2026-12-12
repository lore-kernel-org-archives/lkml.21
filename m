Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117514;
	b=42E16GDpLLRf1OGMdkGukpVVl/MCXb44f0DTRKYYAvDasQ2JmmnhP6bHYYDQYnCTGwIJ
	 nxLi8nTQuU+4Bdd0ue0yfgwj/WRQA69bshxGGIknU7BE/issLnN2sFnoTFwN4Nmat0vg/
	 5/wavDHwYqyp7zwsrecI37LkeavKkRotox3K/M1+z+8ucVKWXf8umt0f44NALIpKv31Gd
	 OdSWusQyhDobKv8j6u60p5cgxtF9OtJjFfkdVYZrKMFKft2iAIe2On51coRfseMWLovRh
	 qvH47wMTyCloKDtSm/FgYhOXZB+2vJ/x6OszpO+eMEcMor/HamagFYtMwQzrpcioOsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
	b=YjC4q13U6X7DL8RgVq886EM2tApAoFoYqEXveobks5frY2jsqxVn8Dfeue8Ckca/xSAr
	 jK0nX7B9X8OsBvokMCcerFr0teanIh89Xsml9uTT62DJuSAUqEMWDIlTz28sMnuWR4DFQ
	 iXggBXwMG6eTS1Bv4qH4EvcGMTDYNECus0qvfYq4bM6H0N3e7/ksUh80q1QFmgVuZV0KB
	 LXuj7XX4psb6VXv5JBdZpMH8q7VWENqmvcBQTX83KCKuKgRWGAcN/PHbHm/NFMqH7qRl5
	 0OujDFxWZ2+Z8GA0UAW0lvjiWKPulHeYG33qZqZ4S390nySS+YXM4Ly0oCYnanOYeQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oV55q+Jo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AT9iRHT7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3B1606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oV55q+Jo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AT9iRHT7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbCRn1650483
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=; b=oV55q+JoAuiBAIqI
	eKHv7gj5f357sQV8FM3gokXc9HXKoXI4mk0aj5Y3oK0qGpjmjmuVCWJRmqeMXqGd
	D1HQGtlmuuuSk5itXj1/GNipFM5NqwDWrcOkoLlzts0QShFV+qtuvCG8SLgsD+qv
	xZPkrx7eeWzzn/rA9kfpQexZQnrheI31HzZQs5uF1wQbEfiHt07hCgQtkAoSlGVu
	JtIfi+yiS9hvRZH02nYhnSQKuU+csAHbqrSApD97duYY9r59LxLw186iFsl3Xp/F
	CmS//m/KU/uwqvMhhq2nRRvtf8F48kctSjRhMqMDkgpH/y3abAX8gANLEezaa76Y
	NrESQQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kpn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55daa76673aso60793871cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117512; x=1797722312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
        b=AT9iRHT7fzmAIIdNaZUQ8OvOuAuusLgPPBryJEzOFK8BTS9ic7gBAoqL9HBTcMNQqV
         yoy4FynNRL2Hy16q59TY572N5u9MKJz+QABQosve/Tduh9c3NQ4MIoeHTrDqyhR6tA90
         E3jOPIiz3fqlT6EmNQp1RVQu/AC0qVuF/zJav3/xEnE6VkeR3r2TsoHVD+apcbWkGxIz
         TfkEz8gNWLCdw+fwLctB9jF4bLEGLaY7S5DN8mYEdLUHbNSCA8OzMHTmUXqcKz6HYuO0
         a2kagavY0Zi4JSQG7NNTf8yiZYsOHUANtwhx2M89uDoegfNp4HZwInRLIS6QBBmQtFpO
         E7uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117512; x=1797722312;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
        b=EUOHLKn26JXWBpadFxcLnKfkbkejTbKkhjxRgr1KBzDQGZZhAmHuLrjaKslWxmkizg
         jm6gg5tdFmwTQn/5AxApz/kO+r+vwwYe+RkQkhe5Q/5OwkwHOsTo/HO54U8LQWYApEwc
         19AS2FPaeQ2JddDuBJVXuZgIfWwLPbmkQ6wQ57Tyk/87ADQQZ4yP5lgvXZ7cFZlUE8gl
         H4BirI+T9zdF911GknypeM8z+Y3/XRrUBw99Ot2KUwgcT0XvAV5IoU1g2RF5BQCvmrvl
         uMh4d2OVODDIzYQ4QtvCaSNr9ITKk+feZ0rdwkV5zThqF0jNp8OfLbAeLO2vCB+fHIKa
         /MAg==
X-Forwarded-Encrypted: i=1; AL+hErHQ9mrm22sOB1k8bmDgPik1BgmS3VuwFtDGXwP9smA7gmzmoD0+ZF3eJryEXMI3arKxUE0SWFSaDoUl5Jc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FeVysQQtZtrPLEH4T4ocdi0seiLyAzteIMMdpK5a0bttkwLTB
	YzP7agYC++kKim5CJpEoP4tCNxsh8/S6RQibgql3ya/Z7v3d0kuiwCEJPzDwf0fDCh8TiD+ixw+
	FS5Shv+cX/u1QCXHOwW7UyfjHg+psy/pTRjT8Js9IOV8ttri674isyi96yJPfQUeusaw=
X-Gm-Gg: AZFdTZc+xYkzrB7U3ktjmUQvCMvSNbp4uyNnf9hO8cJGnsX0iINNqxjpJYmTOqahgSP
	r5pCfKkG1r0IiZ5qZM3XFer8Gm9CQcFZJeoR6qR2wi7jvHIRjpJDKTD0NLxqthDUT/nfj4y2Biz
	en2imFiWnwzFx6dED2sAROKIj98hMOOH80BdpT+/FmQ6gxZ3ibfmPgspP15rwpjKc6uBMhZnhWD
	NMYN4ak866Zs/JKb6zhCP3/dQqFDuR/LagslgjXyZJQg/ziT6DXqCY9Cdu5lnG0r9Tkmv2AzIhk
	F2xPKTC5TIG7PJy6tqURdSRYYEPTR/1MeQyj8wGOe8WfWhNzTAvkSU1swGefQWBWaeW9VoEQ4Qe
	H5lIGA4RggC+zDRoVoYyO1yyzb2hgbs+EWU534RF/up9866j8oLbGM45/XoofOVLv9fPkmw6ALc
	N6YLwQwXjASmvIRnsZCfuM15ZF8gNFzt2vf4yFuoKS/EiDEMOzqT4jACTpxEkM2A==
X-Received: by 2002:a05:622a:5a08:b0:536:702c:f8e0 with SMTP id d75a77b69052e-55ea9d9fademr44655351cf.49.1797117512351;
        Sat, 12 Dec 2026 15:18:32 -0800 (PST)
X-Received: by 2002:a05:622a:5a08:b0:536:702c:f8e0 with SMTP id d75a77b69052e-55ea9d9fademr44654951cf.49.1797117511898;
        Sat, 12 Dec 2026 15:18:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, liujianfeng1994@gmail.com
Subject: Re: [PATCH v3] drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first PHY enable
Date: Sun, 13 Dec 2026 01:17:46 +0200
Message-ID: <179711279319.3092400.14944880881642175275.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126052049.1544229-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261126052049.1544229-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX35i1bKFiJ/NV
 EFHlnzQCQ12Vf6y5aQC4cdlbmp6jUrFAm5haUwqXx2Sf7yo+6lORcoSM68o1faS0uoP+yxGjHvf
 l7CWT+h3wlEOmibNAbQMj3BnArYIOjDl/q8CjxlZgx+Z5GXxJvP+ya4/srzdOQN74dMkGlNP0cu
 4VhK9o+EyO8W9YRAxr+dN/CkPI+ZJhy54C9LCMz6ONwBhe/uGWSQ+TuQaIYN/e8VYtEAQhCZaEn
 GG00rgxKb+C8XTbZuSVGPr5flCAkAOxMY2xDL9o2MeqKik7JhdjcY6OvWwBFSXfzNQYwtz4/JLR
 qhdZuQ7jHe6M4iKcGjgO8wcrfNPLi7OZCzpNPPcnqTS63NEQVAdmz6fyiHvD4cdW6tZQxnzlMSh
 q9XkfL1mUpDxJwJouGYOzJ6dgNti3iia5TtC6SOI3ge3AUOc8oa75ZC5BtHJbAbJ0iVdqtaZih+
 p9IVluUmmw0HG4i0MUw==
X-Proofpoint-GUID: Tm7LgeiSqYf5jDUmzkfDBp8TWzHEVXrt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwbym6ypNeJGP
 Cdfama3kfuhUOXnp6tBdHlvmvAZ3m7PE1qkgiRBJ736qKjWzVTUThCCCj7obuluKPgLaAvqwzGd
 8JK6ukzazVeUHWYFUGUKwddEoYA2u4c=
X-Proofpoint-ORIG-GUID: Tm7LgeiSqYf5jDUmzkfDBp8TWzHEVXrt
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd648 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=Ao1EdGEoalTmsAYxDJ8A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Thu, 26 Nov 2026 13:20:49 +0800, Qianhui Xu wrote:
> dsi_7nm_phy_enable() pre-seeds pll_enable_cnt to 1 while de-asserting
> DIGTOP_PWRDN_B and PLL_SHUTDOWNB, and dsi_pll_enable_pll_bias() returns
> early whenever the counter is already non-zero.  On the first PHY
> bring-up the bias helper therefore never reaches its
> PLL_SYSTEM_MUXES = 0xc0 write, and nothing else programs that register
> before the panel is powered up: PLL_SYSTEM_MUXES keeps 0x0, the locked
> PLL outputs are not routed to the lanes, and a panel wired for bonded
> DSI comes up with the backlight on and no image.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first PHY enable
      https://gitlab.freedesktop.org/lumag/msm/-/commit/ad98aa1f1119

Best regards,
-- 
With best wishes
Dmitry


