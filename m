Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170430;
	b=nRQbYoFN4eVYi8+7Sg/QUGTJ8pPZ4CJM6ieezQyZHhBZ0CQ95+4hAt45FkH8pigBRVy9
	 TWIt4uXrvqCjQHLjHVzgriv17h/ymL98Aarlr+w/VNuJWn1keOjcFd76AH8PGW/7CUvnd
	 FIWGbE+jgklDF7IwGeggPVRqdZZy4zttnuSmI37+sr9EMSvQxWJjBunIhOPF0juz9mf8A
	 XLYKHKlILWKQ0v/H+NYvmSIoOX3N6OmhsWymIvMjVEDDB2YkzjUwDjwcX2Q3xzd38Gs+x
	 i0VCBW7usag+wBNtntG7Rv+5ejBz4U3wq62GbWKzm8HjHqCyH8gQ4393nMvSnxYstDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E8WVPGLdzOu/Uh8JT+IC188jv0sze226soO5o2gQqm0=;
	b=XP3a2FKuNzzEfPC7i964yeK3FJURaoaq2JTxAUgxQ4pDolI3eCf5jUxRe8rS2G24g3zb
	 82ULMJJZtNYxD1mZo79ASlq+YZ20WsdJ+/y5HjtS3XQFk6X8SV7kxRiRE+U3Bat4ILTqF
	 42peC/I8C+VkAtqoHuWNj5KOVqwTlI+QDMvxkJt+oszhYyqpOl0VKDtWp3g5Wjvbe4zqv
	 mSewqrGNJgz49s5nj+TNQ/PhMHhttw95uaeyB1dFQ+3ouqYKblIP2lVg8aqMMbd6hvnu2
	 GVIwOqmUvRJZoV0JvU/7Iuy+6/c8nlYOIde4C+GbUyynN8uAW9Ev4vqNxUZdhfTsFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDS4x0Ap;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpb5doJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55672606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55672606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDS4x0Ap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpb5doJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0QpmY1036791
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=E8WVPGLdzOu/Uh8JT+IC18
	8jv0sze226soO5o2gQqm0=; b=iDS4x0ApYpYtMdEnHzb70eRPLJXSmllo4MYd29
	gbTQjf9D/vtb7RaQIrnBw5Gqw3DSWWHzvWTNnsvIVxtfRB4ZmbLzVq1ZtJwGpoHj
	sfj3WU717bcHwLyjU+e7AspfIjjqlsnYRUWTLK5ucsnJCZdAZPQlAZ9DW/fLfLK9
	iImjJkPwaIw71IHI9eEChk8jIpu1q0uA1ZkmAnwNsXUUr9MHFm8UTu0YIBqmohKf
	VbfXvaDdMaPE6q2jijG0f4aotfTVwU/ag+90lbf5M9o5VjdOuqY5SGXuj418Dv9/
	wV/HcTr4Uy7WxZ/r2WHrlfcsd9W44FRFlhO9YFO1KocB8NDA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992rvy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:47:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953314b4437so644478985a.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798170425; x=1798775225; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E8WVPGLdzOu/Uh8JT+IC188jv0sze226soO5o2gQqm0=;
        b=hdpb5doJtyRljgeqA347pnOOJgeh/auwXzZS49pWjNZPbUrfvtwPkA5yqKA0XLIZNL
         fKFsjusCuBAwXyL2C9/Fp4TJ/w/+i8ZyWpkPkA8qDwKR5rXwxtvm4OLhk7B+swc5NFYk
         vyTbZ23T5r3MRAg7jp7OwD/mXcYRGTACSpGxiliPyXC/nZqnj+2zdfDTMYBBC8rV9cgY
         RFQfRBkBMGdS5v35oxF2qgRcdx0qOxRt4GxcABYos/JQ8sEE14sNnyQbgsEWjdBfrg3h
         tu1UDNUMgGP9kwX7eN2FemPQnvlBtDPYEUlpgqGYfNxqhQ0Oj2bXGjSsKo6FW6ausOfB
         P3rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170425; x=1798775225;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=E8WVPGLdzOu/Uh8JT+IC188jv0sze226soO5o2gQqm0=;
        b=q92ya/kpG2h7OcnROLLWPFiKOfc8L70Le1b/XS/kxCv20hu2qposM75mrUqyyQ3hnD
         SchbnwBi26FC+tRh23Zb4S/yi0BWIHodqzGhSA7tolkT+VkyNJlgB1e/4dRs5D3MT9F+
         Qg77mVUTZ8qpw2N5hhKJhG9PANCsiyj4TRBzYLfnUf01b1aTqtA7srleg/YWaYceioRJ
         9ogxIfTPwi14lcL6Pni+aqB49oooj5NAADbEObtihpdaT/w3OAr7urcpwq+kSWnWhDXp
         lnJPuQF3FIc92dptuEa8HCrF7Sks0vMbsFjjLIc63wu9SxfacI67ESRaKMQs+domdhuM
         X1IA==
