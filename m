Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302515;
	b=T5YnnXY1OREcgdtq6TvkY9M6vpQFYWJmbjOx2jfUHjujmSv8eAMG6UMi6/twQ4O/7NHI
	 GpnB/QyCfh5w3cclGytexFwQKOGlopr8uH4/BKvoB4MB2+RtkQK4ChhtqG9+5/lA4QJg4
	 D+OhRo7zzC1IYWmjYYhIFScxjZLuY2qvb/T4fqWCTbRUeBjsirxhjs78FfR3w4MPmORnd
	 o4YYHpNx7s4bMoCpHtL2zDf6o2O76Iy9YPWbJpi6eMEePNZDX4pGEAf5hNOUBl2U/Z8pw
	 DlwYozb3VewdeeEHL4js6MpjZDZ8BUahtEoHWctBHelEHEHPqdLqxN/+d52fLLPE/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
	b=fDza8SeVbdv2lpDrdTePOSxkCYzUYlPuLczoPi0na93TzxBfeN+eFGIWt/4rQ9pPKfnx
	 utFk/BYp30f8BcKK7TiMlQBXmZI5rNQO6B2xpQnnnUk9syY176U9CtpArqj8Ob+KNtgb6
	 Dy+Zoa2qj6Xq8kAkipZthu1nrpSaAiX5Dr3Gg2Voq229OURBbiVQzuXJpGK3iqMWtK6U1
	 4EsDmlgfgx6XJcnPNbF8t+mCtaCx+CAPg2lwhHKmC9CI0pDCgxcwey/gNSm5bA58DKsDO
	 GHbQ7OkqHxexv9VHJa2wJtDtL+xBuRBHefASiIlPQtKqsJaLT4QRxyaSXnj7UfeCSdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7iJEwe6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrK8LXUf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED13A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED13A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7iJEwe6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrK8LXUf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6cWJ2667380
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SWSHJpXNmDjcrg6GdrkvvVV4
	68MZ/tF/EpYef1s5jlo=; b=F7iJEwe6GtfkSbgHpcVmJAlJvbakoCK4IUTBjqyL
	xvJI8HRl1Lo0y5zBBvlZYbJMFCvoSvWoo0PQTd1XuXl/c0U1npwRTzeU1qcWPbRf
	Dp0Ct+8b+QJ8bvN1Y+xWutcWOzpPB8P7HcjUlmnUo3o0m7gN3BHCejqyawUwgOBq
	BFOfuPb14kWN4LO7WKFJBZoM2QcfoP8GtShjoFc68QrqNE8b0Jxty5miSVrz0ygk
	qc5bIyVoVNFEqLX5ifcyxvWPz8Ch0GKDpBSKzFxKJQGAbli7L2LG6wVWf+gco6qG
	ZqEUYEnPy+C8PHS5vSxurNUps2YgeA3wakI2xfACfjsixQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gs04e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso319103eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797302512; x=1797907312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
        b=VrK8LXUfGZxXPBKqqIse8zMnJzEHD181kp1MVPpayDc3T8gBtvbNBBQJ4H51AwYufT
         HcJpLJa/4MmcKoVq9h0+m1jcTuD5Y+KAvRlxGgx/ravmG0oivr5k9K3+dT/cXpNaCiQy
         DbQYqyn6QAzjXR6SdU1AA1+8O1Tnc8kQTOKfYVmYQUxt//lZNcDkcbrKM+19uoqgTkx8
         HvkPIzpUk2q5r44hx2s2QvsQKHc6aXwOAnbHWhMO5shCnqtAiE7K0/etqek0Y0MGWute
         jxuW8hdtTKTgpdXWp8q4miUX4IGyUrRSP6mOStoqRWNRB6aqMUiUTy7YqmiBs+mze8Dm
         yDOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302512; x=1797907312;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
        b=kshLNkRFuwb/m8K/ykh87x8oHBrUZqOloCbo4nczVUTCU0nsCItH9Vz7ouueBcnQRQ
         mGXNoyjQbRE0SfFQg0WuBp0hRf9sQ5koseXNqM1U+8bToGMm+nkmScSWRBZyRXzOfje+
         QhgmxRHMiC2sXmjaeVKY+rvvFrCGlsYRlF9rYgIAE/C2f2yBo5Vsh4m7l8UGbm4KXOj1
         nJneIBQghG5m99p1KqNKoEw7L75zp8tojnne+JaTTQ1/dDuVNbQr7qPOk6lZZIErj93u
         ZAPGEw7/zAlOAYqS4tQJuraevyo4wsNBrGd93CtoODN0m08p+BN6rQ/RuU92R0iQ7/Xi
         I1BQ==
