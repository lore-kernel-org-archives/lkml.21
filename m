Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898730;
	b=E9e9PC7cZ/i/vSdt585Z88QQGEuO2x3ete31hk5Zj1DrUaAirPAuq+8n3pnOEioJt0vj
	 ly7IsMOnThFq41iJm1XM+l5JB+zedsnmPd/HEPSyFyeUHHq+GpNv5anoXB3mUREqKJAdG
	 XWy6QYtukVo0AUBjXV9KIVVIjmoV0KALkkAiMnewYnCg5V1Pr3L9e5eiyN47w9wfgAkTv
	 uxt0hUw18IYq13RGkW9mNMMWI65lVTzUAZ5iJplLo/TgYqSg4Lt6D2FSfvkjwwmjYo3C5
	 O3sHgRgUNlXiXpeAi0iLqw0k369sje8C6r3Bthl+9oEKPnSa+iV2RoHL6ag3Fdzm+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
	b=kgSUUztGm5VX9JPdYBWGI5nWqiLfb45CoB9DuC6jDp5PX0hJ81hg4HYrxj4/Lq5gCXPd
	 fI0IXDVScM3DozJzWizvAZ/S+4aAcebujgmlfnY97WDEM9JXRi7NJslWpGqBOaI0O1kbg
	 mHzZ1uECCn6BOapa7qatjCfEg8QIL5Rr0Zth0bVTMoF7E4f40L1NSkKe71U8tPCj7J+xJ
	 u3v/fIZuD46poTjKV/diB46NELA0LS1GS5RmAUaSuvRoGd7FFpoHsPyVTAvmYgv3Kxqqs
	 fSmpp7Dvh+U3yPZg6XWuBIWCa9O6Q/wWB7StTYnX9oiE4eTUJ41OtUnDidiMOCPh/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsVZ3E0D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnuzuByN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3A3606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F3A3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsVZ3E0D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnuzuByN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SHsM3900732
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=; b=FsVZ3E0DLjilbb2M
	4dvTXADUVA/V5ZALucIoNSVb9R3SCutm7oqN20IfP1tnEJK3zQ2iIlyKV4fVG9sE
	xqWeFrCMkzgG2amEX0GKYuhB0JunhNUv/IdgcdAlWjH3LYiV/8XsWv3VCLivmbCu
	31sIRQmZRh7v8XwREOuf3rpXASaFU6+6nBxUxXHhVSovwITs0bkmbEuqLPcm09e4
	sNZNq9IgJVb07KUE/CFrHw3PSHSwvuYtXm2me1yGScoDIK0ixYrYIklRX+G83RZ/
	KIiByhGNe0QaayLkr7xueFQxlNyrEEx0P+YIcNTsZ7zkPaCVa1W/3HT3UiY1kQIk
	7JM6qQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgpmn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:32:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so18446065ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898727; x=1797503527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
        b=KnuzuByNyUT4GnhBFR5UcIf4Gwllu1xvrjcCx28FHRVlCV7XMGIwJ5Bz0jegi3SnBG
         f+mzFJrz8y1ZBMYxOvFkKLzhcD16IPSP39JQetOgztB0PIOHSin1mPogsxO7SOz3dYsx
         Cu94VlmIc6Gr/M+7eyFdaTXUOgVMIXNHE7GYbCy1YBjhQ9tYnl2b+vRYS8ak6u02jR0O
         GHckZRHKof0JYbf/RCL2luzKPnaVrfsmk5vQgOZ6Vv4nhPVLEYl2wVLdg512v7Bql/oV
         p6Rnsa5qHInOWe6mNW3rIKirnCljervglNdOOUeLVIH9VxM7x0jdzMuzqcuIRzAsgeSF
         5dDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898727; x=1797503527;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
        b=w2cP4PNdqveu94AVVj0c7ufBENJwLC42Mmo3pZwyOzbonbrVJGZeZP93IDLVjUf65w
         yipQk8pMh0Yp+7a6WGLFN7Zm0nYdAXyT5UDkfKVFmVo6KO5Fc2MN0vOrRIcOOc+s9AGS
         /1OfVcJhf7eAXxPW0/fQ4+9WNUrzwuu8p27D6wDeG8FxwBfiFdgLInbE4eIkSkmakaHX
         RQkYV2YzGyjfZ+OUNMKYBpZ1t3W6YXIoaopPFThrksBcHmMX0czWFP9EcnAtNb+Z68QP
         /K9hVN0+Rz+hI8sodSufIl9hnpTsKYRgoDRF0yHZ/OdfRVK7e4705/eeXmKQWitkYwn4
         XKBw==
