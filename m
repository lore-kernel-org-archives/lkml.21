Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724211;
	b=J+9Kvu41YW5wxFxWlOyfWr3P55ay/nu2CylD9esMPhdXnVtnWi9TML3ktszV5vxaqpKF
	 kQnb0+ntV/xxigUEk/pKZT2T/xg0GxR3ds/+CLOIjWJPJ877CNYrOyEpBE2J5yx3Ukk1I
	 xcS0UyoEa+BOP2MtkDRqiqnTz+16iBAoH5ew+caA3ZGuXcS0H04tWCFQ74N+zibfRSxjC
	 Mdo0fvaGgYRchQwahFxvCm5yqJgORVnBNFr2yDLEWIMNdX4gOvpYg3aXZHZzGs6XbMYku
	 aa0ySaUeVJCti/8UaNHeehurEgkzlfHWuh4rXtMdXLGQG/iHjSIexyZjbsUquuNpD8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KN2eaEZ9DjYXE3jyyhlD+wHnPoe7yvh9bgB7UQ8w4Os=;
	b=F/c2/SDpIfL0emMzglEECxfiap6X5Dj12RpGevuaGYFK4T3Wt1blxPZC4JyRNPnMeffE
	 t461pPELAzJsEHlNENS6lHlaq1wQ6OZRYEIpn3jRef6LImmPvt/a/w7olsBCyN5eAZPJJ
	 ByjgKhMl4HzeImSh996LJ+s/Hr4WDQVSJR3nINkNG6JqLZ0aqn7MiDOQ3Cp+fi98DpyOc
	 RTj/+rD76nPNXHsVVXxyC0Wl8wv4F9+0mBcLWttW8n8OsuaUYdnanxm4HHRcFe17kseE8
	 E1yz2eoXZz9FE6LX58+fObE6oJTU8sExGJhbZRxTBp9ZoTdDTqtoHBdlOj0k+jznl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lx+x1Ak1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccPtEbhL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B644606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B644606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lx+x1Ak1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccPtEbhL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B854ibw1189265
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:03:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KN2eaEZ9DjYXE3jyyhlD+w
	HnPoe7yvh9bgB7UQ8w4Os=; b=lx+x1Ak1drwD3DXwyCoFD4ISa0NkVAGvJAFmnb
	kDuINQR9VwG/KXCwLMyYlRXX4u47tPmVdEpf4S61TvZPFLfkoePQgWZlTQnj3V6I
	lTnifH29raoBilmzxRU/M9tuD5lzeUD6Y9WutjKY6YeM4zqXeEF2GLJvmjBVXdBr
	RmyiGDdSoS1YUSGBOPy0aHrZXj6dxs9EVljM8VZG4/HSicIbH2ytB7iZgBS/E0Mg
	2OsPVCAE5yAOXE3Ni44Fw3Wn/+LWUhy7f1N4oVxqaAXOFQ2GIVWjqelM90ICrqCQ
	mdVitYKcXSWEzI/eo1CbQ5tiTEeM+TQqFBae2SEvChtEvzBA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea93de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:03:29 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9907539aff7so3287850241.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724208; x=1797329008; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KN2eaEZ9DjYXE3jyyhlD+wHnPoe7yvh9bgB7UQ8w4Os=;
        b=ccPtEbhLURSpGtoUybw9Qabm9o6PvDdIXw0ULR2619mJ3i6Dfr8aBJ/jU0pyfu1JBn
         dq4LUhVRGr10QNBZMTYiU/eaJbIPkb+fFxnfrMF357zUaVSXIFBranmw9jxg0Dsw7+PI
         prDK8IdDZ+/ghOHup/W62bkrKo3XXwmjBoXunga5piQpi4mIROYCjFp0yT/I5Fes6Rou
         l9dmXQU4t0DuRBtRO9aLDyaGj06J8W2ppVEE7B+rUSzWp+t2RaUpkZfINQz4MlUlMDni
         Gke4qMBw5dVdCyC8v3bdVin390huWa4VSnE9w48FltNgx6tXc1SbH5ycyaLoj0D7Vu2k
         xfRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724208; x=1797329008;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KN2eaEZ9DjYXE3jyyhlD+wHnPoe7yvh9bgB7UQ8w4Os=;
        b=07raQIi0UPb3a7W06FBWqH5ocuv2AT8EeNbvvg2eh2yc1uuKr+jhOMLwxfFhJmT3lA
         9dD6JMgdeArv8LEkEWt1k8Rrq1XabRSqMeb8K+B050LQHCIBzH9ZTXmg3tmHz8zpkDCl
         ULk8rzHD/y9E4o8Kwx1uysz4pmIZ4S8qofQ+LkikWlS+C3ihL9H+mUd/j1iLJnLCl3Bl
         SKr9j9IFyFkPC26pIimE3hF0Bnx2VXgJnBxsaUaWuAh5av7GrSsdQ9aJ0BcJecfdMua6
         Ym8yUUvxvDW7bYWj/k6M4AEi8KenOQwmdcdfHCubWSC1DnuOaLsT4eyIYG6MtYtxfzt7
         jfWg==
