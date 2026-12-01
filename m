Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118123;
	b=3G5hzEZHpptFAKLuTVPWHSF/TmRgdWUulGtLI0+ggHs+7TIEq/ioyPsKrSfn9CQSaFAr
	 S8aoyneI96iO5MA3fmxjr62cxCd/LVTfwtcsVxp3h5U4grOSSrp7Sej15S/ZmxKgmBGvE
	 x12NkO8xO3o38+ptycXWFsO/x7yhx+IUEcDTaRgtlkqba4pNFk2hxMt0fLBgqQ+fq2L+4
	 ljcfzKiQ4zvfOGS/M4cL1AmBay0qzy3m8oJoFzSk8WoTcDaOUgYCoeq4H1i7N9URw0MoX
	 zibSD2GdlnyDx52uVwpWuP763R4RwTwrWl188+k0oez5F9QllhjLVytW5VmcsQsgA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
	b=auRyYv6KBsUeSwsR8+La/313AEd7n9q6j6R8oAVctATvOXx0Cal4neBDcHBEcElPYs84
	 jPfKL8eqEixMFH4412YqSAmYBBIrUfF2fHnmFL5s1QoU00V73hoD2pNEqkBWIMbFTkskt
	 B5vn2OBed3O0+UVb4QXtx2AxKslShMO5LBdmcwL6GM6Kkc6v+yx7NYxyvHlctRxl+D/ua
	 OkdpqI76nkASHDpfKVu4Zxy+Jolvrt7tRuUJ5uoZzU7nQOY6sytpLYzfDhAmMux8lCK4u
	 uS1YgkiY39WFSDn98AJvavKi5lCclCMfY3ONrIS4XMb2+yxQiZ6urny6dq+BSTdZklg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFyRtrpy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OjexF/m0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACB5606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACB5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFyRtrpy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjexF/m0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aRjY851806
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:42:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=; b=kFyRtrpyFDpGSgn5
	GEa4Cx8AFVLgZnmPY+rrR0TbKtJyOsWbpsC8MJtYOokiY6ZZY9thgPegIoy9f1Ew
	qwXvdpS2UtHDy9VSvJIEfWMjKOmJscmyzyVmvabvEnZjr6SDJBw+b/+8L91b6yc+
	pYk6lC8f7dGvn/ZgiL6PUgQ7g5pHPPvOvWpFUA54U2Xcv+7PI4m8O9wkSnnJaDzp
	8pjAgjSnGuHjiR7+ExQGlQcvIjaWsKVh/lf2vSXvLONd60Hyf6ZfMJFkV2Xpri7F
	py82tKeCvkJW+r9bCddae7uBXyFUt7MKcGjK3l74TINCO2ukBTEZYOeDuBEl9jJ3
	ANRFTg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg89jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:42:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso17665481cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796118121; x=1796722921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
        b=OjexF/m0WEnRDQcIqGyalL8YGjUHiUpNrua+QJl3zifYUnT61Bfh1RJU23RYgjJgJE
         6DU8EPPxDFf4qqB/EX/amHnV6RMe3kLbOwqxVjZFpl+9iy9td/6h3A+PKjWO9vpBh/9b
         hdVltaO4EbUw9DmfWYGaVRNlKWQjnXRbEZzE6u6qczyv6pdHpwEfCMw55k+476Apb9m/
         jNQFlwOA3kyfwarRDbCVxAG5hPp0T0U79Wmsbhvn/wiZAtFidxUUt01by1k34zXZI4gR
         tnxG0Ci2S9Lh+K6edtZQGd6asjhCC6i8aFbv/mxtS0D38p8WvczfleBshzX7XukT0F1t
         x7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118121; x=1796722921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
        b=gtkQrzuUzc8j43QeYtjEOvosuZSonceLJJ7NtTCoP40nW0GSEI64LeUp9rAMInNyfc
         G9AlDWyyjAF0smxon9RAyhmkKltcWqLde8jUi1yTzYGujTZszEJWqKhDt95M70dmZj0O
         Q01AtnUPxXbTfmexc/UReLRP6n+C9OhIbZ7+vLXsWddfrCAXCAn7K5yFTAJxt6Lgy6XL
         zdfUmcFsaJYhlHIqTQSQCVKBCbCZkZFqQ16giOU0t6pEeGsibiFS/+YmqtFTAEflqYm7
         0KQ6Fa37Jhpc7HhjMMk/EVUAcCJl6BRbZN/1XBC1DAljyIc5QzN/TdrZpE1d0DkHjl5v
         LsZA==
X-Forwarded-Encrypted: i=1; AL+hErEUWswdtJZKiazmEkHKsUnwpGm/pfiChLdlXgrOsTlDNANVvDK1oySe4tIzmvmdsM0RcZpY2FMcMpMmKC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8adsVX/pRG52u9ZiUfGqTNBJf3jwNa2v6V5koWjK1CVmdFHdHH
	14ORyXR/KWNDwnY6vMcfKB5AffwESUaaUbaZJWHeKu+NtpIjB2EdBBYxLD/2/Xk7e6qlQKZTTEg
	Afoejf3640rV4em0V0A2SyqlfAkqPV/5tYgk8NgWf/D9qtbwzAMAJVVsDd9qxE1WKXno=
