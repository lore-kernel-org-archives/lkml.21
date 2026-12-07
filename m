Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647802;
	b=FVN/+pvZ9fCKWfp5QhwwoRkyF4iZbRsPl7ixr+4XNTD/NgJK927Cs1ZOc7Mod09ttn4f
	 WnOnA2FGhDrn/M7dYRx3KKl5l6WjaBjEgTx7ciNOk5UtsnqcuUUnrTK9WfSqOQzW97Ggc
	 BHBfHo9XweImgKlIbLq7ouGh53g+gx4QL586TkfAB6J67E3qn5GrKWvzftong25BpbMIi
	 h7F6UwfVwKm+VzvcPFmdEq7ipORKJyl3SZIGFhlDRQbRPSbjgXPdqItHN3ZIGdGWT1th7
	 bA8XIZDBXJXtUihC+q+wH69UxcsEu0tvoXc3xHtf0SDjHs35pfhenBGrRVQBhdhRJcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
	b=Pvjk2CfwMmcddxHY9PiscbGK+r4BY2aYYHTiRkiFd7NofUcf8g4lsPQZCUcdwDNt9pdQ
	 t/+a5Ol0/+aNSQk8pfDIpx8gezIP0tOV50qLBRuXv4vsSrvpRtPuKDX6anIN/fhy0BMa4
	 eHw9TxXn2HeFvItQGt952SckvMYM8TngQpUARS6mamNfhhl0mVDR/ToAVpzRR7OotfRgz
	 V355b9xECfRSL8kBmtp5aI8IXX8AovYKb0Xt1F/dhB/xaLmK+yaF3feFkkNctcJxcuroV
	 +QCm0tlHa7GdRSlELrwUXb+2NLXtDxaPdirc2PIk6L2tfaejZN6106cHcEsDoqgsGgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgPtDot6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPdTWcwM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759DC606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759DC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgPtDot6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPdTWcwM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7QE840457
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=; b=IgPtDot6gvWQLPHp
	VcgUTo2KfcEkm3QJFSkZBTZiu6WMfSwjjUSbqL7TRLTpgnKj3zPD9S4wFJ1W4UlE
	zARNT0At6vmNceQteLXsB/kZGxcHGA3VoVoAZSS11uayvO1isbQyJXqopVxD70tE
	IDxwsKSJ6Wx8IgUPQxqRXFOBfae0JqHt/v6UEW4XAlBBx4qlDtjomSKskYbz93OO
	UPC1ANKx0EKyRDnJnNbOBgvHjsz3Yp43gunVZYnfVWaUFuCEF2lez3rJx1CQb5aH
	i3jPW7asZp9x2j6IFDaZyokC1qU6HUjnFhZ4oT7A1iBbn2QUBcFG1hQLngK0wM4y
	VETHzQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hmwp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:50:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so7658731cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647800; x=1797252600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=kPdTWcwMjPiLHwmWHCOYxf1JeWxCGxaKXUizhLKtz5UHK9Y5eq2kuMCm18Hf85HdEW
         Sc7wrhzCgkzp6imT+3D2PVy6mA+HSZ6YfedIuACFLU1Z7fqrbCaMmY0CdINS/t3TxBIJ
         ll5EBxFz3n5z7cuaDk7Tu71MG+T23LGwXFlDhdyvF5uZBZFHDKWu0OHqO1IvIga6dnYM
         AL/RecGaaF6g5CkztN/O0lgGvrZBrwW8kkydpuwp3UOokoPHg5ijxTw5fWCZsEjQoN1/
         kJp4AYggvP3HpaB4kq1ASagHyXZ7qJdhQMPxvxJ7SNQ4I5lOVFY9t/Tti6q9ovwpZ41t
         3/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647800; x=1797252600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=Twhp5fbw9FQdk18Oggeglk1L/rIz7HVthV3tzpyaB9/biMX9kWH8Q134H2Zts/8eh3
         7hTbJmj6lF3JwWVsHAjF1Uj3lFp9cO84Q6ue483GxEm6oiz7oAhZ1IhQ47Tlyk0E9TTr
         Sijb8byFWW0dwOfuAhSpAxy2Co86u4QiicIFMx8HBYxaq8oPudFSsS+fUCZndsvIsKHt
         TxT+7ig5BluFLouz3ZwgYOo1ZbPwBY2GBRAKSmsxiuV5ZIh7noeC3oepBcCiCqkBU6dt
         u+QZxQvl28a/zM3pzDK1q8A6uQL8xba4NY+jxarIY4Kw5kRB7OYKE2vJgn33P2yMAS+7
         CGnA==
