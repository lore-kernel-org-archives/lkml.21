Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117488;
	b=D7Ipi+tHEkEnM4ueR+la3Am1ssUm3HiQs/woKHS2DQPothq8s8tioNz1OeZOmFyR4gSF
	 g0R0Fh0rVpQiztXbccbSNBJTui6aXe4YWCxqsSZ2sIX6e9Y57i5Umcclh0WuJPRiJ8AMZ
	 pWJoYUPg3wuqPXKQE0Qu1/Jb9uSA8NYTykDdG4GBqs7wNbdbR+wC37e+8vcmJ8l1OQUIr
	 xQ/gnbB1F1xCpyyXdiukcRScOufMxGCTnCM3XGZcRMlXdsqfD/ew4TfH9FBaT8OzkO04u
	 49mYWlFxSIt99rEWKQbSM6E2hKgDPiGV59cDfgQP8K7BAmHxWieRN6psxuARDh2/J6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
	b=g/WRX/bLeZbRpE3SZlVAUlSWy+ls9V4FKfiy5m/o6fuDnro/0urFDAqISQ1jxD703qKh
	 kKHuQvkUPeTtI4oIPMpkJTmwvLaiYPL6ZGproI5ZYb7zO1Ex3GOLd69QqF3g036ecgcXg
	 DxGW2VR0yUqVce7BUfY80GOS0iLkaj/1EJg5gaUc2+XD3tS9TQNlUCYJ21FISFI9znRku
	 OjEWYYse7tkd5ZyBx0McQQpXLFNRoZQGRGzhrJLBgORbTauu9dsPrJatsoXcBycKTQgTT
	 ZR6dlWvuRXeDrpnrkF4mTHzG27w+7Sw7xjewrBEtsN0oR6v2+K63QffZr81IYfWhk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJWo21Ih;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SitSloq/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FFA606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FFA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJWo21Ih;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SitSloq/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaEv53859350
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=; b=NJWo21IhM5xp6dpD
	WY9JOMl252VfadWZviT/q3pW7rYYj2+PZsyk5FKDbYqvgEPCxJMxshU7RIbgCv4n
	VRNgOCCYypNqMyggWa+/OWKo6bitb7MkfkygKPNlbtzck5nJveDHDPIabWi+YZJA
	4CduF9w/jbC6LRWFaj7+MpxL6IB3VsdYk+mOq59XrRM0C7cUTj5YCk/3XO8Gzuj1
	kdUqypO/8p3w3MEpOW7WH2IKMpVZCKnhMWuiW5ZzVcqBy8tHX6DTcSvrxWj3DDFH
	AeIw3Mz5fIPLvltI5DMnM6L8DJ/4z6W4lu9LX58opUOqjR8yq/7NxghGzJw9qKst
	y2bZqg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso60787491cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117486; x=1797722286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
        b=SitSloq/5hs7UfLSjTBBtnGHXLozSKKOFfYr1SjWAzmNPce6qf8k8KoD31Jgwv+cqJ
         b1D5A449dn1vN0b4OZ35YFWe7ohIWkAynNbJRWTCkRXxkL0HJBidLHgcMhCPnXbQqumD
         NbUd2R98N2Cn80/bbLDPYmEffguK+YYH52LU0Q/vJBTF3QuwfdU3MhIpPgT6NK+PPOei
         96o+yW35/ZQLnY5hfQ7k+SZl6UTV5k+Hn84rbSRbDAFetUJPpcHi9XZhZDQg1BqvH8s0
         zlkJR+IsXwqZMwya6iu5Hf8AtzlUOuDBfQjeyq3hdHaZgSvA5RJ2eYlUoSFbt/LsX8Xx
         QYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117486; x=1797722286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
        b=v4s+CqJjLvEoCDdhpbnqLihYdsm1aP3hQs2m7x0qwhNBiKnzxITHbSmCmP9inhk2Cl
         g/7LFnVaaZJ4t427L+SgRMnIFZAJ2eZWDNqxdHyJsuGfPFrWArlxuyKa5kV6qwTngFQQ
         HMyjFxofHxlvGuLte+HAhLEVg0vSw7GooFc+G7zQXS/pXhXkbqsJacZvwcjRwofREpVT
         ijTsX/4yyG64LdN6J2JTor8VJqt659fHTF6G5b4wHi12vgQE0i0a3ozj9ZwtzvN9zavi
         RSlsfN03INoD+eW6uhPfSNP8oz6ohiGpYk318LxPRtpxeMPfYsHQpXGmRGOlTnnUxAdR
         xcng==
