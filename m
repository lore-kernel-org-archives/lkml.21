Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728220;
	b=xCxd/hgI9NvOGDZTTcElQptWSdYOJtlaJPNPBmzsz2u66Uojyz3umfEJ3K+cnum889wh
	 BUb8cGiRIzMdzJuHdGzmZlP/bKn0xYmQcizlKwTq8kMRrelfEMk3pv9ImFwTIUX/Bkz6K
	 YCqzRBFqQrFUB/n5K8GB+2M6FKSv2oIErrNoxufysIKUBd1yU+rfwrS8vmIGioWU1Ox0X
	 GtoLk9TYxvuaADHZwwOYjD1q2Fx7iL7Y/bQiUXZevO+yXBP9QMA5IGQsDOspSoUfMNyrk
	 xiM3QwcYyv1bt/S4L7vCPnNRFhnpODKLQsbbUOc4avOkIolHQsPgsyMlNfBom0NYAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
	b=4hOoIGfJurEOl7yMz17KSCk0I5v3Bw1ahmwZ9XvI+/fsYqCP/dThE7vSlVts9bn22PHt
	 ChxuyrdcWzM4gNJIqsJHpD5vyqzippIpIOJDbVxTGLl7ACpKb6dxvLb5BdFTpfZ4CB02E
	 S+bytNTQLgTchNoHfLbhSZSK8SACEVZ4K924M2UTJ3M9pdZmziWXORJnp3/iEGZUEMedG
	 lfcJB1bpldhP97v8bDdTQX+1afG2gNcw5zIxnhuMuPiLQIHFVse0LpMTNUT0NQHxhqCzY
	 W2XcMyiommDyn6XVOLqK2y7F3MrBMbdH/x6JDsSyZ5ZNLp2Ajw0qGEKDq7NRrYiyTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeQSC+nv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDIca6Tq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5EF606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeQSC+nv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDIca6Tq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rUA1745606
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kE0L/v9ZxNg/KZf5vhbfrlqO
	JO7Ct8AzQDuII7CZx7s=; b=HeQSC+nvgiBbJnvUJpy1gHrbSWFc1AZVUu3tQcSo
	oWlr6zC6BCo+7i9L07tptxz2kKKi7QFrGo+nk6Ju1CEX4bL+1vPSnLVf9djFNSI7
	cNFVLLn6AB4t3oCAR+H7bP2QJ5oXNKJ/kXlc6hbgXKSrf46xIz7s5eBYUAiGrBgC
	R4fbRfxmMNXj7HSbiqVH3TRTcIn2bpPYcbtApcLXQ7Boy4fiIrC+6txFwPWWwrwW
	0XZoC+Tn2U4V6orgZY3JrYtPpMBUW8wFtgtLSUz7R14NCqtNt6DyJshNuFmTH2qC
	2DpH2uApfOkdEuvkDjx24/FAHr2g06dnHlzbJXiV8t/6Qw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3ermhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:10:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so826425685a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728218; x=1797333018; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
        b=PDIca6Tqsg4u7QbJIu51Fsvc5okkaFPuNbj49fDRzrRefJTvZ5r98iwf58Qpg+ax5y
         UrwCc8NS0YaLAOtQE/UiEgltHS3/W5io3+vpT4QScTC3V7322DCYzRd9TGiqBKvrsUIX
         C3XbnN83oFDZngOys9lZ5XGIzQgc4NBNliTBCEwjxI0Y5RSthV6dZ80h1rE9WsDfiV4P
         6TEhnyyTYCVcM9GTehd6Sb3KBvHhpmq9kUPjuhEY7kUkojpvhRGhAkpGcE+2WlZu7Y51
         fQCv0R2F5HLR2uDVoMBWW40AcdVacN01hTu/cxSoFYqYAG7WZvsuCqiQIiDV5WzS5Q2i
         3g+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728218; x=1797333018;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
        b=vj7Aio8KIQEkyL8My0y19lL7etvByNFf2S0yTF8m+naqbuR7ZtURRADevMxEaO100+
         BNy04zW9U32+j/hRbDr4D5YxF0TkFrME7Fsy0GRp15FB4OvGPafLtVr4u8SA00QHPBRI
         FEJRT8XFouY9iabL9uav/6xSPlYML2lQc8yN44BRCN1wM7s3pJL6n/CY5QHs6KimucVM
         m8jJLexEFVcLhNBUBOGmy45LIaES22OHCHtwbt+DVmacPy8SXgsRIusiJPIVsgF7Dy97
         o0Cz57HG2VxIksXv5eKp7X0oGk/IoZh0gXw3DGKi7A3na26I3dg5+sauIUhNGJ65F+Yx
         x9Gw==
