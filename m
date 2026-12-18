Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593717;
	b=Akc63tJiOTiYBEQAQDNnHRuunK2M3PJtmQBzEMEGUBUQpV1QmgeiZpClmT6Y00+vdrXt
	 X2K/h7w1Efbw9k19IyZF5sf58wCUCuPItzQq5a96Lgbl/s5oOAf66+6ug+v1J/J3uPlLo
	 j611/QXb58VRiFK9dbl0lGs96B/p/Xz0Qd9za0ffEk16P82bNFSmQ7+ADztoHLcZpzNON
	 GIuhlbtqyZR6a4cib5hOXI2BzzdWi/ifp4xZKo943dIx1dLPfAHTxQHpF0LQPcyIL9MSr
	 Xv+B05eWC0qubaRrqXL34E+NOZMRzVe76azw4P+HJMxSnGh3ySiVW3w/p8lWu2V0pYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
	b=wmCYKcyYY3KeAE6hpye7FNSvwNFSqoJFWhHLR7W604BddLNYX4sOZtwqb4dHw1QW8EDI
	 4FiSvJP6NiXQsZRRdUMj1YxmELFnGMlF/DmATk8EaDDBig0UxfJhxPYt/HF6e30e44hTk
	 CpQYq+P6s6r6SRJ4J9WxxxWZmMDnp46+eaOBR5Y2B3AKKjJD0bFdILv4kIdB/k/jKy2kV
	 cSxat1CMOmGxngwj/i7Nkp4+ctJeYpY63OwPRDQtD7URSGuRZBA1xviRFPa2KmLGw2Hse
	 b7sF6wE1OAg4GstyfSLjqDKbEvXHZLy7xG99+xWLg7tlLEF9eUozrY+mcyjJ1R2286g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NXQwdydX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvrilbOr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F994606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F994606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NXQwdydX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvrilbOr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5213189080
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=; b=NXQwdydX9zWAPu2M
	XhTXmmAWda81WJ8ypDtQDT+RgCW9nCEMnG3mFKK2Y0wtw1E0F/yG+lsGRrFCRVro
	87yWUC+1865dc2nJvd1CXxlBahuVa6yQMFHDiAvaD0tJ8/xjzcav3C0N2nu8ZO9G
	Zv/veZfNJcCDmdCHQx8LEEtC8aXCe6Z4wXjIchfyOJxm69xg+bSHNvxNKB7kU2l4
	viguEXtjJREfQHTyYoz4pLeBaiIypBG0IQdR2VCPglT0LfFvrDpBcQfyBT2l6sit
	k28r4OsrbNxen041kvOPYKpjiGlBq+IieKeMfw2r6EQAYrUNUfsPwOoKUaSx0jsm
	at1wMA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3140tq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:35:15 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso4476701cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593715; x=1798198515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
        b=VvrilbOrpMtiFWVONluNljH9sKSWDlsl7Phx/VA+tJBC46zHUZ76zi1n+3HAZPlrhL
         55BAfmEaqAjG+b8/EdrTQZQlpoBc9cbyFvOB7nja2dP7WC4zEteDqNE1FuI0Vs8orQ3D
         /L+4EC4VLU6gHV1ybzMl4BuWdmKGMl4XEWmQR/jaGYa8w1mSP9778ZqvrC/zVBjPKuHo
         EW1+EHIDGa6rjpO51g3vuJSB8d0hZBUby0yoeIzH4Ds99ltRQ7lgpyDTl5BMg9dEr64w
         jWEW8B8zRmIcFpruoHtC51FHBWcbLzE+tQa2x3d1UO20ROlmzlx6sYAx1Q9yYFllNJ7/
         dDwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593715; x=1798198515;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
        b=ZzWY8g0xeXiu0aFA/BtktLXgk1Rh5wVSKj8JXKJpmPQTFhP10kVEOZoSKnrJjNbLQZ
         nrzX72zsbWD4OXyYUti27sywRizlqzVakoWM08hfpNaRj2PVA8nZnJxwFQ9RgGl+gaUS
         S0sBTuKuzh3/dgmg7SikNjgOWLT8qi4xaLiO3Awj0B/qjXD4AhFVBTHxg7uJ1DUXRjtE
         e9aLFRvO6mDpfnaf2WgNkgenR/JI9KqSFU79hP9l/PLv2msagJTdJ6hPlqMWYluAnKi4
         OTHNCebr5cIgwwW4jWNxpPvOj+n/d06kCEziPTRBsKGtnFYmSjcEaJbZKt/zDsBpEiKt
         v/Rg==
