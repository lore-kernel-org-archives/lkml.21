Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155110;
	b=AH2tgX71nPB60GuyDuWqgez/iYSGOtFzm8I2SmYm/380g/l6OFRvi9U8Ut9D9i3uqJb7
	 YAmv13zpx6EN2x0DavsG3QpflK0v1i1zZaPNHDVpEOClaUAZZwlZGcLIREJARzSij5JOp
	 lRI7GM8r+svn6RDdlNuDdoAT5CBR3xvQ/2x05uikdt/IDW3oeIrH8r+HDu9+3Jrsx0OUO
	 bNbJpAkgMo1WDCIQxlSoU690VfRcEgLvcMNZJs/RJ0QvujhHZuTjNGH21ysDfP4uU+7qn
	 3MIRrAJPqdEi0g08Oc3zKB7Q2A4FQJB+93N8K6T+4rVYqK2VSVcdYpnGelcVdF9GS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155110;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
	b=Mh9gcks7FJ/HeQy+dkPzSmTFJ60zQtyLvWQ9iv1/iehcl1XKy4Guta3UJLAsCZ2rlYQc
	 VUWhP8g3vsSdsgeZyUrqRXXCBmasDdVbjCQEuRJAdJhgaRi1YDFdgZPJSdhw8kcpVdu/v
	 2xpC5mVkwVA6v5BSGUtrpcKuGm8jDrs6aM/E/MzcFWzYo28rH7dnNuNVNLbmNvuEvHd01
	 f/nCmV5hDkr3DfCTgvEqBEMzpX0isg6j615HIPWKK2CEIatoKVdNlk2CaDndwqlPv/rhD
	 Tq+pQpJSk7cMjmsB5yBt770++dMsiyIIxILUYeukqYcoRZGq2T01v/yV79P/ltzj2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IkCwig/N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXFAbKvt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6C8606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkCwig/N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXFAbKvt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlHKK2740494
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=; b=IkCwig/N/IkkYWvF
	DLAXl/nHTc1KAtjYKOdDoH+z3aXNxokqS6nV9bAXpEk4xCca44YnQK2jwFi3wVY7
	PfMXBTmogoE/9dF5m63Rje4y50QvbnLPfLLUhJgNJeA9IFj5C/V8GHmNpn1J8R9f
	61QjtPxO+u3ZJXFtZ3KQFC6k3hf6DWgW9hwpfNWJMoV8T0oY5xoyaZgYQgbLd6en
	m8KxVYy60yHYPC7myUe85oSGLpHmKFXmFoCWRz+V7P5n1XV6TLH4dYHDHJT06WAn
	MUgPn4i+k4FmSSJdBBsFoXWP26++T7c5kuBU6TqL0rqikxLW5JcaNorxPlho1HVp
	0koJog==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b8nc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:48 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9248af8b21aso32474966d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155108; x=1798759908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=SXFAbKvtm8VnMcpUkQ+QFbDA4yoGdXjQfILb66vMIIOJBGsR6lkKfACuZnR8cBLzbI
         Yl/tXqMLnghvYmOsJyT2rkftDehsQ46wvufPC5Zstml5TuWbsMAnKiUNjwhPej9nGukn
         CTpQzYc22vlHDTxEzShzoqbWScgxiat3O/w0bXCyhZUs65qc5HC82vHKseXoAZLo9rQK
         u5ws4Wambn4FqlO7ngeJ2jNBnJeBaiY+KKJdeOxFOBBXFVFsYTruBM/p2fQtQu9KzMrk
         jQbFJG7fZCz+JNR1a39QYFEKgeOeNd6BuNg2+Yprgj9KjhCHMjZ/VKLbBPMZGHGo4m/e
         SbaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155108; x=1798759908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=fpkK/lNLsB1mfMs2F2Nh4O1K4/dHxGCOshtwelKGhJ2pdnPQlrY6RjSTln4EcE6KsX
         mL8gIZnmF2qBAogrh4CvoDgW0/ZoH3gjlokUBiFUsjwQPfr5b2Za0OVr1YxRKylu8UOY
         4ltaVBvkF6ezGFp56qKzMiYVmhhUCKWvSF/K9xFyKPKWvlylN5KMl8ATHjj3Y6W3uhwN
         u0nMuVy7dzhfXfde5bZToPE7xyj3MIRIa/r+HL4m4JyI9w775gbJXJITeKi6zwwkVyah
         eXSyj2C1LzW9Vt5y+Nd7ay/1I5IhXAZwbSdV3oByAHBqy+Hb+jUhfmZDrbA+AOEvx0ne
         08bg==
