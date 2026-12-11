Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956698;
	b=WwTtld1ILcha3caKWIKUKsJiGYmnkbeIGyMV86wVbfr2LMDtLJ4/BMsv77eJs8V3BqP+
	 i7Nneve80OMcsYkeg/fDlEnrf0JhENdosDIpFMgSnTekQpwO33r4ah0MMDYH69/pUsGAP
	 60JcdEAFm7hz10OfCqlwAY1RhdxJYFbkj4yf3IZTNbutPDLj2GvTuGZ60R0CIeUUoGMNz
	 3sqIz6ohSj2IW4Uae9/OPAIhbE7tkwQ4gktzOs21HcJRT+uqx62r886g/myYxXt6Qg0dn
	 QNysfw3zrPnD3FsBopLvW/dFfmE+SchPrO7/sqgeE/xi1d63ZtSWUE3dBnjGwUAfqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
	b=kCppE0CCZXvgrl4+Z6w4SjrYcnM0PppD5mBYwmQgBz0I+RdYr11Q8M7iZe1ZpBCDuljs
	 npSG0GmnZHJZY/TxqTl71SelENZ8oTbEP1wrOcFCL+L36loTZ7sCuCn7pGmUZIE2Wr205
	 zOgjtIbXiFeqHDqiCXSAqFaiBMAEsXLP7ORtQk+E689KVUynOe8zdidAJ8H5bs1ODSXoI
	 M7veibVZUJstMcDNJg8BwhjgchqK5+ul6mB0XiCtKsFIX6c2mSmmAJfPsHzhfHvvdUT/+
	 strEITVyNAtxBluoyiJG7WZiGEzMQxvuUOCbrluaJGN0dj5pgSTbF+klQPRDZ2kudNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pM+LB82r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z12VLima;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2B7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pM+LB82r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z12VLima
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAK4Yqs3228281
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=; b=pM+LB82rHtONLv41
	Ob3S6OwIgK+G1wkBRtcpFIcu+4/6FVGsr64dBkBUvgYFs2lGR2jZ+67q/RZnodW1
	XOLh/My/zRasV+4EvgogHkwu7yAuwV8XrNWJBl5tDjbnvWahbz52cXA1mdwBrJY2
	IoITEPW4m8Ll9v9v+xrM8fdXJfPTsvDlKTAP3/tYeYjxaRrIMD1b24TtV0EjkgXD
	OBN5ELWsbeZXsrZgZ9E1xJ/z6av7p3cL7XMwLwqtXh4Jq1BKeN+qXKKwlP6fw+Zm
	97hTywKDXP4O48wxJR+VCgeEINJaqkrt1XmEL2rzQ9w+yS/nQZgqixqYj9k40fGy
	hI0OPA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgb25j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:38:16 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso592803eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796956695; x=1797561495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
        b=Z12VLima7VgtcNWIxO99ZBcqp5MVhqH4VSSxEP/dUCnFZ5GarrALslK4BTuUQ7qto+
         XoCmgA5pEQEXVqMyK6075VApmU7UMTtJcQc0Tln5pwHNntgkDNamppBMdgc0pHOIy7MG
         +LfIl9IkoffH6s34LaqKJgdwUX0fJIpdQAY15XRhqdkdGKqJ13CSmC8oA/ZNDTpegfjZ
         BFvkidfHhEZmu940xWsUWOkKWLKVFxWRRUYvMllx6UAnu25kCPldPsapo38ptpPYurA/
         t9ML1bDsFHFm0RddRkh3IgCKApW+6qpLOp91i4b10x1NyLMH/gQNyYN7jdqM6pjXW9+f
         A3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956695; x=1797561495;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
        b=pnu+iBzpMXKxW1eGHOBOvmZ1W3nolAz1x6KTllNPY+Zy9gbaw+FSHTQnjYujkQf70X
         j+dkS1rlTz22ZYKwfXTyPlZSU8drK397NuTwuaHHf13JIfmpPIqQmdW8DtTaQbWeRf4b
         WcXAUoHiWHeIciT2+C2c9OpX75IxkK6o7WkpPX0S+o88kLIsf339g3KpM49+7RLX69Un
         +U0Agi0GZltchNUaTEnmDUBj1Qs/WhWCAUlgOYRKiI6af8UBCWqVXeEGkPlr5DgP2F8y
         QIy3/tIGzXv6yvetPgtMDNuzx7AOn+V3+huxqHCF5DCazLIAJuotCSpWn9jjlIvJDxQk
         +Y3w==
