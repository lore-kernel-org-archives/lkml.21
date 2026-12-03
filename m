Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309425;
	b=m4XnxMKeJFr/8tTv7jBAd7/R2/HbMTMYMgrdbi6UQcRl/VogNYmZ11+tce+AiUdg2YHf
	 N5uIIz53eo8sqLhRrDswdMlNsg0pvCmy3MLPF61GyMIP4+As3tqVMJOyrKjKxeza5I5Km
	 qpYJpezlY9NgpY49dfHAw5ZLfllLot5RTeQ2XkQQhaBlsdUvum2MAOnG4NE2J8Fz7DZuf
	 iZbSY1jvozMdti0DT3zgMNbHG8UovqCZFSIQYanZK5drvHaJ4qDJMDh0S534PCO8vLHs/
	 QUU0UYpSdQc1n10qjc5tSV6jFKWHW7DlSTZPDF4ut+HVOC/VOI7NnurhibJOPxJBmVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
	b=Vz4oZTovYgBqLFsZrcdUoSUeIBThMIJCs9K4ubWdJu4WPbCWGklmi1McPTYFlrf+GIxc
	 /KncVm8eq/0kHpOTF2/lss2xD+3isrA+t1n4p8nMYbsEY6S30rcbQBktvIo694IYH/RxL
	 W8QKiPEysqtoCu/vyA/try4OLL973EBa2Pj42gO/FX+/wv9n1YZm3PK1wIWy1Mm4ZYqM0
	 /GULEOdY6Q+c6cCOgxlcrmrOtE8I7wXI/6oEe2hG9NeUNYlAikOLMB93ZXBC5+28mMqa5
	 WAMvKgy55NkeO8ZpXiGs1x07wyKoUW4KMtCYMX587chG48f8wKuolniYhwnUjSQjJ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B99606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B99606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYRaG2460707
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7MCTlJ4gnW6mTE2vkhovlgFw
	DPnaE9yXJK6BOpICo1I=; b=ROZfC2Nvcu6ifIwQANKe7eO2q/82j1meAXeNgH3S
	6TGA2uCGjg3tNrwKBBPuUg05e50C+atgsFW1P7sYCUQNAOCQyQ/pdhKyr/7qkBiU
	dRYKiUND5MRLFWPQD2JO99U3wYpgCvkl6dOKbb4A2S7IHcZViEuFCneibNli05+g
	vMsiM8mjSn2j/0yqss6JYhXl6V7LFSbpBIOFORASk9M4i2cjdW6qqaUmAJkwjvOZ
	//EJImbNx4wUpSn/3+sV0m3OFlV07GUggqrAyLXiV5JwyohO1kY8ODp9IzKzXDVv
	i9j7yuecflO66WSIBAZzkh7depP73zFHjadXpzmGIYlybw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29ynq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:50:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2c0e6653so1464526485a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309422; x=1796914222; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=iazWbq8VPcHnnf4cmKono30rWL5grKPV6QS9RgH+jUU6tYgZ1d/0Nciv3oxqVZYvwJ
         07JAtl5SRSmBeBnlMbg+x/64xXjU+O/iOi1lpJsI+pcLT1D7syeEmqmREaE5VJrGcDn7
         kVPnblVwxQKm1mTuuqU/MddEe3ddzv5ldLOWjrz212FkT1pqhX5Jj7+81QcpdqtkK0m3
         3BlwGGuU3eLU6TEz607ol/mXZi/3/BUuX0RIPF1DoPc/ErVcGsWVyyHZjkU+sVeRj9Wq
         LKPgaWMYhx4Wml6zdlT+bb6/BjxrVM1koLX+gcuaERARszElkLfPPQG/M8Xmj/IqKw6Z
         j53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309422; x=1796914222;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=recMUVs0IeOJspdZ3oSkVoc8W3SMf0os8aI9zm62yAFyq+dpIGVaTTIDAGW44DUTAa
         1dPebSQQrDAltJJouIMyLmmPZZdlceKeMtq/6CN38HF+Ix9+P42R/R3menHHdFL9bpZp
         ErNQf5xHOH0fbcimdX1MvXf4ZCAY+CFkpsWeqP9pPpsaNGBHTfBXXtBFbps3LHHHUlzg
         kHs0ceWEOME8k9vRW1W5ZwNi0GSOpEpFnlO0UEtmfWFrzq8UAjiC5clEWtb5lbRvt0bQ
         BqVWggOEhr71yTYqLTM6WfzD6TL6tehhH0Ada1GSOxCK224+w6SAzYeA5xv5dQxh82Re
         hHyQ==