X-Forwarded-Encrypted: i=1; AL+hErHEzZDj8znBtsNG3LUB4lXdGHIy1FEApw9UB+8oRX3x1Y6ewslcDU/e+Qa0Kieiv94JKoZ4Cr7kEYULq2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XjkBPFfZnmgUIufMnkHrhk8xbP/l2t9EkbdiMa7jJlejBLPeU
	jczrFq4diyA00yS2z9V8ShsSmdKLanYY3kXuVz8VqgLKPp1UwAiKX86KGmgc/viJCt4alyWxZRS
	0W45E/SHVdCH2H0uulaUaG2kmbe82M1PuZt01qCKC+pNvn8np2N7OfPZU8TwoKO0hcoM=
X-Gm-Gg: AZFdTZeAdhP1HYtUwv/6ZFV8UxKO5wPdvSM8EECUlIxIs618lLYj5pjCGSY05wjmIxE
	5L/ZkWOjz1GD6mCEQPdv4WMZubgVuFPtKhc9oGlQJ42n0/xMesVGm2+HQgAG5CjyJQwgm5f82kU
	cTAJnZXXQ/8akjZaMTdsep6VrXjIz0JC4TQ7+il2U9uKMtzvwgsEPLAvpsArvLErpzy4Jr/Oy3q
	KnZuvVNeF0pnbdPy/0ZMwDmvWiKQUppUleBgmzrZ/yv5v+4HW0xkXC8L6Wnec7Tll+lOvvgkb/0
	MSPzxg+YgY0MiStUSiXQc3eS6+H9MLdoebyAWJ7M07XzCw8HyOqvkkpuwaaVzpAywkiNzvXL/n9
	LY95tUyoTiAXbZ/08xpB1WdqCBoVE3OM3q5wujit6NAPvnKSdsozLpUJzKwNP
X-Received: by 2002:a05:620a:8002:b0:94a:7b5d:a285 with SMTP id af79cd13be357-94a82f2a518mr1866759885a.75.1796728217424;
        Tue, 08 Dec 2026 03:10:17 -0800 (PST)
X-Received: by 2002:a05:620a:8002:b0:94a:7b5d:a285 with SMTP id af79cd13be357-94a82f2a518mr1866755485a.75.1796728216838;
        Tue, 08 Dec 2026 03:10:16 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf39a0sm76976625e9.1.2026.12.08.03.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:10:16 -0800 (PST)
Date: Tue, 8 Dec 2026 13:10:14 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: qcom: sm8750: Add CoreSight nodes for
 APSS debug block
Message-ID: <fpbsc5bunureqrmaf7ykovokvmtkdfliuaeru5mxoycqzjub4p@fyimjiswdnxp>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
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
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
X-Proofpoint-GUID: b1SYZaynpFfpFyG-WwUE5lywxAk7AEyX
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17e59a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Y4ElfvY1W1FPfAZC0MEA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwymGatTJvcRD
 yG2Q/MEM1olvJTqDBWc0rQibXHGmaafifKeH9zYeDlnvjt32nq79oCoFIfmhIuXZYKgt0/w7Fn0
 6JfoqCpYUDucPGSY1Sswlo7KoaNCQ+Q=
X-Proofpoint-ORIG-GUID: b1SYZaynpFfpFyG-WwUE5lywxAk7AEyX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX7jJo4pkA8jwJ
 ETkuj2VKExPQ8oTNFLO0EOqp3WCRC+3SRswMth7RpKuiILK3ftV1jT2M46z1DvgGEKsZvRamOc7
 D6DO8b375JNm0U7ynieTU2M3TY9+wPSqOh5b89Fc54VrH9TC25HzQ0fiaK3YeWXM5TyfmTeDo5/
 byD5lAIohNyhgkX4CQwTHXPUA48xJkrZbs6jGs3NkksAW65KuAzBJATJDKpGln7xLh47rPAuOlT
 BVXei+2lqSWWKHtFrXxffYbFfxJBlydWYGly7pGGdg57GnnoVq/UDsBZt3F0TiJuOyQWhvXqdiV
 cX2T9NYDl1kreOy2tpIusVOiqX6WjvBrBKsTyKXehHTUWA9uTD1vyWrs+5VcPgyPbRO7DMSFoc9
 RwUZtZqfhOte9FXO0N3Zn344HMdFgK1+tS76l5sULhE/EbZIMzVZOBJfbYsDUv9BzDkFFv219Ep
 XpPpkhVE0YiBqqskCZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:04, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster0_pd/cluster1_pd domain to each of these nodes, so their power
> state is tied to the CPU cluster domain and the runtime PM core can
> power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Since you sent this new version while I was reviewing v3, I'll replicate
here my R-b tags.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
