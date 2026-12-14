Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247112;
	b=deGCsY1+IDaF9c8clq+0vqbcAeMy0TPovRG1HUD6skIyyURq6emNTVYGRiwh01tleZx2
	 Y+zdKSX38TsxPPl4K+ycGpmBktcEsK/ICmzaTPsl8Eh9x3jsfGMtGgXsWY+hsx1ToJzNX
	 PziX36YAm0IHZYmEgkbN0TWJRxsWtYRFnKvEk0ShRm5TBRiGb3fI1tSlp1cDHcELzbynZ
	 Q+58RJLge0E9A6U68iKD3BABI2ZYyOlXdm4d93Gs2qDSbvjTZP5eLZ18YtVmAPP1/u3eo
	 r1buQA349ciduXD9DNLsRoUVtJ06kwN//vAVMZ716qQPCykkN7iNMKd0JQT5b35CVpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=;
	b=j6BSkAbXWsPGKVBugoA6y0Qt1EgwJM/uZj0EnjR4WPI6hDgUqEL1CFUqRHJ9PRJBDP9f
	 nKkgSPafF7Lv+cMaa8Am5aArdENYe/DyGvqyPcrUcyvxZM2nVIat5WVj/3baz0KhmCVZU
	 V7enptiT+dWT/7HB1xwFEzppjwQ8iHIsuSqaf5RvUn6v7wZM2LpCgngl8JNfBFqMSZzn6
	 Su8PBzqO4/MEwwj1TSX0N/a/GAuELKnDROrER+UJ7AodNUctrk1zdzmdgGpGwAS/RRJRq
	 UtXFlkdZiyK3nOzuyoAUI25w1aw+ke/ZXME/BIeAnsKndtqtNlaEhfIXFSnWvSX84Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DYJVza9b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ai4/2kiA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501E5606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DYJVza9b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ai4/2kiA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJfi3307645
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=; b=DYJVza9bBAC2ls81
	ryYHJXveT1uXVEE1+ckaLHLmqzgPVt8INzAFTQenrYA26ZdEPU81aLIR/nlfg/yk
	EmjCXn1Qz7Mu46gyyNtvEb5ETtPn5a424Y+FWMBGr2UbJK3o2zA7MygG16/bCTiV
	piU0HvWG7AweEqcH4HHFylOZT95EMOSyxvVJsZYEkEZPYG+2onB1qjC6hix4Hisi
	AquKyiCx2CQN08pbdch4MV7U6KqnskBxAVLmJidcNNyfaqMuoYxP5fAbSkgfjFsg
	21Aq4kXiFw0LNl2XsXa5g8Gw5gQ2V9uw1wGVVe1GF6owCNu3E47Sb5BCsrZM+Lwx
	4RS5GA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98j0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:31 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db3623d63cso240517137.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247110; x=1797851910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=;
        b=Ai4/2kiAivaBKbJDJan+o8H4xaLuwo2XkiWjsYOyJCI6yHj0IJPrx6ZDjF7b/5HViw
         Qu6hREWEe8Pc4R7+daVbYCzvELEpArC6dd8S4h1J9gvZAKOrC5GMt0geIAvXrowsWbak
         PeqPpX+8Ubhjs6UM6qcSZASDbTuZmXJTHJeVD7X/H+9xJlEkyBF+Jt87XlxRGewivxdZ
         BGuhaRWwem0hFzL+SnnAjQrjm4Ami+bubFnjaGhwTKbwfsOEjHl0vP1p34aNOic11FiK
         5a/lPjGz3ai1BEsGDEO3Jd35yzpW7ay7sZoKlDgjB5xnUtePWcdQ26avo5/jxd7NPucR
         muKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247110; x=1797851910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nYF2Kjh+yX4yGS4BeEql7mg7IuVLvGg6ONOnJokDbyo=;
        b=h6NMaghBTnSJvZt1fbYKnaLxC7J9Pwx7BD7yK2sP3PguHJdMGdffGLJXKJd0JgItct
         RRNLDsnHmsFNa8fH+DQLczllSLAxZJaXECgSz1yB3S3wutzrVe6AsHK7Z2k09BEoxEsj
         qI3ryjEnO+dPS7sG1jdL4am5Y7KC3ug9eNT/nNgHgc9I5bZc4rGomHvEi/RkRwHuyemR
         DT7YAqFBNYM3zhEgKTaMq3witm6TkTwutb16P0bemhu9m8gRs0ROCITd3KuarWI6LGDC
         rKFYVxBFEbRBvsTaLnYN49AqQGPoWngTxHQ96BAUfORmjCzRabX3siDQo9XNJvrPZL9l
         JWUw==
