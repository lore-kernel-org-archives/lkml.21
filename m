Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308169;
	b=hjc9pUXbM37MNwXpXP3+MBFczJoT7LNM3BBLX1kclG6l1JmQvNFU+ao5g8xr5RqBp3+k
	 FTYKMnxAhEHVvk4uHiNnsT8iFHwJNAGBEfHZT+r4uVoKZsMO07sUhu8F3ax/VYwXJlCKD
	 gR7bpcwBXZAZZWCrwlfoUUa5H4xUKugJtGh0biAZ19tZ3fTvw9CG2e/6HO/Ca5WpTIk08
	 Q8E3Nfud7VuVR4deGNct8US23oKKaeZBb3PWJPMAPqQQd1CTZhH36wNYhXduS85W8yKxm
	 6iN7uXICoIV+ztcsWov9CDDhjWMwNzc21sCtz2iT6gNYNJ1OrnVStSWtwPnyBwX0FPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308169;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jPmlIx6AhDflOKKnTYyYJAoZ4ZatEH2Q6WG8cYLgMY0=;
	b=1IAxa7Wm5GqvHv4aViS3i6GWvKGX+fGRRVV5Mx79BCQEvtQ9dAcCHBgwYn0atZskeb3V
	 poLFIWKF6WwlUb7heKZZAp5HPlJqNbE6SRf4gOzY0VHsETqmyWidaqAQ/jAJ1GAQ1O+oB
	 YJKUr2qxjjSdY35MiaTCiuNY5IRqt57Brei1hsvuUkbh6+1YWQawqTsaEEs3kqs52cNoQ
	 Afbf0Ub2g6K8afCe8r0KtWbVQR2ZZExdN5yVm6wrTSnN3n+PqguBrxeigqWuRJzVHosVp
	 QhkXh3B4qYU1bXR1Os+n6TTAiz+kbZ5U5BlwlLqu42vPyh4ZxDpLbafHn22NtJaw2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShXWW2bu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e5d/zGLo";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BDF606A33B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BDF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShXWW2bu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e5d/zGLo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EApvT045474
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jPmlIx6AhDflOKKnTYyYJAoZ4ZatEH2Q6WG8cYLgMY0=; b=ShXWW2buAjd52hJH
	Q8lF4R0Sg2oaO6DRaczd8hQ8o8SCVhWJpk+re43/0dt9DN9D44vKeFNvhXOwEtcY
	tWZMlULzzDbd/FezU1u8+t4bbIT2uDrTKNQ0IawEj/9wRUXveoYLcRz/mED1+xfA
	MjukBDJlkzT4R6E50SdQNUbIY4JB8u//dzajem4UZL5ik1KSN/mvvuyttWKNilcP
	6EReBpCKIxs7W6/GIlJs8DyjynRgaRQWvA5cE6U76x8cW6AjgpChjIMZZwoJ/maf
	E8jkG1n94zrgQOwKddQ6N0BH4kmmLDC9rmmMuz1ALG0F0jLwuzmBr7hxhDhNKxpc
	3lBtng==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5s8yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:29:27 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4d9d2e261so219704007b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308167; x=1796912967; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPmlIx6AhDflOKKnTYyYJAoZ4ZatEH2Q6WG8cYLgMY0=;
        b=e5d/zGLogLwH8u27B1q0FzQkF/AWkrHFR0RbcaR2X4nOzFWn2TZ/gYvf7C7OEI6mXk
         WMtw30Z2QZBZzssTK8S2bYsG4g/aapGh3hH9/OqHdTpsExbcaJw7PI3CYb0Qj+tETYnY
         7DphFSmwWakzvYZgPF0/uxOCD+jHKNCdmRFWEINhikNooly4dmRz0D9QgFXUfeRHRpZB
         YldhhNAUvGVXaBAgzwr0zze0qWM+jpfdCeMb0aunl1TaxVBqcgCw4giRIbhKpHcAlOhc
         YY3P658kZ4fWqxdGHvSBm2e2enNIv9BDfIlRbfeK+6RzPm9C/s17uLWMHYmFcNLs46Lz
         fmlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308167; x=1796912967;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jPmlIx6AhDflOKKnTYyYJAoZ4ZatEH2Q6WG8cYLgMY0=;
        b=XZwWk+9pd8HuyBBj7ouQAmUilRjELvcC6+jnAEt3Dcbom4yByHiYXHzRuIy6r/kgTv
         pkpnOx1CjXW+fix48xhIGYqiPx0pxjZGZzG7L1XZGiliYQmX0VIebc5h7YMK09X2REmP
         YFAoAxsCIRlXitT9Sc/6HUlNLaCoKdq/v6WSxeC6SUmKh+F+hzqgg165dSdgwyk+WYNE
         ZR9CNd037RgqPnpSdnfHOfFzQxMwWxnsVtv5csYKsEi11W/NJP3ZZ7XO6TVSvG/usAct
         UB4NudEknTmwcDwdoJeh+e9/5xQHnkqvL3K0wQbFgARr64q9hDyX4/+4cBJEVBW+YF3d
         /rig==
