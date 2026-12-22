Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951440;
	b=SJ2WHil00Adm89ToCgz/QLVrBFI/QTlRvJs6i0Kf0XZnBNWmtTKPoKUljA9B6N+5neuu
	 DynouA/9tFtFq7JJBmMcVtWAhl63sXhXey3AtWIrrzIJr4ZipecTLlDJIq7bbaE5MIjP9
	 1rUuvQfrO5na2jQqSEXK2THIRsJ3Gb6BFacNEhe4JMEm2AlbjcqOK8btAOQXGO8SS5Jnb
	 uQVK/yVaKdtBwFRBh0lxcj/+nUwYqkn8gIHNNiwnmUncICIioBzFJ9qQxs0J1ueWvVyXo
	 PPK8J/H3h5m6o3+3ozbtgFm3RqfQSLXk3JtsQSlRJiCT3s2bVoYHHUBEzD2xP/Bscyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TUABZ3zRSgdDxPuzUMqbNdxZvbwE3oZzk6jiyRcsWo4=;
	b=EiltlOr1jW9h4wywOCGl3bccug/jhN+By6sOUhTjiDP6AhMQWGfk0UfiK7+swYoro9Vj
	 8z+8P93WUl5LuVAX8wPmAQrOa07aV4X/DLjJ7dmixP5Td3lfnl1ghwVBIBDOhii8++a1j
	 zUR7PpZaZLQOJ0a8gNgHSMUVuBz6XRV2r2HOI60wOZDHOpajnbMth6FhhCMqNkbYsViKH
	 UCMjnh6Q+fxze4LuIMBTgfXDkYelcVERvdChOMZFb197gFTTwXSzB42wsJUNRxS1e/+9j
	 nRgMsZWGf8NG0jo3q6RMNEieDUsyMTpwQJoHA/hKvO0wY7PTvbK4tidFjE7oo5SLPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0n1EvBS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUlw7DC8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E01606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0n1EvBS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUlw7DC8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMVj705391
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:57:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TUABZ3zRSgdDxPuzUMqbNdxZ
	vbwE3oZzk6jiyRcsWo4=; b=B0n1EvBSaVzLB/JORwOQd+DvoXQvi4lvhVLZxxwR
	u4mYkKhOYQ9UoYwumCGselLpgMijaC/cZ3hWejQHm6vFceeXNCc0P4ttN4hrqaeK
	Obkf9xIncIIZNmdXaftieHpJI3gagmMqr4SPFU3jQp1Bb0GK81enRXYWoVPIIxkG
	jNSFR+bCF5UAPkcnAubpZVH6LOnCKFSLgIMfTpOV/H8t4fhqAg5gGmxRqwwYY/x2
	JOk2HEXT1gIpElvyMLs42OJXLSTg67Unw2QpXLZLIGs3meb6LmU1pO5thAXGXoHn
	hnRMDz8KXfQ52PKfeQy7NIuhhPLfyLvmOoSSutHT8VGCRg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0drq4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:57:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so1738629eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951438; x=1798556238; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TUABZ3zRSgdDxPuzUMqbNdxZvbwE3oZzk6jiyRcsWo4=;
        b=XUlw7DC8nQa8DdVGBGlxCvb0m0dShUQ7U+utoLVjox8vcUkaMtckDlseClhcXoKgEs
         N13PqEtexxA9jFjx7roHtXAJP49RwRa2SVxV3UDbG8do2sZG+JHIcq6uk3rU3eMzcIeE
         tSmCyl9cvFfECJT4f+rdsWGBmCp5ZUjomrDD99FmyAK0S3nCtBOxVBinH1YsWdNL56/W
         z20ByCYE1YYHAcZiaetzmXJHBm60Z90skfJk/HKwWAxLeE8yB3AoTwZ3wQslYg6KU+bd
         L0ErLmIFenVeYPPUphWNLmuQF0//FETdM4PaJM33ztyHa0WwhxOP5wM7bRnvfYbZjKzr
         DqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951438; x=1798556238;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUABZ3zRSgdDxPuzUMqbNdxZvbwE3oZzk6jiyRcsWo4=;
        b=uFXRcxd/9Dxq6W4A6AtyHtEH1PTd+ry5YmarOoZUqZrhI5HZtIspcwIZ6Qw4TUCtSC
         yHdvrmBiTQQR8jkcdJNXui4etnZLZPcRKBjZy3UzXieGQHLPnLDCjELzZcA8exo+iV+O
         xdXtuCXDmLQy1DIVRGkZsfJbLIyBJxFOK8k5joDcKmJEDKy6RoyvCE6J8xZbp1c1LYvi
         YNGRoiQ4VidX9AjNeUejRja5G0tBowYEOe8K/2JHS4F5HK2CvKMOzBsM2QkqUDkB9FMk
         mbImopC1cPO7T47z3RpGHeIWbu+mOsVjtSYrH9ZI2M50cGxDotHPLfwR0duWym1vCJLh
         gBCA==
