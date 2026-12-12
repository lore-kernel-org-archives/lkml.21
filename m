Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117446;
	b=olpmYln6ljpH1E+OCFy4KnJ23yv78x/fkHaGqdg8W1NSGMBbhrq99/xKTbpapVoJ7Tbv
	 uE6xjNVMbPJDQwwAzimbThgCIJo7XcpOD2a7urMj0GWYwDbqn08dgTXCwxwFk+ED9PfpW
	 RqETcOBHaUxtZd1ueB3mgqI8gWvhcj8cdK/nZhJyPaV4jHhYodGnnvWsRXlfGAmqIL1zq
	 wZLURyB6IjJmu9sq6LG++iLg6vys2o9HNLb3t8kY8mIEM+Wa2a8Jh8eZI7AFRhuzTZb26
	 ZxHDtFwOGI1gupui+CEHi2+CKd+W+26Q3i1VlqKkVfSLPn/2z0HBTRzjKkHss8tAbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V2VjAFr/gfvTyN4sNwjMn+lJkqwNQfGoSbsP9tV0Hgo=;
	b=ugSP1whdSmeaSyf+IHufKUuu4Q9U+5u0jqZaRnM/k76ubdbdcrMnFyMdQhGo4bkkMaKj
	 PNQhj4ffKCd8ZLSGo0Vzvf/w20XIY2lSOR2GMyM1SLfUNhdwbU2JBjFPPvkJB6XHCOQ/i
	 WE6IzFSEKyNuO1/DCXHJGijDf9oByPclVs0cyTk747h+cgd7S8cAMkVtmaOLAyx3VBFdV
	 Lv1lIn0ruo6ZChrms2Tnw4JkNqYBqXfa18FHgyqDZc09VU92pZwG9k/D5vzh6hcC0AsEf
	 P6Bvgd4wELAqJBBAC+XMRnEcyP6R1pOU5q/2ajRUniUOvuuSapXsVi68Fgqqi3ZyAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zo65VxQW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NuikGlIY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C23606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zo65VxQW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NuikGlIY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIakqC3695286
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V2VjAFr/gfvTyN4sNwjMn+lJkqwNQfGoSbsP9tV0Hgo=; b=Zo65VxQWPykHqFNk
	uR7CcPW3NkT93r7Mj6T4OptSPN7zfbuF2rtoeQFcSVIqwxCoLKLrcCMNrTqQ7gdU
	tiMe3dNR9iGPE4DgID4PanV9EJ0Ek3RNJrhXiVu9CpIjkUmDHtzIbVZBW52SQ3M9
	qRmDs0ku59BlBnik4sJ+rWLdEQQcml83TcYyq7ofxqMx3i/L+hI+GrG8DgOOnfm6
	TjIM3Zh3ab5Zubwl4GZDmh3jPGik08LFXYECnpmv6MTBibfsi9/zuEaugJi78+PA
	DtevvrB0pVq6qkLYSsJqnbro+H3KUAO7ajEQFXb06sOAOg2O4gZCc1+D7bmaSs29
	QpdfeQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9nmj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55db3f05536so59920451cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117444; x=1797722244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2VjAFr/gfvTyN4sNwjMn+lJkqwNQfGoSbsP9tV0Hgo=;
        b=NuikGlIYK8zUPGqDOZry8j/m7Tww1+CUZoJLwrbj+uMzKW+Bc8MPmu2D1G/sVTPuDw
         PnuZ6szLp8GuBK5+Cx/TzZ1p9wqMWUJul+XSNKXHnsBdEUPJD2fQ1StzwhbCnGAxkzKm
         JObvMscWq1jddWwgCyhTau+Nh/mdlXbbfGLObOzR223VOQub/1Kw6759NKKpSwbdWvdr
         KR6CxHThLDPWYnX03xYN6k3k0ewT6lmsUWvgBBJ2Y+b/KAFpaJVlzeXLPD8ku+Ps2VoJ
         WYvC+TnU974rpv0X3xqrzmNhiQj3QZe13G96ZANST5MAMKUemJSdLTsC+jjiRaVbQRys
         fLwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117444; x=1797722244;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2VjAFr/gfvTyN4sNwjMn+lJkqwNQfGoSbsP9tV0Hgo=;
        b=Mm0opnu541Dc6wl6cpfGNAVHnDvteoJZ/Q0aCcCU/qzVdqPJahrqizyReF5EkumEuQ
         W0zcImbwY/jNOgvuD9AcQHi/+1qTMXSZGOEBQwBUvmg+YlyR6xp8f1RFAcV/souBm2he
         4x2lm7R8p1RiOuiVvuzpu52D3EuPcK6ViGFFs7UagNJ25fv8tJrtmKDjyc33CPmkCI0N
         or9jgtEM5nI5To0QDxinyAkhbk6JobaGfMdUFpEiPBzV/BMrhqLJwfm/Eim4cJpaJTxP
         GA9TLdJOvRHpbphd8XGy4QPj7EfZ9wBTpH1dqnN8ookh/vY2U+arpLXy4hVcCnJpJfTX
         Pwhw==
