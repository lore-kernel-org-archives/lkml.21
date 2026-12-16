Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454444;
	b=2uycPNExnHO2w5XZ1bJK29lGXg2Uh45CpIEh+JDYl/EQ3BiItw0We+AYkLS7hvjOh3UF
	 UOwAsyaqdu3q26Ip5RlzUK08QIaVrn/6M4BTIt0IVw5CfLdEjeFgFh64Rwjf4hqGQAFXz
	 LxzUMIlOQhLbo3jW5Q4cGisnDid3pt/m7BSIXmQpzwVa6AlFBrlZT7zMQjBPlA6CdPbAA
	 O07imACE9xLMJ20H7dqDuoH0t2KnJKg8jsWAIR+VjAjpeTexhA38JFGvVdiNDelBNokIj
	 WFWrkPqw6UMJdwfM6zSgVc4Ms3VGwfPeXRDdirsF8O1jERyYmWevCF+Zvl0A/Ko0vrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
	b=4ZZzTEmRvCTT3oKlQZH4t7i7/jap4qzo/yCmgtmzFXhh1B9MiXFxs0148hFuTLix/7PC
	 88LbxLmLz+rpc7426CaFQ8zJk0AnHLublCSglolV3EFUd6DbHRkZDB8S9HZYnZxkLCkXr
	 VN6PbZtsaVS4LvoqAXStZBs4DOmQhUnrKNPz6l495yGCJpvQX7g+9/1y7GBdAULKCgXVw
	 oVk7cU4L3H3k7m9fBnaLsnqMb+Qfe03kveIbeWZ8BOggg6avMCE6BeA/kfZetUESBQq0C
	 uqXT/y28e3m8X3KWUqlGVlm9L+u80fkYLAZBjhuO877KlYfI/Ik4ids237NzcHY8ZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqCnieSL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWkV67Vs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E49C606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E49C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqCnieSL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWkV67Vs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gme2596848
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=; b=ZqCnieSLtqB4HS+z
	ongbXUELh4YoIGlQ+J28gM1XwzB4Z3lmfISCJyLcCsNY6nI6cFuw4d0vYpOUEc+w
	Zwa6wJ1MVv32epnPN1TxiqNtwcAo7gvdcfB/Oj8ncg6L+JV/IHwTxJ1qGVYLwH4f
	+BBaoSC7kY4aMxYZKaiTgY14ZJehXBHe3CE8Vt5OVpYrH9ZBlD2XG4d8lAuTRcVm
	Tjg81zEZhuFG2nV1VE4+zDwGCQvYcswgVXSzaJqNDjcFUQmmDI8GgOOdZVQz/u7G
	lXCv1HMGcoJD3u0OhFnov0qEs/yb3IzyXI/2Peneer/d/9fhukkJEyI+peweMyxu
	PBy2Hw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72f4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:54:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602505b32aso822571cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797454440; x=1798059240; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
        b=WWkV67Vs+POs8i+pLR5u96zjvoNvEK74dxO8SoixxmIDxQVOxijWh6MhnKIbmIwd3O
         JkuPdooJI5ziycrWWe4A2+6yyj4ViSc2xADUhmHA/yGzlLw4l/TY3ShCGtG8eWctGwWR
         5h12SgNilYY9ew8Xu+6WRLU0nt2qJgnqjbJopdCGCkH1+FE+ZjCt3aq+b5mlKsEslSpK
         b/slAXBpdx99UDOJHabSMaUmC3p1CKgWxQNZ/tM6mI6CimpRJW3PH6BY5jCISuTYq4Oy
         kiUqdPSYDEiFALXEpOPD/m6ZWN+MEQvwsTOF//+HNNiG/bXtMQQ6uJQhw6ljEZRXcE3i
         JvDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454440; x=1798059240;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
        b=GSwC0hykbKdgUclQnOnyfSh0ndc6q3eHy/i6acBa+EBYsGtosQqHVW3Q3muGK7+Cpo
         uK2sM5SajKCv+h/5OurqkudJqEyTyrtRbBlWq9ti8G1yyF7ykJgdq7O3FCdPXPSOGOoL
         0cFJkzuhw8Z51gaw9l8YX98pKbGiQ0er+JYZknLxGmZylUqYe96fQZw6FGC0RY9hfQKB
         XzdUpSxmMTR9dbxqu7wtEfNH3kI3eCVKhEYgoWYHNHSuE3Df7W1PxT8gBkyqTUY0ckk+
         RKf0B18AkpmWxtpFIwZ7FAZt1CoxNt6AftUktwFDhj37ZuThfPyrvsWkVUODbV712TMD
         /C+A==
