Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298314;
	b=XeqZKfNw3+a/e24j+Mo4qX30WH70711Jf2Ukj1vmEIhO14jYaWxlsEeGVDagNHMI1vVo
	 dlDp4L1BqznByvw7q7BpGWeAV3Old0Bl4C1iyenFyRmePTuIWpWciV9O+hgRLPi8CGAnl
	 bH9o932EqV8JOJCvP3bUGWd2nwAUUDDBlMZmogYCaR3kGQ+s9024qFyVbt5IqDPVcR+FP
	 BeL5TeheCSqPMUhF8EejbtlNLN6fBS8LoE8IZ9rbDaTV4RCKlRdwHkWDXWIkso8ttbtnh
	 Ro0mKBxwK/h8ie4u7MYASSGdSHzI3lDbDZp2flLhw4jIKqQgbhGlvu2u7myzr8Fv+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=;
	b=285aCnyCs7goM325a01kZjzn0sTcya5adeYY9b0mh5riQzCnC+X5jzwdi7kFi5jLOv2m
	 7XPBY6HdsB9LioP1Nz3sphFBVYl4WzhRsO5ctYCKYyWjkNWjSIGoQIijEi5jd0Zy3uY+z
	 M16WXSIyw88N3sVYC8YLZqs2ffXsS1vl3YcsGMxQJ7i+3USe06qqqaY/sdpqehn5t0s7d
	 L8JW6M4thUYxDwTzsxMT82cI5iAwWHZAIZuGzHbgUKONgCaqqPex08yCVd9DLwhu5Miik
	 WM16wXngMYpSaW6NI9eS5c1c2/zRChY11RCX0C5JPjP2zzGbRKhadSCp7TBt5YjgzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3mBPhQE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjccxfGk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100F5606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100F5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3mBPhQE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjccxfGk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGSI82692249
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 11:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=; b=c3mBPhQEywYzvsu8
	7QCP6iOoERRj3fEBSzYwSEi8O0AVgpztqbf02SL8H2H+n0KtMHiqPukjULnNgFJy
	0zlHk+f8+kLFO2V9F0kn1mxLnym75XiQb9xOHiZdKtm7bA4umUYamxAUD2iL2JiU
	cni+wbnolf/SF8/Wayg3i9lTL6tjgRMYPKqesbk6XnCl2O9ZO+KF4/4sh//HepJD
	UakHiMPJJwX5oHV5aoelb4k7l33QswGsxKQM1mWcY2vCWz7WZKW7XSf9ncPA0WpX
	rk1WWcp2MG/h3BicqK5bh5ftm8IEjeg49BlsKO85JY9Z/W6Uw70OYiNIugItuz8z
	AIrmBw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9kxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:45:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso39380801cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796298312; x=1796903112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=;
        b=DjccxfGkzYfPKw3HrEaExFm3CJ/Vl0B1R4iqVIyjOyoSsLoESQUm6agD7kk1D7bUXz
         DSn6/0sVwa8wbwiyUETZANI1J/6YFqG86u39k2IGe3SmrUvA3ZydqaV2ozmaxl8OpbMX
         1fMvlL+dyOegN0J9qEsaFRGbUfpE2NcZ1gxCwInmEhDhGcRYa3pIPGp+i3Hh6KitQYg9
         3P0ZXTXVn5VXyqx59WhH2p2eOJOGnWCF973ywFCo4pfPLcrDom5TGMA5ocnrNiOA1i9t
         CkkDXkXL5x444pBeaK37EZFkH2Fk2SU0ZbiQa8fvvLoSzCxSWU5t6IaUNTTucWOicmhZ
         uNjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298312; x=1796903112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=;
        b=YYxg4M0+km+ZW43HTyYYpiUCGjFIeHmVH4sxxwxzWoddvW3W0Y5uRSX+IrCHFP5mT4
         0OUEkJqHKNcHiY23wXyxd/bPwqjSoaIJ3ZiJvwpaBVRwifEsw9sr+g8cVJNo7n2B4utb
         H4/W9RwHjioR6dVYy3CiVENSrlViwcAd+7NPZM7LRxB9lelD3FpzO8OvSCETd3zabIWZ
         r4e/+/vB+3d8ciNlF+z9JKT7rOz6Qr1/cvYn4DWgZ4163p6tQ2AVVgZvkvaowVxuAbh3
         zxaJl9Yk+JLiTz/yEPR721yGxZCPLvw1Hj18exGEeF6HV2eobgBWidxyEzdItdBzBC9l
         y58g==
