Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880646;
	b=rOCcQenNtPqh4EXjjXUJAXrVH/dhOKzgXAGhQBi0e7B4pPljuTF7UaGgdI89xKDRgmUe
	 TYO3D2T3Tck0DB9S1fvmvmyzSMplsyb2BtEMy1pZkjM3cqBTKejoLnCuLCyXCrLa3agd9
	 GaxZQxqt+yF5PN5nq1nyqwJLDrHHlrbbKm36Mpj8RK33wDZeGgsk/2v1MSRLaRjAurIAP
	 AigVhmi/Ex5e+I60a8AkYwYJV8wyhinPjP5ojsDpSh+BuZr+c/agsq7sU4veeIPGlqEFW
	 yW99SxUM4LUf6OwiUPVqQcZwUGMogaRuSJ5dPkgfQQVvP1513QJfW9FmtfB4YukaRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
	b=SFhBSvsvzsxvUSdUTISMU/hzAQfiBfE0oDwMx9uSj2COtVcNry04yrEb2bh0q4moPK6/
	 XS95hAxM+wTy0DfUQd60G1M0sks9Dz9xUaVeH8+XCz6jcmgqN1max/6eRcxPo6mu3CYUN
	 jx7qrfLevWIrrO3XAP9aPSFwUK/lkAD3OzuurRIiBjqvL7WApHVI2npH9QfJiGayc6B0c
	 xNcH5u1591KynaDX+7dTqUlfnHLIikUZEq/kUWsFKxiJGqD+61rKEwKNPRHvRnb10jCZM
	 kZm/zyKjA2BLjsDb3Vv2UVITcUXXC7OkTqnQCkkM8ph1cm18lzuRVQ3vG8q3zlwb3Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYaTJhrc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQf73OkW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45208606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45208606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYaTJhrc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQf73OkW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5EBTQ1137032
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=; b=RYaTJhrcX9fGq6Ra
	qWNAP4v/QgQJGZZAQ7oQIzL6V+zHOTna4//2u62vZIEzedlkGOouIHfd8zFUbSmZ
	pevO5gq3G9sy2N6TlGR1BRxRpkb1zzBIdsUTOhDzQkdtJc1WaAJKofIdYHHJxc8w
	qYwfvjRJspZ+UVeCtgh2GGGJdvw25scPdXzMawnfZbDY4sQkXrl6B/cUb05ZPIgZ
	Pb9WA3XoYAWeoovV5fkfqWt7HcD3SiFPsYkxj75G+snx2RCq8KeJf7gQesVeEUo+
	EstVM8RACf5zIQy2xt4LXl3C5tdoXEKksKZTGYGFUbn3gQndjl1z1jDClkKA1h8c
	CDb/Iw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrbaqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:30:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso3743135ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880645; x=1797485445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
        b=OQf73OkWv48OkV9AnGust3kRasGu0D/a7s8oU661dTRcOE1b5iGn3b5hs/2xGxfjFY
         ovsdwDaLkJXJJ6ynhGvjxM7VbSERneiyyrPEgPHHxFEAA1JThpDU7cN48PgheJVW/nKV
         aQ48SwOQglhspI1E/uGPm5Mam6j2xNGO3W7kbds5cep7266/jf0xsJOuEk5BWhEgE0JV
         ORbDKlwR/UzEAJdUwqPy78BRJUxskE3uqPMovlHOi2AJb0jFsPL7gQEj92XQIfE4Ohv0
         VjOhWR/WmFbir/mc+S7YlF/X+DihggqDeDrk6ZvcjfhRbOHDqW9PyYMLXS3vYrEgNaq6
         0H/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880645; x=1797485445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
        b=1J6W/VEudZ0MYuh06lxdCdliau0ZltusWd/mud0ylhVsZkM1s1zEd+GXvm7+SCvLrf
         /7JdmO9l7OykNr70gjdu3db+l5GZjxRBR7g9+U6MrBpXvK0NoKc6PnGEEf77nPlYuosD
         bnUGw5JNv3yhbov8mLShcyAqC+2OYZKJ68KzfhoFODAW9+IqtXVxwz4b8LOyi00UVmA2
         I/l3Vu9xgleY9y0LpcPCOT5D/hsHOeHEq7B4xkOfLjTh+8fRRt8TIuWygt18Wb3U7POq
         c4WuQjJDYmqcaoLqfPkSASC9KT5bKVc9cAahuJmrrJYvXQybFEcF2ESAE1H1WIK3a5Qg
         sYgA==
