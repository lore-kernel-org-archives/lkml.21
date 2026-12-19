Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646602;
	b=LsE7/4/yGXTF0G5jjHeZRyK6fJawNWIVciQFZpYDkvvgwIwGMOO/Np5YLQ1jJvj7bEMk
	 iAIUZNJoR1G9OOsoFrYj8VtHnlQWnMyVm1cLbSXvLDafrPYajNPjuatNAlmP67MPCuFNd
	 PNpot5DbJHSv6W8sC+mv5d2ocyZxxN0LwHkoe7wZAUP3AGyuu4KiuTuoBNGSYJacJAs6e
	 mwXuPavxgdy4vtjjwtIC/z7p+GRZvaxkrbOY70HXpdU1Xu/KfNVRWyg4Ao4ljJqyVKjx9
	 O7upekWYSIMR3XLV68YXjJFk6E/q11j7ZVysXxy807emNkKfeI8lV9vFciA+CSlnYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
	b=BRVzsteU01y3UmUAelEmEx2RgUtIi4dAkWd5Zww0FmIru7e/cjLjQhiWXqs5iQ4lNwZt
	 lXT07+u+1mKe6TeVjS4rFX9XciBWqyZY30kbJeQg+RQRdPn2TYWuHUATQhk8mOAbr897+
	 USJzYur1+D9avcxQ6wkoSnTLyt1U6sfk2L3qwzFN5qrwqzMoX2hEqVeEh+nbkNOPSHhFN
	 EbFr09WT2hL3xt1rZ3QdTBqNt400FOjIpxUvclmWtdOIO3ff1F4wQ7msIjw25zR2fm8Ww
	 CV7+n/arGRg0jhjXwq6DIY7idKnAuLXvVSoB2s6jLdWqlyaE+/gYm60CnNhLwBA7LTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFC8606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFC8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRM0m638209
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=L3O3fRBia46uTPDm
	OVkuGCJW2xC+nJxCk/swsTacERw2m4vCrIm8Jf/pK/xyC2AJ2Qr+fUzTIiuRtrin
	ht8w0zQyU5kr7Ijn+DX8Xh+zugopCJhjx0rBc/dYkNtXwpqaeVupJ9gOKBK7Xuq/
	C7zpjArf+ZEEO8w32dpoClmKcRwlclTpmJmsg7qNu+WD0s6D82HOmYkRCDo7hnm7
	w6i4ZoUtJXS/6FF1TABq79nXktN6SfpKlleQgMMBALLtgwS9w1mnb9LJVxyRsT3t
	3HP9OQzCjfoXanr4D23ollbKf/UdQqa4axFv4rY5B2JX7Ta+LFIgtGyBeGTSFdGg
	KWUUXg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk9t3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0329e57eeso23576675ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646600; x=1798251400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=jG4SXjlLGTV8U9c2Kqxr4bzmPNaXDL2s6U08+QEswt0UiQgPMS79EPQ+YX+SDsBIoF
         jc16SfJy7BqnpI7rq0dXbRiny0KtM5pXqtHFOv++1CwYSddVZtMTNbik/+E9Yum+6Xnn
         vEjpiIE9sZa8ow6GhqmuLEr9bNlaLgplts2CAEYq8lfiQgEK/Kc8mF4iShdepI6+BmKu
         Q5zK1ncCgORLU+OvZF/AqPQOV5svqJof/wJa2CqLWHiGcwHY6b8Jbo1cc2t+euzJOuP7
         kba5jDyKa0Q6SPsN/PFJ4L+1wLU04GEIjVZ8pNeYZwZmqbLe3Hw2j8c9fVlaXbMy72Mj
         rPFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646600; x=1798251400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=GYw5YKe3BOCLFOjw8jjezu+NZ9Jp5Evmp2C9KhTPLmq0JAPzlLQhJ9MZn89MaQTjTb
         pLTNUpxVyT6/4jlAFB2NBxtzJRFZWemyRzK0JXFf9D34X5M2se7dfaTfTvc21d6cJ9zD
         6Eu4NgBfP5FP3Ddny07R/52ky4PVLuMuVtwucjJEZivAYPwoy/S/Ce+iUCSGD0rraCmQ
         oFoKhPVebHI9ukqClYwgr/yR68izoMpiRQp9ePtBN3qz+xxKOlNrLARuALa7jjd6DO54
         Gf8BHFSstQZcSUTc463XyyGqReTmhrcI0rq7wzX6lFaJteyS3GekarAfjnRsrJ2amwgW
         ikLw==
