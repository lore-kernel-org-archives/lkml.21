Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024877;
	b=iLQ95CTviRg15+jglZkJpmUng28mYpsOBwcXyh/SlIj9ljrvDU0H9xl2jYxbVfje6qVy
	 hmcN013vH6LOX4tbJ+eVD1kWPnC0+/FDDDmHrnaDqp9n3I78u1xrIsoSNZLp3G0PZ9a2L
	 VODpusdb9FdbkYZPBQ/fsSx0AYR4B1ZhSsOCU9dGW5YcvIXt7GvGP0ao26xaP//K52FYG
	 eoDAkQiymxEaaNdEZiC2Y16TaZf2fz6smu1MnX0vFQBh6T2XEz2s+6cqT3ZczNXUEOvPM
	 1YLHmZxUqa3gK+lD4xwpB3wHclp0ZCuAjHWiVsib2/B9fl6mvufHJFWAkKxtAb+qkFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024877;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
	b=5HgBH7CiCHs2aubWR7ZuFpFHcAbnKw6TCc8C3HZ2/CEemRYseFrYpuv5AO3Bl6RnqQSB
	 xB7eYLRivYVSQuyJo6mBWqUViNn/twHNaMNx6CUQsc+XJ+lfcMZQhdHUa1zDvIG81+DmY
	 BVMs6eVhBlpHj8kW5WqrM9XNKDhop3jHTLb6JVaYoaM/KTa0CkPXDUnbIdaYVrHsIPyjK
	 SJPhwB595cELFL/UssLKH1A2ZQOpPzLmeHyOU8UQeZ5aiuTXo8P5zdU9AnR7JQF/w/L7J
	 1/ntlxauXKvh6WehSr5bLCRxNcd4dpNLOG7oLwPouVa1VPSHYnqtCRfuaI1Gzyg8gfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loL8Xjkb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0fHMhmo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BA6606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BA6606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loL8Xjkb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0fHMhmo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pChN1019771
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:21:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0UQ5EnTUIsw
	NRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=; b=loL8Xjkbbhx/MdcH3kEKJOyOEX7
	d7RMeaMYdv/auqj1AjK2Y6FIjnfNJA/buXGt+cBr8R4BkrSo18vIgDuY8ehWCYHz
	FodGJdS3CRhocS4mQZU/RkyJ88JzUixSapjJj44BNybBgrihRfisEFok3UmShWPW
	0oS+YyRg6smAvv2qKoBvxTSJRO0qg+HqqBlB0F08PPOMnw2u/KrUyVZvzjnE0WKH
	qxcoNmiJ5BbVd/oobQ7gsqAJX5EM4rnWop23YjlKJ6DO5UxlzyxTfXVyiBVfTdwX
	Chns5roqvLxV8PSIViggjUKsFkLshB0V6vkUbU366JRX9X2sA2bzmjcwABg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1s1ut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:21:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f775b08b46so13957485ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798024875; x=1798629675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
        b=K0fHMhmod6XT3zsD2RTNJs3bOveGNNiRScxWNcIyhxyNHXDy/WE4fYu9yLjv2PR17d
         Pw0dNOZAbYoDdej05gE0E4FCK6dV7k9uDgmuy5u/+cLZtYcLf0Gpv5eEcyGjz8hZKEpW
         C3BFLF8PTYdLlfWXfZWRZE+Iy1nT8cXivzNlS7K6CJvpkACl5b91A1pK2suKcnqC8Yij
         pToWW/Cj8GMCruKiQpuEqp+Ih7PlLcVVlrXIER1LzcbtiTdoRqkhm5vUJXS7UCsGGGOZ
         Jgf8DzsHJCaXfjbU36kTkeP8grpYM20/HlgcACIBAUh9Q/sMVOIAMOsqe3Lep4M0qhW8
         +vBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024875; x=1798629675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
        b=XUyoViKkXSPUPLOzRB732hilgzo4qUW42XbMMrMV8KHGsEvf5hjhFaPg9sYyN5ekVF
         u3e9/5yFhRCCm1Xd5Y1JtVciihLjrTqcXEEZI/HpkQt5QVqL2W9QArmJVrwP5MP2bKfr
         iF8ZvFic0b/Ar3oG75g0UoPp3aZ/Ucy0hMDmria0QDz1lVqbtfLI9KzFDfP+BTrJKKkU
         ILEgbGWe5dXlR3dqikgvtONILZnq5RQ4pDJIWdv8GOMH1ewPDqRMdaaoYmnWZg722jWU
         rPcnSR+SQdenkFVj7iF3cequDGd0w0SXJNu03b0Gnjh6rr4F2ksOXO0TQ2a4pZUMVRnq
         9qOg==