X-Forwarded-Encrypted: i=1; AL+hErGzZ369aXR/yigtsNwWdBYZZU04Pk//CxadoP2sVGQvnTkFy6+jxAiXquheZM/VE7QAom/yxXWYDkroRvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYAX2sLHBK6pMEv+gI43uh0YJYTcPB4Ws9h0R5LW/ZAv1G5cz9
	qrfN0lvXZhFk+1sQQccT4c4Ax+h+boC1lU+iTAs+QNacMgoCPKZavwpSGILKeUQHgUj9+lnUHDA
	blKX0TxIfW9Pfq3GyTDz0xnZR/RJRJHrxf2WtRhgnFlsKlRJZhCbDdVJfsK46IIAxUZ4=
X-Gm-Gg: AZFdTZfVz6Nwd9Xa+cGiVwz0Sr4pCJGiH0L7v+xmAcsUuz0ucK93UWr5nkKSuq+d2DH
	DGrD22OG+oUCp5aFay72eU+C4AdMLPhsmrNO9PyuaB64YPeo3nDM9jzqLFuPawIl+paAUH5q7nX
	jTMnxlEeBf+xYILsPDOptBKQHcNOWQsioO91ZEOp305NbiQfF3z03JuNwA9uBRC6oQb5bEdutqG
	9HNUGSRnN9/kZWgI7dnhN0TdA38CixqQWZRQLQxRINRIs5jv85giQJl2j+VIObow+y3g9pShG+H
	hd+QgY/Zrl672TR/LDLSWPW9GC5WD7+25GKPVVmHjF+fJwTAch0GhBBlCxrN0xe47YYwr8oVljw
	9BQ3vOFFebZ7FETWWBu/mCMD4ishkHqn4um7FT32nlXNQymcw0W7Exf9Xb8bUWlU1bp8XeV4GUX
	bd9Ub7UR0QMj7I7pJgATN0nE10NH4OJ4Pqy7r8SQ4nZO5MURHoqXO4iogZ4e+wvGF/HYEXvSefo
	CZHD0fhZ+9FnQ==
X-Received: by 2002:a05:622a:1a8b:b0:55e:638e:b462 with SMTP id d75a77b69052e-5603fe45bb7mr58437711cf.33.1797454439627;
        Wed, 16 Dec 2026 12:53:59 -0800 (PST)
X-Received: by 2002:a05:622a:1a8b:b0:55e:638e:b462 with SMTP id d75a77b69052e-5603fe45bb7mr58437301cf.33.1797454438929;
        Wed, 16 Dec 2026 12:53:58 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm164310905e9.14.2026.12.16.12.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:53:58 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:37 +0100
