Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251947;
	b=rntO0ydyF7W1lef26UR9EwA3E3HDRZ4GwDiR3K7krYmrRkCnYCp61dLH271i8JhJY45M
	 fAIIuJCGPAT1t3Kkeh/GyJ3z8b+Htwe3HW/q4wB9HxKTKxzY2hW/oGyMeDpt0htpqC8MP
	 9LHbh/+cVWdLRV4c2xewBZ1yv7v9X+4Z2inyGE+5O3gjG9Dr8ltrrtM1MkcoiPOSZp5p7
	 IYcmufVWgleThr4IePsWZ1ONOsg19vfCg5SR/6EyFib/uyTwlnwksCXXI8SQnrGOn6u0V
	 A0rNiZVwr8dtkup0lwlNk7nVegsehnCME6PArknlYfQuM5xuX7FCZMx0geJJC/E7jIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
	b=UAQvyDz2DQ0ujIrzNoN35G2mEj7iMiKRUM+ZW9fwtr+XNTzY3T6LdFIcFvWGIOGlkCD9
	 9UKZIRewwu9wwVU/JH6DATfAGspfBiQS2NlN+DaC8AdZzAC4SJsYrXxnsug7YRMLMY1V5
	 JtLqGgX9FgGL2xf+43YOw+xlE83R3+ROAk3skuRArxwFZybtM8HV4fqFsB10bO6+7YCyJ
	 8UdjzNWYSIjvPcXog/ioYFKAHiViRKOZZLVdJtXimCbS5rCZ1oL4p6XcU9/1TgUGdM+Mn
	 7qFwC9dN232SB+KSwp8EP6mGK7KweWlt0iSC8sqY/wTlrKkEKLOyFjkik/QHaZCf3IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BA0606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BA0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK0v1079082
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=; b=oPji4AnO147mkVfm
	z2WqrZPCaGeKkvlcx21ZjX5rKBu0DVra/ieMtupKQc7eZqFv+hVe73Fy6S78s685
	zohwVjqOviRL+X52FNkYjccuIkpsgH3O2lzAlX4oJ2bpiPo5ZzlvPiGPuE0nt1GD
	Qa9qXapZjnI6aM0r9yw6eKvgRCD6DxQeQKO0HrJrm8IW+dMdJihJfTBKfeaZdkWI
	q/SUvkSkDojm3B51ko328A8R4ySD1zP1wpLeGH3ptWJFjknzOdxqr7mzUBH0kIVz
	6EVF8TcIAQs63EfxM7ugWfPhOn7VuSZgHblpn4QhiKKKRFDXLhp/HIQPPG4suwK0
	8FezfQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8graef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so7067261cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251945; x=1797856745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=MoKr2GDMumfBiMPoPMfBqKQfnaDQfF/nJaFjsQxdKfq+JOFE+uuOkmuxmhpDGdgBaz
         sM619LHwUCvshd1dMU2w2jmK/dQIVPRLQNDBq+QWp3DMDE+N/jzS28bd/4jeTqZA30Nw
         SX9zFN7PNwjL8Yo3W8wAAzvCw/H5UFnS8lu1dilKl3+Mj925O6vpo4TA9jF3M4DzdXen
         3jVuDCFQmw4bVrWMzb6LH4uQU/HcxIzXLhHjcSx6FSuqTGvLsTSHKdVkBbkjAE8FM1MD
         FJsEtmg9c1IicRNAxyz54fqRT5NV1AtaijT61ACWriOAqHzorZ/KIO6cGBhXxyAQ+8A7
         CFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251945; x=1797856745;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=oJHSl4xnfwaeeu6cEM+H+O0UfF9CXFUIVDWYulpnY3b6/fqSKnC3Tk5rcLkUtZeaAY
         C7bVYwkSqPI/M4xSXNQso56Pvzc42cgHjHmDSm/nzZdtv9baKjG9N7/3ETep+ImHiidm
         do0uDg7U0xK8ba5TJhJFnJksi2vX9F1bsaUTbZ+LkKP9vuztrTB4O1r3R8FWjbug4TV3
         2P/I0yzK84BvZMMsBn6h/pz7e+wzBHLn/PGjNixvye4JII/56olcZNivGXHZ7UKwe8b0
         VxHSIyH0i+TcuvfZ7ib33dWUthqREvespN1qF5jmPf/4uDHkYAI+BQH31fv5nJH+fv6k
         DskQ==