X-Forwarded-Encrypted: i=1; AL+hErEqqsiWtNeGLcpX18CsHcF0w8TOOZY94QLhLHnA3yWJ3flVr7RFi6jYI0+ujziswVOcSZn6gshnGuSqw1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d46AFfxIip3SAV1LOCUXyMVbyfylF4JuWRagAnYMx2zmXlxTP
	upokBWNBcSl+j65OGoj4Qnjg6lrP3vlUMjeiFZ/eLIlj67JWH5Xr8QJyFLn49BgSo1aSxsm75Rw
	Fr2BevmPwPz50tjHuNyluCYs/bEVfNf1zrwHeOGdezQ34QPLnQemJ/6FHMLsLt0z8VxM=
X-Gm-Gg: AZFdTZf6yIggCpMnbxyul1PnUPmdlTE5k8nyTDZjEXbVPTuOG7kvcv1MNiv9Ig9C2Xm
	Wci3eNuOtLBNzOwYBUpll7q3mZLVns04oqtPZ6J+nBo3YVLZApalmpJMF3D8Mm2oeYXmJB5PpOL
	X9t8+FuC7esSqFyoq5uG120RQIHMvtVmiQOtYD4BlBH1oYIRCLi0e9bR9C1deGL1hiNWrLBfwkK
	VpSvf/kULVy5UwuxPCUfyAHxn/br+8morSDv+w+xuAvNeI2CavWBDYJIYXD6jOcU8F7E7alulR4
	7xCwFRVCr1ZrxHE7dMET/qg8hulZkBuaK4IEszPXYme+FJnRDjSJkn+TaZlEb48Fjvt94Xv4pIM
	7SQVsUF9h9aHiEP2u3hQGeOWS573cXL1BPglrjx54IWl3cU3x4pfUTSHEk4ArfwbJXCyFKvGUzj
	HKe4421Be9CqrAhMLg1+JAXcaaOwWNg3pk4c/9LRgGzaK2qlSEgdUrnzscGCl6mw==
X-Received: by 2002:a05:622a:553:b0:54d:5481:17ec with SMTP id d75a77b69052e-55ea9daab6fmr48489511cf.49.1797117443893;
        Sat, 12 Dec 2026 15:17:23 -0800 (PST)
X-Received: by 2002:a05:622a:553:b0:54d:5481:17ec with SMTP id d75a77b69052e-55ea9daab6fmr48489161cf.49.1797117443449;
        Sat, 12 Dec 2026 15:17:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org,
        Joonhoe Kim <26rote@gmail.com>
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
        yongxing.mou@oss.qualcomm.com, yuanjie.yang@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: add the SSPP rec0/rec1 blocks to the snapshot
Date: Sun, 13 Dec 2026 01:17:21 +0200
Message-ID: <179711279340.3092400.10488591578505740624.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261007123945.1694-1-26rote@gmail.com>
References: <20261007123945.1694-1-26rote@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dd604 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=e5mUnYsNAAAA:8
 a=s5JHMdqm-UuCYFehMJkA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/u1zYpme+xcF
 d8MChxmxN/QIR+/q6KsyvwN/0RCIyBOP2xzdcaatAfpWVys6BBSMaEOxQaoWoq75CcA5kxv2RB8
 KHLJUQh8UgXSxcYua5hocFYYZY63XvdtsenWil4F34WUxts1IdyDedn2XnvgfBuQG3Xuq/8n6rR
 0QZYtgAPCHgTmU0324/TEn3O25tjh3Ak1h9T2euTyzRwzzdTWvvT5kJ2CAFhaYyxP5Ljc5uzx2G
 E0zX9c2eM22L8ALSB+eJ9qbsGFRuDHEpUX4WulabSMcE5QnfxzGktHJ6Aui1cKHi6XykiBjExL2
 gWn0PGixUG6cJb2OkTzWEEXRpGwTTdRUQuOnU7dUmT9TTanwKI2gnGw5b4RV5sFCXyEX0gYJbrE
 nCvgS7HPm6yaKIwwZV8DjEGi54QXxmIVgem6K8ejiV5z0Y41f3IxrTB8HyBgrgtlUxyOi9uZs9N
 oS8v9Wo+UukElezLmBA==
X-Proofpoint-ORIG-GUID: 0q_olGhXwNyeUN2RqG-r_LbxhIxQI1oE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+hhIZmUpFDvZ
 fbxnWukvNFXxYEz5t3SvzGJ6QbjgLhVZfYNIDccvDXv2w6yq8MFOCq6lvanMkMgk8rxw9f70rO7
 L6VUD5Bh9SivDs+6Y36YCuf6s08uPmw=
X-Proofpoint-GUID: 0q_olGhXwNyeUN2RqG-r_LbxhIxQI1oE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Wed, 07 Oct 2026 21:39:45 +0900, Joonhoe Kim wrote:
> On DPU 13 the SSPP block is only 0x84 long and the fetch registers
> (source address, size, format, multirect) live in the rec0/rec1
> sub-blocks at 0x1000 and 0x3000. The snapshot dumps the SSPP block and
> its scaler and CSC sub-blocks, but not rec0/rec1, so the plane fetch
> state is missing from the devcoredump and from debugfs dri/N/kms.
> 
> Add the rec0/rec1 sub-blocks to the snapshot.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: add the SSPP rec0/rec1 blocks to the snapshot
      https://gitlab.freedesktop.org/lumag/msm/-/commit/eec71827d103

Best regards,
-- 
With best wishes
Dmitry


