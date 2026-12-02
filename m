Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201054;
	b=EmXMGy2tuXFxGp72MQIKPHYdB3nUdfE+t7pSjGu3o9EC9pX59ejcgypiBjN+8yXEcR+q
	 9NukkghXa3AJOWt9KIyr096UxAe1zoPnDLzMeGh6G8LPTCZ05I+JfTTNOivVet0v75aIG
	 rMhDJMq6V56ZMb7M3q311wHkNe1QYREZk5+mokcvd9KcTJmYmwB1crgNA8X5bpKiPQHtx
	 Iy9vNClRgK370+mVtKKwMrDqie2Npe8p/+wx6sn6rGVP+4A9UUIC000w5Aar0IXc9U4l7
	 ozPtCyW+ALArDSDsbenEAGIxBnQlFn5ho4gkw7cZqIr6PY9mdL2zHlRKywRbBz/NOeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
	b=b83rSVHPhF4ePa9WQUr3JzbbDhnmhb/lafRWPEa/8R4gTRw2cFoSFypoolvFpIVh2O8C
	 fdgqiX4TwRD82tcXjKnROqpfYsVq5fi+yt1WA69NEMKpqusS4RzbmDdzp8S2wLgEUwz67
	 xqLjsMZNygTSbReFqwImF+aKHxPib8VtZEmMK15R2sg8Mrs2L/DkLSJA797Q5FtLrcW6Y
	 CLYx9e0017yOwJMtrWZ5nM9hCMGwDBcAS5kFhNXtordyT1CPR/ObKGzmNfZ/hbPnrJh1W
	 XHN7Y9T1amfG4ozeulEpwFQnYZOonDrJCJEboDdbDNtzY+jv4xea7HQVp1fYP71BQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdTC1OnX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMjt2sLt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B7E606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B7E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdTC1OnX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMjt2sLt
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pKAv3193141
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=; b=SdTC1OnXn3Mi14DK
	SPM4VZBqutdjUzN41NwW/JDs8ktAcpY0StFA2xedoOqMfg6tmYdDNhcZyKC0x8kX
	/5p18d8xbNTgWd7yNH0G+dFNJ6d6vkUB3m2GS6Tgjlu87XdkkBOW7ireskjkuB8W
	R1jm4X4EXZ+Nn6Muwz0TvL1B+c0ushAwKfXVeokXK9/EwMcBuM4TyohowyezD33f
	/vJawBVIuhJBkbR5gjnLJmOgODitTv1+jrd927D6cAwFZ4fQBqZY4AQwPolTzE5T
	RKCBlXnID69d0DSUS5ZAjXTw15OW3Z12j7+PS8mdJOJaTY5GLBuVhustt+ZMvBMG
	JTY+XA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92nn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:44:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so2120532685a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201051; x=1796805851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
        b=WMjt2sLtd5EmIPeGcbodai9d32VWrBo75tiFmoor3wn/SKeRw8xbU8qNRAOKxOzPTI
         AafYr1+S4YFwqoGCJSIii9vWen3lBx9vaU9RnIedHs/vV+z2+Omf1icyulDbnmtKIjyf
         +yzT6zAhBT1qTmQeTeAwUhAL9yHNPvQMrzQZCz9aNcNk79fP5vHomCi/or8z8EMWoV7s
         4kKlKilgYvU9yjpeoxJkFIDXhQm+HjLj54PpuCIMvT2uSTQDf9ECQ8nhugBh3Pr4dFcM
         KRqZeCHZkpu6V8PMfu4BSzT3FWPUwghFPlAUeYpk58mxv+Pvn7OdUSQaBb/G3dL/BRvg
         WcoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201051; x=1796805851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
        b=RhW+sLSLJ+7eqlpcKEHKlLfazp78MSOCAukFP3/B+vFiGLL+C/BL49EaRkyXXFcFnm
         OGsmunpA0Udwx6JQZgei+Sk5xV9dyd6VhEvpFwd5PKNud6Rhh+by49dcCC28iKuw25xR
         M0i907STYImFcyaAB4J9jipj47W+tffUGQW6KxAPavG8oCxRRyYvFntLaYA3h2VzlXR6
         27JF3HvRaVwZ030bGk/x3/FafTkQ/dEPuC8E0ZIt+5hRF2xw3r7LbXxGuCDG7KORMX9k
         X6e/2TQMtJ+6jjeMBy5VSYwqdlco3jf8Xh36iX2Hz9MDnMgtvvJL8L0RCa0tOIv5qIJc
         Pgiw==