Subject: [PATCH 3/4] misc: fastrpc: Factor out returning the remote heap to
 HLOS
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
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-3-f8c02fdbc0e1@oss.qualcomm.com>
References: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
In-Reply-To: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
        ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
        srini@kernel.org, jianping.li@oss.qualcomm.com,
        mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5230;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=qFQtRU7PfwLeRTe1LjEhu3w9/MbvtimWQ1p7kXFAkvY=;
 b=owEBbAKT/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpdeueKLztzC5i8e59WbBdwF2mqbjfTfk3+6
 kkxIHa1RDqJAjIEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6XQAKCRDxFAhMCGER
 Eb5UD/jWBj7QmY/eHFp+wiPl8Om1sy1wNFF1aIARNH+nHgE4BoT2Y+NabJt0i9CWl9CxDgGg3ng
 JqbLQhpP+utBr5S++6uhMCWvfx5g7gNvi75Fi/tzesL54HfF1VyEVkqkLQjyr6P7zZCgq3Vv4Fv
 mT5YPBQ4Iro+e+UqGTIq0A4zhCXweI14bMQyA5VyQVJuRw+Nx59X5ePouGRXB8lqAM/eDed3KxY
 RTlQX8jeyd7goS7XlJJtHZTRztyXTH0fi3aN6hVG9ADwUBmHPzXuWUQVZL1jkpAufMUmooEnCP0
 BNbwcLQx5ag/472PdWl+dhkHrSQm2ZQymlbW0gDVAtpSF2fklAyBK9fx/33/tZJdqQaVbBejL+o
 n+pdEar47eo3yW2syS9UPrdnkF+lEiYyoXv3sO+ncWhV481kfxxpfgyh3uMlocS5RdKrhmAOl75
 fOVektYSHG/TFAhNN1ROUki38wQIdDgvnGhdGgDZc2rRuT2ercTKR/MyY5srcFT02mo31hWfBQH
 r+Xls5hVotxmgi7g2h4NfAt8ZWBpmaaCY/t8BmzVrVCFgcDNaLVJPMY5WZ7RDCuQ2+ca/MP5ejY
 MCEd2gBbqCIOiyiJZ6q+fycBCIp1DUM+Ed74iqXHb34iLwoBplARrsTsW8doqrkyfj1uX8ayvSj
 fXye7AbjDVEod
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX/OLjuGhef9zz
 jQJq+FlSOUK+E7HSHc34nAsWLQfhZuE3JNIp4Y3vlqVUVsaEFE7uN2XUnLB9Sf+GRB2SqSRQQSp
 wdJnSzkGC77upTIKdFvqhEkefRuSSDM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX5Zn3V6QCiwre
 1eIDhwjPTHrrTvPWt4Ec2+gGTSHUWQPBH5kJ1iBnhLFWwZg/ygrEPN1MlZG+5OkIu1VmXPOaBng
 BaZC7i9uJDelAy/XX005BDup/NGVw8gTg0D6u6K/gdxfFxs8brvGhTyte4VYGVu0LjO6gTVUo1Q
 2/1fOVl4haPWOoRVbwmcthmrQS2q/f5HSz08pUMNo4z3GSDWJOPhaq3GxAjxIP+IGCYy68vzr5o
 px0vBtlPvFXhe3IHRHsiVRB2i4fxPfD0geF8Rf8LmaGYz/aOX64N5oRvmRWsiO/mn6eK1HBUwDU
 tIn9eqTj4xChSxUBMFD/gjNDAxnnFBSa3803VMFlEw4H5+vhrdhki+mE7qHc5ptFxi724VdnrXQ
 BsOffcpk36zO8rRkXEwpPgY9PaCRJD4yqlZ9uRyinMjPx74a3sYqJIdnPMl5hr/CtfbzskOkwIP
 Ogtk76w6HVfwzxb+GFw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22fa68 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=E2Jj7a9teeFqodN3ZycA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Jve3RHLrqdTY4nsY-PU_iDAcOHt67wyP
X-Proofpoint-GUID: Jve3RHLrqdTY4nsY-PU_iDAcOHt67wyP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

Returning the Audio PD remote heap to HLOS needs its channel: the
remoteproc device, whose IOMMU domain maps the heap, is looked up from
the channel device, and the messages are printed against it.

To allow returning the heap once the channel is gone, move unmapping it
from the remoteproc IOMMU domain, or assigning it back from the DSP VMs,
to fastrpc_remote_heap_return(). It takes the heap, the remoteproc device
and a name for its messages as parameters.

No functional change, other than the messages being printed with pr_*()
and the channel name instead of dev_*().

Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 106 ++++++++++++++++++++++++++++---------------------
 1 file changed, 61 insertions(+), 45 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index e55d182bd79b..f5a9d7cf865c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2743,70 +2743,86 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 	return ret;
 }
 