X-Forwarded-Encrypted: i=1; AL+hErGybj47L+apFiot+tPho5MTJWidt8mv+rfXGjJrOTi6OS/BA+PROyfJpu/3TgT2VHl5DN8UQTEc/jJVwoM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8ezzyQUr3rIZaCag/cqqbEHoWx53r+bNExf8laN/WBmKRcVYY
	d575Kpiws0k89+dt7KuWrY9uL7d9jhp4o3jZVg43jKpRTT9tBDGqU1x15riMTCARM6TRoJrm9Nk
	0JaEg0leRJE2GaZIXfj6p2NAJnjNHiTgjZYCyfIYD4oU/SFdcbeIgHJ0YQuSUU54VFu0=
X-Gm-Gg: AZFdTZd+YqWMD6wMCs5ZOXxwurenNBBqrA9Bx1juJWhx/nCZlpq5psrSGLUsbQCSjlx
	Odz0L3takT2lb9kw4YDKaMHG+QGyHNxaAGju5HvndY7u4p0ikpUoGAzrTdzWpucSWVWNFQv7UxB
	9WHMWLzmVEqfDWx3BpRgJ9BcGEGRk579cYDmJ88J17aFQ8mcEJIN13KwuoPDTihG1zWEoW5nf4H
	5utPQzZessiD4xaOqPop1vcooL+i7976nXDFdN4x5i6wl/sZHw/Cwlwe/AK9rthEJzXQUw4Ow68
	zj3DzWDssLwyLHdUnKKSBar//2etc+/X4uRt/lVzu98V/K2icMh6d72WCsUdlJk8g7gSO7vPbhE
	bcv/V/6TDB2NDBYygLaVmp2RT9Q7WJ51ycxdd6aImizh+LH2Bu02nJAZK6dOpqEhnrph6xw==
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137500921cf.2.1796647800288;
        Mon, 07 Dec 2026 04:50:00 -0800 (PST)
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137500571cf.2.1796647799904;
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Message-ID: <4f5f5a29-31d1-487d-b5a7-b91e4a6e3402@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:54 +0100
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
Subject: Re: [PATCH v28 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX4sM9wNcFZGdF
 1C8+QsIcBdMLRdxFMTxypPw13SsXysDFhDfvY4l0bWBN+7TNFdgI3u2C2cfZoHNEUUwAspgn/MO
 FZ+944gkOtZyDTO74o3CR/YHsSsexlRTKhSYzoD9ztX+bCrVDEXaYc7Yr2GNCxRCq60JMIDp3If
 TMy8qYTOy93+1FSTyHufaGrzLRyCZzPXXOTvexLBMvCnDRqAs8mhg48jgJmELUjPrTWOxf2EdXO
 Sgrf08pYkXFeGyqZY2HH2F8ISqTsdPOrVd03HHRSxTm+nY7M9RAmvQ8XPX2k7pJVszFPj+A4Mx8
 ihT4TVUe18ltOtgAo62wBOrb5HVHihVl225tagwwCI2lxLezEx6CZ60G7VRWtPVUlsaFd42WlI1
 MK+G0xpHrwyLp2yhylqeBLTY2oWvboliORIC5dzEmPIXzxXqhgVWCbnLwBB4g4GVmaQ1rqGUdMW
 R/8qCef7dHE3WNPGikQ==
X-Proofpoint-ORIG-GUID: nkRcImevE45mPHEL1fCT5GOWXPyV7D2g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+gfXjXWBJhfK
 VvfL3v57lye3E+sNa6yMbT/v7XwLjikMJl7B4XhuOx5BX1Zvv8tMglEZ/xFkkmMJcy52MEGhJVq
 STYbLuH0imjmSJJVe72fPotBiRMrzB4=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16ab79 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: nkRcImevE45mPHEL1fCT5GOWXPyV7D2g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
