Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329074;
	b=zNdmhbdkspyTpIa8iERfG92nR9aGzFvXUWb0fE8ZrxuDFCOnO+X3Vzo9WqacgbfXhFWj
	 9oo4sgJcuCag5HaJuMbmFrHSYM961/8rv3NNulQh2Lc4NCZvUdnZ6bBUHAfHInZDGzudH
	 tOIXQvXw9zwnYGCyTySkYPpMhKEYyZq8K9o1rkmza2fles1oDgbVheAPMZPXnSakaI72r
	 TqmhkcmyTvkO6cYNhVpXeLJbL4qTNe8Q3yocn1gY9bMCwM5xEsSFzmVBWjXNqzrAKooXV
	 sXczF2jF7iQOD8FA0ITgQTz4k7SXKNkFjitZnwb595+8EwO+jdtMUZz9GsQJPJ7Z6Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
	b=xpzSGAr5QXr64ysV/nKo8sh2BcTZhpuS4syTGy7yVTXxLnizRhqLmo+fP9Qrug7u8jsf
	 QsglcRov5vdAIaqQQAgJKZudZh118yroQ2N3PX9/5iO8RkdrQH8MAQzVlD5YX0GCnCkpK
	 AZ4RpvMiuksrbVqkAg4G86csGksmLw05H3ofNvbiV/t7wX/5OxxRCdYYxMLUggQQGIrNx
	 qUtgNn1bFA2hZJZzIIzDtKksRrZzNiGEStozOajkFi1CtLxcc+ulIDCn5Hz1ygIL0SdXu
	 tHs3B6sUG6sPf5n8fIoVuYZgUoiDGwVm+QNzRVYUV9B8ZVQOpYAQGT0NdmNuw8DheiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIuJuUWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZQVUVUj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB4C606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB4C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIuJuUWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZQVUVUj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8nhUp4125905
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:04:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cLj8fbnquegxVC/WI2OEjk
	E8VSjBoLZiuDky9fADwqc=; b=TIuJuUWYdObiHPPtKTbCQPjmJAGjykHjNBCJ9Z
	UfCo/KyqBiAcjIlGDrX5DbS0NGyhIc04JSyVAa25lBoVDzjKw008AtuYAU1NUJKZ
	1hzlUEdjM9VIQD/bg0mhzoSXS7p/ntsi8uhjAFYxC9pmfnP63WmWsyZsbF9g6RJ4
	n14EjA7GSAVY9gOE8yjpU/+4d8J/Apug/StchyaCjaPvR+gAu65IMo6gycT/SvJl
	YoEHES8zk4yA2tm9Q9AlWRl/tHtEpLLQuxdNEB73/Fyk3hiI4+IBxU748sw0uuWa
	LE7GS7UarOVAxM7G4SgNtNk2aBFtBSFYJ/1Sir6dBTk2/G/g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf23tx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:04:30 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so393619b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329070; x=1797933870; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
        b=jZQVUVUjCBqoBjDYtYFzjkQP2Et3XyiQ3Nq52Bh/qBPZFKIZZXPKrg4BEyB1EBS2Zl
         huUcmQ/g/TQCst+Fagn++iMOt6KT1AJV0/PPmJ+ukmPoOeM/ZtcZXLpGmgMkD9JGrhoN
         pG55+4iwCJfaFSeSkzndtFjIUW6isW9t40vWC9k1YhqMa7mV1D8YErbR9Ixb+vZCFUhT
         u1idk42I1Kx9Xv50eMMqzUEyPWtvV9UE/02QB0H2QTyfE94DNkQpytUaglVEAtzGJoIQ
         aA7EwJPeuio6rNTqekZoECsjpIPMPD5p2mU4BI2jeSSGfCOO2TEwxCLWMlObA3/Q9pX7
         idAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329070; x=1797933870;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
        b=mKBTvKxBIJ8zPEPZpYLfKFLiG7S9oU0A1TDLaq4pzTb2g+PhZbxUr/u1NplNpspJNb
         hFcxu05kt6dJXDQHTVbszmqgemOXisiZ27nN18ouusX5QTHWjwqN+NfQTLnk8a5PW1zT
         qNpMGYjiJKurTLA2ppSsa91oBjAbnZ8YMQeGcLLtfiktVFGaHO50cggUe0xWWcl85dxK
         A/WWZWFHC4W/fSoLskasJLt/s/YOdQjL0MnGphGqopy0gacZXRcC+q6FzDu8rDhR0S4t
         fcF69xLmhnpzJ18NYOy5imovnnTzasCr7MCWr8VHeI1iuf9m9hrYBcazWghAfpnOzhH7
         hgxA==
X-Forwarded-Encrypted: i=1; AL+hErHJbN8sgm7CmPYaEjtV//cDeUoVrcNw59J42+1Hn+vHVsh/yY4emekLTz1MG79jiYI8HK+boTin6Eu+0CY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZuEWRsp63czybZuztOpWA1t4NLTKcnc0axhiA+lQ1ZT1+f0To
	nuclzsl7HPvAtU1bnh8pNsMyo0AHZMGs1vD5O8iLlOVxiNav3mNYQG9xchCOP6Zlh/AQhoQCx/p
	CgI1Romc0W9j9aXAGkygJt1DUFkYAZapfC/Xc+3bMJ6D0xLtQxMu9qzpVfhKwSwQKlTk=
