Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045292;
	b=0idqpX7XIG33No19KynLT3D8fwcGBpr2QhNOkK4/t/HU0B8nRInX5DwdDb2rbN8AzBwF
	 R9pgr3u8vvfbcpPNN+6qdEaWqDcewscB42tp6d4kxNcod/PIGv3u4u2W3rGb+e3rqz16M
	 pWR0QfSSB2fn+vasZ0ISToo0RBXksCB+xRWwTyjiYdD9e4IYhDVK1bjz9cY3ngPF6c4sf
	 z7UT59hQljDaE9Ue8b5Wiffu/2YBeTlaQ9WKNRDSeWSyzO/ffg8Th3I61ElEj8OG3B/at
	 6ZNK/6cgePwCTbU1NZ/MXiKG3DmVc8+GOf1F6RXEF68NWLzBi4i2LB5nh/yp7NNEXjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
	b=Mudgn7XJGFkRTiwaFuRAOgSnXvYqHfPaZPyI2Pr6kxMnUkxHJ4e/rPmYph28f03oX2m4
	 xeyVvZt7JbtdGH/mANvAyNlOciCzI824TGgj6U9Sx70U7aAGgg9YWRRhwXGstfjPv8L2c
	 obm4tK3+oxBcoYLyhPZNnJkvlXSlSaPGS4TdcrKyseGMSA/4QnB88pLdeVd1NoyU06/CA
	 UVPbU/Zpn9W32c9vIaWEydV2F7I4O6cB/bwPAHDbx91RGb6miOdNB6gLR9XZ2/Y8JHaCn
	 U6ymulyy3mm3/9jzJfnzg+O8Hfjpvp0uuExn00LU4BoP3Cfiu5GCiNBA6o/vIxd0xFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JR+uSJDR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A88606A338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A88606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JR+uSJDR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CZD2348445
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=; b=UqaZoDwPI+NkjBGe
	GAtn7eyEdTe/T+ZO9OfwE4ZuiZq1xkWPIZh2TwVfv3ulTgHuaFbnrqKf9EJiDaCX
	fs+wU6IEtt1Un8ak1umkXSjsoz6JWS6+VjG8XIz2DYm/UcHZLcdD+s2xXmzg90l/
	eb2rwLJVzbccHUSEG6Otv49cBJHMVhkDC/rNw/WCmpEROZhzwfCE99teTOSkTuww
	kWvFpJD9nqU1Vt3x0nGoMx+cRQcvpl7T7j/MbIMyTnK7d5AbisYRgcCC77+N/sMa
	frPBuiphhgH7G/YMIjx3AgTHLx8nGo8xfYEKqoeOTwN/hqFihnsgUxH2mH9mfX9W
	9vn7RA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gqq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:28:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso79668595ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045289; cv=none;
        d=google.com; s=arc-20260327;
        b=osUTzuvt2UECDnsvU0xewTS+d+rsnyXS4xvkIchG9cd5/3p8hHz+/l219xQ/QLfU5l
         OTp7cA0Ykbf/lqz6SrcWvWIl2NSNmb5W+KaTNq2lwgAW6d1D9qfZjqd9g4nIOq652Ocq
         57hdwQM6wrupTz/T7RrN+M6oZuvUzqTCqxFsqDuuk0JYVmayRiMu9ghh+jjcrM4CID5z
         V//arT2TGUTH/FyjJKTSwIx6CjC1S/C7sc5dMq8ieXoWNw35WerFK/yW74t+tedO7QGb
         pX8kSXD++YWL35uXzDn6YjFWU0bP37Tz7D3pKvQlmlzCbrguBoMxZ6RCl2UsZk+89Iba
         HVbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        fh=1BfxIVpX+lXL9+fY1/p7cd6pJzG2uY0gmiRJ/ed2Vxs=;
        b=qFc+uE/ubsKgfdym0L39OEEdRNt5T73jFHqEoXTiDnzocHZ6EPCb08Gjb3ZiAA1N2a
         AYBdM529O747quNjc+aCWB21zun1QoNmba5JyKeUZELzijb4xuamjmQmRgBGXAT11KCs
         bhAKOdJBRb+RmnjYGoNBOQZNQSOXn0EMV+G9gnGS8JCrjG/RffFF+QP5OvJ542ZX+2vK
         xWvngLntIK+M81WBcFaLY6wrJMTp1e4OCRf96sTGHda/t7RSGKCUC2CR7Mb+mmiMd2la
         1ptQfvqb9dpxCPg9/0klVd+vdBJSjC+udHtvSpg1Dt3R3V6HRlvB93LiVFZ0LXIg3rUe
         OIoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045289; x=1796650089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=JR+uSJDRsAi2ADuik60yuGLyFEpRM7sGaMjbGRrZHYsTbGZq04yNL2yUjahJfu68RQ
         xxzCxupz3CgFKoN7wpREG3HXy9cvLOK/CIIquZz3K6qLJpV2L3psCS2L0T5/hOlZzvw8
         rHoYCDqlBD3YL4xHf0JEhyOc/VLzq7RwkeCd0pUecnKVESMin9POfpOaeUVrF914qI5u
         K4+RKqA0p4WrBNmAHBqykTinU81UeXGiAeKXpwpMJnQEfcjSGj0CoDVf7qdxbt1T8hKw
         Zeu6ASQK4wk/YW3H/0ZWGFuO73roMjoY9M5FsOssXvK14s9JJziVL4nJJ679BDHm2Dg3
         U06g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045289; x=1796650089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=fk6zc16EOhmcJwDyIoz8WuAcQWH6Mpvk3geTao4p8l5OOzPqqG2Pm77/Ev70MAXmmH
         3tm/RpjfxCLfV2OlMx0lRAVFNjHfib7bII9qd1JSKDdKLqLOu1mU9s2NOmaiLXs7IitV
         qxev35Q6+Yo+M/eeOGodkyO1qBdQc4qpCCKYRvf6wcsV1CqwHX60ZtI5Hcn827Sj14OA
         qA0aJLBTnSPqLezFraTrYtd1tdRlDowg6cpehuSSz/rahAmTIa98k6BheIR4fYh+EEyw
         d1dfsI/4Gok0oZ8HtKDP+7GBBt+yDgi7iH1U8zz8TkS+rODf7b8pvpZwiLmCJtdNj2gg
         Uh7Q==
