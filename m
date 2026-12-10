Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900450;
	b=lgbha913sEeArS/4qZGY04d78nYBPDFyIHwTquHjoED+G1B5K9/n2dZOJA4nsSmiAg8J
	 +nmumsJ4PP07UaA879fIU7+1oSovvwGEh30VHJs5Tv8BjvGMzI9tRoDEzLHFp25C8iMOC
	 zJsjOqi1xk/n6Lp/5gxODfBeEUisZAoEs6PFTpP+N+vuGo7CfWi5fvAX/f9sOJWYjoTbR
	 NJcqVua7HZIxB/yIaiL/uSY+rU9Vtb/+sWoyFy5b0YOO1+A8uaLLX7SWL2yyFQkk4DyoF
	 Y5vlGZZqnf/Zwbn+mkLRz4Bc73NxVqoai+RQDlwZNeOSHDxEgS/HE+MJo/oRiAxJvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pxcyp/MugJd+FdbbXJ+HnwjDDpLGqnMHKuCA8rmKkvw=;
	b=cxuRIzTC5Jj0uETBU3+VOYpW/iX+vlK9MIlDejGafLFNrUb7kHUc6GcUaoNVs3EVGtIG
	 o2Ey6i7R5aVp/mL80Zry3e7ve4lcAO/WP9Is9ymqrXQ7+O5o4m/Ymv+HBDBKPILDmSC9A
	 VK2eUFKlhVzSqfIAWwZBvsH1427k+8IgFO9xkU21sSyyDWMO+e7aO6eLTvy+XWnybSwe2
	 77oEew3eICIRCF5r4uap0hkgRVj1BiXtPRsDOAoxpjBDReM7DL5sq6VOCPXOXvHB6oMY5
	 2M/g61l5iF7/2XJ9dlYoOjLErEetMXD0SDVsCRdMruU+Oeheuq1xCHVN4p09kVT+agQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="J4V/vnx5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtQTzpHm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE77A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE77A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J4V/vnx5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtQTzpHm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8wDd2008777
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pxcyp/MugJd+FdbbXJ+HnwjD
	DpLGqnMHKuCA8rmKkvw=; b=J4V/vnx5oC1EXuxc9mw7/WUVTZ82VVZtJePd4zX/
	AQgb4p85oRk20UAnEaD9kCUU4nr66kR2hWrQn0+k3BlzNb5herqXihyDhlrzLsLO
	xCQJ13uouZsDBJrBx+OSpSvGc9YHMLr0fyKOMHDqwOg+6KgKVPCtQNBUxjTmo/i/
	8qeKnf3quEw6Wx2YpZH8p/SnOJb/Q8ZNT0dvDNzyQk8zvlFMh4jKhaAd4UZi/9jC
	NWCeDyFphCmRhsXZoCcaKmphe2djgJx2XGD7KGxFnRCDxnjcJw854K96kSGc5x0p
	CpGRvkKfHi4cbgipXTiOPZkqg6neWHZmwKIAveifRPuiYQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg0380d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:00:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e521df962so5932151cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900446; x=1797505246; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxcyp/MugJd+FdbbXJ+HnwjDDpLGqnMHKuCA8rmKkvw=;
        b=jtQTzpHmTthapENcfS1SfHpv8DSLiP6XZ6V4+UB/E8vFjYIubuOX+OsQb1Qe8oIqwa
         p3pl5ROHmtDoaWb1A6YyGTH2IsrC8FqeexkQ6rBi96xrsE7Doy3MrTxnUj/jvTs21XbE
         RDkaZoK1P9g0oOG2VgkXxShzWmjyrxuHf/q1gnZhdkVOH7LZYQ9dBQvmLU7VRZ9414lQ
         h/7dm0chA5UvJMI0uT05WtoRQLiU1eFAS5l39SZa4orijve1WzcJYFffj3q3aK9Es8HC
         bclfYdh+lgiqBKz3jXSmtRr+HZdzMhEmKxx3ZoACX18ENUn8HIGz2ovtJcNWyMYWZyVU
         bp1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900446; x=1797505246;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxcyp/MugJd+FdbbXJ+HnwjDDpLGqnMHKuCA8rmKkvw=;
        b=IHp41NgcVEn08ume0BGBPlUOCCMillgQyJ623pOPDriNXtlEF6z4QtPCTla36oOf4n
         TQlGtq0EcZHOB/BDBS03q/wBb8oC0VIsW9BxJpZv3sZU9hNjgXiGsr/ZtS9zlNXvkC/u
         S7fJgO3G10qagKIrhi6075gW6myua3UPJjxBPyWaynf+R5cKROqIvjYs8YOghQ9BwPXb
         8wTdXbjfgfIP92MtI9/sYalZR/hEcf0vmxlA8P+ET90IKu8f/+Z9mhHW9/evt1cOZnoH
         lqXL5gw1GrbA97NDJ0toh09OhiK1LhymlUaUd8Rp9QQKzMQV8wzB+ugjvA/PaQrhBcNl
         Mr5g==
