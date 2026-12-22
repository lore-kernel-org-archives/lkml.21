Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922074;
	b=0MuNhrvAnIDViHxVB7OwTa2fZRBg0RU52Ss735cgP5nojukPFItQd30MzmIrO6vqwZqn
	 h8e0ZGqGMLRB4vS86ttAwyIbDdzolY/jVaRlBVP3WmDxH1R2XwFJ5iSWvLjfbViXRg71A
	 NyoPOmklLz+FwVnVDQrX8M8RoOTG5ou1owwnDSQ4dtRfIrxdjMb6pTijjCXShh3WHwzBS
	 6LF6+sP7oqdHucOE5js1lG5c1ERsxaWQTtZzf8kWhaZLcYlY530Rf5+q0iRTYOTaoP1xJ
	 +SOuVGHYh6oPxhprjO8GLr7GgSeDkoAFzmpULOe8smhpXjc8tCarRaRfbcJnDeHVFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
	b=njuoy1IPHlLHtLPFhWwXUM5/KFVjepefFX/42jEtzLapA1dR7jN1OjU2D3tOseI/e882
	 1kCpBSq3/DqLHH1uvSUYqlS8QpnlVMcGiP0kKVp9lkbUm6GUCj9pyI69Yaq1oDNh4VE4/
	 qjt7HjjcOPfPWh7KZWsC8eJC4TukGQ1y28AQcKcbjMAPzIAcCWpN1///WzyaRieVKrrQ9
	 ir7O4U6jXSXrrsuYE9XPj5b3Xef35zIvA7Pa070iDze5VLFSneeBLbObD57hnoOu1Niyr
	 YnE1g5e8npuyg+4PxFjl0CD29RZJGqFhhsZ41sIE1l57PnF6RP+avcD4xf/4KSTQtzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76D1606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UxsN1144813
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=; b=SQ+uurXhDGsIIzbx
	hnqb3cen5Y1MrNmXOMFhfrUb8jsB4OtznKiZEH7NMyAvp8U6FyxhJBl1Kn3XWMV9
	E8XZqHrb9TSE93ImOV0B2nSWwoZ1EpKbMgcS7srylZaIU01yi8itpj9wOvpi7Xz5
	nn67rB2vvSrPBWYMH9pCUJgHSFYUe0POF9WIwk6/oOlNCtr9DnbBqr872uwRK32r
	7OlIar4eVMyM0FBeiP2Q5T9FTqeJxCpt5Y73ZYqIyrfiBx7rVJO4GgytNb5CU+34
	YJMhROMCHtLs0sChaXWT1bJYnSGmSgndzd68Gr73QKmqedGUireaEkjL1Fb/nDlX
	jQL7RQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnhj3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:47:52 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so379823a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922072; x=1798526872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=cdVzgmKBJoelfKjFzAoeW9/XdRsl6bk9XUIaA1cUPngbBe7i8ShiC6T7daptaQNu3Q
         k9HUuPfrR15SQqLMtwgOHeMY6Cuc3r8ta6ONfb+vFxibcVNx5pR91BT4pRsrdLRnQynV
         tbjmT19gPE18bZFRYjel4YC2Sh5JaCWz/MgFGa8AZfeAQ0ItbZewEahr/xgqg/bdGvRj
         lYpmBByq5uCtFdPkLPdjysRER79JKpqDarkh1PuNLrNxB5/bz0NYd2XEJSNoPDu2ELdj
         bgqIlW5F2aWaWT01xA7V22pnDvUdP0jLW6Kc0ikpu0rHnT+mWlnmtaJtp5lBSm2AaqrP
         QoCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922072; x=1798526872;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=NJgIAeHBBtvcGFu6jhl9X9nvZDuZNhj6FvqPFJD82uAgGRe8FIfPF+0B/853c1dMN/
         Cekov/3XveSC9xsTFMVAsb+5UxuuDLmi5G/aWOP6c1e9+fTfmfpsYjPU1kBAY+85sIIw
         GnEju2wi+JxUZCObeupdBMOC11QuEJxPibtMo0A4GpfGDaajIQN+pTUavGhvM9m7jymr
         oTkvf90CSfPjo2WtAqSc+ofZPxFTFgDPGJ0PNa4d63+eFlDk5QGx+PpU2H2QGxvUdjTu
         JlOFWaShA9zDwrNhhxc7dUZZYzZE50IFWrLfvWF6nQDJq97FBP4rXcmBdFexEacD6ZVV
         pRGQ==