X-Forwarded-Encrypted: i=1; AL+hErGhoUZpWLmjx/6eDuwgdWWmO4mlyq1NiroG+v/9ue6Ut54cEsFRNtcvq8teu20t4k0KrDFBTSwaf8lF+bo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZMx7L8LGR5QRzTSPygKIqiVUuy3tDnh6sRwT0sZ/zFZV5MtcN
	AHfbjdnxPgiGDroHMg5a8PQODXXlKC3x12VZHFTJheZlWJmlyWF0BnurZHPo4WTcyFymFhikwvU
	bwDJnjyY6anijbyMXuvHbM69Wy8adJ3uEbs3ECYMYAtNLEsEpnjHTZjICgJHxIrpNMsSyhk1AnZ
	7sFMrfepF0G6PRi07L5RY0L9TWRZcnrMVT1mxE26hhoA==
X-Gm-Gg: AZFdTZdlGM79zh0ZEUldeokeSiOntPl/wFzAE6I5scU+8MHA/H08sVPhb6Hfmlvcqhr
	mZ8OoUBbCpUksIxwJVq5LszvYTQqj6O3eo5y2GVzAAOXd4lbrATZX3g+k3MiFKdniNKsgoh7i6k
	RATAjPvO4Md4PMn7LYB/StinYr6g5hwhQjg9y3stc17aBWpIkagOHn+OY5og==
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f03f1d85b1mr263322595ad.19.1796045289460;
        Mon, 30 Nov 2026 05:28:09 -0800 (PST)
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id
 d9443c01a7336-2f03f1d85b1mr263322305ad.19.1796045289019; Mon, 30 Nov 2026
 05:28:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:27:57 +0100