X-Forwarded-Encrypted: i=1; AL+hErGVlVHzDNJI9TyYYE9zdvk3GuOnKGgVz7AcSBkwKC7t74IfHI9lkHhrY9d3GBkDu4SJs75EEp/RVxoOSzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGclpbRy+HNiLWo8Sb/dw/Fg10OHq/QSo8J9Ej+Mz5O3gmADXRJ
	Ehn9Ks3O/82ztO6RGY8bB+R5HQiEaPH7isxqvMkXYnJmiaam6I56eYFTrHO/PXsKEj7vHsrZryk
	GUUrn3zH5ckXOVej+G9fc7ghr58CSDOACWmLP5JEjWa+tDnkTCF6VyKu2rq/4hvHxZNs=
X-Gm-Gg: AZFdTZehNnXp3/florgAuGgkvkYd++TqS+EUGmY/8/zcnNxZrzq+XeZtJ/AEbdX2oyh
	3uRya6f6rQbehALDTEQZPHJ7gyO+Fd00MCVoFuJyjxP8FyX3Xhp8MraTIQvcioaTCVUsKrRNbiq
	3CLsKoeM30HY2adW1gUml4tqYierzwaKNCUSGXru/qqf0M5fHvqw31sShOi8l3xUIi7tz4gUVPI
	5uOHSSejBZHh+ynGj+AawJzU4+3UbB8HV73bMRLtsRt3pF18jdEdWjkifXdVtxqdyVOxV02OUkg
	+qdyHTSFJOMMxNEJY0QbVMpvdPwJKg4GPfwFS+YZuDoIvZJFGjXbM4oHhK78snfLjWO1OKxiKs5
	nE5EhjVBRYDLuQO8CxszU+x9omYqYPC6RXBynmwCaVcaqHXrA89NYOxdxxI5fkgHLs0E+BHXAHF
	TtnW5km0m5N//X5TkZKSN8SGjiofzIMyY2l+tXN+OM
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a4036a0d6mr970281eec.0.1797302512342;
        Mon, 14 Dec 2026 18:41:52 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a4036a0d6mr970239eec.0.1797302511772;
        Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3c38asm1690641eec.21.2026.12.14.18.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Date: Tue, 15 Dec 2026 10:41:42 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayCo5iu8zVS-Zsf6@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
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
In-Reply-To: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX4OCxFPrax6Pd
 6l9/ZY0N80D1oJ+nIAkuL5Bq7BQ6hy2Pv6K05sfD6tTw4Yje5akopsmSv9uyJh2E0s+ToaDz+/h
 925RrxxeRyGaknXX3Z5z0Utd+XX39Ds=
X-Proofpoint-ORIG-GUID: Ubnfr-M_DoiJ83LsWFGQolkO_aAkCvWu
X-Proofpoint-GUID: Ubnfr-M_DoiJ83LsWFGQolkO_aAkCvWu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX3RFMCBZEsh5Y
 ooWkVMYztWveldEiaucyK3XctGYHLadLkJUSp5tAOqWhMpsWoSHahkHUDn5F5YUEFYAJTxFc8qV
 yJKzCaPkVGiXgnKKKi5tZH9bx6QDSLwKfPulzJUW6X4+1tx52yOzjmcXaX67NoKujp9sh2njj0k
 spgbHipVqfmTfMjyhVx1474Jcnxywz7VnpHk+6ScWTWH4DA7T0FpESjkUnc9+KIScga86oH3LI6
 Kp/NMhQdALp1S5VZkW4g6vIP3Vb16rea/ohiHOv+avH6k6lhIsubEdCMBj9/naqtX+8eMS1IxSf
 XIzSU0dZ/1AJauIZehYFRcfLbpgICw7aIcRftLfgwwEpikTFxyLKkCd1J9qi7epiYwHbRqrkInL
 70RvcefIwV5D2BpMxcUe6xEp5zDxUAZNymemOMKigPFfgeynlGNHxqEJVCXCGKUyKl0G9IhktZq
 mBL5U/l1J+8ecZVF/Iw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20a8f1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nycW31lh1GQdb0rw7E4A:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150010

On Mon, Dec 14, 2026 at 03:01:21PM +0200, Abel Vesa wrote:
> On 26-12-14 15:17:06, Yuanjie Yang wrote:
> > Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> > with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> > gets the generic delays instead of the conservative defaults.
> > 
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> Append the EDID to the commit message, like the latest commits.

Thanks for the review. I'm going to drop this patch in v2, as
discussed with Doug in the other reply on this patch. The EDID
behind CHR 0x408c is just Chrontel's default Boot ROM image, so the
ID doesn't identify the panel behind the bridge.

Thanks,
Yuanjie