X-Forwarded-Encrypted: i=1; AL+hErHAeGMwm4VyRpDGAY9d3pDLIOWHA+Pv2rdFzNWHWCejiIwLyBVkMvIInX5VgKgA4yAp3TgeefwfokOOrPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3M1WFXqB/bCGi84qdUCehCz+G9dk94mo5BuyMmmoZcl2Co7hI
	4vI7vU29plFwOvD/GllL3zjk9e9cEidW6hXYUleiFEQUY3bAR1095A8tzRqLGwcd3i28uWmm+ZU
	LkHuXVfL14iPKmISe5FWn8sBxn6LXWBOvAcYZ8bHp+c3kZa5ywMuRsLcVci7ao52wMJE=
X-Gm-Gg: AZFdTZf2tng8dpWGI0j4uiszF1H2EyIQ//QWr0Btk0zsKLfwk33Q7E1PtcWpQAK+Hta
	AhuSihqNh1mr7Fku5jXSUXUO0nN4/Rszh/tUdTRMgm3dXSFRBsQSed68YNaP02UJTuKKwcSeyL6
	kgvXMUF62CuxhvoUOlTpf1B+Fu9xcmZKQ46aWRL5yMOQ4urQBULS5iXSkNEnv9SSW2ZepaVRU9k
	UHz5TaLsNDKubWq1538nq3e3dB4zNVEG5huAgiM62hFVp+w4mQPC46LGhk2lgX2CXunXKNcaKsh
	YK3kOw5IyplyaOnXa07nNqZmHt3QSKvPTKUlkDgd79nso3qItMgP9a9C499yS9O6W9W1Z8jLnjX
	U1WPA5xlvfna4u1GshTYT4wFwb50nX5IKALk99OKUi7nsBMqIaCBJaPltdiaFtXsbkKOzmi+va1
	Tj
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr56941615ad.31.1796898727554;
        Thu, 10 Dec 2026 02:32:07 -0800 (PST)
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr56941335ad.31.1796898727053;
        Thu, 10 Dec 2026 02:32:07 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm36925525ad.53.2026.12.10.02.32.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:32:06 -0800 (PST)
Message-ID: <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:32:00 +0800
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
 <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: BJY3cPY6in9LvtEi0rZi3EOuVdb2uIjY
X-Proofpoint-ORIG-GUID: BJY3cPY6in9LvtEi0rZi3EOuVdb2uIjY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfXxHSoGcydRbCk
 oELI5EzH5YSIqnxCxT5aI6Ni18cBDlonqFGYmKzoCukvEmwh6bfOWll/n7cE8QWFqio+U/n5Fef
 5GX8sfx+UsaI+b86pIBH2Vq3rKv109Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX6RFmhTKJ3K0J
 RgRDL9eU6UClzPNwDCa9AhWxV4+KRv2iVDWu8yRPOrIERMGTx3MIMTdv3RMJkgRslko3LblF4K8
 DZKaK+EaMJcDEfgHLgJAAA0WrlnfxLo8/WpSzs0jN2jBb/uGsY+ctyjEyXdOfBvHcmapFcm+1qd
 Kq2iTd8nDQaooYIaDggzAwRa9QB1QvL/8BOlgvim3sO/cz6nRr54vzUFWcPMIxylI0Jc0XQTlSF
 pdUJq5W0m9GUfDsHH7qKMp6FpDVBiO8NkQhUjiGe/uB2FJO8NL9i13dZTu1sWCuLXj28d2GuNWp
 aFbiG+eLbn7C00hAioqt/YtozZij/VD4aUrcllKJio0W2XeF7X1H3vWbiHOIa8Tu34RnkRRPbyn
 aO5xBFuV734pgOzlyVLlHonIrLwDcwhvYOvXOxrc2c2urvtglspevFAtc7u4sjb7QtRiWQQwKdt
 bB52Uk5ngeURV0jhvfg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a7fa8 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=-QaCX00PdDTNXrwGeXoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100041



On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>> +					u8 peripheral_id, u8 alert_id,
>> +					const void *payload)
>> +{
>> +	dev_dbg(gio->dev,
>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>> +
>> +	return false;
>> +}
> If this isn't going to be more useful, we can just move this print to
> the caller of >handle_alert()

At this point, it has only added a debug print. The IRQ handlers in each
consumer driver are expected to handle the alerts respectively. I wasn’t
sure whether any alert messages would need preprocessing before dispatch
them in future, so I added this default handler, which returns false by
default, to add the debug prints and allow to dispatch the alerts
through the IRQ system.

I expect I can keep it if there are no strong concerns.

Thanks
Fenglin