X-Forwarded-Encrypted: i=1; AL+hErGtSAS7auehSN+nc/CIMWiQ7KgKV4j3aTWvESn9cUj3d1rZFiX9E/68stOiGRXhUr05MxxT94EsEISkglA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LZSi5viRDpb6HUWUcIYa7JUf4e8jXO9YayLCrOfzrw8u0eImf
	v5MjYrUnEAmOQZaWR/M4r+vUvT9TXvyPFnh1+k44qYkjIu9DWu/8l2QG0rExqZKnvPFSbPAX+GG
	govj8/bK+jfaBtw6/OTJY6PLFeQoIh+5S77dVyr8t/kVB5Ku0FKLXOtq0nhUTtWp62n0=
X-Gm-Gg: AZFdTZf7qrzxVdA1oodImlC2hKTeCiKf3RSLTJP0zroWlW5gwhrECSK/PjA0b2Acsrl
	Vb146tBPx/br6gN5O5zIDI1uPHxpphODvW4ECJcT28UjHtD4X/CclVilVj/SWrkaa7qjGubynBN
	Qrx2gSx3/+1zZDGKR50V4Jj6x+CvksaAwaeq6LSPFEN463z+1wnY6AcWTYiMMceSR2oPDdHYyk7
	auUngVoswopnfg6WwwwpSYp8OwPfq57SOqo/7fhXCH4y+lSLQBlfqVPHZYZO4OVeOeVMbMVCuiY
	bo+eR6OjXnwTHkwFuEgeh/ByfcHguPN6Qsiqy2YV3jZKlC9XJv+55UW0wi5KVXewhv9i7P84/kc
	BKCXnf5FiRuySvCfqGDEL1xhnaaI2aYTAXOAmcoAD5evRuGDIGvdW6cHtC7ApX2I=
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327799985a.38.1796309422123;
        Thu, 03 Dec 2026 06:50:22 -0800 (PST)
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327794485a.38.1796309421505;
        Thu, 03 Dec 2026 06:50:21 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm83121765e9.13.2026.12.03.06.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:50:20 -0800 (PST)
Date: Thu, 3 Dec 2026 16:50:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 4/6] clk: qcom: add the TCSR Clock Controller for Seca
Message-ID: <k2oitcreotncfitecb5i2mt6tr7obvigu4scolrrhbpwszd5mh@xyaftnbc3mni>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX3gCbYlvek4Hj
 QqwhPMO9BV97x+OoslKn3wkFGjpqjmLwRxmIyHTjphgXU2HZYA//T7KSUg/rBoy0ruMjAI+4YSS
 lqjQrrwvEQjAsd9oFuxu2cuvTKC5/PiR7msnF7cgVoYUyJRSmMEVxfUruQ1uRro21BLz+JQXzSS
 +UgY+op6yqvuLItxm5RaMkWbfsRktjYNYPqQDkOwL/3msWgKT/HsmLQHPn6a2OGMfjG+6UZ5Shc
 4ZAb5G6zAUhJKDr/FbbcPPQCtjk2u1E9AumzCAe1F1fuHPPhUxRhzGasumFuPAJO/MzmpOxNAs4
 T3Ka0v2iQYyv0vKnKnglyCC460Whx71EPodUZ4F2IV3/pj5wA6tTagBdeMlkuNsQRI+5omqmGLm
 ftR+GXDvzrNeYl423HfbeIEvLY8KADCp7n4kgeuK5UVCiEi5041XC97qN+6uo3HLRgOW7G5rOXA
 POowXzpGmN7/fVwp6zQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX3sRZD/GT1dEd
 mP0tWPuUo5NFAuqIjDflVxP3H+tww4Tb+pIJddBUlp7aO8gL0DGX0NKfmZPU1eK2lB6ryCpqyE1
 CIAmzL6NUzE/f33QSVrrNjoW7v2rA5M=
X-Proofpoint-ORIG-GUID: q9bGSu5lNr2s65LGm8oCe5IgdqVl-B6_
X-Proofpoint-GUID: q9bGSu5lNr2s65LGm8oCe5IgdqVl-B6_
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1181af cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=3wNm4r6N62S4i1lhR1kA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-27 12:41:33, Bartosz Golaszewski wrote:
> Add the driver for the Top Control and Status Register Clock Controller
> on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