X-Forwarded-Encrypted: i=1; AL+hErFAtb+RbXqsGgDkhxeWpi7jSN7CItD31ZAfdGtVUPIXfp6FYBhM14KMWA5e1rjkWrOCXA1M7Ce9MBGhnUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcWM1vgpMbtdbsUiC96v0IbV0/7M/54NipZ2WMiPqsZswYmzob
	elswIouaRy+iK48dYW6u7BnpwhYDpzTORRpNhHe4+Qfn1RfOR3inLs6JIjims20Dz9UKgUu9qpu
	Q2RwzBJ2xSG/GB4EB66w0FydmLGYLnLn9t0g04CxFHDM3j1ycDNeU7gfL0k9tC0Q7Oes=
X-Gm-Gg: AZFdTZeNmjPaohgmbDLZJPbrci9dY4mV0jVPbmT+pevkIje2vWHyJ1GnENFZqDugwZ7
	2Z6ugecncer1PhcwKkCMamN7s4SWWBgxYCW4clonXaHfizCsUJUv22zGbR2uWfI9ur5a+bcPV7U
	AI5AF9auhryWMfuGHX7+WyWvqhUKZA0AInKKQGAaWC3w3gurzx46/WuNHCeyGb7KhYcVGOkgJFg
	9W8RgNTUUGZzaU6Dr5ZPpqhwnKIv3zO+mW/lRWzLXTo9Br2E+/cT11nN9ewxGbdHsblRKuT8bBx
	yIuoJou06LzmkOjW+T8+8v0672xp9XfHQrU0fK6u23ODq06ea9b8yMjKpZJgQZpMJ1cifolGxMa
	pjVApLDnNED3yXJUwPsavi5hVFWunLgwBHT2GV6vceenfTEg24p7+6UIOYWo+Pf7867aj9luSbq
	eWKEXMvc/jkizdWBGeZv6tWveHEbP+AAyOWYjbZQ==
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr1405066eec.16.1796956695177;
        Thu, 10 Dec 2026 18:38:15 -0800 (PST)
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr1405020eec.16.1796956694469;
        Thu, 10 Dec 2026 18:38:14 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm1096807eec.3.2026.12.10.18.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:38:13 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Christopher Griffin <christophergriffin05@gmail.com>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
References: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
Subject: Re: [PATCH] wifi: ath11k: read a station's TX rate under base_lock
Message-Id: <179695669368.1144685.9728704554306578866.b4-ty@b4>
Date: Thu, 10 Dec 2026 18:38:13 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX3WxNflmEXz9v
 St4wXx+yU3pzZAL7j1KQR08dJviA2g47kc23u3nY6rHyiRWfYFXLuWl2vkJG0kTenFrOTjIC2da
 mi3Oa6bksBHlJRKSVqWu4PogWvdjScAdKSP8r9KM6yuts/tapMxEfz0aLh67iPWnzwKAbpsD6z+
 zrr8On3A+6WwHNLSmwR5guBUS/meNqDWH0aLgC90AMmuFEcy9J4eBBtFKYIE1wy9kwH/A534gWY
 9j6M/vaeeb/kZFHeWkgYo9FYCGBBLMtC045tYclAp6bGeN8rhYbcJvMWZKl+eHUM2uwnnMsBMGu
 MsgYXChVaR2iQjspDjK/dH+bUsFTuWId3VG/INWGvHphWOrZIaDGL5BCZtbAPJWa4kz/955fMjr
 Wv6LridQS6V3ZWTHrNKHUJz3B9ss5fUVvRTqafBAUGfh1fNH/bYs9QyHi8SbUoYK4r5I8XqiUe0
 m8ZJllRg8WhC29NPPBw==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b6218 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-ruJuAgCEGpTjbGnoVEA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: VUqFWd5zK3wG8LqHaLrsjRrFSXN48Vws
X-Proofpoint-GUID: VUqFWd5zK3wG8LqHaLrsjRrFSXN48Vws
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX3Fey4JoWQnDa
 NA8i3kZKaLwmfGRfES02bBQeVaQt5bbr5iXewkOVA8dgDkPhlAScQMOukdoOmmce0jdSptV3hFc
 mQn4xVFDTFyY7ULcud0PhuPS9lJjkaw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110010


On Sat, 14 Nov 2026 08:34:18 -0600, Christopher Griffin wrote:
> ath11k_update_per_peer_tx_stats() and ath11k_dp_tx_update_txcompl()
> rewrite arsta->txrate under ab->base_lock: they clear it, then fill in
> its fields one by one. ath11k_mac_op_sta_statistics() copies it into the
> station info without that lock, so a station dump that runs while a TX
> status updates the rate can copy the HE flag with an nss of 0, and
> cfg80211 warns:
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: read a station's TX rate under base_lock
      commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