X-Forwarded-Encrypted: i=1; AL+hErEcLkK55PNEdqrB+tMIYhfCeUTKMeTS46s4ci+RjC8DtmaroRw6hGx8Acax8t7EAfvIc0VL+Cg/MwNQ7Hw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt3EGUEJb9Jkl2G8tuo0IBbw7pGzBfdPmNo/A+KY2eRAOPujmy
	0M4AX7/McSxtFMeF11hwmvFUHfKAeOCRA2W6a5s/CWecPariZ0KK59w/Rdl6hioxTcdf+DTZHO7
	FJz8FIv7th7lyC82NzzuqpozjumiRW3twQKf2kkRHtB5qn2eIoPDFxs8GX54ai3vxXlo=
X-Gm-Gg: AZFdTZfIhufy0YbEe4SCMq4j8k+eci8trcaSMsd6XNt8KC7V9uOCMU9hbs/Eo2+y4vt
	khHnWJAFZ/V0cO0agl23iNv21xUtxG18zTrZLTDmXXttfvMdRXDy5F8s3uZypwBICzaF5/JfDGc
	bTJSouhzdCBFLFxEdxJ9VAw+HKG/9GGnabOs5DORm/jWS8QF8UDH+KkpZWDl7qIhRT39w9Q808P
	noUfAe/eQA54LMHJKtCplpsIhbN2mBui23ext0ptXnne4SNaau5x79sNc8IekjA1r5+ZaU9G0RE
	rmUM+RhF4SjpPXqSbt+B3dD+ELs2+LonRtuRmWv1MTF9Tq4rjs4lRZ86FVIQaERanG7g7gQlY6a
	ROvMRI6965VbFJcj0OPpstj2in/qcCvfNFffhSRSqPoFkJ9bOLuIQJfRG2RLMQNDQzs2WQsxCCN
	XXxBWBJw==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr88895591cf.2.1797593714814;
        Fri, 18 Dec 2026 03:35:14 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr88895101cf.2.1797593714218;
        Fri, 18 Dec 2026 03:35:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56be0a56b4sm53042266b.31.2026.12.18.03.35.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:35:13 -0800 (PST)
Message-ID: <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:35:11 +0100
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
Subject: Re: [PATCH 08/11] media: iris: boot the firmware without TrustZone
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXynZe3c8DO7mH
 ciXg4QUCxnWfbOogzkePc+AsXVmaoyb43GUmvh60IXvsydyKBeQpC6sqRfVtQtfNYSXEe+RxB8Q
 p+caDLlOWjwcFqIqpdSFZLPM3bspF4w=
X-Proofpoint-GUID: 53O4h8-eMIeVewn3VcvKI8BBOA4CxWgR
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251a73 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=mi6WePe_bRBxN2NP6ysA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/c2lYOIBUjZI
 G6UF8Je9LkHtmd8X3QgxIeYNmAdfoEDqBuatZ6UmD2rZ36st+XX12Vs7bNb0moK3d1BB4UAoxjW
 hgOcA38re0hLNCdhZedZK4T09vW3xQyxg6NInigr0K1HhlWroxtVrJKYLmH8+DVRBQ3MZ6CM/y1
 ysDNWCo7L8W95bntJsw/Sb3vLeRwmyY5Ul+bRhHQ5TKLYHQMD5wtxNGlDE/Z0COdYSRckEOEoW+
 1z5zTB4juNlq34zpRnnJLf5LeNRvgw8WudelVWBZawxFmeXY2E/mhHotMwuW0bCrwN2ZwCdZMLl
 AF99P4cfKJ2ok+CcRPtNkfMxQS0QRbA/pdYYKvzBLRcmNK+A/GfbqI9k6sjZ7ZVfPdgn3xwL4cK
 LSzx6dvHkOw+V2O8ufxHaMvu4aUhjl1kmhA1KYCwPH2+ibfLor51Uv3ruje84MU4jkbx8J9H8rn
 Ycg6O99N2wqHoeLOs6g==
X-Proofpoint-ORIG-GUID: 53O4h8-eMIeVewn3VcvKI8BBOA4CxWgR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> On Chromebooks (the SC7180 trogdor boards among them) TrustZone does not
> authenticate and start the video firmware: there is no PAS service for
> it, and the DT describes the firmware's own IOMMU stream in a
> "video-firmware" child node instead. Iris always loads the firmware
> through PAS, so on these boards the firmware never starts. The Venus
> driver handles them by loading the image itself, mapping it into an
> IOMMU domain of its own and releasing the firmware CPU from reset.

subject: without trustzone involvement, perhaps.. or without PAS
more generically speaking

Also, this one should be placed before p7 which changes the default
driver

Konrad
