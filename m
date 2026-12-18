Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588678;
	b=uxMTWp/fXSgU7caBnECovd4tvWESsYIqRnxRpEVBi3EfJWYCTDXi82MwxmXie+nyXZFm
	 15TN3/jqrIg36xnSPzjRmVMOqwvRQGidZhPDWq8HJQgQrRtW2mrP3fviDvM7it3N4WhQ/
	 VQCYLAkhjNyCn8JSxw7xcf8nqwFXXTv1wbjnLYoJEtXnLHFk52wwySSHVkalxDUs7kUSR
	 UyT5WhFzUG6eW5BkCh2s4IUZrG1ikHZyLI2aPZIPl4c9pTQmv8yoD0irLu59R6wes1lve
	 IUxjkjFTLpKE3OIjhrPf1i/x1a+tUT1Lx4+hkv3onDMkcNJnf9f9Nk6znoaG8HFzzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
	b=sEhcLa+C576YGk4ghZBM1hS05gi1ckLpRzxMoyB/2CRaH5obpjqc7vs2urOqJshhDu7h
	 6jCzBjnKIDs5PKLOP7l4zxJ0N4+p41zQ9W6Toq88yMScx/CFnaSnaCk0mCA/SzaPQMwdT
	 hK0yh4KjF5/QNLOwPSfezhU23zPvmJyPZ7jUcf7D6Z+sBTvEYjQPcjOivmL3W8Y6uEoYJ
	 /dp0MSYJfppjHwGPrmLqJsjZ/bxhlZAHR7P7W4wmNNFMwRS52R1cbaMprPxQsgeQYXUWQ
	 Lbi2SDYv2C87EP0gKCLca3gEKQrKaZ3Pw0rrZiyWhbGAynxyc8DYh7z9DozlNtiKuPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB57F606A6A2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB57F606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5TC3189077
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=; b=f0A0E+PZI2FaAO2q
	c8lEaE7ev/HorTRZTjxefm9cWjqEHp1RbA9ry2pfPzeqS6WVYHdXy5gM/bzoNe7W
	aGRtEfk/0oKW5INh/uu/YIB8+4xV5lpQ0P/gjKUd1t0McuXNV+Zit8OCg+QJkTUZ
	110ipKokyWKgjnA6h14wn5pwBRXZJeIU/voBuoNKE0fUf0nFSO9nU9hFfLq8Isjl
	BJ40xOZIJcHR7IW0P+aeBULSkqi5vd142WdOzwK9+1dRfeJDnCIwKr24PrgFLklP
	kEowZ52Fuk0PI3DKHorlIMDzo9xf65InW935lMYAKkvB0uzYXI0s5r6ui0u4Iv6o
	OrTrPw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313pmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so308476485a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588671; x=1798193471; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=kjKQFLZy5im5ENcNAtb5jf+tiPSHprzQtoSUc5/yaVqfD2vItZXEXIpr8vhFZMpsOv
         FScf3SouoqZru77i/rdxbcmmnX/Y75EtTR4w3JklDUb0cmF/WUUNbemdnI1eEzM1ju4a
         dcOQi5udvt0iGW6mFUWb4ILE4SjfSlXBXnmxLaHRwy73KaZMKbk5jZWxokBR/6P/CuAx
         +rptU5Jr6eURsMwGEefOaVp1aNzMXi3rOPSlxY4kXrMUbaXADbbbcQwTSpgwKdSkd/aa
         YgxuTV3VHkAMMo0ZLSVAdYhDPeKxWnfI3mN9lbpEdilTJwJdhmnvS6JDAtv5q4+O8dpU
         JgUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588671; x=1798193471;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=h4iDxE5LmlELrFXofcj61vSZIca5hHCzjAz3QbYsLbTbdOYBoKeMNZWW053bywW9JW
         90pGrKZM7CAuLz74OEwj8CuWqWHI83ecHvJ26/G9HraTIMhuxvipIjA7MQxel333Htfj
         N0d6VKoYX1x7BdrSWA4fxFA7/5+IBcpgZvMc+c3A2fkLvJ6wli36jDtRaDZQlyXpRpbC
         i4kvlS7n4pxW1OWRZaw7xd878wfGlPAybHZf4IDyALqppdxowPazDlHvwmI0x1KfHlQ0
         R1yI7gS3ruNI+7IDC0h8MJZyCmID1/+7BqWcVWPXVZpdJahExvmuMA2ZIfFwlS5Dzxn1
         b7GQ==
