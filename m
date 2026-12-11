Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992557;
	b=ScdpbVNZ74EvDX9oxWOaxvl9HHXhXbApohEDq5BG2Gs8AJUC8t12UkXZJENl3MJgvume
	 mH9DwXp0lh+6jOWCwgK/B4eHFJH0ev+rLxZbya6Xsik+7T1QC/S6k5NY3TAGF8JeCtJNt
	 CoVaw1NJZZ31aAdZ0xcdrWRwpmHIyiWiI5TSkPmHQ8/VPBqHgFeAlgKilRC+WehTwal7A
	 0Q7LEcgrYEJaNEATf6Drz0i8BY0/EDIsYvB1/YiKSU1EGfcNL6p5HAnbNH61pfoLecJ30
	 Yw3NvBn4aLL+fOky5ddha/0WB1xx0AwajWplO5bqGSLg5R0UgDWEWVpwqei/tFPlb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
	b=zAEZB5xwkJb3ItsVtSIZHr0SqXrC9PtN6dOzT9WXr5uytf2Z7nvIwJKH1tGnywAP7Lr1
	 qVNRf5FhoXCpJ4oxZx8kbNh16soV7YhtI76khVlfVqaxtsb1ZteOOnjeoq5QrZ1Hk5gn/
	 8vfx87+Sbg/Kel1Pw/+l5qbNuM/nV3aMi5BYRIS0HAqT6Fu453yhhEe/ojlerC5sECU6d
	 YOZZi48W68td4aOYWEV0ZTKjHO3rdPcjQXMi6Swmi06IWPip66i+DCgtYM3Ixwv/3SgIl
	 AvKFhJpdp4p1QJfcqpthkYQEBzIUFOOM4zkHDokaiD7ta8YSxtU3ImXgQBkc3q0NGxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7s3kNxr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B905D60A5BC1
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B905D60A5BC1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7s3kNxr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGRO3115512
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=; b=h9q7F3m4+pfc6kxw
	I6tRjxias5DBy6Dunb4Rf1br8Wsyt+Yb0g630J1wqQPDxupF6Kk7gbrx3OKm8xKP
	RiQVXbZ93HzMkY1NWEYsDnisvp8t6pWa+10MQzaACASkD7NPT778hD9Wk2I4GpBb
	blQfS/fJA41CONtAuErhp0Q3pnlrI2iKI28/MnYa/5PjyX6fyt9RGI/OG0sEw/IC
	4PBGbKkpFUk60tCoCy7doswOhWadECya+wA0WFCo+LEFZZsGT/vbFgqF1Vd+Hmtj
	9k4en++R0PUDQ12+9PWcw975rf9fpU0TpnMpsQCjijWIoEn9msN5tsqcniRVihLj
	e0W/2w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk06t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02539bed9so26264e0c.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992555; x=1797597355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=X7s3kNxrsI2Cg4vIRn81EDU9S2kFu89ACzQ9Scp4xfizegdgvLKhWTRWV2R9kCq/tN
         d1VCFWMzbJ6YPwktpPDV+e65+Ulo2iW9sS2Iabf54a1cIn4IhwIc6iGeZRQqWhuNraiy
         AylLHcf8abDkY1fiMEnpKLJL9TZkxqSlR9gPLVaj1q+KnHvYVjLsG1DCoaaaeVLSExV0
         Z7yI4bkY+YuHsbENYPvcE1A3MPHvJMBxIxoaUS9xFZ/UkuLafEv8AB7qHrgAuQpJXsBd
         wgYjWElUmHU1glRaWsbME7wBIlde9NuwBYN7BQhXBt/4xs5jmV6UEVewbSIMOXQh6mve
         H5jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992555; x=1797597355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
        b=pP/1EPaoRqn2NeEtne84+zZWezK+yMFnyYKYxOAACY+NEU0D6HwiRPFEH9pLkxMp1U
         eWu3X6vz2zjfZeCPxjHionk6DatV6Zn2pyZhfS3UMNCU5Pzj+YobcpP1IiaDJItYRy+H
         Osckd/NKQQkTLnmpE7S28UJ7y2EQjz9SmBliybQg7MfdllwFBvv8lTD3V9qqVuKPxtBS
         2D3z5iI4tcBaEb1jUceRzaNfg4S20OJnvB5Ggz3GH81SQeaFBB3lm6ZHG31iojObP9Sj
         plug3d93FCVb2ZhPmqpaxb/zCBa7GVvyhoWdii+e+WgZ/hSdEgmoFfZ6o60ofoBscmk0
         juzw==