X-Forwarded-Encrypted: i=1; AL+hErFqSWogB8oiupRlhFA8or9ITIHGgEQXKOmwd9qWxiRQ9kbTP4M43kZRF59PjzojCpg3rG4p4+Y5YLiJKmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZHSehoJFCrbxCVkPkqfffJRO/JkFkEOY/U6ZpydMrbeOhDgeh
	otQVFuYXCTr4DdSpBkagm2qrUdP+wUIVc/XYn3yP8eLLferz3ihRmv6KvqVBs9R/GKpkZjfpcqs
	SvZksTqSakRGzYKUlGDhwTAEQQ8nfA2gnRY4jkCTkoFiR5t5QagT9Zl9tobVyeTGGHQ4=
X-Gm-Gg: AZFdTZeRG7mO+sQd4dQy6BL1eCBEBqVVhZvfhCRybBFrQgfPj2hSKOY7qlGlKRhQqoU
	O8JHs0ZB1sQbHvpvgLhhGJ/P6TorYhfoXEUZeH2THvfTDm3b0BCC6vSVQM7s5cnAjFPHs+8pCvI
	aal8uw9GeXYSOmFTffZCVn/+v3uzpDrrkpoOfco0J24YTsEqLgAPuqXzhGrVQbr5bsgJFG3d3F1
	1p95TZGp6qIry4Vz9UT28UY9+cdPt2ikoFc+L8nGPSVHoxhd8bFxtOeSigAGgu9adUT2qBmpibN
	RIzYL44QTFGsjcrLWaVLmtbZS8nUuSSFO9k5iB4DnU7jUV7poqOqLDBVglLqdlOD5/UnPC1SvHV
	+/XMAxjmFzgDpNcuF4IARTHNXzhigMAoHqdrCTkNB5bjHxpPlNoNt+aS0X1iIv2wP+CWzwpZOxs
	QTACOinhnyj31IDtK3oF/svsTEQ1QmXrfB47f7DA9ugSSes3ZOR0eukjpVXOurzw==
X-Received: by 2002:a05:620a:6487:b0:949:9a8c:7052 with SMTP id af79cd13be357-949bab1577cmr6362722685a.70.1796201051400;
        Wed, 02 Dec 2026 00:44:11 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:9a8c:7052 with SMTP id af79cd13be357-949bab1577cmr6362720385a.70.1796201050991;
        Wed, 02 Dec 2026 00:44:10 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1702283465e9.14.2026.12.02.00.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:44:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Wed,  2 Dec 2026 09:44:08 +0100
Message-ID: <179620104642.5811.13679014746531220694.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201024151.872725-1-rongh7426@gmail.com>
References: <20261201024151.872725-1-rongh7426@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXxxz1TzOy4AJm
 oA/zwKHsXnP1jQ6AxT7x8V4496abPSUcpUlFTBOaclYfhbQa+BdqeEFRtc2VFhJ9DtB6DfzuShd
 2WgoUsZAlKRC/gSk6dvcq421EKmCAa4etZk5WU1dTMHpBi7xOvF0qIGJzDBHqpv87QnSp80vxD6
 Ctfq0wXkpwXcnmJIWsUZQxJwjMsR8eZkh3KyyY9MVm3ztOd6UHWb3BExo9iauNMIqY1oyIkePq4
 P2krRmuxq88NAZGE3uVeQIRFByGujiNIeN2CZ06CWo532auu8fbveEgC3DJr/j6TzNz+lsVAWfA
 HibRbtOYPWRFrFVyJDBAADNo2HnEUoy5+RlnP+trFLzWTb+GUXqK23GC1thWWFy7oRuEoOOAQxz
 vR3AKuYxxbs0svJKjUb78cZTlqNdo+BPwgvroMnGysFD8MlhicU95YZyp6p8zGh2Cwl5Hm+Zsj4
 YukVVpVTjMSPjhyw6hA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fda5d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=qhrrS3U9tUgfuVyvZU8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX+tPBy+03eqVl
 2NJ1+owY+05kRqTMpY5H1SioPk8+pSCBdmyKaBFrr2S/Weesxx6moIn7W5T2Rls3RU77NRgMUsy
 gNPMfH/kD+hV2zmC/1+rXpKOea+/e/s=
X-Proofpoint-ORIG-GUID: IXm9VE7tNvyCRJNHL4chs8qEY_RMdB1D
X-Proofpoint-GUID: IXm9VE7tNvyCRJNHL4chs8qEY_RMdB1D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020034


On Tue, 01 Dec 2026 10:41:51 +0800, Lin Tzu Yang wrote:
> The key attribute of a lookup entry is a configfs simple attribute, so
> its store callback accepts up to 4095 bytes and keeps them in
> entry->key. The show callback then prints it with
> 
> 	sprintf(page, "%s\n", entry->key ?: "");
> 
> With a 4095-byte key this writes 4095 characters, the newline and the
> terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
> KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
> attribute is read back.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: fix one-byte overflow in lookup entry key show
      https://git.kernel.org/brgl/c/b300b1532925ead6b1faed7f952c738dec2b9f68

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