X-Forwarded-Encrypted: i=1; AL+hErHzIppAYSnz8UNb54PeJ4Zcrp99sB2JzcoUzwfbVOSs8Gze80LTFdi2+CXQzlclQmpvwn7ru+5YbFye4JA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIfhQ6k5cSOe4NT2f2K0+dj0qUQkjCPybu4J49gqDczzbdag4G
	ou9urQY4f5/lDx9jJBcMXCqgxrc2XDXZCzK5d50jDCxZpvcGKPr9EKgjmpLTNpQZebYkqtoFFqs
	+NbwDNuABYLATsTclW+dNmDWM4Zr+TONHVHPBQYW6EBDQUy3EZj9KQJZ8bVpD3FMpu5U=
X-Gm-Gg: AZFdTZfDwivzF+AiMveKcyNl3NGKxbKiR4y+wnQgpJO7ZgIIeLcnzPWtvQSDxc2dU07
	OjJfLN4+9Wev0e7TTPFQbZpXWRxik7yP2mN+t4qMrHjE27ApsVTgQizaS16wpIkpVbO+F+l51DY
	vhfXCP9Xw7N0cJmK4EP/wWn/N98s6QP0j/MOB3lomY66Muw/k5KHjohfNAXbhdE30LtCi2jilkT
	i71vAOKL54D2Gc4FnKWm1NA37rulnkLR7tdpbGN1UIlzUgia/vigUObTJvAFG8OfSxI168p/w+g
	gK71oKRF76Tf+MvGkaGRS2dS9rX4b8Ft4jZHZRh2+/EbfsCeM8jzziOp8oDCC8usaLl2VR++AOU
	E/SAPUG3b46Gt5agr9aV3VgbfLdOk6nC0MvDqMpKdjTSoazFHMvlwdAbr+tigr7AGe7SMcVs48K
	MDVh2hjVRBs4bYBAyP5hSxs/CuBfTTpMF2tBbi3YvYKoPw3FhkHGCI1jVWb2ecVtOWVwTAi21UO
	sCLwc/EwgrdPI4Vl+sFGfWDzjMVs/rkPvymmJw=
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636645585a.59.1797588671093;
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636642985a.59.1797588670530;
        Fri, 18 Dec 2026 02:11:10 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:06 +0100
Subject: [PATCH v10 3/9] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-cci-imp-v10-3-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXyJGxJa3KxrM0
 q4PxCw066GOmyANVZ53p77oqhuVoc0xd5FSRb4TPJJCOKKp+R44mVULY0tPr7w541CJKGa9BqL2
 YWOlnAePkHH+Lj+QwaH61+wYwa8C2EI=
X-Proofpoint-GUID: 0BbHWNitJZx65l86vXsKRv0Uh-3f9Xwh
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2506bf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX0/CJjvpBkQdw
 SoqJrygQJ2KE0pmvhXM6F+2Y2wtLfzjBFQ7jOKgzjvQj9Zh8XZuCStidqwvw89G5YON6Svl8SO4
 +oFuGJ6DIvmFGuFsfui4zXmMvRbnRiAXRx+Enn1ho3ZrJ6YORyWgj0egDmzDuy14UCmUX0rMLdT
 a6LPct5cYLf3QtdXa+y05PeeLb8RtphYeeoVZf10CenszFriBpNP8+giwwFQRdGXWm1QvmVIRrz
 xVLdsObzwNYb7o1exj2DHza956AU4qzEmluZxVnxcxFDj2b3Yx00fkYqGrzNVymQq4ZF9vd8bfh
 ipwEgeCpj5bUH4arlX5vC26Ig1yV5gj/0A3vI3F/tQbR1E9t2McKdgqQQvyuSEeW3QRrUWhHMYA
 SheWHEKfOjbQzc18pQF+I8rLA8KQilm8+8E3cxR3n3LA8lywlRztgtonghR2ic6WqPTFSiBzs+w
 kPSEgFInH6XFucUpNhQ==
X-Proofpoint-ORIG-GUID: 0BbHWNitJZx65l86vXsKRv0Uh-3f9Xwh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. An error unwind that
runs after that point has nothing left to undo and must not disable them
again.

Only call cci_disable_clocks() while runtime PM has not taken over yet.
pm_runtime_enabled() covers both the error paths taken before
devm_pm_runtime_set_active_enabled() has succeeded and a CONFIG_PM=n
build, where devm_pm_runtime_set_active_enabled() is a no-op stub, no
devres cleanup runs and the clocks stay on for the lifetime of the
device.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 8e1b669cae6458f93b8a4512823a6325e3d01c94..ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -809,7 +809,12 @@ static int cci_probe(struct platform_device *pdev)
 	/* Keep the handler off the hardware once the clocks are gone */
 	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
-	cci_disable_clocks(cci);
+	/*
+	 * Once runtime PM is enabled it owns the clocks and its devres cleanup
+	 * suspends the device, which disables them.
+	 */
+	if (!pm_runtime_enabled(dev))
+		cci_disable_clocks(cci);
 
 	return ret;
 }

-- 
2.34.1

