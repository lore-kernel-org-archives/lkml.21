Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327387;
	b=fWRK7UeSEwpSB4s05lj/4Zx+Jd2hG02QnJKPnc6UQHV6EidtEy0ohq0eVA5hAKnYkz7x
	 vp6zQK0oxaHWkEptP7an1fZZCLhxZkABGPjv60iLoM5C290WJMkMN6K0ZneiNLFAJmRCS
	 bHNF8QyspS7WhR6B8lz0F3S1NI71Pu18hEXnpdl5N/HGc7K6m0Ibol5f9EIYHcCQ5xw1A
	 1Eu4aDAkBEN5AhAsXadb0wDogv5N8gqI8bXqhzALW9oc2YLRhwseztd4xG0FIvMX6WXWX
	 9LUia12dGO+vFuZ+g84VzqFyxh5r2wNUPE42388lMQzgIhGMIBEFMxuRaZ06ODH3fSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
	b=kec7MxCqaOorSP2XTUu59v9v94PTXJw5Vz8gmo8w/hiQvivTqIFQ0sYLmnAQTl8+hSKK
	 USjo85/opHaXq7/cERkSXQ4/6KFF7EZjDcgiDW7G9C2QIj1pJSn5zSZrDHUNYmvVjuTZS
	 6gxXRu9YsMeRtgJfsIYSZbZv796tyBKc6e3IVbx0hEc3vfSXLrgLwnS6b8ErFeueW0WqO
	 tYo5A9bYM/6Dw0r9rpMrb5AEyfGBkgftY+Hx0D/CIkrzJdvk81y3zFKqSJcKm/C3wYPP2
	 75rUcH8slIP8mweqcLhKFIPBU98bLidNSMeuWw7P5jYZSSZyi0J+1h71rZGNs+JjiDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=noZKHlBB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blDtjkxT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7F3606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7F3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=noZKHlBB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blDtjkxT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF93iWG3215926
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:36:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=MSyJPjq5OR+
	Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=; b=noZKHlBB8xYBZpMmwgoi4+dbF62
	UnX4PfyI8TBWDCEArwfJwiM6mrQIPwQh8st4oNjRelccgxNz+2bVogkrOScWsH9k
	yUWIKI6uN2ols4moFZo3w2gDJpItCVc+Cm1+XrzOCd49MIrgBi7GzBW1PLEJw/dm
	wDwLpUptCkLVcsFmXjanPvOhtayePr0Ntd7rAGOBKTyMUONA/xlkSvDqo7Hx2Noy
	cpBBsyVbutaQhp3kKuTxTPkhknCuIpze8ldu9i92S1XWhY/n2Tq4h/wXeG0N6q+X
	/xdYcbIXbVxll4b9OHFZbXbHEkL3cl20OwPidGAb/IHfl1Qr9t2Heqsa8WQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtgbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:36:26 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211d51dd37so12132546d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327386; x=1797932186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
        b=blDtjkxTdvUDzIKKw9W9ccrZPT1y3qXnELfTDDrGhNFiaDwtcTt8rBmMok8m7U5jjX
         SJ+tQ8xrnZjw7pGj299Q8glmYfHtSstflvH0jXxTDs8Z0LBfrGst3CAPjDHms1fAb99B
         7hlXzQOh/3/BU9VgITOkrchnVxvobHwCxxcL9N0X7WHhu4r/VIzUqEY0RXMOYLV4W7aP
         6owds/szObDlj1UcFFRN3GniKRtdbWsbHA9UsGMvz0UGjUoLn4y3oCNyjNQIsDCCc+6J
         ij/lxJAF2EibPfpLyAJ55KReS4cmGvc5gpdvBlDx3iP4djf6g3yTIuXQ4eKHYeGBNhr0
         KhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327386; x=1797932186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
        b=qjHcBN15AfOso2RyO490RmgcnMHTq5XKxXd+My6wtbZbAMsmtZ7P69QqCGgsTuZXkQ
         T2UvmGKWnjQ1laDEmolDW1xNWHIGysuuy3OWTG4kgxPklU9ilASoP9h1v94wRGsRc8Cw
         NXmEx8ADkiFwDWhZeQuV9Zifd09wjCCB/s5grx4M7tPussxoQlCE7LRHSCVDETfeSlB+
         he2hlpDVBbw9oq36wrDc6bDkn0oDSHko0I1MirsOY5Z9Qxg4oU5H3xAbcE4WVDNLO1hf
         7T1n5iO7eYP6S935UQRZgTBLjRbIKMXhw89HT5DMA876uPNezlLvbweZQufN0OgedWsE
         vFaA==
X-Forwarded-Encrypted: i=1; AL+hErGtzg7zh2tmQl0JCZxP6GNUUfvC34BpiPGEguUbATgBjmJyRBKTX2nUsAgUpbW0JMxZ49tmumyEz4CzTN0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f0ti9tdmf9QXhpyqRpGF3bkR5NuPQuFh4Tvyj6Kk5HnwyZdV7
	+YsjIevma9tQh75RZ308jgSAcT5LZpZUp+6mjrwV92XAUEUlCtk4OKKLTIfN8sw1N9p70PNIomR
	MzLQXdhJDuhN/NGno8cKflSMH2RymADslbv6T7r/GggsUaTGUZ3pEECyhNnBbLY1DvCI=
