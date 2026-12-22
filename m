Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921493;
	b=QlsoxLhyu4hEDyArVXRD5YMaCeiOE06cVhl322ueN81JimC+f+dl4BODuBj1DcmxfUBH
	 z2Wqkdb6iGmVWLz1SAQTGnEEaYbCQh55HddCiBAumayUziZ5s2JQ9m/sebmpjFjFJ+A0t
	 XWYEhJtXhSuWrpfNtC/hh1QKzCpfcuv1EIAAjg+l13CZate2Ke/l/y9IRQdFdB4/dumW0
	 ICvg56gxYYiGfqaNRwY6yc/r4Q3ny1aQRp9PhX3TGu7fG9vhsX0RVNvxRH9sXyEEKWXjC
	 DW6iuzogyr+RAMkUbOde7yBOxXsfmxaaURatqKubZEV/ubBn2MzSrPr0OH4TPYdiTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
	b=gYGN41zzf+thu5ndnZ35zcc3svWkLCgMFSy7bim5uvBKrm1Bd023ma7QfRgV1p3La4E9
	 DtEDmoZq8ZK6QogIzH03L6mikNk5B3SOvOeLEm+ijTXCtl25USVESoleJpPlWpcf7iORY
	 2kPrrnAENgYgB8+RYCJz3u/WE/I+vWLywefXlAhUAzLP3qVR1JDz39Mqv9GvEa7UAbyPN
	 gc0ulToMWO+U3aFNh1itobsY9WWeU6utS6Zz7RmXlUSAQq5z8psYcNJH9KzBFYJ9INnjF
	 80w77c6YfNT9STcfSf+vv0s3US6jQnwx99f3O6owYPpQHdYSg7ZTJ5+pi/4YGwgCZTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaF2AMIK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29E6606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaF2AMIK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VFRG1145879
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=; b=jGQbSh3hJq6vsDcN
	VXnGIiN5LYDJ75v6XetSzJzhVa5bfrGXuzncvNrhlJcaXi4CcNe/q7ZMU2+Mu5ZO
	IJOZDqb6I2JIDlPZqgpbX9AP+7ls4xIYvmci0GGqOQzv344SkGYKJzGe5d7IpW4b
	slZMy7j6HJoBwCkI2FtAaMrIZP6zOKWZ0oekHFcoP4duI1DHoZJ7HfC5PQOzgTRp
	yzRAYra9nz85aHzdg2l9aCeF1JOWj5fzCB6dwPDG1RjFs92iHiJAcmVD+MFhliRE
	py1vlufWsxv+wuiAXxMDuyL4OCXgch2z4XMWwQx1etJfsFZ1Yq2ZkFWW5rMogAp0
	25jC+A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnhgr8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20dc236b7so5945685ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921491; x=1798526291; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=DaF2AMIKJPhJn/1+vtIcCbU3IhtXzb0qCcVs4YwHuhtZXXzhoGMSmJDA835RAnUkAn
         GDkatxwseNFeURZKgAKgtBClaNNR5lCIM/dcjy1uEZAClDYKqDBRotHT5tHj9c5i+dIf
         vKpxk8xLayT3mSGVp1X7p2yXsxuyqOdgZiApVGsLslwWg7nNnF5mw0fUgocEm50dmbf4
         RGz4om/BBaGbja6UG/zJcQd7T+ve/pEVYsmAXIIXjLW72XTLJjQP7XdjnRv7eLSWaCb8
         D8jtLRrxItl+WMsf4gctjXDVlWb0pQsSWCeknYVlveOH2FKw5+Tp13YBBkCkYAdSOwO1
         yoAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921491; x=1798526291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=1HYE+eYT5QE2ulgTAYVICCwOSIPguecJ6gt/7NYuDZoX1TTBJgrsfSLBBggmS5n1XC
         1lK7knQZ0PDZ4pLAw23+CngexMxg4PAjFKrRaofSWQ6HllctXmVIWpp4Lp4+XA7yqEUi
         bbPnsGk+T86HVt+0hzHahfMYo/Oe18gdPOino48jvzL0E/p2zBAc26xwPqkSfJRQ9f3i
         ll9iE7YMpEVJMBbDcbxPXZSKl5qZd+pl9zcaOf3FOfyV4pc0u3+M9pJHk8PRliG8xX81
         Ep4Ylte687L7y5glbpFnPaqYAxeH+39HlaPPPk6s2HJxQysq6jSGxKuNb29B8WV6uzE8
         h8Uw==
X-Forwarded-Encrypted: i=1; AL+hErHJg8b3D05dmdCo2u+RyMGQteSXAewh6wq4gF227HJONl/DAqZbvyt5nfa5MFvl1YZY1n2+jHNQPE6qmzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uETxRXuG7DGleQDM95Nq2uQcEKxhtAh0gkgd2SWXh7hZWCF+/jf
	jdLVFJmtQaGpBNpJVLZmCeZDXznLdUwJ8gyCpeg6V2blsYMvxKfaP5y//9g7ljGqVK0WlqF6J5k
	rVyKz4OuOEyWWwXuTVyuQmtr2xK13J8TYzGXkmIbp/Qo9igdNua+PeofszUS3nvqE95E=
