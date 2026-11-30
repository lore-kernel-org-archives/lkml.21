Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052890;
	b=VOwsvr3DrFCgYSqtwfa9cr5iRlVQtFxApSoSjdqcjeoahY8mRJf4Yz/NgkOaT2ZY8Zjb
	 lU4et/jDqGX/X8tMlxCiuCpMWXGtv4MWJLE8wcdZJ8ipqVQVaevt42Z2Pd6snaYYZwg3u
	 tAkOx6tMFDXmnqJL4aL7ksU725wFaDTHsRX2kPcaGvPFkW/kR3A/RuDfzI1yTchhZQBwq
	 /bRoqWtUkk9FqvkUySsZie8nyJigS8B7wYPg3LQGjPcobdBWnBVcX/Qa+fwN8fUwgtWBy
	 MEnvflMuTuqFNZIOMY4MTLoM4OEDRHN3E5nnGv9lfSXVb0eNP2qOMNwEUtcBrLWo/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
	b=TocrMXK/1Ii10RporliCCUNVpJLMFRrT4dKyovM3pxfcZuxZ/TmlTttUONqgPyhsfu5Y
	 gqyT7SB1hyqDSj74KmmDRlwefubMLq3dHXBRP/L/Vc33tepzthr0WwJFOOV1YNnCY8xZ3
	 mjKrTHfynqURMrgPWjYh1Uex24vvAcBVLVNhHIuJnuto+kDgt+s9rEwjFwlS2hMhpo8Gj
	 71EHwPiLz02Y6nH9gSCgg58UfOIjGgNITza7U9/J1s6XceopeVNIcr8zzZIDaKNnu+J4J
	 V0dgchEA52Rrx28W5F79hojybkI/MsfoiRPb/OJEk6XPuCqVfiNeXuJZspEVJdDX+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8011606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8011606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8TKk3501138
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=; b=BqlbyE4qbysVpae1
	odxEc3Y+DxzjkPTYThY8sUJyDRbJ8cWBvGo53NFtlRAU4j2Ia34KNz2igxzXN2FV
	MMGhOpQYYGzgz+bIbhbFbjxOtxBW7+oKVqRfwmPh8EzEQQ+h678Peoj/dJ1aFqCN
	p4no1VClOxeU5pSANF0WkMzOUbVBicxocWOXDgphpc3TT4PfuT6yEqP+ukT3mRZU
	0ksow6fX+kcipboM6AIuBWJUWvTymV+aw954P3oYFwkA0BLn+OcWMPnK13S3Oaww
	BoUc6hhnRICeVIiMf2hgc28opN7OgZ51S3THh2JrHgy+cQHASlQtinwv0UukA4v0
	9vqEIw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpje03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:34:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so10256977eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052888; x=1796657688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=KB3DQJj2eAg88woHmn2a/XgIqDfxumCHbryKBZLzjLVxCiTo5ayEnXjMsthzGIP45W
         p8nLfrhoCrGiCUOg1fjmDEFdIcTbDxMUIv28Is/P+I9yJGE+IOhww/U3h5rp723Tz0B8
         xCAgGgDzuwTemX/XGhtLkz5tVu0stx4A5WSEwxKjFZdfmiYEN8eSvvuGN3sop4MKbMZ3
         2puTzqBPF5S1Api2bP57VnxIic6VJe2pcyPQ+jB4s2c+tmnmbJCf/iexPNvbj/LQC4a9
         E2b40rn7kYZwIaImb7KglMJjJ8/fKuIFjtcHTiEfeVHHaMcX8c14dMmmCXY4iJOxjQM3
         h+MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052888; x=1796657688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=Jan7efM0vQzS80s3Px/0vm0Tc+7+mS/3V+Tu6iKBzKEfDlPiutgnVcMVsW8MthMoBP
         rD1juFMs9N2JIxgLneQM6Qr/g7UYTMjHEIYAMmBsoSzV8DRj8Fbxx9uuwhgXp5bxttlL
         Lg5EYFHX/cHawh3P+S4yvx4+jaeu03w25BAu0RBszKGZOfh4LWS5KITlZKZznQOL4fPF
         w7H7gRwQ9Grr7lO0q8+miBNvNPkFfDkfZoJ0NbXdhkg+KPCs9x9SaVkzwyILaLL/kKqT
         1aFHKJpbq81q1SmnXtcbwbIPyNjIeVJ33bH+t3teFDCnE4/FWpbNkfjm2WYAmIibmMOD
         /4CQ==