X-Gm-Gg: AZFdTZexgSzLYEnVRDlsMYrLmb6ZGmPCNT2fVmXWhaP/cVCsfNxHXlTdZgIDF4gsE4J
	0mU/uH8k9oav33OURSeojnk0BZbx1+XiPmJps1pEHZWYDtrL8aoQk3j2VNH9araWTdAzKRbXcMK
	O71PTf5XAS2kraz09AMncMNKUBa2G3VbTaBjoZzNE7b+zRf7Wo3GGvj5ICjpSlDAlvFkdycN7kE
	jUCMYmBJnIbwjaBuyu7fQFc4AC4XDS+drSnHNJ1/K2SrpgYrSidL2+iQNN3UGzL7OsZXR6uzVjn
	YzJKfbnr4bJp866tolYw3b9djVFsyrZoisUvOv9n5gNc5W9rT0JTEMtSRtJ5sdkWfF6+U1oVq2Z
	XpBDnywLYOPwYxqP+Vp4yGJ58GBBevb8dN629dOGXv5e48FsFz5SxgzwaX31UW/fisBGeKo06rQ
	==
X-Received: by 2002:a05:622a:7915:20b0:560:2217:32e4 with SMTP id d75a77b69052e-5602217379fmr88837891cf.0.1797327385649;
        Tue, 15 Dec 2026 01:36:25 -0800 (PST)
X-Received: by 2002:a05:622a:7915:20b0:560:2217:32e4 with SMTP id d75a77b69052e-5602217379fmr88837641cf.0.1797327385077;
        Tue, 15 Dec 2026 01:36:25 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d72bbsm37022966b.83.2026.12.15.01.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:36:24 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 2/2] interconnect: core: Make set() optional for providers with commit()
Date: Tue, 15 Dec 2026 11:36:20 +0200
Message-Id: <20261215093620.3244788-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX5xG0fBBPhdOW
 4MFUFmN9iEovCGuP8GQma1AVnuOjrBrye9pX64ARNoAHEzCeNhf7kc4R+hJSyeddtqam87WD6ZB
 gaEoexwJs19n+sutfnqNwDbohTdbirY=
X-Proofpoint-ORIG-GUID: 7XCQg8uTh09R5HaitN4dVL77-S8pAe9y
X-Proofpoint-GUID: 7XCQg8uTh09R5HaitN4dVL77-S8pAe9y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX4yZ1+ILy8Jw2
 RZydbrVEDVjcgAHQiTF9xKHUwiG7iK8EjkJ3u+BraexfO9RLXF2tz4gfBLjE+YDpZ/jGn7ZCu5k
 JsP4BXZ+aTaHYz7/FLG7rs+opH0GGRDar3mumu8nzYIPUanPPM17m2cl9n4zDOZD0nQ8vWbCOdV
 nlaanXm7/R2HFoZQ3ddp9QVd7n5MBPq/wNx+zjvUmfFatImJW4j7qto3q3pDFAJ1yM2mwY4hklg
 N8ycfIQ5rW/E5K5N0d1X/dRWUDwxQpJHGRk5I+WG5VlO6mqDrmpKC87FeH7R9XVAlb0KQyoC9EZ
 LZiR2utWdZNXcQd5Ia+FJnvPydn+DY7SHa+2SESW+FVu1sH1LytwYr9GAgJrf1gfF4Chr3WjCre
 8f7M7n9iCx43Iq5zZTQjlj+yu2P0qHoYjEf8ABPcRnFTo+oIoKb0R6GWaQKAAHtWessDt7eBC7x
 f1hzOx6wxFL6Y/pYnwA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210a1a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=j1NOThVipn67cEkSngcA:9 a=O8hF6Hzn-FEA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

A provider that applies its state in commit() has nothing to do in
set(). Allow such a provider to leave set() unset instead of adding an
empty stub. icc_provider_init() warns only when both set() and
commit() are missing. icc_node_add() marks the provider for commit()
also when set() is missing.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/core.c           | 10 ++++++----
 include/linux/interconnect-provider.h |  2 +-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 4a88c8c298e2..4cc19f033224 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -304,7 +304,10 @@ static int aggregate_requests(struct icc_node *node)
 
 static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
 {
-	int ret = p->set(src, dst);
+	int ret = 0;
+
+	if (p->set)
+		ret = p->set(src, dst);
 
 	if (!ret && p->commit)
 		p->commit_pending = true;
@@ -1193,8 +1196,7 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
 		if (provider->aggregate)
 			provider->aggregate(node, 0, node->init_avg, node->init_peak,
 					    &node->avg_bw, &node->peak_bw);
-		if (provider->set)
-			icc_provider_set(provider, node, node);
+		icc_provider_set(provider, node, node);
 	}
 
 	if (commit) {
@@ -1257,7 +1259,7 @@ EXPORT_SYMBOL_GPL(icc_nodes_remove);
  */
 void icc_provider_init(struct icc_provider *provider)
 {
-	WARN_ON(!provider->set);
+	WARN_ON(!provider->set && !provider->commit);
 
 	INIT_LIST_HEAD(&provider->nodes);
 }
diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
index c8034cfc1abb..523fc52f9e47 100644
--- a/include/linux/interconnect-provider.h
+++ b/include/linux/interconnect-provider.h
@@ -45,7 +45,7 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
  *
  * @provider_list: list of the registered interconnect providers
  * @nodes: internal list of the interconnect provider nodes
- * @set: pointer to device specific set operation function
+ * @set: pointer to device specific set operation function (optional if @commit is set)
  * @commit: pointer to device specific function that applies the state recorded by @set, called
  *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
  *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
-- 
2.34.1

