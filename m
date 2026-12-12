Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117449;
	b=Avot9hpImEtMRaNlgouHXMzRie/vt1PRIySLiE/XAWUxPy69QKBNrU9oYx3tQR5RRRNY
	 xwjm/7w/09eoXepK+gEukafupGMAXbn4FPtFU+DkujJ5LLaJdGrQ6OSwXMaOsUIA3Ww4q
	 3CR+EhGW+bmdWXM415iyOWGXmhlvY27pu6UGB1F2ko+hOxPKJFYwiaFB0TRY2biSU1Mk7
	 fuaJEy6p73Wl40NL1fkWJZob13m78zUSoeyY9Fu/KCviocDI2kegIV3c62hooSTZAaXDx
	 iu7U0r9VvDIEeyBEtjILb+SyZ0cfnUuyZsckbwItRLrYWyP0uSSAOzP6MFkMSjAFCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
	b=Z92QlDmlFZO8xBaQ/R2R4H5W+0Ab7ioAOXZqr5eVuOdfp1k2ASsTewArucKWgQ0TKHfe
	 75fYvVtU9FrgxxCPNwiecC8JvP2+HX857Xax+AFEJvRvUgqnni9ftKjawbHIuqx75wpv4
	 oPUWFCmlREojHCa+X8OZSFCx4JICtvIg0T8FG3VFgFhiQNn/T95cOJX5A345uWHesrus/
	 QUWdFY/9DChwD1mst+HtKnz5gA3DuGJVtlHr0UK9fqAdzx+YzR3n71Y8kf3fatN3ixUn8
	 w2tMGY/MMK5D9qJBQIsE0BOCXF1uOhvHJmX82zL3UuYU7aZ7374tAasLxrEsJK6obOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2E+xlCG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LkNOVn8S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE67A606A334
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE67A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2E+xlCG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LkNOVn8S
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaXfG4138330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=; b=B2E+xlCGjDYBowx5
	SNJbPPw0t9w2ENJ2zwYhgqPuUd9yAhPAxvJxHFtW/3p6fM29BoWZLHIujAEy7aAr
	Ldoa1PC/2R8EQY07xmgMCIyPqhCdnH7C0LwEnVB8OL4gqncK6Zv68F8BHoG4czFp
	5ANuqpTR28Qf2QSehpXBWapL8KFu8hODUQIbAOFMGlda/gNdDLf4F8JNIaHM+1IC
	LXpIja1l8vZAfSZLZwLCzMFqbRXGZhKi7LbJyn3RfAP/4JMFQe2oBBZpIhOHzo61
	a5Gw23G/cRNJ/tucYR1rpmst43r1crUbztYYahW2pkDSWdCz1719GrmHMs7sNVL1
	JSHQng==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31kx5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-544019b1831so43128841cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117447; x=1797722247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
        b=LkNOVn8SE4+XQvvOp0XHTdRdPQhJxeYchLobbcMq0VqvQHr+sIbQsvSur0HuQchrF1
         QerjoUWHkcBeXQUerq4smj49E3j47A+QQpqsWrXj/77VD50WYy1LWElpZMIU4diotxsV
         F2nP2Tb1mv7oqH8Eq9cAIqzAUEXAJ181hbOw2cVMeVcx7pJE6DAKYdROW6mLE5uUsZlT
         TOcflws3x6O4EzXPoRdgFmkAN3OJ50atJHlP+nLVBckpN0Ot91xmOx2E48fB501yfiLq
         kzo/AkZ2O45aaHMN+sfsl9tR0vn7O4gzSRXAVosxIOYCrcmtPVEBMSfj3QJvLfCa5QH7
         5WQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117447; x=1797722247;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
        b=Ke8+F6PkecH8MIgxn33WohNl2XPZiZmOW0JmYghXDRXzX31AHW8HCb/ZFTq9FCBNI2
         Joju1ljXskjJs3rxjy9GMVxMKkDexsZ46uegg/lh/mzFCsTTM1S48Cn9s4K2bY/iwkmI
         /HVQ3A6gOiZVUaq7gZmuj87DFNsAd0t/lujsABmlOW3//G0bMPNCayKFSu6VYIwKkbju
         n2+v2UP03M8kAbg+Jk7p7UBDqZrU9oeBsquIhL2xPfw9tWH+/KdW1E3cH4FX/Eg3aYB0
         8d2hwhs20b+B/elVpYpbo7OMyiwFlsg31sq3dNilOGZxZ4Y4dGXCo0SW6kahpCRp/WTm
         E+lw==
X-Forwarded-Encrypted: i=1; AL+hErFkamf5x5T3wN3l60hk1CrL8rgGVepJ/AiLXXyFKERZ2qj7L8Blr4Q5GNmv0h2lfVry6K0GKxd82yUUPRQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OBFoUKRhjdoesPxNlbF+hOFL5VrEOKkpnCMz/qazS8tb8RkgL
	Eb3gRpyjxSN2VQxjn3xHTw1GhUVO6HkU7Pm1yszI1lLFxn4I7xbOqTem8XISHEgx5aaKwyodD/b
	qCI9euZShQgOK4CqyF8ekRGg5l984Y/NacbPTGlG+l/gKWc6KX0eUufEUonqDcFMF2b8=