X-Forwarded-Encrypted: i=1; AL+hErHXWsAUFd3Z5PePqDNoa9n7CbEl4kFoTCJ5Ru47IQkjdxEzZqDJNvYQLSdold5I7Gzapf9yce/evqJL3qk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVk4qLYuhrJEBQQSu1uiYkVGvAkzdbCUihEDOPYCrqSZY/oExh
	XQ3QZa/RV/g2wQM0ShWDjX4SYq9vJSRn2y2HE7N5E/OY3I1yR0X1vdANntZO+UD2kqYw5xBUrmR
	AlPOInhLAc2FsAOU8SWS7CPrRLyZFecSNg5zK5MNAXUFg0XC9zCb3r/YyCHhG8ov0pqo=
X-Gm-Gg: AZFdTZcMJaytfJaLY8RZLWNS//968Gu8YcA1QFaxjAgzP//vkzPo+mdaPTl347HRX9N
	9+nEx+WlMM5yNSZfxL4KreR4xyD6XMvz6/dNc4qjs5kLg7c9USvCURuQn6nnxQh93cgUXK+tLMX
	Jkj0cS0UsJnhmyLFResKvZpJ8wSWo+llQRXx02sOv47/x7g/U2J50a2BqUVigm57SOjlXmCk2D5
	/ZdSgjqnYLMhWcrT0UFdhK4RxOacveJbG5HR/0GQtsZ/eCmotih7LEWrJYCmafYltFJljWVmwl5
	wZJ0lnN9KGYgh/GnJTf+4FNl6smM2sDuN1K9OleDLrah6eWudwDXLNEk5arSVNNWlcZUpSIjPpS
	xgsXHfueciAIiCk8hNgoisNu5stlwjRPPCHFyAEjDpBXxfxS2Xz1Pyv4oSnsraYXixyiarG4eBH
	ybPJeS2IKcRhErBrnncI7w46kuy1xjG5sS798fOUVD5r8UXpk5U7ZQmKBsWC+3sxZfXDBeGvt/
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018692385a.5.1798155105632;
        Thu, 24 Dec 2026 15:31:45 -0800 (PST)
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018649185a.5.1798155100345;
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:07 +0200
Subject: [PATCH v3 4/6] iommu/msm: tie the page table lifetime to the
 domain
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
Message-Id: <20261225-fix-qcom-smmu-v3-4-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2973;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ihF2plhr26lkSAQ+EhNSu6kELoeSrk8sidzjN3eFg20=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatEsT4hXiwatEgCpq5GIrItVEtErBoEbjThf
 S5zc3qTt2OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRAAKCRCLPIo+Aiko
 1UcjB/4gV28TicSIu09sqm7dHJVEy3bN7+wkic7M7DhTMxLrfSQd81zCIkCNmNC1iPT698MzGHg
 jrG4zuvCLHcqDEKFeTmM0SZ64Pfyk24ZQ8iTaWlAKWi1GQJSG0Nu4LF8Zs5HdcOyGMAwNToqfXx
 Jy4LOXnbwahMHgG1XdNk2le73lXZ1ZNC/cdI+mELbM30gt3gclb+TnYkgSsr+itU/2/3X8ySBZF
 8DtXI5mU21BoTCY7zEL3DSUrPZ8M78KBwH5j+5mL0dJ7ktS04QbeW8dnMx6lirLENnTZWPwhaO8
 bpIkJMDE5L11y+7CI6IdVGrcviKgowjc5NK2W0+cBEeewajN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX5HJGZ9kzsq5x
 IhGyFaZNp7n9BeSF4RE0GcVLKMz7sHC7luD9MolLbPtuhy5PMhnr+cLNYRPg9y8LK4ghhv5Ri9B
 AUxLHJcjgo5oC4R8L6efvJlJSpS0THQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX3uqzReAIi9ZY
 VZsdmrZ/bdHSFUxl1r2U4cRCo9bANXJn+ctngnFmY9HYlYCRngVzUSnautxxf8fSgwYB6hA7cGc
 AxI5q/sZPjmHcu8n6Vjh+xdKolHJ81XXxPjtSrh2ZaPpZSTztryYkpHmeY3FAKUKY3C18TaUD4z
 Ma2LIaJZTWRGChtAwYaafqRCgU8hyiT/glnG1+fmAYJNd16jnaIRfagUAuD57pcq4LwJUKHk3Mp
 2ustHyRdHI+yaFFvrS7OuuvY8LGumhc/fusk+/pROhN2RCAUSQQ8z+CkzZfAJRb2cype01wP2Dt
 qbUNtJ/1eQtmeD10yug6/CwcnKJtFN5R0vAT6ocO6iftL2FT27kcA9VZEutezVQZFVmBLoCrlxW
 T27CnM90fIIgisqyc6bWOaveDJl8D/Dr5GKOb+LF3p33cFmEKqChI6QnUeVMrL50pcl9elqrFaa
 3PVklKvzFYENR8bHALA==