X-Forwarded-Encrypted: i=1; AL+hErEB+otXSuFb0irNIi5q4epmolU7nFUBTCsLYGdAXwC4pCaG7Rg7qDCO8s8FAcPatojpmJcTCr184VSOud0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbUr5SL/By5NM69WtANfAuGg0XKh1nImjNnz8aq880CJwK1rEl
	/EznFMiClIgHD4K8ZYp3ZZpNe0BT9doDeqxiNsT1/r6sT95bslIkYf/HtA3N4WLcMfGElF19sM8
	3yQvqHtuovuLEZ6ph4aC35ExCS/PeobuzX454H4liNCPaLfMMovxdCyILYFoofuLXiXU=
X-Gm-Gg: AZFdTZeI43sm6iUYdzUE3qoJocsxRdv4aqFB1bERcmtYkedqNA+Nhzx00oQnsYDVen3
	eH6fxTdpMk/LjUyT650NNnkUr1g2DKi28DNx/4FazWvsk9S1DtUI8q/OEPjVXY15k0AYN3j7ULF
	WX3nXON9vHPO0Jpq28g3fG5qwE9DMe6aowtnsKTHSWCSyJz9/kyrIPgwTLLSeSWAol++giHX9hF
	NWBxpqyTrR7shL9BXCOZ1lhQo527Ffu7Uo5HVzZQll3aKbDZ5Ly+tRFUvZYN+rR7XuTJqRgMOQY
	Ykgrt2aLLOOhkaiBF40C2m7AdjwFFo8viZlkADbgfIIrs9KdQu8Y66aDNodJRjy7ez05zav1xzi
	UIXod11WVUpwnkXVi615sZB+efOwTuV8Air4OQYIQpnjy5R1mm3X6NDPkQha7yLSpPjqQ+vMSfR
	uTnCR/+cG5
X-Received: by 2002:a05:6102:4425:b0:7c1:6de4:9f67 with SMTP id ada2fe7eead31-7db88ba2a49mr3340420137.2.1797247110268;
        Mon, 14 Dec 2026 03:18:30 -0800 (PST)
X-Received: by 2002:a05:6102:4425:b0:7c1:6de4:9f67 with SMTP id ada2fe7eead31-7db88ba2a49mr3340402137.2.1797247109538;
        Mon, 14 Dec 2026 03:18:29 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Drop David as Qualcomm SPMI PMIC Arbiter co-maintainer
Date: Mon, 14 Dec 2026 13:18:15 +0200
Message-ID: <179724681408.601956.10851729352328019556.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123-spmi-pmic-arb-drop-david-v1-1-c6be14d9d22d@oss.qualcomm.com>
References: <20261123-spmi-pmic-arb-drop-david-v1-1-c6be14d9d22d@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fd087 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=juxCc-39pJr291nJaMwA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: Tr4I0bwQ2OZemodd_t6axioIsmMvLqkZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX3GZWQmcBx93M
 VlqXAC7fZnT8zUZdWWSJyYaV9I8QeYKFPuydReKV+wRAOjenkEl1ZfUtMNPhSIoutZ/i4xH+KlS
 /exXmEUWQ33ivxNjQQycrSoiqTRPLL8OmJDzFL8h/wQQ12t8gNAUYtA5OFgMC6rLEHUzLCMxvoB
 HLCV/w7r/kHBDRWfYuMhSJGWC7/WQ/AI3I0MWSIOy6OQIMA7V+H247DYCLoRE0qQoXm+dEgWKZl
 udvYYy9xn4ZPi2Xb2QTMvVzvGmtHGw+cQuNWmGMdZpSHyyNzPZ1SrEBLXcXscYiJknGcfjQi5BM
 oeaG/4yk98ZposmhO1bshRyoXbY9lazS5uyyzzw+0mxVXQRvbyJAU5E6ExCbjJFtRnvJNjRE7s6
 oQQ3DYPfxsCZXz6HZefzOXcrX0XIJ3bfcEadMH0mJYu+Ym44eXFWYy6g8zRq6SFAeYIT6jDa0HG
 tBNbcJPizppWRADefcg==
X-Proofpoint-ORIG-GUID: Tr4I0bwQ2OZemodd_t6axioIsmMvLqkZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX01rLJEgURhQz
 3IdU0Sjv8YPlq3ajxKxIWT8/gg12DnFIGk6wzFmHyvCpoZLVmNe5UWhZvQL0qMV7eBByzOA7aMO
 gXNPI3j1qPlZxjfvrtMpegDL7AyVlTs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Mon, 23 Nov 2026 10:37:56 +0200, Abel Vesa wrote:
> David has expressed his intention of stepping down as co-maintainer of
> the Qualcomm SPMI PMIC Arbiter driver.
> 
> Remove his email from the entry.
> 
> 

Applied, thanks!

[1/1] MAINTAINERS: Drop David as Qualcomm SPMI PMIC Arbiter co-maintainer
      commit: 69c6cbdf7b4ec4fe86c369daf2c6a317cb152f1a

Best regards,
-- 

Abel