X-Forwarded-Encrypted: i=1; AL+hErF19M5P1PsjgFb8Ck2xJ9QWt3jug1f6Rk1zzNAdt6KsJJTM4SLLyizJ2eeJoQxX0tUWeVVXm9SBicvVX7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z81qxJPpn4uBDJiQSfibH1wA779p6RP8KwDAyh4v2u140aux325
	9ZCkIox4SfJFuinXIV8CpSaqn6vMkpfXQ68jUnydxCtArYK7YPzmZwGS3PoH39wyQ0VxDAtUSDG
	dYffCuZAHmY6IVxrifbu9YpCdLZr4Sz1T3cw2viQuzNEN7nqg3s9VqCVJpTeuKcymg6U=
X-Gm-Gg: AZFdTZdNED51yruXvFGOtYJS5hKaOkRvkmKS5mXnRcRTJbqx8sZ4EvxrzYWOH9/Q6Yn
	vL0OGj0lq3/4UsbXaxaT+KKfGevus6wO8YnKP0v1qZkCGvmpfvpg+cVvJC3yTn6F8Bw9S4bvvO4
	NVI/IBC+4nEIaOVSItzcH4PT1xF0YkYyejNPAF9xCjUQqjPFpm0sv+yDISNP5J81jnj+tTJXkwX
	5oRCeozA2obnIRayiQbs+QVWUMwmU66jvIcIAJ223S8hEyQdOyS00r3rJagC52x6zMC1ww8a7gi
	AcEY/i/4G1Mkq5ySlzFpxApWYoU3CfGaC4OojyE7g1QL6RkC658t08rtFGmheVWxA614C39iiqI
	abITWZA5EJYFA0ZYa1dXrd44VTJB20ZynOhwQlKAY0JB0T0vkoNt2+u97M0Jbdw==
X-Received: by 2002:a05:622a:1393:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e7da3f172mr82946691cf.46.1796900446252;
        Thu, 10 Dec 2026 03:00:46 -0800 (PST)
X-Received: by 2002:a05:622a:1393:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e7da3f172mr82945761cf.46.1796900445424;
        Thu, 10 Dec 2026 03:00:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm37434815e9.0.2026.12.10.03.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:00:44 -0800 (PST)
Date: Thu, 10 Dec 2026 13:00:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: abelvesa@kernel.org, sboyd@kernel.org, matthias.bgg@gmail.com,
        nfraprado@collabora.com, gregkh@linuxfoundation.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: [PATCH 1/3] spmi: mtk-pmif: Fix bank register offset calculation
 for RCS irq
Message-ID: <7qfehffqvx4oemej25fmc2gfem6kcqpg3vgsuuhcuddd4jmtmi@capiijv3cnv6>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <20261210103440.11083-2-angelogioacchino.delregno@collabora.com>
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
In-Reply-To: <20261210103440.11083-2-angelogioacchino.delregno@collabora.com>
X-Proofpoint-GUID: ymDUprq7HX5YVmQ0hQVNF_kHWnz4HZpA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXzr2YsYYnXXjA
 7jYGI+W9G35X9sytqYHz2i857QCBB4OsZmnxj0ZERvwKOYZHvIMJ9UgXQV2TwwnbcjGKQLTNAqj
 Pu9fhD//dMsJtvxEVv0DYRNV6q4IrT8skdJcLQGMqmtF1qPr4KvDLr6jiwrkZxH3JIu3VKZCZ7Z
 pPosC5FLeFMUAu6A38tMAaTXUsKR9yZX+thrrDYaQxDbc6semc4/lt4sy3naOH3NOWtyWfHPgen
 lUtZa42ict+w/+glEgKGkS9v17Fshq5wHDDLFssKGyGqkxMqBsf6BmcSoOZTijboEKvsI5NfziG
 MIBUIie6kYwq7xuXEIMP7kZvTjgODjmpICCoIBc31Ef11xErXIJ26xdaAdmJNIVIGUh90x55FTR
 sXsVGHb00U+Bq69U+IPjrv8cXwjtgeKTaJvgyzx+mPBflT26iuydJZzpqU3EPl27otv5iqsPLO2
 09uHYMfvmufNJWjSzDg==
X-Proofpoint-ORIG-GUID: ymDUprq7HX5YVmQ0hQVNF_kHWnz4HZpA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX7KzbjpKfO2Vv
 AAg7t0h3Q1VvbaofUfoCQYdhDrKPw/PXllTObhobcc3xmyE8W2boAXhS9H+u0yg9/59Rq02t6lf
 H1Np5STftrFgA4S2lGbbUVKZafzbaSg=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a8660 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=3wRSdH1P7-4l-LmzfOQA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043

On 26-12-10 11:34:38, AngeloGioacchino Del Regno wrote:
> Each SPMI_SLV_xxx_EINT register holds four interrupt banks, with
> eight interrupts per bank, where one interrupt line is one bit.
> 
> The bank calculation erroneously divided `bit` by 7, but that
> variable is supposed to be [1..8] and not [0..7] as per what the
> find first set function returns.
> 
> Fix the calculation by correctly dividing `bit` by 8.
> 
> Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
