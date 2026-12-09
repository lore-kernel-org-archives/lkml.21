Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799578;
	b=vt1sDrsq6uidl0MWeCQb1kRjUFgdHVf2zmvOSDmrr9/2cGeeJFDdyoWVT/sWFgu3MH5E
	 pw4Fo0Mu9pbmkj0yvhMyAtFvFoEBN96mbMklf/+ipaEZkZzoeO/lHe6FdNP04TknDubwW
	 x0vzRDtGNN5QzaHbeAHHHmJmvXa3T1vmuLzugTUuNu7xnWRE8LP8znmdCwUGtR6rMoQCU
	 vpHtJlNiCJkjqtZH+ISMvRbj6WxB4v+tJ0qKZB9uat6vWMdsXEXHcYfOyBcLI5PupMkRi
	 WsvaJJBZb8p9oAlJLmM36D/a6PsCrER2Lb7RZLLdeS2kmVJxma7qVoRIGTxz4V21tfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
	b=U+z4CLOo/uVOZtkidpRSMswyyCxs0Sa/E1y3R9pxp1WU8DFeWhpNCyJ/4q497TJ+ZnUP
	 et935We6ucEe+6ceeYSpsl+MLv2KPiLAUm5bHvVb4yX0XrEOaP0NY4GAfUXkjEdl7X2ta
	 vdvhAhDCJeIQdCJxEpSrabZLcnAPLw610zJEZe8s970d1Y3hzEsqs4mqupl+aq5pWYufI
	 bvhUP2m5dBKRnhKvWll9elCwO0OrtMPUVK2jUcNVu6rUuSApZ2JP0/5zZQxAz4KHMAyS6
	 Py51ZKYiB7j0z+TRSJt3tnGAhacQ6dk4zuwg7s5zgmIbuXgYoGoVee+MZeGhZZwiCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ06edyp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAB4606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAB4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ06edyp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94HBUc495293
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 06:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+9fVhB51eyHI9BqN1m8f/z8
	TkS9wOGmOqDpTaISC9g=; b=ZpNFJOskouh6p3cLgSoS+PEP56ksc+ITUMh/dqBS
	sarx2dcr9hbKJLsAXDqWriQcwy2+qLtqCPACss81OHqDKASwQbXUc6Pz9iDv77lg
	GDgDquQ/ACTBMU31BoBMroJrC3FuLyfV0W5qS/PmF8VtrXUwfEbe7DF6BB5HaKDK
	tBaJXYbRpUWOMN7Glk6ZS/ptl+oUnbOYNh30+wX3W55Z1lMO0aZmu6ue2QaM3PXY
	kBdvx5T1jV7TtONmAVg5mqUK8nEAPdLx+IITUVpEVDyzdOQXKAFM25mY3q+8DbuA
	LPkh3oo9YAeUQJ+2ALPK3Z8ldaIEdESCfIl2xdq5xNIPgg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3wer-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:59:37 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so6607715ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799576; x=1797404376; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=UQ06edypTVCYeS+VwuTuztVedcllG9lLzSMAOPXdRSUcVsI9sWLM0vP+t9Ve+BBIVe
         mm94sL+AMKw7DS3LbPL3URUnuk3btdRpJQyHM4D3D+RLVqcIbqDfDScJL8eS0Z4LfSWo
         pBHfqnCxDja8941YbRxtC/rLJFXoum92y4LrKYY6QBeM9TRZVjK2PisPAugDe7RoMv8G
         5y6Uu3F+VgNXc9cDPVvzm5og8bzXJfkFl5k8NwBYOBYa24OJc5PP8Bq8Zv08P8LGIBUQ
         P8MDPp981gxwBL6Yl5kIFQbSnj/E+onxV/aYVZr8aX1Cm0jJrq8JWGufxBjYSc9JgPVd
         K5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799576; x=1797404376;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=QPj1ny6m+wJUtLHcBmSmDAe6tbfadDqy8VU33ugfryU9+0Ts3NHuAEyKwB7LUoBrgQ
         EsYScqkzZcCIJyF6nUr5T2nyx7oeyoPDkdKRHec7SA4qJorcHotaKgtL4Tcr2jvpK98n
         dIzXoOVVNbCd4F8ScOlRfLDBNipH/xmzq0e7PMMk2RLjGfYpu+3Mz8WWttmTiWcztYtc
         JjtfC1L4jX2/ApQFnnt6uN2p64p9Jtb1qbj6NCC11DAVzwNxSiNY/7vzOn956rb2FTLm
         zr2dUfco+nxQCTIVnq2FfrjNzyhT9ptlVMnW9kV2QffkbM3g8R2sabRe/YrJfvN3F/ds
         fopg==