X-Forwarded-Encrypted: i=1; AL+hErEpXz50NvQyXKc48gnMwciSs0UtiwqEGKBeB+r6ILfov3HSjPByU3f3ZAYAb/JmLW39s1pXgwVaUncv7E4=@vger.kernel.org
X-Gm-Message-State: APuU4Z90ocLdzWBjUwknSTo/GMkNtNrC7CkfPLuulrZgtOR0rWVL+0Pp
	z7BDgQDW4vULg5p7J0QTwY2CDoS6OSS5QOqBgWStX3Mo7MjS72GTFPLTJgBlSLjlV4ckLjIlQH2
	BWIi51MNag+VrWqyQ4V0gM7p9fZzFyNRFMNRjRgye/tU0TkKvHr7qUQ0C46AYI9srZQo=
X-Gm-Gg: AZFdTZe0dKtmmyuF/jaeaBHNl1MqWuf0xL/iOlZHYVzetkBvQJqccuB2Z9AKzdV/bvH
	oeFzkq2NnoFIcsgZGqXzdLqGhhRfvBQAL+Cwy5MGm8z+GkFTBBgRI2fWTezNeDXAnhiqLU4LMMM
	BkmziViX31QDDw7ygv0Gw7Id9NXIKOkOCv4FNYUk2eyrS3qsUB+PDRLeEXKv+a6tJn0STtQzUSp
	GxFcvZQdNW4Ax7te6J5Imx/cooXgBd41TlNdOFqWj2RLTvLrfOLVjAYjQH5feDIduJwdNX4y2UI
	kyar+IuyT2dhrwy7qXA+nqetZfGEN9otuuhSUVdPrHSEsmaskVB8qepc9VMIjJOg8SxSQ8ttJj4
	vgy4PaPGhR8vXmtj/aN4yg907Q5/ss6v6YPWbnkdqvlWNIT8uvH7m6HsZ36mOsgCExjO8sw==
X-Received: by 2002:ac8:544a:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e2a65e2d6mr20387131cf.0.1796298312111;
        Thu, 03 Dec 2026 03:45:12 -0800 (PST)
X-Received: by 2002:ac8:544a:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e2a65e2d6mr20386631cf.0.1796298311500;
        Thu, 03 Dec 2026 03:45:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9dc7asm1467571466b.41.2026.12.03.03.45.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:45:10 -0800 (PST)
Message-ID: <b9d1a0e8-17db-4ee1-828f-4f87c5849d94@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:45:09 +0100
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
Subject: Re: [PATCH v2 2/2] soc: qcom: smsm: Don't log an error for hosts
 without a mailbox
To: arapaille@atlr-engineering.com, Jassi Brar <jassisinghbrar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com>
 <20261203-smsm-null-mbox-v2-2-b4b6e224b127@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-smsm-null-mbox-v2-2-b4b6e224b127@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: EOPhcroi1eOrVJKqEhIrp_DKuYClG8BR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX0I7RDsBpN3LS
 wyuBHCYia33eJPmRWfHm5M7cXwW97Rjafeq8VFKHiiVJ3PhPeU5EOJaAHfAo2RU7ZWynUSFLW98
 0InD27j8OsEYQ78z/qi+37GuI1zgMqWzyCYBjO/k8QY8IPZ/fBqvsLy3aSnq528L6FFyVOpxuGv
 slleKfifAJjwoeb+ZkQzpSbXEOgK6nDpmH0ir+3IsZBuSOkFbbEm0xnjBApeNFYsFmHwUVqiaZG
 VVgXg7OsowrGwvsBDacuMuFk4I+vVWCmK4zSNXi0Up7rybh+93nWn8PWGG1DACDm5AExQAkMdDn
 Ka0+nBQJH3qV7zlJG/7T2GYylJSVAKKG48gPIN3rCuL4yyotqNUx6GcLomjeyvoHDmL+ZEtlXO8
 Aed1rUuZ3B9LNpU4udXopfr+zs4xmg4qMtD9hXVk+2mTHUXhnstIaAJEPuAcrzsv4v7tmLw/tbc
 GJa77xsgesuTnZ5K06Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX1S+rorVXP0Y9
 3wDY6N6eY1fsuuBgayjVVuhPZqWPTzlvzVrrkvHWOGTpclPIoXPGf35tCIe0MRzVRl3Wyx5QEFd
 RpAevgrSM1Z54KZ8xx2mb5cXpWIgZe4=
X-Proofpoint-GUID: EOPhcroi1eOrVJKqEhIrp_DKuYClG8BR
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b115649 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=4N2VlBVJ97rvGX_NC_IA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030046

On 12/3/26 11:57 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> smsm_parse_mbox() calls mbox_request_channel() for every host, so the
> mailbox core logs an error for each host that has no mailbox before smsm
> falls back to qcom,ipc. On msm8974 SMEM reports 5 hosts while mboxes has
> 4 entries, the first a null placeholder for the local host, so every
> boot prints twice:
> 
>   qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property
> 
> Use mbox_request_channel_optional() and fall back quietly when the entry
> is null or missing.
> 
> Tested on a Fairphone 2 with next-20261127: both lines are gone, hosts
> 1-3 still get their mailbox channel, and the modem comes back after
> forced restarts.
> 
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
