Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594962;
	b=TM17mvVHpQdml1oL2S/WQOMeWldYKJ4/DOYHxPe+KOoHxWvs55AGQHtUo5T1V8RI2aMl
	 8TN0SCspJ/62vl2P4ahFB6TB64eHNP+m7gRvXV+DKJqWDrHZ8UedBQksJogeZCg9JdnoV
	 Te48lnT1740mpibq+//3ZIXWcFdm9FqY1kDu/m67lqqZpZHB0rk67wGDdw2FO4GvsBqy3
	 1ZnTVsoG6AQl+FgyCx7s3YVuWiIfCIGPryPVNp6UbbwdrOro+U9buxInouduU/S8BEdUO
	 Adn7Xd67X5cLt95/Qy9FXUwu/AIpSX0SagWPEA57j1JewPaC3wE9f+GIti3AShRebcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
	b=mNkjqBGhI1VPSx/tI/xYy9FumWT1/ywZGRj0Xh3zpbZRkEipXOb0jpUrx3YQsYRYw8el
	 f9kL48P8ibsAe4M3cp37q8ePkU7hBwO9HegvqHoK/wJsHCfAgg9CmBxk/8Jfmt5OV9Agp
	 gazmyjB0aL/MXQ9W5SH8CRHKsU1+W8Cp5GzymJEky71RvP6FaIORXj9Quh8KGy8i5vKEm
	 gs1ulAfzWaAyU0ELpPreuC+ZgT45+QeQaR2XAHCJOj3gZRXtxBAxvScRKahu6IQabyZvf
	 Zu4xnKVn7CiKBtK/ykknkaD+LCuYoVtFokEBolxut2LCEGtslnsgnVr+KAA7EEZ10OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPGVVsyH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRQchBbb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A4E606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A4E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPGVVsyH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRQchBbb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsuF2075079
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=; b=PPGVVsyHZ7XNIM94
	lDNqjEbVR5OwjHrJavXLo+g9pKTA3imaqS1XWD5adBCwEMLLv0HBMUd9KSKeEOo8
	niEpRPKBjKh6wr47DFTEkj9TSd2mPd3f5GM4GOBLhcg2dMdaIfJ9848C0RvA9fOL
	VdL+bSQpwF9sxKA5uNNFKngC/iRUSfnGBSU1liAKln5c3/pIX13De9a/h6nT1Z7J
	tQZCXosFm1jjVSTOFBkZJ+4LtSnPI/5qCD9YMyu6icBMAVJMGz7mZ5QRgROQd8Pt
	09qmvSIbrHZ9rYHVXQpnUsfQ3kS8OmAqYU2E1xxzxw8gUglaJT6wNhj6a2zXKe7Y
	11MxKg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a68e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:01 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so602009285a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594960; x=1798199760; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
        b=QRQchBbbCsaQUCtA4AXdEqrDTwbyGz7csiw+VDgSWBTtnrWkmv/oX/WlNwzBj9HmOt
         oAqeUVKFvUDL/bBH4Mhw7yJvxGEKciEKZjTtQXq6HvZjlwidciIgB5sgA+LMRdwXJ4or
         r1bv9oBjrKubK8fC/h41pZ5zlWXFXs4RDDTY71TeV/LgNqEkg4ydiYmqE9gUylGW+UEl
         uAc9Pg+40UYWq3iHl7BjpzLeRfZe8/ZFyRiD3u3t4qjksOsKTk5CQmoqBEfTKWJA6sby
         GOZCHB3JKcHxscnA/ohlI7Ft0emvUjCpPwJSV7bmP8c/lM3+DhYhTfcgmB/kWIDpyN29
         mLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594960; x=1798199760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fb1Td0ODBu5GZAtLU03rN4/u+obZcWzuKq4A3Ji7oHg=;
        b=Z9WHTHWub/+laVLZjNzOwF/SIeN9dPvPeh2RGtFXGkV05blFmXNqqqr5zHD7oWEUA5
         MKQGsBz1Y9V6cpx8rQ94A6XIjHF6z2CfAdQcfQjA62dzjEPt7u47TdzVawSGsGXVy9oF
         gIHHEqc7SFDDDEc1eMt4G9M1zUVhCY0n94xg0VIfWE/gXhxgpkf6zhAoO9HWy7IY1GSE
         LBU4NWD76kUCBGbFNUy+3ZOGXLHRIllJ+V57O5R5qWmZybSGymHyPdBDCvH4CV1mvBpa
         eJxdlkAkDDBWzD952dPDPrb1UiI5TZTI2A4yQIhTJU+EjOhw8hXH67e7/BzXApEQjUAr
         CWKA==
X-Forwarded-Encrypted: i=1; AL+hErECiyCBuvgY++N7xbLzBJbH7m16kHCpxCC/ps/KSCWhlybkLabbLLp/wbNKxVqUf7V04hRuRbGWkQro35w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHIqs7xOmdCf+kMSUoUVY3+nfXKwapylfZUPZ/ordemKMrDoFQ
	XvIrEdVuZ55eqDNXoyxPmaAPO3rIfzT6dfwu/Zsj1scDpt7XC3bgZABf0J2okWYeL9upJoKdZaC
	eBI7bp8Zchwy9hXvzl0k31swMbJRKAxfn2V7UhPfXedAY6S1UMAiu/r+NCtHOOYgZASQ=