X-Forwarded-Encrypted: i=1; AL+hErHHahUiNWH1p8NqJ6yO/KNDXKndCSht+rJk6+gRvHluhnY87jhgwnWp5yGdecHCsXRUqIT9x8bmgIzTvj4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sVdmH8HMWbbqL6NGjww2bj/VRy0ZFyMb1bNDtfFRaBffd8bX9
	4G2yztzRcug8gnQ09bAGnCGLlbw5mD7JYCZdh2nL9AHrx7HWJAsYeX3U/Vku7aM1w1BA561acYP
	woPmLXmVs7WeePwUR3uyUiI63SdXfZAsYz5vPjGXDzUz8i5HUBVodp1KX5QbwlpelNPk=
X-Gm-Gg: AZFdTZdq6wwlVNKYkYtfkh19SvxyWH0j2aOyy6eqpjEshveNxxic6/4ieNXC1edUpNT
	K+302RkNJhxrZyOTM8w74fgjb7S20pufwInIF0uOPZXN4Llz/GfFbSAlo/dQaxLPlnUbuhY5naq
	WUdMCSEY6gtyyMHZoiN/UTUQpqhDjmTAdlTmIu3Ko3W/XqjzRg7vdofvjiH/Ih+AKu6VW/lIDTW
	GU17QHAHJycX1BqM2HaKSsnU90ML3zN5aZ6Jp+BcNvdP/8Nb0zEYd2ZGe+m0bg4taMvKMp6K5ms
	dGgWTs68rBGPTLawUZE89YOZJFCR9d8f2nT2Pf07Tuje1Z97ohzXE6w3f73w1BaFd7Bk1SOTg5I
	cV0uFHSCLrzPR9P4KSeEGUiUrsr2dRkEXlhX3Pj1D55ukxehHjkpwfDGV94jYql/8AOAB8Hw=
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110004231cf.5.1797251945174;
        Mon, 14 Dec 2026 04:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110003541cf.5.1797251944415;
        Mon, 14 Dec 2026 04:39:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0ff7sm1290522e87.52.2026.12.14.04.39.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:39:02 -0800 (PST)
Message-ID: <03b7a75b-1cbf-40e8-b382-027f892121b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:38:59 +0100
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
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
To: Wangao Wang <wangao.wang@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXxU31xAembbBU
 bylCoyccIuH9dERpUIPzlqUoaOXNQaKNtbgxJHFoO3B9SnOhI6LRPIGDxX2aNZ33vFe5EJl6evP
 O1q65WbXw3zyfkOxrxQau4z5IRL52lrXEWGjnGWNu04eDRjEjCpoj4Oz464ASOqMoNt6VnzZAmh
 tmhaF2YcT4xN74ieR3s7cDZnGdV82NqvctkfE5ySPqzsZGln3bYL0NxcqgigEzTVSqKUOqj1iQ1
 ZCDFfcjCuOjYsu6/pXYtZnR2ceJDSfHGpy6deDp8qB83wRLuiBCqQa6TOcs2/2o6NO721N6ooh7
 4LfCNwXst+kLz7BdwvSKj9ekO9/VLI6tjXbp2ZnYIt53nxxdRVOMqkZp0OZo2D3hoL4PTbB/kc7
 CRu6YcChOZ4yn47p474SpWvfy+yPEPKsUEHVqLaXLOsiTYtoy0e/TGvyyrS8FvbSd1CqJv9Ci9l
 91fIcE1SigN2y/nGs3w==
X-Proofpoint-GUID: K2TzAt8CKk8gDI4aBvQL-IWuDys92bCL
X-Proofpoint-ORIG-GUID: K2TzAt8CKk8gDI4aBvQL-IWuDys92bCL
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe36a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=v_uuIaN51K7Rpv-7mJcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX8+RFKli3Dm77
 pJOiwerrjMHuo3vJEqzWq+46l3/TxwwhtTuJ43PaRBuYZzsj5RWuwRstgpErmNfL1GUaUcJ+DJh
 ftcK6/paCRLlY4399uz7hgMsD9H8GmQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 11/19/26 6:13 AM, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> ---

Please resubmit this once the iommu/subnode blockers are out of
the way

Konrad