X-Forwarded-Encrypted: i=1; AL+hErFtNkvVWfnuicu88/BuqMrNbDqwgjGAswo1g4XQOhmQWN2eBj4f4xldVuVuMuh8/AdPDn2nT8h6tIIHyVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7O2Rpe+/tZtEpuoCETdBoODwQARZ5UlCPkT2gDIrWrprBQa5O
	BDnQjPiqeSEcE/W9hKcsbjNXnbu44mB2n3UGWDG9jMfeACuyPthgd23eg+Ymoa6vl5/iaIV1veH
	97t0cMVcjWOOrMJPluiQYkPCDe045SYS68QGvsC0US2eHrL2zomGCq8+Iot/Y9cdrTsU=
X-Gm-Gg: AZFdTZdn4MqL5V+lm45oxGZVN6XsmmiPasyKIYBNCza1gikyGMtgjIHFLBVLP0hWQOG
	91gozszsfelATPAr6I2xdhU6H/nRzP3apf8cKkr9Bj9ysxTkvpLIs85T+9eLyjZ4xztLu2FoPBh
	WwQ/PyKNV0yw1hNglsBh1GhgJdwS4cZaFu3PBzQcZaY+0M0G1exkjSuT61gc4kE1YZPhsGBE79W
	yhsdrOQtjOo8KKYzN/tLWmKcCQqehwAbaNOAEKVcbnyaFycfIHzeoz1nJCAGyJLUD7mNIw7gZb6
	cVuJHdR2SAUF195IfWzoBlWvbhUiIjuGKo4/g+avNBfeFLzbM8zQWFCxpkIgYPl/tafvPcT3Ote
	rtKZPX5gCqaVUcxV+Z9pU9y34ZuEfptdEYm88IePspZy9hPNjpygwpFbNMJpMCVZPikz7JOQ=
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869670e0c.1.1796992554916;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f0674991e1mr1869620e0c.1.1796992554324;
        Fri, 11 Dec 2026 04:35:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099319asm75448466b.36.2026.12.11.04.35.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:35:53 -0800 (PST)
Message-ID: <dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:35:49 +0100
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
Subject: Re: [PATCH v5 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX8KB27FWYN80H
 zhYi+im/Tg/qwH/2X7FfFYSyUNP22N7vZxF7hkU+XF/0d3Wl6770F9uO1WEZLGfeElxIlsLUVGu
 uoUmmoQQYGx0SKn+FGLyxXJXM6QnJr+yV6SYeUZwgVKUsayMOm4YbcELqEe38S009pePZpTNn+4
 dbOcj/8kV9imqAIgMnQtS0no87SEBu1UpJGsczOZS5RF4QRJnKr6Cx75/PTRpsM7av/+WuVQPWU
 i0ygRc4MNNJlo0zzPSlXiUcOdHgewZsMWY/Ee4tMwm26ThDBr/7MvLotTlbdvgw7pz9PQy+i+j4
 g9+S/Qh2RUmFCCYpDsQj4l8usd4R+Bi69ydhJEkD0iINPszVd1P0i2zifyVVm/NzVSW9VjdK6Y1
 ogIdIwEm7SKC2/GM0LhyugF5RcBMcFULzfNQ820LxB2b+noOS7d5MxbyKU+nE4MMLdWsswpv3oA
 2ODdrq2qQt4RLbTx86A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX51CNGzdtJy19
 IiORhOIg3Go+NZhxEMVhdrIH52NRO990eaKtEIDf29dsNikvAXYtegTA1BuRrNSom6N/8lQ7TDO
 IE0sZCJ3Dk6yWZscCkBCSeOncYS3Wg0=
X-Proofpoint-ORIG-GUID: 3DIpCMhFaCuBY4AQrBU43NzELJrtPcOO
X-Proofpoint-GUID: 3DIpCMhFaCuBY4AQrBU43NzELJrtPcOO
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bee2b cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=JevJ3npCLOtk--tvg54A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

On 12/11/26 11:53 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---

[...]

LLM found some mismatches:

> +static const struct dpu_wb_cfg nord_wb[] = {
> +	{
> +		.name = "wb_1", .id = WB_1,
> +		.base = 0x64800, .len = 0x2c8,

The base should be 0x64000

[...]


> +		.name = "intf_9", .id = INTF_9,
> +		.base = 0x3d000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
> +	}, {
> +		.name = "intf_10", .id = INTF_10,
> +		.base = 0x3e000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),

The interrupt register for therse 2 should be MDP_SSPP_TOP0_INTR(not 2)
the bit positions match

Konrad