X-Forwarded-Encrypted: i=1; AL+hErGaHilVCUXLpAFyY8r370Nxyy7nnPKsexGwReBYJWlulxbeyvoilV7CkNJN1AJOmxuVnadE+ZeWCQH/Q74=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjNZUVTe8egq41tsxYhF+Pz6LyQn8KghlvLm1Z/j5r0i/76kag
	nZQBQgFvCBIh5mO8DdGhZ2iUc9PYW6IE2OfER8LgecZRxUgAQAs0r7ntukwR5rDHO6C1GxxACOi
	ZwfG89awY6sGWeXH21bho17xqqK4QUvDfa/6FzHvaNPW2Bnc9V5CtU+ay+GzjOdgAOIE=
X-Gm-Gg: AZFdTZfMwJc/u2//m2MgGRzQsciKFX65KACne8CM4HFQcYeiUAp1pXKlst+UOCEsIhD
	xqAKBlPhyLDHiOOU0THql6dpaEvhqi88FzqkSUQDrwyQlGQeB4GUtew8uJOFkhfCTlruqi+Zn43
	K9neM5/E9KOOYq6hrSEU89t6Asksz7n/aFv9WJw4mGi9JGbHrXXdrpZo8NVVwnqgcdHPuU+q6n6
	WfhQ9SS7Ec067BcyfsO70UB9zjOm/meyw+H46i+ednvaNA+oSYjCZQuouYxX3D5R5jMYZE2N5Ut
	XcqqQx7c1C8qq5N2Qj24Ai2aOLF5KVdMBw8dU/el824nXRbLAeKcK3CemEc+up9p+DL4lf+OCb3
	mXxXiDUUWVuwB/zBc/WyXA1cCI7U3GRGl1vSw0ttwypzKvPBjPRnmiS30FycKmpEoEF8tGUbMQi
	soKC9ef6cGI+MwcEYAtLs=
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1685065ad.27.1797646600321;
        Fri, 18 Dec 2026 18:16:40 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1684855ad.27.1797646599848;
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:59 +0530
Subject: [PATCH v7 3/8] PCI: Export pci_set_target_speed()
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
Message-Id: <20261219-bwscale-v7-3-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=855;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=RNGh4QKQMRokvWRWN14LUTJO1uMA5RhMSgp1CUm30h8=;
 b=stBIS5zhWJvZue1U6YyJTZa4yarR6bzad8+xwYGFYWIMEgq9hTD7TCxdnplfksrTMNrK5JdCt
 D8VMkhWkSRaDTZPnEPZWy3z7ydkbe7c16x4MCS89TTI6SuDbLLu4436
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 0wO_URpe3jxUZ1UejphTYsm_WyRL0mtU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX0+fu6bqi4HJ1
 VNhxQmsM2PgitZ6IMV8sMsWadaOwozUSZIHwHknbmsMJ/txDUtBYe68wERYJds0EatcfSXO6av4
 S9JPMlCehSdlARCASkCg1ehnhk3K01ISiC/+wuwtz9TnsfEkTdMdpFAxySs4HUtao625/iow18J
 iHw7YRDowx0egXOQ13GijxmV9rzQYEmPAO9GIEQtcnvWyTEUKsFDfzhKHz+mt4nx6lmad8+709Z
 WFCQGb+rig6KWMHL/qjCFB1avE52MWFhKlZTxUMXjsgQBStOj595aKREhaWZ7FNbwHgq7HO0qNh
 64SVJ8Gis13QHLmqwc3Hw3bsYR4pCJG3P3Fr3dzMUBqRPG1xuvfZeyVQeBiXsrTud/7lfrrYZGW
 5bUOKyyw48Lcx+O7FBA4DVPQFF4rX4DgsheUN2iSJwSH1kOS2mIwECzdCHIBSpeTvyrM42cKLgB
 ZThMXaTYnyAPbDI3D6g==
X-Proofpoint-ORIG-GUID: 0wO_URpe3jxUZ1UejphTYsm_WyRL0mtU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX+H78UkcQJ9OH
 7KgYvSe1opcirdglARottMqKguLHt0YidTkRmT0XelrvZxPJZAA0GSl06F/+LZSvJZ3WKgq9Z7f
 7lYEv8Y8SfnX+qL/EKsOVR3JmT45plk=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25e909 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=dU_qYTB3Ykt35GqUzKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Export pci_set_target_speed() so that other kernel drivers can use it
to change the PCIe data rate.

Acked-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/bwctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index c1e749df5bbe..0512ec62dd5b 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -219,6 +219,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(pcie_set_target_speed);
 
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {

-- 
2.34.1