X-Forwarded-Encrypted: i=1; AL+hErFu7E5aQn6e3WrWYCIRNWlYYOZVXlIyxDztw6dxg+6j94d9j0o7VOuYwWp/sXYxA+PTsL8usvPQh6G8OF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbQrKukLVKDgNggm5K9vrXUHaTho6uDXD3PdRVZIm8+SSYWBKK
	1sSyiNgBAsS1n48cX6HYZqyKi6eFpVjaA7wSpMwbSES1nMvgCf15snc0SdNcjJCQ5wNzSCEi2OA
	q1xS4PqaMgsHdpJbmxQ6WLqroNgn+D9BG2tEFneTqllLxvqoevYH5DGLRv1X3hrS+Hrg=
X-Gm-Gg: AZFdTZeDlohyZo9kuJKaD31E5RDtrpjnlmdnuPqxIHf/a4OjCixKeQa58R/XbqYowqu
	+Bu9pU9u5rQr3NndktlQ1KUCTI2J17tBW0YolWaxRLzkhgLRe/3D3uC0TerSlPXjTnff78Zbb2D
	DhQq16YSmeO34ZJQZLZrPFbs9RtQsySYDP75XWlJzPHAWBUcLh9TQcx43IXAreENiLbswzb5rRk
	F5TNugxmb5R29IWBcSLpgodHGFRSITNukoJ1YRkaEreDExelOjXYO3vTKiSMktzCfYMXs69QLnW
	wuelv6y5LIe1GF4ncVRcjetF+wf6ZSCSeRLVRPEfzNLljB74cp4adM8nOqgx6o5QyR61/oA4NoJ
	i/cmc13JDTHVisL5fwL4340RucHnSyAabKYyGAi919NI9HeUQA46MQi0=
X-Received: by 2002:a05:6102:32d1:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7daec80b38bmr11989700137.22.1796724208116;
        Tue, 08 Dec 2026 02:03:28 -0800 (PST)
X-Received: by 2002:a05:6102:32d1:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7daec80b38bmr11989676137.22.1796724207467;
        Tue, 08 Dec 2026 02:03:27 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm32977648f8f.12.2026.12.08.02.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:03:26 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 12:03:19 +0200
Subject: [PATCH v2] soc: qcom: rpmh-rsc: Write the sleep and wake sets
 again after hibernation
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
Message-Id: <20261208-soc-qcom-rpmh-rsc-restore-hibernation-v2-1-c615ddde94c2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOTQ6CMBCFr0K6dggtFn9W3sOwKGWQGqEwA0RDu
 LstnsDNJF/y3vdmFYzkkMU1WQXh4tj5PoA6JMK2pn8guDqwUJkqpFQZsLcwWt8BDV0LxBYIefK
 E0LoKqTdTMADqvFDnU426sCK4BsLGvfede/ljnqsn2inKY6J10fLZH1lkzP27uUiQkDdNfdT2Y
 rU2N8+cjrN5hWqXhiPKbdu+i1ff2vMAAAA=