X-Forwarded-Encrypted: i=1; AL+hErGJuWn1/Dfsj5UIGRZk8uoOFQ0V6Yb9E1CJNhYtKkTLMpwj4Hw6FX+HILEvv4xyK96m8F2qPD/LypLo2Pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFLoGgUSuRomWrU/1+egYFisJIjkvqGjyhP4ktTUvUc1x1gpN3
	6iYEUmjhGPhPdIgb2Pm6bNkMGF4Hb69QUkT5hwYT1V9zuwB0njoMyyuKFLVruAD1RvobdXjcf3Z
	YLXbSQSL+sEhbmD54103IRmMupuf4PVCTrVnWsvzKTLNoPdK2U9xhq1m8Y/b+js/zO8w=
X-Gm-Gg: AZFdTZf2nEx+Xi+7Ynd50mKK8Gi4+wHHBNUszVczc4r3iAwE2yRPmHBdMZZeiv9rL3p
	YwNC6XunU78Mew72543QsGW4cMV609SS1dCH/unbsn5230kPXLpTvO28K3yp6cM8VFZaP/pHpRi
	y303nJ25CO63q/6sUljH/BzFHFLXZEF7kXYjfKKjqcpAT9rXJwjM/9i5SWh1yCeHCw7/BJLemx6
	EzWpsp/T6/FaqJamePavx9S1MdNcq/N8D5z8D02SZiQ9NFPfUc3H2YcakatS9kNQSWnsJ99QDV2
	gUaF0YWO/ZTQXclOyxiRXYAGsqNgFd83KO+ODwSUBTdnvtR09Dh63M1DNCwSFxWeSrxSfZ4IquV
	ozEm0mOCDroNPtJzM9PTbMi+UR3UE3g5veWxtZGKHo/VDNskLUDrXvKj+//tw70fAH73jlFFCj9
	QfQTLjfg+fmt0rNZWBF/xkzkDt99NLDOha6U/UfDcP1PFD1EGVcluHOPr66gPWEcGN4fsL4f4K
X-Received: by 2002:a05:620a:17a4:b0:94c:98ae:141b with SMTP id af79cd13be357-9562b36677fmr1985926785a.16.1798170424843;
        Thu, 24 Dec 2026 19:47:04 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:94c:98ae:141b with SMTP id af79cd13be357-9562b36677fmr1985923885a.16.1798170424288;
        Thu, 24 Dec 2026 19:47:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5ccfde51csm849410e87.31.2026.12.24.19.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:47:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 05:46:50 +0200
Subject: [PATCH] drm/panel: drop the unused drm_of.h include from two MIPI
 DBI panels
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
Message-Id: <20261225-panel-drop-drm-of-v1-1-a1c78fb78c45@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACnnLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNT3YLEvNQc3ZSi/AIgkaubn6ZrkmqZnGSYmGaYYpGsBNRXUJSallk
 BNjM6FsIvLk3KSk0uARmkVFsLAAqoud91AAAA