X-Proofpoint-ORIG-GUID: TXx2XiEOLOyqgonvN5fAXHX95wJP1X3x
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2dab64 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: TXx2XiEOLOyqgonvN5fAXHX95wJP1X3x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

The page tables are owned by the domain, but they are allocated and
released as if they belonged to an attachment: msm_iommu_attach_dev()
calls msm_iommu_domain_config() on every attach, the identity attach
frees the tables when a device detaches, and msm_iommu_domain_free()
frees the struct msm_priv without touching them.

Every path that does not run exactly one attach followed by exactly one
detach therefore misbehaves. A second device attached to the same domain
re-runs alloc_io_pgtable_ops() and overwrites priv->iop, leaking the
tables the first device is still translating through, and re-initialises
priv->pgtlock while map/unmap may be holding it. A domain that is freed
without having been detached, which is what happens when a device is
moved straight to another domain, leaks its tables outright. An attach
that fails after msm_iommu_domain_config() has succeeded returns without
unwinding it, and the tables stay allocated with the domain never
recording them as programmed anywhere.

Allocate the tables on the first attach only, and free them when the
domain itself is freed rather than when a device detaches. Detaching one
device now leaves the domain usable by the devices still attached to it,
and the failed-attach and never-detached cases are covered by the free
in msm_iommu_domain_free().

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index ece7b2d4913e..31eae65abdbf 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -327,11 +327,12 @@ static struct iommu_domain *msm_iommu_domain_alloc_paging(struct device *dev)
 
 static void msm_iommu_domain_free(struct iommu_domain *domain)
 {
-	struct msm_priv *priv;
+	struct msm_priv *priv = to_msm_priv(domain);
 	unsigned long flags;
 
+	free_io_pgtable_ops(priv->iop);
+
 	spin_lock_irqsave(&msm_iommu_lock, flags);
-	priv = to_msm_priv(domain);
 	kfree(priv);
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
@@ -413,9 +414,11 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	if (!iommu)
 		return -ENODEV;
 
-	ret = msm_iommu_domain_config(priv, iommu);
-	if (ret)
-		return ret;
+	if (!priv->iop) {
+		ret = msm_iommu_domain_config(priv, iommu);
+		if (ret)
+			return ret;
+	}
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
@@ -466,7 +469,6 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 		return 0;
 
 	priv = to_msm_priv(old);
-	free_io_pgtable_ops(priv->iop);
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {

-- 
2.47.3