X-Gm-Gg: AZFdTZdyc+igZ1bmHvq0eGUHfFvfaaY0cAlf0C9fdKqdi5Aix1j2zPkpkkTDOsvpoF9
	gbSGHmQ3Y2w5Z6OX8IsoBp28SyTM930rS1vvagUFxrfrWKs+k1AypHdVa/I4zchVhcBdgaD1dNd
	nBnNya7JRBOzRQR0Q0sVEc/k1Hjv3Mjss2lwneOT8lLzT0T0F6i+jbdMkiktWK56Dn9mzmpDc9w
	e5lrNc7oqawl7bgjBeeOxaLBqAo4RzCn33bnUxjsNVQktKiP4Fjv2fKl/b7vqIVWZavx7LQ1acW
	K84hP5RHawP09Vww+7fzZr5IL/7XUSyjeAiJNtK577eejSs//DuhuN/HHRKHgpIqknvqpr9YhB6
	/dyL2mxedRnSc3FEHKqIIhc6wu5Rf5XCe5zbErZc8MTtuxdmLp2yonk8SKmzioBD2Crz56mdD9y
	bINEaNBZwxKQ==
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439525ad.32.1797921491477;
        Mon, 21 Dec 2026 22:38:11 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439235ad.32.1797921490957;
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:43 +0530
Subject: [PATCH v3 1/3] drivers: tee: Add tee_find_device() to check for a
 TEE dev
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
Message-Id: <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=2261;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=h0KjNoWhKFdMAJLrCv1zyLh/gWaCKTMv1sz2o3E1Ago=;
 b=apqI23X2SVZ9+M8A+ttaSq5YBDVyFQKLVyzVwDjzRtKOC1kHelynpGf9RP1QdE/TvwP/zR+/Z
 YvgROCRzc1bBZo+i4RJIFcrUR5DfibuWA8zkzVDZ3yvGhd1AJneFOdL
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-ORIG-GUID: PLNxF0k2NLBptICgZNrZLKyDho5mERMZ
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a1ad4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=r8AsWDEhhASc3DpKGSEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4B6aixmFwK3M
 nR6GbVyl+AuMEaZKpoCIIK3f9+mYpxRwuFTC6CqSKhXorpIonIBHaw55TRAnrchG3MgUWhBXAU1
 fVRa/i7CXWIBDA0cgOlBpUzzQ4tmpOY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0OnWH6a9tQo7
 aYoybIqu0CmgdZ47xA51qBdek50mcarjRs2i3hEAnv7Ayy8Lw08bB/nGxuFJJaBAMo9iUg02yBO
 j654Eiob0tRR6C9gf6vlDoBFJ6Drt5ZhPATvg17NSKMbfl0bBJRaSAP7cJV+89p5fZqyMndLHzw
 43wA//tI+EmUBxw6EaEsJuOHE04kSlXqb618vHtogHbDzvP18E8Hsrv1R0M6O00fsAvjU5LinbL
 cUUF+AJsUNPkwe2xVaPr/a9+nVVVupQZqvHPzmrkd6PzU9j9qfraMzX1IMvnHhsBHug7PoeZJSn
 IhFy7krfxuBFBoGh0HzAQ3ZU9W8ptKr4C+06jWSXd83y29iqERSd9PG+l9XCcmy/VIaoesC37wY
 iS5i9yk+AfVJThj081p+gxJf+adn+H+mNH8NzVCZ8m3xNdA/WZucYvadG+vBe/xuGqA1yjhG/1L
 Ok0IRwi8UQ/OVZ7lXmg==
X-Proofpoint-GUID: PLNxF0k2NLBptICgZNrZLKyDho5mERMZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

Add tee_find_device() to check for the presence of a particular TEE device
registered with the TEE subsystem.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/tee/tee_core.c  | 18 ++++++++++++++++++
 include/linux/tee_drv.h | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index 1aac50c7c1de..e28eb22b4d49 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1354,6 +1354,24 @@ tee_client_open_context(struct tee_context *start,
 }
 EXPORT_SYMBOL_GPL(tee_client_open_context);
 
+struct tee_device *tee_find_device(int (*match)(struct tee_ioctl_version_data *,
+						const void *))
+{
+	struct tee_ioctl_version_data v;
+	struct match_dev_data match_data = { &v, NULL, match };
+	struct device *dev;
+
+	if (!match)
+		return NULL;
+
+	dev = class_find_device(&tee_class, NULL, &match_data, match_dev);
+	if (!dev)
+		return NULL;
+
+	return container_of(dev, struct tee_device, dev);
+}
+EXPORT_SYMBOL_GPL(tee_find_device);
+
 void tee_client_close_context(struct tee_context *ctx)
 {
 	teedev_close_context(ctx);
diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
index f3c5e106d853..f592c07b7894 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -215,6 +215,23 @@ tee_client_open_context(struct tee_context *start,
 				     const void *),
 			const void *data, struct tee_ioctl_version_data *vers);
 
+/**
+ * tee_find_device() - Find a TEE device matching a predicate
+ * @match: function to check TEE device version/capabilities
+ *
+ * This function searches the TEE class and returns the first TEE device for
+ * which @match() returns true.
+ *
+ * On success, the returned device has an active reference from
+ * class_find_device(). The caller must drop that reference with
+ * put_device(&teedev->dev) when the device is no longer needed.
+ *
+ * Returns a pointer to a matching struct tee_device, or %NULL if none is
+ * found.
+ */
+struct tee_device *
+tee_find_device(int (*match)(struct tee_ioctl_version_data *, const void *));
+
 /**
  * tee_client_close_context() - Close a TEE context
  * @ctx:	TEE context to close

-- 
2.34.1