X-Forwarded-Encrypted: i=1; AL+hErGCCmnNsyAy1nHVc1pRVmscw3BSXGRS1BwGDHr/dGaGpEyykN/0ePKoub6Vmztx2VgEqtA4p2FjJt9WiR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/MYCvPwb3UT3NSwIE2npBEur6YS1bhiZx4CHisGn3yyPrwEq4
	X9ns+bt96fYl+OpOQwvNMxL0ODh8oHTWyyveGNj3jWGdLENKmoYuNYP/WWUQFNj3Pgpb34fWSfZ
	YkIpVbODUE79MfUQZpr4YsXRB86IQaXF5SeRujsK6WWTneeJztRIcZMnMUgFow2900zI=
X-Gm-Gg: AZFdTZewAJOM9BYSJcLsOGC+PVrU5hztlojDbMLAL2e8cbVbAwHVDDXq1CzdIp+0Edh
	MPNnub3qQb4Ls7ThE/2KgPTd65cPDV7nbw/0NO3usnx9yt3D2qbsq0pNy/8HGmQjlCWjctywGYV
	GSzIjW/fK78Qtso1NyraGyyHL+u0AVwofRQPBFTHugBK6ZONCXoqnhZPbcKlIuvoAD3UJLkvACQ
	sse+68gwhWGBLxN/SvRwxAIPy6v5V8beLf/ZxprQlypBNeqC8viac9eSJnMlGXlIF0tnzNgzNJ6
	1byiAgxpNCofX8KRNcJOpQIg4FV86fpVlUu+nUGZcKzPLNvZ5BPYbW5BPYyExoTfOvYhxZufhwW
	nb+A2fNbDsG1bEl/YHAhlq1tT9r/YKh4OciXufkt4kf9Vin6B9YEAaEZcUXDJUtZ1FA==
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611878eec.6.1796052887881;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611844eec.6.1796052887402;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84900184eec.1.2026.11.30.07.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Mon, 30 Nov 2026 21:04:41 +0530
Message-Id: <20261130153441.3162255-2-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-2-112cfd63438d@oss.qualcomm.com> <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Lc-_ShRp_Rnd0QkLQn8cN1buhNKEYiVo
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d9798 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=_B38b-hU2ZEkF8qWUPsA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX+mbGhezZUBrX
 JY6bzrUhYTDO9MSrySo4Ko4WxfuhVNNHXA5/xHAOJniGOHR5il97AQUB7u9Chiqt1Z6/MBW5H07
 QgiMOOym89aqkOBrq5Sgnak+35k1Lq0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXwvKjro+QcGna
 vfnEDvf+m9JheDG7fhcPbqF65SQOgDV6k1oULnnCKcUVKtEiEu02vGNvV5NIjpvIbS/KzNTgOSB
 mJ5BhPLLw/7+vKlH1gCXEuy0DMiJnL2gU7xEI6My5OYSBTrYsV5QgNi+O7yErewg2+Gq9hId/+W
 7UQJOqoCByoCW3xlSHdqG0Kz/OoOjw6ytjEfe7pVGDGpypmwdWApNsRBQHVpGEHz7tr9CdlPEVE
 OOh1+Ypy/s/5o+f8UIjwh/hHWeNsG5gFhbVYPBXAucYehmcJU21hl31T9bvXFmkNoKU61M4hkO1
 VbZUzDR9PdACfMu7vZ+VZBUS/wc6T3sPenR6qAOB/nHW5PNtM64gcf47F3kYVMMjOR2rbNC9Ivd
 2UYMy4srC+i20jQ+9gFiWgGDBUiSMYEOfinnrrS1ZxNPOBdrTKAx6GTFktQZsqwiwMvs7wLXPxd
 UhtsiD6a6MvGmyemAtg==
X-Proofpoint-GUID: Lc-_ShRp_Rnd0QkLQn8cN1buhNKEYiVo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:58:51AM +0100, Krzysztof Kozlowski wrote:
> So entire patch will need one more revision because of triviality in the
> binding... why not making applying tags correctly :/

Agreed. I will drop the incorrectly applied Prasad tags from both
patches in the next revision. There are no code changes.

Thanks,
Sarath