-static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
-				      phys_addr_t addr, u64 size)
+/* The remoteproc device of a channel, with a reference */
+static struct device *fastrpc_get_rproc_dev(struct device *dev)
 {
-	struct device_node *rproc_node;
 	struct platform_device *rproc_pdev;
-	struct iommu_domain *domain;
-	size_t unmapped;
+	struct device_node *rproc_node;
 
-	rproc_node = fastrpc_get_rproc_node(rpdev->dev.of_node);
-	if (!rproc_node) {
-		dev_warn(&rpdev->dev, "failed to find remoteproc node for heap unmap\n");
-		return;
-	}
+	rproc_node = fastrpc_get_rproc_node(dev->of_node);
+	if (!rproc_node)
+		return NULL;
 
 	rproc_pdev = of_find_device_by_node(rproc_node);
 	of_node_put(rproc_node);
-	if (!rproc_pdev) {
-		dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
-		return;
-	}
 
-	domain = iommu_get_domain_for_dev(&rproc_pdev->dev);
-	if (!domain) {
-		dev_warn(&rpdev->dev, "no IOMMU domain for remoteproc during heap unmap\n");
-		put_device(&rproc_pdev->dev);
-		return;
-	}
-
-	unmapped = iommu_unmap(domain, addr, size);
-	if (unmapped != size)
-		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
-			 size, unmapped);
-
-	put_device(&rproc_pdev->dev);
+	return rproc_pdev ? &rproc_pdev->dev : NULL;
 }
 
-static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
-					 struct rpmsg_device *rpdev)
-{
-	if (!cctx->remote_heap_size)
-		return;
+/*
+ * Return the remote heap to HLOS: unmap it from the IOMMU domain of
+ * @rproc_dev when @use_iommu_map, or assign it back from the @vmperms VMs.
+ */
+static void fastrpc_remote_heap_return(const char *name, bool use_iommu_map,
+				       struct device *rproc_dev,
+				       phys_addr_t addr, u64 size,
+				       const struct qcom_scm_vmperm *vmperms,
+				       int vmcount)
+{
+	if (use_iommu_map) {
+		struct iommu_domain *domain;
+		size_t unmapped;
+
+		domain = rproc_dev ? iommu_get_domain_for_dev(rproc_dev) : NULL;
+		if (!domain) {
+			pr_warn("%s: no IOMMU domain for remoteproc during heap unmap\n",
+				name);
+			return;
+		}
 
-	if (cctx->use_iommu_map) {
-		fastrpc_remote_heap_unmap(rpdev, cctx->remote_heap_addr,
-					  cctx->remote_heap_size);
-	} else if (cctx->vmcount) {
+		unmapped = iommu_unmap(domain, addr, size);
+		if (unmapped != size)
+			pr_warn("%s: partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
+				name, size, unmapped);
+	} else if (vmcount) {
+		struct qcom_scm_vmperm dst_perms;
 		u64 src_perms = 0;
 		int err, i;
-		struct qcom_scm_vmperm dst_perms;
 
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
+		for (i = 0; i < vmcount; i++)
+			src_perms |= BIT(vmperms[i].vmid);
 
 		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
 		dst_perms.perm = QCOM_SCM_PERM_RWX;
 
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
+		err = qcom_scm_assign_mem(addr, size, &src_perms, &dst_perms, 1);
 		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
+			pr_err("%s: Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+			       name, &addr, size, err);
+	}
+}
+
+static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
+					 struct rpmsg_device *rpdev)
+{
+	struct device *rproc_dev = NULL;
+
+	if (!cctx->remote_heap_size)
+		return;
+
+	if (cctx->use_iommu_map) {
+		rproc_dev = fastrpc_get_rproc_dev(&rpdev->dev);
+		if (!rproc_dev) {
+			dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
+			return;
+		}
 	}
+
+	fastrpc_remote_heap_return(dev_name(&rpdev->dev), cctx->use_iommu_map,
+				   rproc_dev, cctx->remote_heap_addr,
+				   cctx->remote_heap_size, cctx->vmperms,
+				   cctx->vmcount);
+	put_device(rproc_dev);
 }
 
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,

-- 
2.53.0