X-Forwarded-Encrypted: i=1; AL+hErHrsSHg4PWM7eB+lfOQnbtVV6zF8g2DdfBPtL3P5dCTeafkttsRSbxy8oezVbKM+lX4CTpMa/we43Bv+yE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU07sSh8atN1VnT+QiQnX9wLeER8Cjejqu6zeBy4WOEcRxd0m7
	ApcyEKXxZL2ttr4L24ud8JNnKyCu3Lpe1VfXtZ1qz2eLWjCB6ePc0ZnkgY6gvRgdSNudvd/M7tO
	/wWH7NflN0CuXZc2qMsyYisAGi2b89VwrY0wMxaZgBaKggJy5QrhvQSKv9QisZQOqRhg=
X-Gm-Gg: AZFdTZdNNtfmnWvOEn+DBz2uHuJo6lwf8ZUhZ75ZOPkkv1+R1F8WCKTBLB3+l4TF6+N
	IE5jDgtBlEYPncxRvWT/FH1xH57paphL/Z3WtbFQUlEKifJLn8YJ4wfj6pk++IdvPYyLvSopB+3
	JygQmsgyEfOnF9LdG9ec2WqSFC1g2BpfM+PrBF6ewnjn3Cjc36IktrEfaGGCoAA5QSPCaFr4oa3
	0PEcTs3wR8PX1emtLMT46NGCOG8c7B+NFXNQuzHL7U4u4Krtpkdy//IJk7MtX8FbuX1iemsE4Ir
	Gz70+p4kA1UmEt7mDf9NAZEqWHsytjDCt2OifirtncwjcdCh+7I8Cw/M6qZboMEr/lMTLLJlT7y
	TuKf/lBTh9ZMxqYmuj2HAtqLLXk7A5gGgTJ0kMySGKHg60oboBqxAUgTlg7k57YAuZ/LMdsDCoW
	r8xC5vW/CGlBYeUQ==
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685825ad.60.1796799576497;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685725ad.60.1796799576063;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm9287265ad.23.2026.12.08.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:59:35 -0800 (PST)
Date: Wed, 9 Dec 2026 14:59:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axj8Tzw0zqHSzPX6@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
 <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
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
In-Reply-To: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: cxyLBYnD0fdvQT5Wr9QuG_ls8ey_w0eX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX4QY+2GrK6epy
 xQMJ1MQdWnnGTXjJW2M/A6JzWwWnShvqoGvK322QpF09aTFH/cXgvMEIKqvC5hPRLPdsLVB7JZk
 0JGrMuB8kv7YH//oosLV+v0eSgqIxf3qvOZqtnHN1MpChLL3sSAQTb/Vw+xIgXe9EKw5ci5eBUH
 5ACbV/P8n4ROxlW90iHFoB2EOHeKeMN11tgG8FKkumooZ0kwlTX8jAmUDlRRapC1dojsJDCrG4H
 OFqXvDkJC46INDT5YFtlEE1T27J+KcNkdqvDEH28/KcA8P31yiV/Y+2ZHQwLD+bt+PNljpFQ0mv
 Ql5CA0qQyg65JZJT3vhZpQnLqll8J8Tb9gPImihv+2fSRKpEzrkdPjghRyT0ytqKYVSwagJn9PL
 fyuTDgjTef2Eyu7f7e2BvfBRAsb614w6vFZu33T+JPbLXlQBtwdwOF7VvX3e9AL2euH53AD2xTD
 dcmB4yKfJOdqvDh2K8g==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18fc59 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=_6UmqAuYYrxgAQ3xH3IA:9 a=CjuIK1q_8ugA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: cxyLBYnD0fdvQT5Wr9QuG_ls8ey_w0eX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX5zelTYsjDK0q
 leHtwkKlevkgMqr9Por66Tlq6lcNPDE/b24lPTGnf1dM2cNRwMJb5UGydhhO7FlRzjRBfDHrSsj
 BkTuqH3DbPdH3cRfahbc5Tczw5fMeO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

On Wed, Dec 09, 2026 at 07:48:25AM +0100, Krzysztof Kozlowski wrote:
> On 09/12/2026 05:44, Taniya Das wrote:
> > Are you trying with the latest build combinations? The policy is
> > updated on the latest builds, so please give it a try.
> > 
> 
> 
> This was reported as of next, so it is latest build, unless you meant
> patches merged after that next release?

Taniya sent me a private message saying that I need to move to the latest
Meta build, and it helped. So there is firmware counterpart change
needed.

Shawn
