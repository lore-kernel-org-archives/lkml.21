Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259765;
	b=pSfPQYswOwO8hGYd+h3z8sD34qcwsJIMhvF7WR6cSaVph86ZRGKrBPkMDF+jk26fNEs6
	 cPcFsnnHYDenYRmv2sJWQQjjQ8pRY5VAwFDYjsLa28/OKQ7Mnt0FwT+w/VgrzQM2xAUN0
	 BxPHkak3KQ0TPBKjC0CMTcLYAVBQuwkR8mkebenw5LmLGCVIga6DxkzSYAkQE7SrS8KPt
	 SQN3/bueWWvM0pzw0A9cyR6PRKX6octZ7bh0rus8+v5eqGCgWwMJg56SiN0fBxb09LZns
	 ezQoeAC6eHGgYVlyhycmzl1kSJD+/Bxtdmmu8PWJ6hPpeetp3HBoLr20l9/iHRrwlGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
	b=3ZgvGRCRCfpo4ch1ja+RT8kRXdEMUyi3tq9QeSE2w8qptvR1el0mb+7rp22LRf2KWsdY
	 71qmUVmcBTF1cbVPTJaATYdcn/NB936nnUfR1g32vqsYQntZ+96KoPZdC20Zujy1A0g6o
	 dC8Vkvc/+V3YkrSkIqrLeq0cK23tAUsO4GoWpvo4m3XVSFY1O7+0ai1oA8QnhCrYvRzya
	 7lH4i78TmQ3YPH+i3hpM3yTs89GBSBf9GPh5DjkxO3qgcsh14tn0i8Oz8hhClaneZo72Z
	 nRFKMP31ZfKzgRNhkb7iNSDyrJO8wovYRqFYtK/OHfGPffYhxuTdtsM2UCwNw2s2lrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoA71lKs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBI6bDaq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C081606AA13
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C081606AA13
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoA71lKs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBI6bDaq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjt833671930
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=; b=CoA71lKsZLb45kk7
	IYuJl+xWznraCAWfrWLLv4SiwHBJDiuQQU2GY60af3z7iUvTi+9l51y3G98HEGEI
	cN3MiS+s3x68i0M/Td2pcINFt9mkw97ZGx9zAsPoZ8AwflMsZOwMyOvqQlHciVM5
	Tu+fqe2GxFULbg8ObhrG8yivuDZQJnRlev8KaYq6sNclraMgZ7ouBpvNi7ReGHhA
	rZ/7rjvgDr4/w+sHLXTLWiyXVaU+l797vWrGE2mNXbuwBpOtTp8Ot6EMHfAiM8Fz
	kdly1DorWKb+PTWWIcSxOPD43SokOIeU4aTvL2lIIn4hMUtACyXc3MmzdsyyAXJQ
	zclsWQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krtcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:24 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d6036854so7703626c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259763; x=1797864563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
        b=kBI6bDaqdbbkclPWI/oOH1G6WTc2OJiMY/P7Fg/z7aHiBAewnr2FeAqrwMUke36J+S
         CRQc9enYc0/JvPZQs+yDetkJByzhKQJSKGciXzL1MtBLJxkUzD+C5MC8L3a37C5eWjL2
         hUqUZN9eW8dJCZEFNlQl7+yMwlYOReGOfY38x0F/W8VHTeeiBt4DoxmBbyYnJL822Snr
         lT5cw0UzEMbkOUFnq876o9bbRpVxngIqHONLeZw5zueEsO4D74NOmSEsebHZYFTZoBX5
         kVRdeDYiKrqvxyUZ+AXDkK12VuN8xHQBKb3UHJO35XEAsrTv+ItzSS+hwaslC6FbpGmQ
         OGSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259763; x=1797864563;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
        b=NMdJsZeGv8RaFI7KHZDDobL2nUNyVXZzxW45sCHZoXL/SLJV1MBk1PS5zmd8mdj2nh
         GQoQw0nAHW1od3PHTl3Y55rJvgR2g+SyPZNhAJIIya02lwrLn/k8zyZp1O1+XuK9VW3y
         DFGMeiEi4S9Erd+7wxXgy0Ey4k0GJxW+nqP7wMbL97XmdZ3TnVz/SDrC1IFExwkfpqIG
         9hF9Z4r6e11PqQk/mEZ4+f5xPsKHRtc3VcodcmQpqW0HMl6Vrnk07amNtZPC461QqNPU
         Bzjk1nUIrZfaK5oFv2l5sHUjEO+8VxTnG5iXco9me/Lly95mAOP66ZVgr4La6V75TxD2
         x97g==