X-Forwarded-Encrypted: i=1; AL+hErEed5sRHgJEMuz1FDvU7gxy8kYkMswX9xfNik81CUZ9S20BXmuGjhXYIJgWHyfh+7UKRfLeN5Fj7QusVIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfuMBK+CbEC41UTvPk66Aw8575it3D5EjB9pxUlqOcWUYElYYf
	Uz9pt+AdVbDxTcAuLlZjzuiDc4bbubZdbdIoRZTVTvBtVlw7IRL4GsU8EgpRgyQPWUhuoHj30/5
	RlWWYK8CTWneY6/4c+CjVc0d8USPNkatTiQpM8ItTHAj0A1dBF22sTT4A1LPsM3shsKs=
X-Gm-Gg: AZFdTZcUVGe1l96MQ+c1YPPMFxaUq911xdY7RjUKV4r2ukhVye3Qg1NkorjSpdw6m8d
	/R/qL51l8EVAfyxXYJIK6qTITLDa74j/p3r3tifWUiPLqsnAyj7jAbwOhmdpUl/MJE//zIp4TeX
	Xx//f3/mv6JLWzEZtbnKzDgl20/Oc90r6Reg09uZvu+t66D/zlzT5Y36nK3tl/o3WMZAxIK5JR9
	baWC/QNbd+Ds0tLZNl9GvrL1exIqwHvewYwRekoDLTJYQZtWyadOy/k+DLIsjaPduQpWbLmOnTL
	mxrBmGrFi45vrxAFPprkD2viARULMZkUOTGjTQqnondPjsadtcoNRKDTk371jUxuHhyzpL2zQmA
	iKuhs+94Yw+rnU5iue3wdEphleo6+X3j/BTIFb1drBsraqr3rlEOCNFjB8SUX/NIvxMHN2ULS3x
	wVY33qGD6PIkH4HA==
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153766b3a.51.1797922072204;
        Mon, 21 Dec 2026 22:47:52 -0800 (PST)
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153743b3a.51.1797922071735;
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm7394441b3a.13.2026.12.21.22.47.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Message-ID: <1c85f83d-15bf-42b6-b9bd-ad5a457d62aa@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:17:45 +0530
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
 <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1GZWula_vvsxM6crIKf2DlknbLg6R4xn
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a1d18 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=JXA8iiLMIP6R-1E2wPoA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXzaQ+QxaWq5r4
 9msUp72I3O1+eNF+x9MNW+cwhz4oz/t0vnpzNa44JFk8zlwYI/6zhAGhfiWS3DPF8HPzZ3Tsxx2
 /GnaxA8l97ab/3kiPREthd4jr4DzdmI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX6+a8LVZgR0lj
 8wJY3l+0DpjyX/QWfxgRCzZbmQ5tY80SY5hMCRfXW8V6Ny8ta8BMu932rc9pRAJ2hPBzP3nVLUa
 QvadbRbet+rSCp7RRW2sHpQK+LrIvbr8AFUKLD8hkY+xnrbJpiflf+DfFs8MSXiA6h520Aw1Mdc
 zk2xRZnPTr2a3ORixGGe9HGrMjogxKrxL9k2ulXrjt48YzW87TjNDDfv0IrvdmYkoKW+/bxTWHm
 9hZr5/xMqM89fhkmTpjWUVA4wgZdBn6vY0PP9lFuk09rJX3w9T4wJLNZLRSSacvYutD4mrI163L
 Y8dvd6PX6wbqCY9MiJ9ZrHPTiRMqp1xu+CRUGgNe1BiT+qVcFkBAivU1gnBdSRxvPcJy8gDIOov
 Z5hvPf0h3chHuNkV8R4/FsfUbNKaAO4JSzMa9rLV09J6foy2NcYh1GtL8c3ImXSvSoiZ5cgMlqT
 6sF7MX/2HGQy75ebXWg==
X-Proofpoint-GUID: 1GZWula_vvsxM6crIKf2DlknbLg6R4xn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

On 12/11/2026 6:00 AM, Bryan O'Donoghue wrote:
> On 03/12/2026 10:22, Gourav Kumar wrote:
>> The decoder instance init uses the format structures right after
>> allocating them, without checking for NULL, so a failed allocation
>> crashes when a decoder node is opened. The open error paths also leak
>> memory. If the instance init fails after the formats were allocated,
>> they are not freed. If adding the session fails, the control handler is
>> not freed.
> 
> Break up your NULL pointer checks and your error path fixes. Also nice
> catch on the free() of NULL can't believe that code slipped in.

Sure, will split in v2.

> 
> ---
> bod