X-Gm-Gg: AZFdTZeZk6QBAeGL9XUnbW1RmZmfpugG+/4B59+hhp9U+yHjElCp+mdW6lFxUwiZVZo
	acJMJsTsX8+ozR5hGVWg005fluhNce/3lnUzA2L8w9s41YOxCKKIWImBBRpe7Fc7Z4P2FA4RD++
	nrCVYD/rwQL8vx62nam966oxJitqnPJ3NQ7Q5GGcmmWoZswZP3yWI9HJeuQHLDtahj9ltH2ECPf
	/xSrD1eAISXJRvjbN5+jSYFbZdKW1Cvu9ZAWx5m9AOWgkZN+OR1lBzoxwLwZheIn0i56U6CXWvo
	jvdsYFQWuQrdDvqTI8U0EojXMQgjTaBta2v+3QYy6h//V0wzYIhvkobjrU9Y3yntDo4p/c71Hwu
	dSRhHCHcHzBHRVGKKPMLWuBgLNP3m4r9KU8JQ8UDgYHLTPAlf5fyOWRuV2qamSEHutwPxTw==
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5272659085a.3.1796118120614;
        Tue, 01 Dec 2026 01:42:00 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5272656385a.3.1796118120137;
        Tue, 01 Dec 2026 01:42:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9244sm614297166b.28.2026.12.01.01.41.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:41:59 -0800 (PST)
Message-ID: <3bb9e3fa-7813-4bd4-8abb-19f66cb93584@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:41:57 +0100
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
Subject: Re: [PATCH v2] soundwire: qcom: wait for the link to stop before
 gating the clock
To: Luke Macken <luke@phorex.org>, srini@kernel.org, vkoul@kernel.org,
        yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, okerixx@gmail.com,
        gopi.kanala@oss.qualcomm.com, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130195511.1713480-1-luke@phorex.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130195511.1713480-1-luke@phorex.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Roii0OsURePUBvHaHtC59bTqS2n80AaS
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e9669 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=_dRij9bGa7NbiKAu:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=8nCAa18PhslszeKlf1sA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXzh2wP/oTCanl
 LhIbzxVEcddcWWsfA/kvX4opKy1q60I6n3rgfAalKaDUjkqdK/3+uwoQ3A+7rbbIOpSenyaveQM
 qR/++r3Bg4MP0alqVR6lhSIdL/qlZTjupsO9sa2o5Y6EwErDaMs91s6vCsyFDbAX5k9hRV2rwrW
 QIsTBLnkYKi9qLmRhU/+2/uVJEznVv9tWxIaXjXinZs8s7LPi3/WklFDA6nkvoE/whSa0XcQkpa
 tGVrMnqWYvjgGY+SNKonpTke4N0mhggRliHbn3X3y7piU/EdzKM4OM0815coo8lIoV6l752QOay
 6xjCVJEZ7U5OkotPJOzS5W1UhG15peSxN/TzHZNtQ+CmcU8YwowhSjz2oZQSYzJIDeUMlbEGDbG
 WRUXP4NchMoNM+4zM/7cTPVP/WlAdQWDokHhesqklm4R+WMM71hAO++mQv3z/gBaXMM/+KVR4wp
 d2PSbYCw1Qc+oQfCSfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX8epsMgxuptVZ
 3kBGgh6c2aGhP8oPwkk0QjxOiG27Ui6I449KbzgCLSkTujCUbHNS3Aoie+eu/+rETTJsawI4Kfx
 jGqMU7OtpMeU9IRWRbDnyGf7aE77poY=
X-Proofpoint-GUID: Roii0OsURePUBvHaHtC59bTqS2n80AaS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

On 11/30/26 8:55 PM, Luke Macken wrote:
> swrm_runtime_suspend() gates hclk after sdw_bus_clk_stop() returns
> without checking that the frame generator has stopped. On the ThinkPad
> T14s Gen 7 (v3.1.0 controller) hclk comes from the LPASS WSA macro, and
> gating it turns off the macro's SoundWire clock. A trace shows that the
> frame generator can still be enabled when sdw_bus_clk_stop() returns.
> 
> On this laptop the speakers sometimes stay silent when playback starts
> after a runtime suspend. A failure may leave one or both of these in
> the log:

[...]

> +static void swrm_wait_for_frame_gen_disabled(struct qcom_swrm_ctrl *ctrl)
> +{
> +	int retry = SWRM_LINK_STATUS_RETRY_CNT;
> +	u32 comp_sts;
> +
> +	/*
> +	 * Downstream only checks the link status from v1.6 on, where HCLK
> +	 * and MCLK are decoupled.
> +	 */
> +	if (ctrl->version <= SWRM_VERSION_1_5_1)
> +		return;

note:

if (!(ctrl->version >= VERSION_1_6)

would be more robust if say v1.5.7 comes around

Konrad