X-Gm-Gg: AZFdTZfRqy1n/4BWPi6bksMjpwt+cy3ObbINWdAcocS3FhO9SWDJNzXljzHgfPn9PIT
	/FaODhCrEmwZlNAa7JZDv5korvcJngHwixJ/brxIxOnGflD0/bng3o18hysHl7//Jhh3zlIaxGJ
	GdxCZO4P7HFJW54fneK4SjUswMBsO0oNlTSs/N/nmTW0ZrDUTlIYEwLsuP2eh/wbBgLwJPGiJmi
	Ps81QvX+c+eim7HwRoa6logSVteZQPwJPLRlKk4N00QMw1eJ9drB3fnXJ0AktH2BknUrmsi2l2H
	gS0O2pXmGOzDWvbNWqeabQ0ilYMeGvdxl5kDjv6f0hQM/0hA8urlj//7WfPchbkS0CL0OJ3iLai
	SvSt4KnDveWIyaJIFZPSKWvIYm9NerOUyar9DIyG5lvhYUsJcsjbCQ9/AlfhIl0m/E6wIldn0KW
	MYPGVwE7lGPw==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1419178a91.20.1797329070029;
        Tue, 15 Dec 2026 02:04:30 -0800 (PST)
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1419155a91.20.1797329069495;
        Tue, 15 Dec 2026 02:04:29 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b930521528sm1780125a91.4.2026.12.15.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:04:29 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:34:05 +0530
Subject: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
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
Message-Id: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJQQIWsC/x2MWwqAIBAArxL73UIKPegq0Ue5ay2JhlIE0t2TP
 gdmJkPiKJxgrDJEviVJ8AVUXYHZF78xChUG3ehOadUiW0F/OYeLJ3TBHGjlQVoN9Zb1QF0PpT1
 j8Z7/O83v+wHwhuLTZwAAAA==
X-Change-ID: 20261215-efi-null-and-lock-fix-dbcd7fe28d67
To: Ard Biesheuvel <ardb@kernel.org>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Matt Fleming <matt@codeblueprint.co.uk>,
        Sylvain Chouleur <sylvain.chouleur@intel.com>
Cc: linux-efi@vger.kernel.org, stable@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329065; l=1320;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=XtRhBzBlZGV0nXTaLL5oycdmeyIeWSqDXrsVjDPB+qs=;
 b=7Zg3/Uch5Z9j/K9SDlVE/T8YjLqQgN2CXc4Px/pFIQguat7r3mkpgCPuUEpCH8bxCVtOtQFAK
 7yRA+3TZSVXC+FaRG+Dw/J4mD9MftLOCbU/RsQRR6qoKXDJUQ8/bnMI
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2110ae cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=EMC_cGH7r8lbL5LBQxwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: 7DrwvofPhT-makXVt0nfp9Yw0e7q-N7t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX6TB6+oK7Uakm
 HTHJiyWSR2916ZBXo9hCnGbVmtfyhYg3WmU3kwhvvIGIRsQWb9pjGA4qGuk57EtKWTVMjqaA8lP
 h5DY+FiJLt5uGJkExRuvt9YsNAhPFH2rMzlxPs2VP4L8/nYnmw+KvKJN7x4Ak10XxDm7v8WrSSc
 VOyKoWJOovx8Fq6JlJmVKxeHxYOaYvpWROIgLtpsDGjme7X+vsHAqSB+nojNdmo/PeoiQu2O+7P
 Dei02TiqMz7CdiTurwkZbVY+6G3uIbEeTgScoZSpvxFymlCJweEeF9eSOvfadRWnrQnj8ZRLY9I
 WoZ3XO/NRMPCMCDsICOYTRn4CREL2+xWq6fy3QMnqb83PISP0Viq50RSRecJD7hL5p8CX8vr/En
 TexbhiSk+h4XUGufwSEbxZbN72f6yWQlIg5O5Ahlz4BfI1cURDCFB2HKw01TscWbedxRdBfeIP/
 PCsdq0ASpi1h18VmdKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfXyX+TZldusg3G
 BNh9jwxk1v8lHWURFs8VejLE1bQQ75AvDLd3D5vbYgaYi+rwgOXPGXTpsm1qpRGFsVjEqFzs6+D
 XBcxm0AxqRn7xY4MfHB8cvPnyqjiVjE=
X-Proofpoint-ORIG-GUID: 7DrwvofPhT-makXVt0nfp9Yw0e7q-N7t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150039

All efi drivers call efivars_unregister() in their removal path and enter
and interruptible sleep via down_interruptible() when an efi callback is
already in flight.

If the sleeping thread is interrupted, efivars_unregister() returns -EINTR
and the driver is removed resulting in dangling __efivar->ops pointers.
A subsequent call to __efivar->ops would thus cause a kernel panic or
crash.

Use down() instead of down_interruptible() to ensure that the driver is
not removed until the efi callback releases the efivars_lock.

Fixes: 21b3ddd39fee ("efi: Don't use spinlocks for efi vars")
Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/firmware/efi/vars.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/vars.c b/drivers/firmware/efi/vars.c
index f9c28fbdb26d..5771a09b060e 100644
--- a/drivers/firmware/efi/vars.c
+++ b/drivers/firmware/efi/vars.c
@@ -105,7 +105,7 @@ int efivars_unregister(struct efivars *efivars)
 {
 	int rv;
 
-	if (down_interruptible(&efivars_lock))
+	if (down(&efivars_lock))
 		return -EINTR;
 
 	if (!__efivars) {

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261215-efi-null-and-lock-fix-dbcd7fe28d67

Best regards,
-- 
Harshal Dev <harshal.dev@oss.qualcomm.com>