X-Change-ID: 20261120-soc-qcom-rpmh-rsc-restore-hibernation-e536287de56c
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4662;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=XhV/5gwsUSAtiUtavkqm6Hq7BwNxz5nNrChMxs8+P4k=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrF9Xs5N7pT19P9EdegbmTkpDA/ysQgwBxclUzo
 eLR6ZXcXIOJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxfV7AAKCRAbX0TJAJUV
 VqsUD/4+m37MqS2MQf73midQ4NYdENYxSF92uw+oMmoHHXh52JQA0zdbXgc8PqAXVVMRkuZgToz
 KXqdhhycA5A0nMP9EDBk9HjndYp8HOoU9uxOyi/DeHK1lijJOZbzX/R5+RXIDFY3AFzLRbAD4UD
 0eMyogI7alDj7DAQh/whppLa5Pf/S4uzjm/nhUQj+EDMq3ixr5n8ToxiWfnCOtc6KvJEMc7OpaU
 tUHUkAirYE3eAihcmDTqvRSKF84EDIkluzUAv4jdLs5UGlyTrtavNmVz/fqXkts1pH5BXepaUH2
 3/GQNBGccqxTW1T2D/LgSbY+r6lVNPVFoUI6kmZuUY9lt3398l5xA8uyWoZZf9e8C7dEAJa0k+a
 EZiJnRIB77Exo0tjFqfFFxAAo2RLBhyr54KmcKVkoljtCxs3vNDTgQbksdoCBZy7mCW530QmqZ/
 wJ23RQzgXhPHIyBysMEMUtlUAb+OGpsJNVStjesLyRGTjTBPIU5b/ZLUT4mN0xJZD05O0/cBJXQ
 /QTINP54k8oPkwFypDlnTVlQWnF4Ej0SDxRBH5j9thw81NUuaXSS4S0DR9xGUomKsNCKjMbzk0X
 JsINroHDBhnIXAy0nSAiAz2J3z17Pdl5SN1V0w33IYFt+YPn92RwgC1II3Tl//5mISj3CohuNbN
 XdT1z1ULOssg+nQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX2V+hwtFfxmjw
 J8PSVTh+bmjaPFpQnZZhpod+ip7tYw1fEqUJPM11uNv+Crjupcq1IjEEmk/OSfCRzECsOySj6BF
 edYVjvRBpA8bXGkyQwDLxxL/dJaFPJjbbdomhoHS9+U/XpSubf+KyydtDKExpNtEh9HkJjdd3+1
 1ZzBIWyIHAiOZZraVgykh7ufcjVZr8GvGoGGqtgo4qAcpprkD7yHer6pZogTWcQRolgo+1QDWDk
 Xn0AlXU8tI8+TRfWnhwPqdUAiBjzz8NcBtRQg5FuVBahi1NPCzFQymMLZpxs4gS9JFcWePKFDOR
 pa+bC6Gp3qAexX/DYAjiYwCKA8uhR+fh4Q76mt+UzaxOA+1HDRBvh1dt5MuLIjYFYuEjGX3EFr9
 AMBfNEd9CytTzesq2jquA038Bbt9wptAVIx2g32IYiBAmpGlvLk24wiRrmFE2Rx4h/hX5xoXlNp
 BaGkGA/K+YBoDSDskTQ==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17d5f1 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=5pFp2SnGvr_0xZnE1aIA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX5M1MZZG+NBrC
 92jgXCWs6bsOsKD3WrB3EdfmVs3io8TEXdQjOFGdcwdUPPgF3izEadi2C+34AetdXC6eBM3PxAf
 KrFN5Mqyox7XBDh3+M0uBJdLbP7rZck=
X-Proofpoint-ORIG-GUID: jox4WwpzaXD6bsrilIVOpHR5XY6Z6N0A
X-Proofpoint-GUID: jox4WwpzaXD6bsrilIVOpHR5XY6Z6N0A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

The sleep and wake TCSes are written by rpmh_flush() right before the
last CPU of the RSC power domain goes down, but only when the cached
votes changed since the last flush. A hibernation image is restored by
another kernel, which used the TCSes for its own votes. The cache of the
restored kernel still says the TCSes hold its votes, so it never writes
them again and every power collapse after the restore applies the sleep
and wake votes of the kernel that loaded the image, until one of the
cached votes happens to change.

Mark the cache dirty from a syscore resume callback, so that the next
power collapse writes the sleep and wake sets of the restored kernel.
Syscore resume runs before the secondary CPUs and cpuidle are brought
back up, so no power collapse can happen in between. A device PM
callback would be too late, as cpuidle is already running by the time
dpm_resume_start() is called. The callback also runs when resuming from
suspend or thawing after the image was taken, where it only costs an
extra flush.