X-Gm-Gg: AZFdTZfKbs9HXfcDqDTItRk7wyQN7FkxavomuV8VxkZJL81yq4Twt9yHMPFBlyg5r5v
	4jnwDHwi6cWuXbRRBMzKPH85oMiffJzJYXZK1imQjydt1cxQTAdhwxK/BVzO1TKdAceo2Zu5m+G
	a2qCOsGpXv++wMGhcMvVRTWrStG9rR0Y4tUl67zTk92bapXQ4BIbmifmLS1WCm5bXQ8OzokRijL
	S6NpF4r10CFJ2rLtN0D7p293IYfDQNdpxPlRJyuDdPiV5inKSEUBqOgBnJI2sFkaWn/4ORuYZMF
	jukFSl+d4F5auGwvpjGIEbtRlyoLa6o9UNeTDBHgBQkGw9LgbMI/9C5ZajzZa9vRYchxILravGS
	hk1df03SezRdmQbq4hcIyEVnG2Ak2q0ebtEB74ri+pX2M1TlEUjEGaV77LRPShu/sWSCEC4FOcg
	xeWsZah1jjGYbuWncnlFS13N9rDyVTGFnzuIjYzaTvt6qY6xePVrIhITYeeDQfdWuM7ksUzItt
X-Received: by 2002:a05:620a:444d:b0:949:ba09:c68 with SMTP id af79cd13be357-94f13e1cb67mr927391185a.76.1797594960068;
        Fri, 18 Dec 2026 03:56:00 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:949:ba09:c68 with SMTP id af79cd13be357-94f13e1cb67mr927386285a.76.1797594959379;
        Fri, 18 Dec 2026 03:55:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:30 +0200
Subject: [PATCH v2 07/26] media: iris: recover from a watchdog interrupt on
 Gen1 firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-7-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KzcR0wOTWj9M8nn2B0irIjJHtb6PYCYwGJ0NOj/OjYw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR80V0DlNQI91TAp29uAaVJ+i/IDK6WM6GmAu
 6yK93PEqGOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNAAKCRCLPIo+Aiko
 1b1eB/sH3wWMTicHZqYQ/ydo6fqMKDM10Q0t9Q+8I+N54Vzfpjc9O0w2y47mMzZY4Rl4Y27rI6B
 bxJyfNrSU/3jpseGb0I3O1Wh5yMOHqZA1X8kz4P+HOqjuQoM6DQ+Io/pyuJOw8+GVXuCGXBuhhR
 muXFL3ODSFRCoZZ7JL7YpNjISH6hEMdt11VltI5Y+siCgFL38r4vxH1vgbYe7GmzLh2WA5KIdmR
 zBtFWxEkp9pKeKhkfYQtMcR/tCRZMxuMKVvYZiuPeOyOVQTlcrmjUO0zbBuVGf5nwfX1hWabWq+
 fXHIfLppDkNE0XCAG6IvwyxH8jUpkCTpqEPjA34fi5vCgyxB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+Cdgl2Jjj5Tt
 occb39II+RIFwB7OmfK4osl4TzycrDPk8lEH+QVVOACzSdjfB15xdbltpvHzV8cLFnRN+njPSWM
 gQ9tKhCCvdAc2+fLeonduEavQtuXINN10ypg5MAk+UOCn3kq12bmpiPuE8PjtKXR6gTzddHRoyt
 IeehmyK8eM22B3mvVWtRA/VfGPhKquHkVXzJkNm/jhAiHqrf+y/zhdCJSIRkyFSNesN+KWtNdWv
 8ex91GXjsdvM4PFFxuS3k1vle+6MlnBzu70jY5SEGKioXDUwkDq6m6eFJJiJSs8qNgDgMcMMI6V
 aGC8d8aWdf6faq5ZlnkdipFX7URn8z/RRN3FFbBpmjgd1mVegx4QS4rJkAOynERDPnD4r0kycZI
 7fSRLNbNeYDzwEjnSKG2vVBERcuHYTcmbm/JAvNeU7wwkvBpXmqborQ49a2tjqJeYWbWbLYO6oM
 PckH40LFFUwg3nf6lgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXxOsn+KeYl9Lz
 BAYoBYXhxBvnMDtX/4oxF/NglsThakRy7Azig3GWQtCzDVKrrHnmruMmvP9vz93UHxilJ2ZO7ui
 3r89sUxlqyZrq4ZCMduHoe5lO0ShjE8=
X-Proofpoint-ORIG-GUID: SBPVaxU5HnlAnDDAgaTkyxUtnbRhtCco
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f51 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=c9JU-02N-qKmD3hRA_4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: SBPVaxU5HnlAnDDAgaTkyxUtnbRhtCco
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

After a firmware crash on QRB2210 RB1 that raised the watchdog interrupt
instead of a system error message, every later session failed to open.
The interrupt thread leaves the interrupt disabled after a watchdog,
expecting the firmware to be restarted, but only the Gen2 response
handler checks for the watchdog and starts the system error handling.
On Gen1 the core stays in the INIT state with its interrupt off, so the
firmware is never restarted and every command times out.

Check for the watchdog in the Gen1 response handler as well and handle
it like a system error event.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 73fb9884098e..b6235bf2f14e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -11,6 +11,7 @@
 #include "iris_instance.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
 
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
@@ -771,6 +772,11 @@ static void iris_hfi_gen1_flush_debug_queue(struct iris_core *core, u8 *packet)
 
 void iris_hfi_gen1_response_handler(struct iris_core *core)
 {
+	if (iris_vpu_watchdog(core, core->intr_status)) {
+		iris_core_set_error(core);
+		return;
+	}
+
 	memset(core->response_packet, 0, sizeof(struct hfi_pkt_hdr));
 	while (!iris_hfi_queue_msg_read(core, core->response_packet)) {
 		iris_hfi_gen1_handle_response(core, core->response_packet);

-- 
2.47.3