X-Forwarded-Encrypted: i=1; AL+hErG/iQxL+I3nU6Tn/akJi95Qeuiku2ceM7jqWrOUOnosrTslgoDg/5dv0nhdphkXm3+fQ7o+G+92G7ziTxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHG/uiu8AQ6GhQcosr0G6AXgpTEMpnVJdtsqOyTYJj8QVFApgp
	JVia7DG4IYs7NLiuFnpycXD46BOnbSKmAvJZqiLdseQ+C0V4UhkQ/lojhaPD8wcWUYQZDteVCrn
	LlRQWaqp/e8McPxi0mNwwOXHVGydt1PIEvnLOjoYfsSAV2lQF3wsGAtS8HD3tDUPIYTk=
X-Gm-Gg: AZFdTZdkr88Ir5Z6yxuQWD+XJ8xUwFkBtK7gPuOow20tKhSPpM7kUpi68jSFzQVJpns
	/4gKkxbRJHQ8c94UJp4yg3ZvGHk53HCPuaPReCoouP7XCebu2AiZzD6CVeQ4/J62Y/VJdLIm1DU
	oKvNlW9Qh81Nado/wttHen813y7RuZEaDFCwsYkVKxifNN28lYYPRMxX5nNEp/5TQHiJKyoRhDb
	1AFhdODqFrCOxeW7I9+yvyLDfuNWyOL6SpKncvje2kV+ZSrSTRwDEQ90/X4phEmCyycGJI0zudm
	gWgiKRzrhjVCIywSb9hRwZ7JpI8xRXv0gBBBVXu3ach1NNoJYgywaD2ePRyewFD7TwmHMk4iw8n
	8kfC18Apk93599Oj4QU7iM/W1eMSY+Ab8o3u2HhkA7p5r0c/y7EE8xRDshAv5fe0lImnjDKU+u0
	8aiH8gdOJwY8CJ8RQ6GDjSmA==
X-Received: by 2002:a17:902:e74f:b0:2f7:130b:3e20 with SMTP id d9443c01a7336-2f77228e462mr50894605ad.13.1798024874941;
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
X-Received: by 2002:a17:902:e74f:b0:2f7:130b:3e20 with SMTP id d9443c01a7336-2f77228e462mr50894385ad.13.1798024874454;
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
Received: from hu-rrevdeka-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm14242845ad.71.2026.12.23.03.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
From: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com
Cc: krzk@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        avaneesh.dwivedi@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: qcom: Add Talos Lyra EVK board
Date: Wed, 23 Dec 2026 16:51:08 +0530
Message-ID: <20261223112108.3594719-1-ruchira.revdekar@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com> <179560833166.84329.10422429006005959147.b4-reply@b4> <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: xONdOsE-Mcndo984j_DtSAIW_YWqTbvL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX80+BNjnsPPD6
 YX2OOegptaIlSYAPnzP5RwciQXHM30BrioZHdyjx7Jr6WIDpy6VNZcli9SVNQ+H92b17kO0Gsay
 iXeJRaqMRKAlXHpk5U2DKBfPCx9Y1ac=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfXwtXTlNkMJZuL
 bI3JVL2XDgspnNUVRAbjMjTQlNVEnq8FmU/pjZ2EZRrg8VHnxEs7QGCS9ArWnj/B9q0SJkZ5gGX
 vld5LC5b1WUnd6hNjADGWXEjEE70vlHr0NFmuAvRsv5asb+Zrm+4zy5au+uIg5hS+rA7s3ui2Zu
 gI+SwqgDTFYPQq5hEfmc7MjgQ1q8NIVZRh5yhaGKIaorJLRew9NOAn0WxTXo/1AbdW9rd+O0ANj
 boQXXlUOngMbh5CZ5X9bOwrXnY7cP6NeQpQoL1pBaau5/SQXc3KC8N5ImTTOlc/5rLdlD0Ccim2
 8o26bQwTvbRNuTiVtmnTOY5VhIQQ/C0jMMeXvH6fd9vaOBXYmFWxONhM44GM2Cl9RuafYw6zzeN
 Y0mkdv7AIkGyLRIzyBAfn9CuUXSn47JzVv1U2dX353NA7p08ml63rsryfHb5vpPF4+eYb8/UaHS
 zM7IBG0uMOlrx2vtAZQ==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2baeac cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=Ma6D5AZRJPGj8rCtYogA:9
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: xONdOsE-Mcndo984j_DtSAIW_YWqTbvL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230043

Hi Konrad, Krzysztof,

Thank you for the review.

The commit message incorrectly cites "same QCS615/SM6150 SoC" as the
reason for grouping qcom,talos-lyra-evk under the existing talos-evk block.
The actual rationale, from Bjorn's v1 review, is that there is no value in
the carrier board claiming compatibility with the SoM. The commit message
will be corrected in v5.

Regards,
Ruchira