X-Forwarded-Encrypted: i=1; AL+hErEQI54tF9SLF/WPprBKBHrfsT5oGEdJs6gj8bqkrMvEPDLmZyI/Gmoa2NjvgVR7xXXLilNjvzbB9/1QhqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TZXt0+4voBKFN3CDsdfASqBsLv+pt2N0Rwib8z6g/stNQHkLQ
	vggOe58Va9SdIbJr0lM8Ll6p6yeJYoriFt/AgxvJZkm9f2XHCrP148IHw+8C9ZBahodKNZGSEhj
	/gwVsQsTVaxDvX6kpD3WSoY9CQO2cvJowVu9GiXLxbtb/sIzt9jUkX+aiU7jDGqvw/fQ=
X-Gm-Gg: AZFdTZdTE7pDINwqU5eW2U8ii00SDDhWCAE3wmrWq+mh6utnSG0prrXnGQsqYQ4Awwe
	ZlL7AcRutuA3mxRJNZkEfl8jNrPkUsgXleT3WGqG7JauXzQhSTY1F/zmkVj8NCrO6rSkaa328CG
	qpIGEwI5LqS+PwAaP/MSw+KgGbcUh3/oHqgOKTSQX7faHW8rjwv2XzjsUkoNfsQ+hV/7PSmbXmJ
	KALmN5d6HZI4unhd+6PtfsMU0ViRpEXwepzkelIuFw/T1XmalO6Zz63Spe3friCpc5u8/GJf+Lg
	f7uZfAIAC1HuJrQOnmrsZg+Wb4+f92Z+m091hjelF7e0to9nXvgMQrhUrZlw3B5RNqgBdDviqit
	pZrfWjV+pa2f2DktYEuRbJgrQFBonxmVAYpUWdrmgoujJMngSPMpIet6nPXq7VeujSqeZbpFi7b
	CjfL5PhQKZgv760obPvTNon2gpKzl6ZZWvSZgpfw==
X-Received: by 2002:a05:701b:4242:10b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b62536d093mr5360339c88.38.1797259763246;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
X-Received: by 2002:a05:701b:4242:10b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b62536d093mr5360299c88.38.1797259762376;
        Mon, 14 Dec 2026 06:49:22 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:20 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Hongcheng Zhang <hongcheng.zhang@oss.qualcomm.com>
In-Reply-To: <20261106020809.3580396-1-hongcheng.zhang@oss.qualcomm.com>
References: <20261106020809.3580396-1-hongcheng.zhang@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v1] wifi: ath11k: add usecase firmware entry
 for QCA2066 hw2.1
Message-Id: <179725975986.517218.16324759142945396652.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:19 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXxltxfyd0PqNS
 NvHVz8bktfH10h9+W4SYWBZzr5hawmNbJJwnDHZYK68PDiBcX+fWRUVWW/iUXDoKXCHtKqH4M7J
 ThI3Aufr4Xwo9Qo2+XyDbe5j6i/hfdUAS8fSNlU9cejiF00WPwW47WMRfoUK/HcYzNfzK2nbzee
 dWEHlZqqrzvV4F3DS31KKh6f9IGdx9yvznhlM5UgNyHqa+clNvh4RDZHfUHEIjc+9v8KnT8tOMM
 alQnT83W8QIHducHrq4Cwt6HJJ55J8lRvHtW5hnXMhjytKUPikcN75xzkY9xVNpYmWan+2jWM58
 XBPxTFo7BHr0C615mr8bFpXv50fvjKhYZ7CWK5RldhhIrRA8FRGYBPCHbW21I6xJDZb6dIxt9HK
 TY4CijLu3feye65F1M6Mu/TJGUusX4C5ICaMMYT2cN2NYoW8EbPlg/6lu/ay4l/DJWN5MUMWob8
 AeIawSXke3Mh0J4tvuQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2001f4 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=38uOJd1x8bnEsvVciosA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: tCEd3w__Bxn0BKaE8gxvr2yYkOu0xBJN
X-Proofpoint-ORIG-GUID: tCEd3w__Bxn0BKaE8gxvr2yYkOu0xBJN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX2XyiDjOxc10R
 PwkzD3BqLzTSngz1/NoAL8/BbFMshCBBJon3aTvJoAn9cwNtkBNCD4QmRBPM97SXY+KQkvCkwS6
 QLzSRIGesQlpases5Hdjc8Ugc6kRpVQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Fri, 06 Nov 2026 07:38:08 +0530, Hongcheng Zhang wrote:
> The Monaco Monza platform (QCA2066 hw2.1) requires a usecase-specific
> firmware variant located under the nfa725 subdirectory.
> 
> Add a new entry for "arduino,monza" compatible string to ensure that
> the correct usecase firmware (nfa725) is selected.
> 
> Tested-on: QCA2066 hw2.1 PCI WLAN.HSP.1.1.c6-00302-QCAHSPSWPL_V1_V2_SILICONZ_LITE-1
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: add usecase firmware entry for QCA2066 hw2.1
      commit: 1c1e3d853d313aff1326050d2939665425a046d7

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

