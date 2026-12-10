Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895633;
	b=m+DFx7vYMHuz2Xk3XBWFs6/sz7elOPTWag9i8DMl0d6EXV/FU9x3i6QSEDhoRu6xqMq0
	 Tt02GTwDSIHW8O7XgmyW9QDi1s9JvgYQlKCXG0ouk6XdPX0DZicdEzjqTQnxm2hpun18r
	 expWSic81F2i/PPyciLoxEm9bQRWc1ydWBY8P7sZ7RDEFd9T6vU2Frw1xRFiUnPpqY7kp
	 xcFWxmUXwjGc3GclWG/6bI83L/vvIerHVwQLw5SlhdJJkXtywG29s+O+Bml7wNiKCgbfm
	 iW/h/gwb65ps0DNlnIIE6PM0P5ssAEx5G2nxM826tXMbak3YUzKwTcJfLzH0tOwwgRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
	b=rLqZiKaoUQRoRgu+7WAzP1RXBu9vscip7A6vTF+PBgXdiAJmecfZKW71tbk3x0Z7p9UM
	 U4qhvg5i8speZJNjS6MtPFf4L2GbUdOGFJ13o3pr36ACni00DdnyUJCRuje48jvQdYETb
	 XF5PxeOSWeaPK2HIIHFpN/CE9XexR6ooUFhYNoZXXArwlQGbkBhGU1rN8q2P7UlFrDdrx
	 PDDyf2L8bWVNCQuqppzDiQfzHBAihhLHQSf5Bn6OknwdMQZJSpyPjZqlg+XABdn5GaYmx
	 rXHaaDS0M5V1ivJMvN5kvNPF+HaZtosFoZKCXS0ktG/b3PkT7hFFs9AWnjF49tJcMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBErvU+p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQUUhGIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73D4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBErvU+p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQUUhGIS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8CCSR513623
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:40:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=; b=ZBErvU+phpkFjrxD
	OA4i17rlk/AqoVRN7g9vQXylNUxHMVvJu1P8KBtBKshsLJtbkU67f622RKCrvKPr
	O7CiuwtHxoHAMybc6vxL6pciYKDEpm9LJQpESxCBI8/hZ1V5w4a0kFxWByv0y5KP
	4eZU/X4hU2TYtOKlcw3zLw/Sy8Fe5ON9T+INaxQHOQYGi5r12zS0BHDDEn2Jjt98
	HtvLJbe5mDYGFUVWRrEfzFWBZ45NlwtQxuLYnCiePNuz5ilrllGvA9B+10RkgeS+
	erb336s7YjJ2k+DU7CA/om6X+jwtCFoTL8xt7fdLS6K/CluFl5Yfbmm5LX5+pj3B
	pJjCFw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k34vm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:40:31 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so3892511cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895631; x=1797500431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
        b=AQUUhGISLP/PqXslwQYtShTWB39SIcUJn1lF4I2V2QID9in/jqyjJ9eSaLLWXxJhfd
         9LTij/JmzUrtQ4xx3Nf5ovFitwUivA4Q7+eqh+rQ9GoASy4UvHPr1tIuhp7c0lPgEOeM
         zlZDbdMdaSTtcsdjN1ApFY8mH1osxZX2sTFFfqanmju1zaWW5R8RTUkVS1f1W2Qwacy0
         g5WPskk69psRKbqES1ibnIxwctxtg7T7NaMdDn3ZjrNBwpjRzz7Px0aKPlBqY8D93xXv
         xmtmtVzja2gw/r49cawNaQmO2acvX7CIrK+uksu6CV3mMzMkOZ4/7a/VjB8Hz87DlqnY
         Ia9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895631; x=1797500431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
        b=hHngnVN7MaKbYKZcZRiihCmwOXXg5t1g9Ow/NZ54masUsF7fVt684T2//CZpCijZDH
         9qspyNe50ZBA8U49R6yc58O3gnjLpSikHWDHoSleva4bfqcTl7FJSP1ZumrkbyrWgmgh
         MbDxRkpcdf1+285iCsUVuTnlWkvEtcdFpv++ljl3AnRN6NErDYCTV41dtYcVk/s//h/3
         uXLyEeFEDBNDJSGrrQ7vlPyz3nJD1bo3+E2kipdlxNGiV/uAc1oDfl+ivIKpi7efiQYj
         OaqJ798RUHesRiyqW2Hy3PsjhfK9jxeZ9bQ5xb6/nm12N9YHZCfHgUCK4BPXAf7i1qfs
         RKqQ==
X-Forwarded-Encrypted: i=1; AL+hErEndvA44xn3B9cPmXqs/FIKpIQ9CTCv7IJaFubsrCGMstaAeqkuBQ6yw0Ih0QwhHFpM0q7h5kC6/VJKYRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Nr+8wENtrIA1cfcT+rORs3zeXtYRp9q3hATr7EsS9wPHXqDON
	XDQnQE7OzWWcijT7RXYRzxLBV1KEf2uGh/u3xfTxRPN7cXJI+o6smom1wyBXYY35xHTtyMyjvef
	+hOMrOOKQjuK2nhFSnw80VI8aE3TdOnoJ2TpqYsk7asPek7e0Lu7p+0pQy4y59q0LJdU=