Active votes cast by the loader kernel for resources the restored
kernel never votes on stay in place, as the restored kernel does not
know about them. This only fixes the sleep and wake sets.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Mark the cache dirty from a syscore resume callback instead of
  .restore_early, as cpuidle is already running by the time
  dpm_resume_start() is called (Maulik).
- Mention in the commit message that leftover active votes from the
  loader kernel are not handled (Konrad).
- Link to v1: https://patch.msgid.link/20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com
---
 drivers/soc/qcom/rpmh-internal.h |  2 ++
 drivers/soc/qcom/rpmh-rsc.c      | 38 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/soc/qcom/rpmh-internal.h b/drivers/soc/qcom/rpmh-internal.h
index 39441a25af9b..91a3e1393852 100644
--- a/drivers/soc/qcom/rpmh-internal.h
+++ b/drivers/soc/qcom/rpmh-internal.h
@@ -8,6 +8,7 @@
 #define __RPM_INTERNAL_H__
 
 #include <linux/bitmap.h>
+#include <linux/syscore_ops.h>
 #include <linux/wait.h>
 #include <soc/qcom/tcs.h>
 
@@ -133,6 +134,7 @@ struct rsc_drv {
 	int num_tcs;
 	struct notifier_block rsc_pm;
 	struct notifier_block genpd_nb;
+	struct syscore syscore;
 	atomic_t cpus_in_pm;
 	struct tcs_group tcs[TCS_TYPE_NR];
 	DECLARE_BITMAP(tcs_in_use, MAX_TCS_NR);
diff --git a/drivers/soc/qcom/rpmh-rsc.c b/drivers/soc/qcom/rpmh-rsc.c
index 02b74c510c3f..aca51f7d8cb2 100644
--- a/drivers/soc/qcom/rpmh-rsc.c
+++ b/drivers/soc/qcom/rpmh-rsc.c
@@ -1058,6 +1058,36 @@ static int rpmh_probe_tcs_config(struct platform_device *pdev, struct rsc_drv *d
 	return 0;
 }
 
+/*
+ * A hibernation image is restored by another kernel, which filled the sleep
+ * and wake TCSes with its own votes. Our cache still says they hold ours, so
+ * rpmh_flush() would never write them again and the next power collapse would
+ * use what the other kernel left behind.
+ *
+ * Mark the cache dirty from syscore resume, which runs on a single CPU with
+ * interrupts disabled, before the secondary CPUs and cpuidle are brought back
+ * up, so that no power collapse can happen before the TCSes are written again.
+ * This also runs when resuming from suspend or thawing after taking the image,
+ * where it only costs an extra flush.
+ */
+static void rpmh_rsc_syscore_resume(void *data)
+{
+	struct rsc_drv *drv = data;
+
+	spin_lock(&drv->client.cache_lock);
+	drv->client.dirty = true;
+	spin_unlock(&drv->client.cache_lock);
+}
+
+static const struct syscore_ops rpmh_rsc_syscore_ops = {
+	.resume = rpmh_rsc_syscore_resume,
+};
+
+static void rpmh_rsc_syscore_unregister(void *data)
+{
+	unregister_syscore(data);
+}
+
 static int rpmh_rsc_probe(struct platform_device *pdev)
 {
 	struct device_node *dn = pdev->dev.of_node;
@@ -1160,6 +1190,14 @@ static int rpmh_rsc_probe(struct platform_device *pdev)
 	dev_set_drvdata(&pdev->dev, drv);
 	drv->dev = &pdev->dev;
 
+	drv->syscore.ops = &rpmh_rsc_syscore_ops;
+	drv->syscore.data = drv;
+	register_syscore(&drv->syscore);
+	ret = devm_add_action_or_reset(&pdev->dev, rpmh_rsc_syscore_unregister,
+				       &drv->syscore);
+	if (ret)
+		return ret;
+
 	return devm_of_platform_populate(&pdev->dev);
 }
 

---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261120-soc-qcom-rpmh-rsc-restore-hibernation-e536287de56c

Best regards,
-- 

Abel