X-Change-ID: 20261225-panel-drop-drm-of-4e9cb1af1d8c
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1512;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AMa8yRv40ZyoZik2vXXk3mlFCwH7CMdKA1F1b/frY1o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLecr+ub/6yum/sOSeJWn7IewCzL7eWC9gxLZz
 jWGcRxmTXqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3nKwAKCRCLPIo+Aiko
 1bTECACk37NZIJyIxpMUBuVGoieuWDHXKR7PpTCmevHNwOioeUImTHgFfciPrHra5LVQURsSTQM
 ozbzWbr+bzUkyU1JSv4KCR4wvAwrrx+mqUYjM/juJEUDVH5v12hB2tZYLUD/lSj1XkqQKpg5gVb
 7uR/7101rk9xGEb57PjTy1bOW4iw9K2lBWkebEkiNIA4+4dtqVIkUNpl0CS7XEV/Rkvc94MaE1x
 vwCWDOa5DpIG830dX26oX0hbpphrEeQZ/gxladl5bF7+AoC18zwQ3d1SsU3DKOAL8En/ui60k6b
 4LK9HiSP0nLwwUQXU6yrxyvlnhaC74RZuY1v20x/hgWuZ9zc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: hZgx3Ke2k_UWzrbDXQCJnR3G1Wb6-2Cl
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2de739 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=a8uN4Dpj4jvTqCAPMDYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNCBTYWx0ZWRfXy+sex5ux8FMc
 miGmh2HSGkHFqAzxurbOMkzWHfmuX7jlfPtMdYDpxPwHI+3Whw77gSoIAoo1XLi9OnxoC861J+t
 ZK5jwZeL/rtRnicrHJMBNM7ByiJBZkw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNCBTYWx0ZWRfX6C38MSH6/ken
 vF77lYbbQ54luyyV8xoC6oplMsm1QBUyCkMQEKE42/KgzBNJtAFqPYlXpM+4cQzUN1YWtnuM6f0
 AMsAIOxcir2pfAO9obRYO1PmzJCez56wZES2qadz2do9a+ltDymNdEKGeBc6188VjtbcTZzP5N1
 In4PlsHYXjsf+/ZrgjawvNWdqhYAQDXFQFyeM40rG7Wi+t4e9X38++E0HdDm0MIyFjUvFSu4N4J
 AyDFIVP6L2wkniHh+hCFwLDNP/3HM7SIexrEzRxRUwnL4/uuIV4QJLh1/DyV5M+Vs1b2rP5+XHZ
 RUGfoYw30b/mTm3mirL9dHNvYzoJKY9dqwmeQI7pCHHOC7sW0PRI4gODU7TZRcnMJ9E8Sovu5dT
 /ksmKnyWFo7Eb70mUJ6EjdH7Ezy0ceGB8TWPBMnf1ttVCv+mxiKe8ZZA53HO6BPElsWzDhIE28x
 2Zy7vX/DoMKPACAu0iQ==
X-Proofpoint-GUID: hZgx3Ke2k_UWzrbDXQCJnR3G1Wb6-2Cl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250014

The Hitachi TX10D07VM0BAA and LG LH400WV3-SD04 drivers include
drm/drm_of.h, but use none of its helpers: the only OF-related call they
make is drm_panel_of_backlight(), which comes from drm/drm_panel.h,
included directly. Drop the include.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c | 1 -
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c           | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
index 83c2af1be975..fc0dca105f58 100644
--- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
+++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
@@ -15,7 +15,6 @@
 
 #include <drm/drm_mipi_dbi.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca7..19027aee3441 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -15,7 +15,6 @@
 
 #include <drm/drm_mipi_dbi.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 

---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261225-panel-drop-drm-of-4e9cb1af1d8c

Best regards,
--  
With best wishes
Dmitry