X-Gm-Gg: AZFdTZfkb+78CzpRbGtuDhjqR0beHaFQ5IOlkXtc+rQWUP84lprNgsNUo6www8pxE/N
	t7wgyaMNZCyAmqVMlzZi9V1HsKaE159zCRTSGMVpDCPRGBjTbr4zKXbFXSoOieBI5I0vMJhivz1
	OVsLnzbOF528TLtMug0pJT3TYejzAeiqUTSrnFM7FixUpmk62JnaoijZ5zvSdhLxuThB1HqSXU9
	fOsBCVxgsXFghTlkFeSBXWRnqF1I/DAFS+eWAgGIUTlYql506j7vJ9TiybO8JFKMsJKNNcMgfvr
	LWodWUrBEcSgTC0ozLzpDVwTCNLUsTPdPNR8hMEz8lJ0Mx+SJ0966WzS8h0AucgajlIH0Ypw05Y
	qFPlON211kFXOXd940gP13niBhVUslIVWPuia0MI9zqWNFdUOOLiSrB35icHalFUEVwoXcv0=
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr75513781cf.1.1796895631149;
        Thu, 10 Dec 2026 01:40:31 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr75513611cf.1.1796895630678;
        Thu, 10 Dec 2026 01:40:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d97csm171064266b.69.2026.12.10.01.40.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:40:29 -0800 (PST)
Message-ID: <baaead1e-c56e-4a4c-a393-29b0beaed4b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:40:27 +0100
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
Subject: Re: [PATCH v2 2/2] rtc: qcom: rtc-glink: Add new driver to support
 alarms on Glymur & Hamoa boards
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: TxZqrT-rDhUi6CvgIXIxScYdz61_3by3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX2P1cEdc7IIz0
 gVyvJ0sfoN8nNBRThZra/qjIt5JLhzp8NR0U0pQ0VZQgRtUrLwU06TcfNxxkOfbjwKyWwyTr1/l
 cLCZQMyTBrAt8RW3GMCCoSGTDyeUiWk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX1K3EW+pNfDd/
 8yZ8DSbQs7btN3GHT0J89qZAS9LGHqT76XZO0fMJPYDUntyWipn/bz4d0g2Ej26nwGTNPtLZALr
 o9qsAP5V/7zyw65cj/zF5ofY7u+uii96sVMb7wjgNwsm0KKWDBHD9XPCXRou8dxUuOdpeKKPZyq
 lotvgHeoQUZQUa9ZsGrNWDEOhMdWZmnOAXO62zWycB3BYUQdbvZP5cRtTVItXCTv+4Mm0RB2Elb
 rOKllqZQ4ACK8x32sM+Nr2pAP8m0Axc1kkz9CjkHF9SswwDaiuvGe5av9KMsyIuAIn8HlEalnFL
 ZVw/HsniZpzlIfpBTIrtSuxnnjtf59zs3uelmExKeHoDzgpHgUIy5rJcybm2eAXJFlHDLlwgtmr
 zk+wTRWVrt3VIXNKSYKfLOIEKgiFU/H0Yz/hX8GZiHd2rW6wPhA3IMI2vZaZlv4GUSVZRUJ/XJX
 N+JFFyZmTAa+mJ43YPg==
X-Proofpoint-ORIG-GUID: TxZqrT-rDhUi6CvgIXIxScYdz61_3by3
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a738f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=v21BGWq_LUSgqmJj3aYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Glymur & Hamoa, the SPMI based rtc-pm8xxx.c
> driver is unable to receive alarm IRQs. This happens because the SPMI IRQ
> permission for receiving the RTC alarms is routed to remote firmware that
> implements the TAD feature [1].

[...]

> +#define PMIC_GLINK_OWNER_RTC		32784
> +
> +#define RTC_GLINK_SET_TIMER_VALUE	0x63
> +#define RTC_GLINK_GET_TIMER_VALUE	0x65
> +#define RTC_GLINK_GET_REAL_TIME		0x68
> +#define RTC_GLINK_SET_REAL_TIME		0x69
> +#define RTC_GLINK_ALARM_EXPIRED		0x6A

Please use lowercase hex

[...]

> +	spin_lock_irqsave(&rtc_glink->state_lock, flags);
> +	rtc_glink->request_pending = false;
> +	rtc_glink->timed_out |= timed_out;
> +	spin_unlock_irqrestore(&rtc_glink->state_lock, flags);
> +
> +	return ret < 0 ? ret : rtc_glink->error;

This mixes linux-errno and pmic_glink-errno, I'm assuming they're not
quite the same

[...]


> +static void qcom_rtc_glink_pdr_notify(void *priv, int state)
> +{
> +	struct qcom_rtc_glink *rtc_glink = priv;
> +	unsigned long flags;
> +	bool up = (state == SERVREG_SERVICE_STATE_UP);

nit: try to keep reverse-Christmas-tree order

Konrad
