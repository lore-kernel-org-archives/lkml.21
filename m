Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317488;
	b=ls9tiUsuPXcsZ53jJjqpXfJ4LqKwuj/RCWUWk5UQZeJ9qNA1BcCBw6fvHLgIctnBr3cB
	 IQ1RH7w2yA7MDU0bwiE58XegNfwxaxED1FqdGDV097rMRDUtzhE+Ke/DVVYuWU0xaiTDN
	 lRZ+HYjnRZ9YlBtkrX0ed6hpusID3vFfrC4fDRQnxxSBRhG9I7ABlk0jQLAFo8FXA0dwu
	 cewQGyGXNoDH/ER02nNh07atHK4kTDFE9VBfO8RNmJp29nZSEv+CTO+mvwfJI/EezPlao
	 3vosSCeg3tmcBSdlsP8EoAnwZpIHOrhlBLMc1ebtkdwEvfu4kXVT4bYl3joRT5LHUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
	b=Gd7aCPwZP7htIWUt+fNsoZJeWkp8IiK0hkE93+ZyD5dn6F6W8v2+6ZebLPL2Z+2WwLMU
	 0WRIOxYMlDe8Xnn1mtjEk7CwNUZf2dZP5BqqgE4zJxwU2u3usheSjItGnJZBYE7e8VB9i
	 +639P73ggnWWPrIBrOZ0NvVjg1/ZDXVgwyZBYv4iI10FtAERR9X4IwW+45y3i9YTe2x0A
	 l1ayKE3nIvbP9Cs/iFNZml1lozH24pW/ozMIQxJdF2PPMHvRREbgxL8aV1ar16huwUpl+
	 YbQNawbAk9cI9zh7iw4hqY52HIvhSqBxM2Zp66vW4ZttJOb3dUQbdDjIaSVKUR6/L1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXpwB70R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cetynF/o";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE5D606A33F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE5D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXpwB70R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cetynF/o
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fmske3831054
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 17:04:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlS
	Jd2xrQqY=; b=fXpwB70Rj0/n2Ujn7l/iPPCAQnpwsPheyE2gORF47GEhDbd6KIq
	DQH3UR5FkOWm0ISkxMFl46Qi//3+vvZUGQvzNVHypjCkpL1RockArrMuG/qhcN2W
	ZGD7ThFTbLCD7Sjuz02FE7aQZZRjeKx57l1WCVjxprGMFY5I9/wMSRreYsfjpUkN
	Fr41f7zFsIEToyYICQ7vzGaeej8vhlY53+skhmgkwrsUap//zemYa+eIaBpCj3C4
	p9DKI1WsagNtyDafx/6vicdZX7XxxXx5/JYPG9J9e9UUoEA1d0LfhXnR0GTQd+ac
	duZa4cQc4kL+o18SqYDnmkt82+ai5NAaF7w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42mvr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:04:46 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so3708879241.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796317485; x=1796922285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=cetynF/oPgLUkvOjmxfb2bG4Jmt2eNr0z/mxKhl/1SEm5AYErPP4cyhZuIyH+c0IBB
         VOGjWE43xLOyQKAxfZzpdigKqv4RgIgkTs9i0yLg/zkIUcr6IK4foLgNbc0to1MqA7kc
         yhJ3OjfTKVpLyQOuIBMi8clwSmLRgfTijmA1q9gu4l7DMrP42f7Og7nWCF9EjHc1P0Tz
         Me5weOl0/LCTYzLdhTy03mx+zCDgBQnyxm9SADtBym1x28Tts1FEk4dEF443liyz+3vr
         AsR2G5COBkMwEPxSXhFB66+RhC0YvVr8VMOnCrBlz+cbWl/OqF9UA/x1DgYEKLLOiNg+
         B3Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317485; x=1796922285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=AjI7x6Szgh4B3EwFPph/vB9e1yIzg+MRIfa+/zZLA+ocS2qIhXYVtJhtSg8HFqSfhH
         z8DScUrgEJ3605SQKoN5OJ142U+Mji4i+NsQysW8vgKoDOPTlgSI03Jl/6zGAbii9rBn
         K9a7/qaEgGzwUYhohqzdq/8ih/GIJ3SgBOR8ZbTFtVwdOdzcc1lOITjNpomlQaGMrNy/
         jVofIAfTh7YDkg2OXllxApLmMprOnS1u7rDP7CpGmY8JRsSWW548h42o/Nh0PoEadKwR
         a7gUmYwal7LxWG1phKw54kNffxVLHA71wZxCgLPS4zM2x17EIpUgukbHkw5GAcRw8fFQ
         v/hA==