X-Forwarded-Encrypted: i=1; AL+hErEND3S3AhPK1XkvNc6kMxo1O+NdPDV3X3vgrvbSM56lcWDIfThjZHkdl69slTNY/vsoXvsEfkFlRx3iYNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NTmkg2frT3hXDGJy0jL8K9vmS/9q3sxQk2E5nGNiD9kN647iP
	wl1cmhmkzoGGeV/9F+s6VLSprXXapbRXq9wYD2HLOU0hRjr9ImYluZ9XHBiqJ5x5FQODUI1j4aL
	6UK458ZsbmEJ8zinIkpwGnYc2DivtosDmX8IUZRmKmlZ3CUfFDWf65ONSuuJECjsMSIw=
X-Gm-Gg: AZFdTZcS312bj52+Zc84+V9JWEO/bjD1pfFPHeLOsnggkt5LmmpwIYA5g4ZzKMcEe/N
	zCTv2OmVx9THoTVxruhJ+JHE8w4KbGHyB8fSkoi3qcV8N1Ng4r7QgnwgepH/dCQeWNqQ4/K3BNJ
	0Icg2gHYH9PqDnHb3eJP076fNWRUkhuxT0tUyJkkQCP0/T6PHGis/TM6Q6IgMiVTz7R+7mB9wHb
	84Lihx6lVgM7qr5M2XztYzyZxd4Uk56P8T5rw7CjpXjZobYoGLMRImPkXRu+sbQjwE5HZX0YA6E
	8ccXoBZRMtv6kvTJivgF1PEAfFE5NQLgdWmQTcK8/B77c08Lh+iIbcifN7kUDrzRySleLB1DXfL
	zOtEDGDTGGcgY/r9ztGWtVx6ukHtlU0NUOYYMtSUDq3/vJMTqZp3xQDxLeVuNimDt
X-Received: by 2002:a05:690c:b1b:b0:8b0:a8f8:a12c with SMTP id 00721157ae682-8b520518663mr171261717b3.100.1796308166597;
        Thu, 03 Dec 2026 06:29:26 -0800 (PST)
X-Received: by 2002:a05:690c:b1b:b0:8b0:a8f8:a12c with SMTP id 00721157ae682-8b520518663mr171261527b3.100.1796308165963;
        Thu, 03 Dec 2026 06:29:25 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm77368925e9.4.2026.12.03.06.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:29:25 -0800 (PST)
Date: Thu, 3 Dec 2026 16:29:24 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-kernel@vger.kernel.org,
        Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: Re: [PATCH v2 1/3] spmi: Don't limit device name matchin driver name
 on SPMI_NAME_SIZE chars
Message-ID: <lnhgpguivgorijoz4qhjkxw3nacpns24d47lo7csppokofmy6d@hpi4f4sppnrq>
References: <cover.1795703292.git.u.kleine-koenig@baylibre.com>
 <da200883be074587458c102c170d88df5067a155.1795703292.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <da200883be074587458c102c170d88df5067a155.1795703292.git.u.kleine-koenig@baylibre.com>
X-Proofpoint-GUID: k2AvE4ZhFAkxUpZp5ZNNzeyIVWLYyvzw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXzyCd1JJCZB+E
 g+s2l/hgUff7qTPY6/0RPNXGJ3pyFq4pnzBpsko5HFEqwaRb2YYG4IWdt8YO7AMi9QHv8zZbQsB
 gQW2nDpldo73BSIWY6MOQusMCGpRAab/Sp6r0ThygZJww9iZTvczWUed7X8MZuF3qZLCQB/8Jja
 hJKS9kBg1mTZt1Obcjf9yXtxtDnMxlsJwvrOxApDutyD5vGEnJBxkO2TsxQjl9flrMshOSLuPJG
 3ZxKrAAlIIKIRzJTWxPhRF7hhhqvekVZ6zQif2sdfGFj59fSKG+jiAL8KPuCUYWmXmw6Wp40HLf
 GaAxz2sfifv+9+sAW6xUNOICqDEn5doV2I4GOt8j+I6G58lVcJUHOeJ4+2kWQlEISnffK8iCFVf
 RvDLbAh/W1jt5vgcT1Nqc1S8RQu4FQz1sqVAhgg1nYxfWwuDd2tlLW+/OJs/2ST2hwMeRxeoijc
 +EfxRFzuzxESsQOLV8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX6AHDeV3mvNZM
 cRwciI37KSLJ6HdWES8+XBMuTGTK1UoXJI2iO+1nIpB7KseF0n9Hm+GHa+LdTPhb1ysjpDjOLtX
 XdHqfeJWEk0kgJ8argmO5nUYu11v7ds=
X-Proofpoint-ORIG-GUID: k2AvE4ZhFAkxUpZp5ZNNzeyIVWLYyvzw
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b117cc7 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=1DYk_C-Ur-M4ISX-fVgA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=WgItmB6HBUc_1uVUp3mg:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On 26-11-26 15:48:11, Uwe Kleine-König wrote:
> Both device name and driver name are not limited to SPMI_NAME_SIZE
> chars and both are always properly \0-terminated. So it doesn't make
> sense to use strncmp() here. Use strcmp() instead.
> 
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