X-Gm-Features: Aa3M54rbjHRA3Zhv2lyZgZSAzQxWigl1IktSKQF1xsI6SrheioVnl0SoQXLCtt4
Message-ID: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX8R5KgahKN+Aa
 5sd1tI7x8NzlUWJSU/8bCSNzoZBIelbLJwY7r5XoKQyECMs4Zmb2Gp6h79snuPerJNhsfQDQvdE
 yH6b+7AL8A5X/fVHgFCNjCgUN65Iai4=
X-Proofpoint-ORIG-GUID: zpaTTfLhS5XYgsbBnnKPQ_dLj6IYagjy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX/hI4BXGuVWms
 ZKVfUyK9ZXgtv1j3qrxmCTyO+0kto0BhNRF7074ypQr83RPvhJL7MeZIWHiydP5bm6xaiNzYzzT
 FmP2f30gWxe//syFyKQG723Qsk1jyeD4IcJxxgGHlbeGJPu3f0lRq+VMwOrpTIAcjLzhmV5a5ym
 2S4DxpEYvdkEMebjtfqyBcqfG3CMRXJYic8nhbyWNTiXF7y02vJK2+F4rQ7hZPw8s+ZlYOutw4/
 9QS8dl0jKtf0WOTpP07MIO7iL3GF2qZtD3oZe+999ZVFKpZsTNpQoJyS9Lvi20+o6uJ84HCf6ck
 cBSN60Um7L3n6/9nmoQdKtOibfNbNTxBA+19BO94KMsVwCSH+beo+ited0egr0j/Y8610vmqeSW
 fiqV4IOMdnnxY3ZAAjsNZJJeUPjwtNVd4xE7ui5qu5R64wGta4hkOZjN16lfujwy4A9NtXjbxzq
 HQhCsnu+8RZkmkVNFUA==
X-Proofpoint-GUID: zpaTTfLhS5XYgsbBnnKPQ_dLj6IYagjy
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d79ea cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=gsPOF1JfWhTwtCD-0pQA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Thu, Nov 12, 2026 at 11:39=E2=80=AFPM Abhinaba Rakshit
<abhinaba.rakshit@oss.qualcomm.com> wrote:
>
> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Eng=
ine)
> using the OPP framework. During ICE device probe, the driver now attempts=
 to
> parse an optional OPP table from the ICE-specific device tree node for
> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
> and is invoked by UFS host controller driver in response to clock scaling
> requests, ensuring coordination between ICE and host controller.

Okay, so I had a closer look at this and I think a better way forward
is to start by adding support for runtime PM for ICE. Then we can add
OPP support for ICE on top.

To implement runtime PM support for ICE, I suggest during the probe of
the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
hook up a device link from the consumer (sdhci-msm) to the supplier
(ice). In this way, there is no need for the explicit calls to
qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
will be handled through the runtime PM core.

I believe I raised a concern at v12 as well, that the $subject series
are not releasing the OPP vote for ICE beyond probing of sdhci-msm.
The OPP vote is kept forever, which I assume is not really the intent.

By adding the runtime PM support for ICE, it enables the PM domain
(genpd) to manage the save/restore of the OPP votes at runtime
suspend/resume, see genpd_drop|restore_performance_state().

>
> For MMC controllers that do not support clock scaling, the ICE clock freq=
uency
> is kept aligned with the MMC controller=E2=80=99s clock rate (TURBO) to e=
nsure
> consistent operation.
>
> Dynamic clock scaling based on OPP tables enables better power-performanc=
e
> trade-offs. By adjusting ICE clock frequencies according to workload and =
power
> constraints, the system can achieve higher throughput when needed and
> reduce power consumption during idle or low-load conditions.
>
> The OPP table remains optional, absence of the table will not cause
> probe failure. However, in the absence of an OPP table, ICE clocks will
> remain at their default rates, which may limit performance under
> high-load scenarios or prevent performance optimizations during idle peri=
ods.
>

[...]

Kind regards
Uffe