X-Forwarded-Encrypted: i=1; AL+hErEp8+qJRYgqxz1C7jx+8wAlI9E8pe9By2eCDxVWqD2TxUKr7/U6PdSlVlyI2OeIQn1Sz6SOC24TdiQIXGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4b8nhhg/aLAa7M1Bughjcly09uZdfTDgHSgjvMvPG6rJ5kZy7
	QIMucJM8wenaWduN1ZJLoM97iPD5QFoolWpnB633Tx0ORx4T5tOGR4EGCrKTOxREUTS9n7bvXWP
	HElzNB74SoVDeOoVKYxkvanfUPKpvycHT+OuCb1F3frThAi7mmoq6jEE9mEWNFUlCXnA=
X-Gm-Gg: AZFdTZfKA06d1zDkjtoTs7Hm4C00hEvXAyv8FDgpGqL+zqYV93b8g5XwVkt4+TYdPS4
	Pb+AF7j9OaeZKAWne6UsaA+Q55juSPCsJltmsAcYQ9LSY8/AFv2u591bTa3oqPw00JI4KyLgQcK
	qe6u+S/04eU1eXPK6URmSMb9IhgNFmAcrzADGpVsGLa1XbMDfWS9E5YHZUY2ifH8ZIenuT/Im0T
	cA/TyJuhrjJUliHmolSnKtSTieyJqIwyxH6o/O9MLPN8jnlLdrAsXT1ujIhH/aTOniCka9x2rtW
	JZgvgoB+Qoh2CgCp4fK+3B7UcdK/guUl4FEuQAVxW0RldEeamWQJ3QdPrzUk14/28JQghTACp/d
	tZgzS0x/qPt1lvnqZr27d9AC0tpzu0+uomGYdYgeBQovCZc+driZOIAD7N07Xvjh32t+tFQsje6
	7TLNE+gwxpq7lgig==
X-Received: by 2002:a17:902:e542:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f42c3f98e7mr54073875ad.10.1796880644887;
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
X-Received: by 2002:a17:902:e542:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f42c3f98e7mr54073655ad.10.1796880644422;
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4683eb31esm1092365ad.65.2026.12.09.21.30.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
Message-ID: <c9cb6609-0064-4b6b-b559-838c7c8ea3c8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:00:40 +0530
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: Release DTB firmware after
 loading it
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>
 <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: iRm3W67ky6-iOxoI7JvIcE2q2173vLDz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX0Fb/EPF44iD0
 Jwy2sT4+i4vIDL+8pIQhhv8os7xVvSEq88J9V14CXFuMXo1zwo+VHy4tH/8c7utBKHwQPxClOqw
 QMFP2lg+WPhxi3wSc69lWxo3oNDmBVs=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a3905 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mylT7Q10B8vYTgYzvqIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: iRm3W67ky6-iOxoI7JvIcE2q2173vLDz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX14CJlHXdQySk
 TEOAHwndcsg4uXSRndEun9kNDNXD7/zYKio+NlPHGC86WKuru+4VFYtxKCh9Nh3cljSxm5Ui7Nu
 tvt4BLcJgLqrwgxI8dAmsarV5CFKhUJ+6UIe/hhliJ+ikYQT6To81ppg3Xvyyz3zdq/zuaZP1l5
 VSuvWUthTiAze7DaqSGnZE3Mg1qSlrViK16bzBr30W8aIhQ4fU56+cfXCbBqyKwIDJDUO9J13cK
 PXTfJxzZEDQhHXdH+rEw7seGyyP0wufQKAiK7ZE7I9PxnD4nAPeTw1rX4EHhQB9CQRj3jkQaMnG
 Uqm75G7PLb3F1nTIFa5iNs59eiej2XFkNEgjFI78Cpe0ZlZF6BYGYBWy0xImXFrdE6gauqUmWro
 K0lpwmkG2KlSWgsYPb5u0A4qdOqAz4ACWk1mwlLKm+xM64f6oeHpZ+EP4C130++OjL07apguEfN
 8jtPw1CnzmVhwiCOm2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021

On 12/3/2026 8:20 PM, Qianhui Xu wrote:
> Hi Gopikrishna,
> We sent the same change on 2026-10-27 as "remoteproc: qcom_q6v5_pas:
> release DTB firmware"
> (<20261027132944.242550-1-xiaqinghuan@mail.ustc.edu.cn>).
> Our version releases through a local variable and drops the
> pas->dtb_firmware member, so the pointer cannot be used after the image is
> in the carveout; yours keeps the member and sets it to NULL. Behaviour on
> this path is the same.
> 
> I would prefer to keep the earlier one, since it removes the member rather
> than leaving a NULL-valued one behind. If you think your form should win,
> please say so and I will withdraw ours.
> Regards, Qianhui
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me.

https://lore.kernel.org/lkml/20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com/

Thanks,
Gopikrishna