X-Gm-Gg: AZFdTZfmuUPHsMf8JxN/FyQ+XDJsrIkjKIUnumsZrI3lD7M18Mpx3kxRNRPY6rXs+/i
	gVkGau1uLlYsuT/w032UGELp6j9oH666f53CbLVoj53LIwP7w7r956kH2iRMvd9qWBLWud4iu9i
	VJQTRIhgmgjzD97cjIUxjLNGPIEUbZeL+7HUwWdgrXq5KC1NVctGlyWn9OQRDTrEYiiAbOqe7DU
	He3lI5lfki+T6Zo1Os0QFCKc6FAy+p3ll6+wLKBuXBV26KGdzKaCs2UpzRzWsIIQx1pJib9qkSP
	P9LYvAtgqcYPgE4/w7+3ZAPK6GpL2j79ZNo7t1A+pKOL2oPSpRFdCwdopmYCJqbvrxZ5NMd4z0s
	+CyncD1n/cmSyYGfOVxaXt7skcFsOZ0kIuVlNB2dajP0iDYE2cXByucpz4bk91bOrxUWzyZ8Fur
	7RznhnepppknPd7Dk+7/r/oUWeMHs84QPRE05l7pD5SLwfC7AgYeIOtoBgxqh2qw==
X-Received: by 2002:a05:622a:1b8f:b0:53e:35dc:9bd2 with SMTP id d75a77b69052e-55ea9dcf7e2mr40585841cf.66.1797117447224;
        Sat, 12 Dec 2026 15:17:27 -0800 (PST)
X-Received: by 2002:a05:622a:1b8f:b0:53e:35dc:9bd2 with SMTP id d75a77b69052e-55ea9dcf7e2mr40585511cf.66.1797117446793;
        Sat, 12 Dec 2026 15:17:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        =?UTF-8?q?Alexandru=20Andrie=C8=99?= <alex.andries.aa@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: use single DSC encoder when slice_count is 1
Date: Sun, 13 Dec 2026 01:17:22 +0200
Message-ID: <179711279309.3092400.8670313540433963848.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com>
References: <20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com>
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
X-Proofpoint-GUID: 2R_shVRpbwBYkiKoj9LJRQLo5dW0TRf8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+dX3d/2ebseW
 BGvs0okzt3D7cXxkgHSThUDM8MLahXEkhVgTpUsfMsrFF9fFwuuYnoWo8t/SYHdr5pSctkHy6Ol
 cyIXSSh9SFIVQqVCNFWEWpfQotiUVkn48y8ETkibU4OQcwffFKZORGEtPkUT0OByw1gBrlmcU0w
 tptWDBjqHMo1zB28wNfIoeB7CVYzV5GENv6JukA031CE4nFjqOFVaO5Cvm7ua5UgVTFsGT3oJmw
 CjzU29uLCtgIIez7Kp/bg6OIatVcCGweTQq2cnRF8QOVxlO466XROxSvRGbgwPUvyJIRkg7c7Hv
 vsK3NWWdUNnmQXtEBa49vrQAvFDhSd5IMQj5ngIyeERMlE40/uWInQ/mmv/+Xv39c5ZlP9uVx0B
 kXRw1T89rADyiq5IFQbeeW5CbKoucUpjZlKBoR8axw00Is4PPMEU0aGsxHsb7e94DrSat2E7Nss
 cQ01vjT1MhwMJ9gc/xQ==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dd608 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8
 a=4NFimAn6xQd1D8YDhw0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+vZnizAhr5cR
 AnDBK3/piKDQQUixp+mDz61x180QficAkuBhKBf07+K/o4LNkJr+V1VsybXFUTI9uaOJKO/cITQ
 U/XwkWuoXnXOl8YRIUe2Yu4+aj0Xnfk=
X-Proofpoint-ORIG-GUID: 2R_shVRpbwBYkiKoj9LJRQLo5dW0TRf8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Mon, 30 Nov 2026 20:30:28 +0100, Alexandru Andrieș wrote:
> dpu_encoder_update_topology() currently selects 2 DSC encoders whenever
> catalog->dsc_count >= 2, even when the panel only uses a single DSC
> slice (dsc->slice_count == 1).
> 
> A single slice cannot be split across two DSC encoders: merge mode
> halves the per-encoder input width below slice_width and, on DPU 7.0+,
> computes num_active_slice_per_enc = dsc->slice_count / 2 = 0 in
> dpu_hw_dsc_config_1_2(), dividing by zero in
> _dsc_calc_output_buf_max_addr().
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: use single DSC encoder when slice_count is 1
      https://gitlab.freedesktop.org/lumag/msm/-/commit/00a92c1086d0

Best regards,
-- 
With best wishes
Dmitry