X-Forwarded-Encrypted: i=1; AL+hErH4oVot5pW/irjmbBn5SDgPydeOh7d26F2jY4q4frINNurC8jfTE/jsWHImBRs8heRcVksjr5aAarVDDyE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BRXkyUFHUzofw/mi9VkrXbBdEm30kN8jW+pQQdtTo3G4prxR4
	zY9HgnJTVTp+EDzIhGCnt+1W5//ng3ZGYsbylwsSu6kKgIZGFR5I4PdXOZ3Q9zJkbP4gdDxtvz6
	dKbOyl4dF+YVE7L88V5mThc5RgHBnhDzKxXBKBEKoA6YFClMfV8UqPhD03WaBnoNOGQo=
X-Gm-Gg: AZFdTZd8VvMOKrW1n9iB07yVsDyqyu86PLoVwZPZn2lSAHPoW7Xlu+/5CXRE97F16VJ
	phBkutT7kfP0smmU7ivw3Nzk9lpkMV0yYCyAdnH7pzoItukyCjn2hwACePltlLriI2afZs2BEqV
	eqSsblzUiS3VQCeODWoq3LWEqjCqexuRI0+/W2JhxIezuawXOQo/ZjyugYUCL4rOt9yVchTH9Vl
	oAzIyHMEGDw72pr97yqBfBJGoafK36Dk3hZawLooW+yBQQnON8XmE8os0wl8jrhdj+evuhmjHBy
	AkET/1SYArKRqF1ecOO2M7elAOFJqxgHeZjQrLrjq2dgpfVnpkOLDGBpetryF36GEcxpQBLJTLD
	Iq07Hh/egEfk5D3tnALTHHElcmy8BW3ry7RgK2cN5nNbNC/HbV5jGCsMDkJoAG4DjhFxjmFZuOI
	zxu5FWRjTWyzT+Dq2isLYASIkGwSK/nehf24J0WCHqxz52P4WYdy70/m2nj++eWg==
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id d75a77b69052e-55ea9d9fb5fmr44666391cf.56.1797117486018;
        Sat, 12 Dec 2026 15:18:06 -0800 (PST)
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id d75a77b69052e-55ea9d9fb5fmr44665961cf.56.1797117485590;
        Sat, 12 Dec 2026 15:18:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] drm/msm/dpu: fix pipe ordering for source-split planes
Date: Sun, 13 Dec 2026 01:17:36 +0200
Message-ID: <179711279338.3092400.6855722388820782859.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com>
References: <20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3ca0YpbLXoy2
 fUyw9pl1jj+07VqVuVuAy7Hu/XZHHm+OwhGmcZfR+olBnBt6A55GyzGovvDKzea9wDAOES7g2Gq
 aBpe9h5sw6lwDUc5AFUmq8gJXbhzxzD1QcgftH05nxxlzPkeCx7fLt3ExIXfGikxGeibH65MM5V
 ttLvtexaUIkytbapkc2m3QMbKhKAJmG1eCPiATm5NaYorpWAjpS9fzdWFaziQ3miFGjEBqLvDjQ
 RSmahlB8LOniVb1YZWgjKeITMIewmxJC4tEAXJ4W5tXgt2s7ZmM9jLTbtdHKjdgE1isoEtpzOxL
 WSUQdJ4n7n37zQU18QhVWjpLr3CawmOYxi4iwrC/fHu5dSE3mFdMKjbFSUloW1Txh4FRXiFkhKb
 mh8Z7k+zmC9FIMolMJto576rhNO5Hs1KeYq06GFql4fa42VwPPjV0UbL1ECQIcajbwb18wS+i3M
 0kcNbxDZao0BaCn365Q==
X-Proofpoint-ORIG-GUID: TXKRHoKVi1KIlKH2s-tCxtBC-EZrgJpJ
X-Proofpoint-GUID: TXKRHoKVi1KIlKH2s-tCxtBC-EZrgJpJ
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd62e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=qhrKElLkX85EGPOKy8sA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzIgtrS3lzAcw
 /UsTIqZAzQHVeqSmot9xgs7T1iop2a6kjijQW5JFvO87+uzntNN1lALd/apdSDI03NDPXxdDY98
 K4p1+pbpgIH4p9zvpgM27b9OUtrxY3o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Sat, 10 Oct 2026 19:08:20 +0530, Mahadevan P wrote:
> Virtual planes can use two SSPPs when a plane exceeds the single-pipe
> width or clock limit and parallel multirect cannot be used. The pair
> can contain different SSPP types, depending on resource availability.
> 
> This series handles source split ordering for those pairs:
> 
> 1. Keep the higher priority SSPP on the left before DPU 5.0.
> 2. Add the SRC_SPLIT_ORDER operation for DPU 5.0 through 12.x.
> 3. Program the order from the destination X positions, clearing the bit
>    for the left source and sources without a sibling.
> 4. Add the operation for the DPU 13.x SSPP rectangle banks.
> 
> [...]

Applied to msm-next, thanks!

[1/4] drm/msm/dpu: keep SSPP priority order for split planes on DPU < 5.0
      https://gitlab.freedesktop.org/lumag/msm/-/commit/e79dd7ce5a14

Best regards,
-- 
With best wishes
Dmitry