X-Forwarded-Encrypted: i=1; AL+hErHoGiyBKQ5SBSzi6vVYIHOImVaec03+27C5R6sI3eF/FlBUXtkQsrCtlR13bHWSokBQnzKzSghK/udb+6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaEnbUXXsj2dJ4apvoJKD5YGxRJwNZAu2ueLPzFlyx4gb2h2gI
	dpCml+RWaZnhAVRE3vCe3XMP0p4oOHdoFoa+OTL+LcUN4yu+nLtrLLZyP9IJ6J93q4REqe+zEcL
	+aGEaiwpyGnFgbjz+0umLv1r5YaY929MgXnWUNQxbHGmVauk2eaCqVSU6DW5JjyfmZN4=
X-Gm-Gg: AZFdTZecq3CG6uQnMypV1Vy8RexFNcUcZaGiPMe5A0xTTGrP80rsfx3pUhZFa3b+NHL
	9LcAxp97RWKMXVwlZ/ACH4Ae7bfvK8OIPUhKcwb+VL/DQwPbybu5Z0K5510hdRk1Wd7z/mabCpn
	d58sw3z89svi2V3PNfKPjC8VfYQoNCO/govq/+6GZpizp83/2Li6BNR/uOdemdz60bfsgN95eJx
	d5VG/W5w6CcvFY5R46zQ/IdEFeRbrko8CLE2sGvBQaRO2ACHLhHzK3k4gBTWuTO6WuTllmYJmWo
	PVqF6HB7M5J9BBUbSWekZuT1jsR4DDTUdmeA+y4hyWV55jTJi3PPobRllWhANu2q5eoC6cDWlK6
	6CNekCTiA9SVGdxG5qpW+hotM0Iu5H91MVKmnyN31PSwuRDYymzO3TZsSg1eqUHs3v8PYhIBJ/S
	oc0/6l9GIqh4VYxOV0vhvFXFBhUA==
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr3575044eec.4.1797951438237;
        Tue, 22 Dec 2026 06:57:18 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr3575002eec.4.1797951437554;
        Tue, 22 Dec 2026 06:57:17 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm35691851eec.19.2026.12.22.06.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:57:17 -0800 (PST)
Date: Tue, 22 Dec 2026 22:57:11 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Message-ID: <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
 <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
 <179786915085.75427.12696942905916941345@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179786915085.75427.12696942905916941345@oss.qualcomm.com>
X-Proofpoint-GUID: _Z-1Q3jF5wtEbdjl6PFySLrHjWoI25_M
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a8fce cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ILBOBYowt44dhA-w9AsA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: _Z-1Q3jF5wtEbdjl6PFySLrHjWoI25_M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX6ltB1TN64gTw
 VqSvybNSUnwZS22rV55AeoZuOLBRnEUk6RUm1P87v7MUlCZs4Vqp8knnVLk2nwannM+jrbEpUBK
 E49hP/UDOZDGyeIDPcpXj9DsRG4BzSA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX11Q77QH5uj6x
 7qF1ga8SfWFQkMOXUW/+6Ht4RuLbdq3vRck5zlzvqF+wz7XO9l5I90J7NYcnT0Xy9/XlenOzaTO
 zdVH46PN30QwQ8uxta8bka+idJprXww4smXnsch0k74It2Vp0otNPv7l58ZjHox1Jg2jFyZOdM4
 +0DaGNy9OWAbIQiuhsKV6I4hVmitmR2KGY1Fg8PJt15ZrR0W6Rmo9cMKeKNjx767oIuaveTsdBO
 htGlSAx1vfSWYglrz3OnWi/oTmHYlRsKy+f8JPAWB7dihLlaVHOeqniHuCbtjSDpBGPkObjnxCZ
 Q61K7mq6H9ZExeprbHRAv0lW5VWSW/MugX+CE/JFNHFxsJAezxdCSrkA1yt7QJOvsyYA/5uFDuc
 kKCbcDIhdP7k5/s33TyiqWl8XB09lTqvT7Os1SS3djtPh25s/L2DbC6BX4V+XsO7wRx5MGryC96
 901rykaVBIHN72cf98Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Mon, Dec 21, 2026 at 04:05:50PM -0000, Tyler Baker wrote:
> On Sun, Dec 21, 2026 at 03:08:13PM +0800, Shawn Guo wrote:
> > What is the setup this reset is seen? I would like to reproduce it.
> 
> Nord Ride embedded on next-20261218, with both meta-qcom and meta_9_4
> firmware. Enable crypto and cryptobam in the board dts, build QCE as a
> module and reload it with the algorithms registered:
> 
>   rmmod qcrypto
>   modprobe qcrypto do_register_algos=1
> 
> The self-tests push the first request through the engine and the board
> resets right there. With 0x1681 added they pass.

Thanks Tyler! I can reproduce the reset and the change fixes it.

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

As it fixes a hard reset issue, we may want to have Cc stable tag.

Shawn