X-Forwarded-Encrypted: i=1; AL+hErF1AKeHK4L2nXFatNhxyYX7lOzX5A7VFtE5kc1JzLLxqhlMf4gboR9cntgMQg0XqyQkBtoC4Vetwv6ZJjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gfAbIf76JLaTEzYYY0r6hDgOu6V27iFZo04Gl8JO3+T3dZGEr
	s7b6xDoZYu5n+ynDDKiSkylW0znitV8mB1+NYgN7AD6G2PrzgCcNEM33xgmgGmQOByBEN0lAFQe
	jVRGg81DfzeNF2++n1HaA0Rp8MnXav+bHznna3bEp/0SGnLtzU/eOiHGpg6/KfOslAy4=
X-Gm-Gg: AZFdTZfFOFrRaTlWL89To2IsvIH1fI3s9bpsMcgeNSVlGdV/H+Im9j1BWSuCJnTDaKz
	PIRlQ+CF2w2x8ihXr8ER8wTnOQqWWn6rvlj/rFsEkd81tEhBCmOXLer9+1YSigIrIJnUOWzaYPM
	XTHuwT0seNskovkE3+QgyaglhtJ6hRMBSN9AekZq7zGAEB0ReRhtNpfWzHz0r03U1qMcTOw50vp
	iymWjkopl1DBhNsUeA7KVm7aDRp7eowc6DO/stubwdX8r0mRuw2xjJQFYZIx97nzPA/EcvGk/xq
	PgQI99juXUJTo/+c8R3IMTYCjkNn3BlZ7FsnfLjwlSc08ZcfAwNeeiAiJCsfiw9xCvv4UenEBw7
	Hdt2adUMaiHpn009sxRCJtbwyA1hBhGIPk/L2isOJh9WhUEK5fk46/puGJ212cWLYKkWTbQVLDT
	r/IL9Fk/Hi4Fluq+4a3VOS0BPf1EfX990=
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340995137.25.1796317485255;
        Thu, 03 Dec 2026 09:04:45 -0800 (PST)
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340932137.25.1796317484703;
        Thu, 03 Dec 2026 09:04:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm32133a12.6.2026.12.03.09.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:04:43 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] driver core: fw_devlink: Print supplier's OF node for a pending sync_state
Date: Thu,  3 Dec 2026 18:04:35 +0100
Message-ID: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11a12e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=BbXBxWs0C9zC-EYhXv4A:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX7ZcLljtKy61y
 MRbAD07ueU/ziyIzPjRaS5Pjk29SguUCoaaVMVCQmNscwf7y6TUUPF7zWa33qNBytZQ/+63VmFw
 wyLHR0lop7FLzHjkV96ElEmhlSKI8eL6Yf3fnSDnVAqwvqs79Md09U785r5Q7sb+6fEV+X7BKiw
 4fH8rRnDkM6HuDNHr79v/hhUKBSSoGGC85sXd5BaqnyIrig/uE4ljVoQU3U+gvWG0HZe1/D6z/F
 31rRuv+KFZUp9fnNALHUZF8kNzSUVl+yD7Vim8ZMd0fhRaz5HdguggZbQMKP4uf4tfzm+FTHUc+
 24zEl3gJ9YGpI0zcCe4EqDK1yr7+XOm14gX/0HLdbG166p9/rwLUi0w6c3d4+wpSvsl22TViUZH
 2oUz3hY09wZAgW6y5psE2Z2lrC6JzQaSosRplmVykuCYE22GrW17InqTBEMOyC47jizf5lBVnXi
 uL7wxoyLS22HHmVN0Tg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX7mLJyUH/niws
 WK9y4RyGeXxTr6iQeT0bMY0o9AP7xOpy2cwj3DU1e2rFmHhsOKT/53fvCCirGx0NcQ0vQgLOcoD
 RUAuSmffh6ag25ngJj+d/H2/PAsjkm8=
X-Proofpoint-GUID: mqt9T10ijNHm3_yzJ_p26dIAnZQAPVIO
X-Proofpoint-ORIG-GUID: mqt9T10ijNHm3_yzJ_p26dIAnZQAPVIO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The current message that is printed when a supplier is waiting for a
pending consumer may in some cases be misleading. More precisely, when a
supplier represents multiple providers that share the same OF node, one
expects that it's the provider's device name that is printed, rather than
the supplier's device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
have access to the provider's device at this point. Instead, let's improve
the situation by printing the name and the unit address for the supplier's
OF node, as it's a better indication for where the consumer belongs to.

Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..4737a6b2de86 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->of_node)
+			pr_info("%pOFP: sync_state() pending due to %s\n",
+				sup->of_node, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 
-- 
2.43.0

