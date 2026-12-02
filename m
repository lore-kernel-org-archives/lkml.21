Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191775;
	b=zww/JysgiEtXBiXKyoAuD6gwrLZwQo1Xi9AOzZN+gltyzchE+W/m9Zqh2Fk4HaCH7Sth
	 8fw6MFYNLTAZJSDljv/kDEBoYVSur+q8iVvgIaJpkZ4GiQ63MEHTy8oTHlTEIyDfFrsYs
	 AhkGSHGA9v/QJmjFUrQG7HKn+fMoPaIGSeE3o/TqVVK5Uy2SnzxrBZ6VTLPXWX6wqvHxc
	 Bs64DsO1dbrBpHCNvXqvvCLKNdMkGGzgUoGHaNthALyK1QU151ZURz3swZo/v4apCwyWO
	 CQhb6L98lhG075JwK0RyW8TDY6EcFC3auzIyfBi+v7cj61ci7eWJikQ9SqJcrTaNtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=;
	b=kp9LGOdK8PSgshsifFbfjFF1B4og8sNK8Wjj7mLbHks/nCyX+gouc0S7KC0NVKymVO87
	 ndtVa7sKSuERKuOEqTB9SYGsQJs1Z2vWA5UFbwaRLyGntaXcISJlxXfiI+s3HhWMsDGEK
	 RKLoptcH7/gjBXPomFo5K3EA6TqotK8qyM8hPATQTHtcSOjuRPt8t8rwGnM3/nsHRuA9e
	 Wd+DimB+WvgM+zUL8mE3oxC5Dn881izu0nXfe2bB40tVEwPo74TFV+nd8NFRyCcpDYdbI
	 2PK1wzeFhUHlZn8GPjmp0T1CS2nsa3oc+snTZiTzVKLVCbFmPQsbd2KajcF3JyOJhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXOKyRXR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CQhbv1Zb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4AC606A6A7
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4AC606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXOKyRXR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CQhbv1Zb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uA3O3048703
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=; b=CXOKyRXRcuKOZfFs
	Z5fJRrg8hL02SkRVQe/1alZZ2gOvXA6Bl2SdbrfNk1j2ZSaDr8oZ/aHKoMkTchxm
	gzwgDx8+CMgbRxEVHkpcdXlybIR9YoYPRNDFakkoGVyJ1bsE1xndNK0O0uv7I9sO
	+963Eg33PJMmoAJZE/U2Aj1FBlolRzY2OQHEVnzj++1fNW3rlAFnlT6wi6RvxD8E
	fEpFQUdId8bGa2pCO7TgUOZCXd1xt7NlXN9owaGhZNH5hnhAAvm/KR3VBn7iSL40
	8ZGDfC4orgM1eS/De/QsC8gTNIAKjHXT7B9VdbdSpDlVP1skzIMmyEvzbc2J8I8D
	2+X9ww==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2d05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so659572eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191774; x=1796796574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=;
        b=CQhbv1Zb3SN1tTF3KbAEO4ce4pq6ECTTQd0Kxg/0NoxNLLxVyu9DOYI7/tWDwwNdXJ
         zQeCqeX3nkcDaoTdm9IaBxDu4V1ya4rJ5K3dYumI7Wi1kV8EnX2u4fDfhmc3uJ4ZQIhd
         F0BC5QiHGA6OYJUuYjrcyhnPUTxov8/iCaBJJdkP6fthHW1C2rozw9SnVQO6px+VTGmp
         W+7QkjYM/QB3Ya2xnquBovbJdoRPmGutQVFBfwsdeIvO3OC1ohGsvC1GBJENoYcWM/mD
         rM85TXRH9sd2ScgPC7RWPBF1cAO31R7MLP42l7PMTekkn+JkmE5E3HmK38CUkEM3UlaH
         frcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191774; x=1796796574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=;
        b=lKnfFLzMj+9vlqzaoqCtnez9AQKQ8mxVSMGgEJVmjtvGKgAI14q5xlt95uWyoi/k6t
         Q5B1jv5zAywKxZ7f8FLAdGR7CLbUEaVXUqSLojGoSufJKdusrwFZwRETO99MgGZhTQyy
         v+tWLo4KHXh4CmsuMv2XPUepSEal55WYFwkqmomxD0uyjg9zD7KMQs5xl3js383gPKe6
         pundHWcH1jATB9sJzmBEO8drEw3wR/PzJIuoC5yfqf1xnsNyZke9BqNYJLxgll0C9MgU
         LzI5fz3lap2r/IbYVfiCdWs7PQCS9P7uWFBSuCYPJntHyRQYGAJBvSPb09xIH29rcAJW
         RnzA==
X-Forwarded-Encrypted: i=1; AL+hErEd8KXJYstr/ilDIm001xwt0SLS2rFQPqNXm6wHDmjGSfaiOy6JGDIRrWXnd4htTADDJVaMPA8aiRQHSB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AOpqfC4rMuRua/pe9oYgQYV/hrc89QFuISXnDIGTyUz4Hbqzt
	HoQ1c+ynKmJuK/lVjsWPbX5ppSiS/Edvhmr7PtZiLv/+KfwVeqD+OXCj/7Qbc9cFqyri9NWceT8
	48sLd0g/J9sySTr9tPy7SB/SZTBVASSNDBM0LGIm9E4ZW7RPc7raMHVm2+fqJCYdvy+s=
X-Gm-Gg: AZFdTZdQr/YcBOWZcro5i0Z3FDeK1qDELw25DqemnkZ/MOXqwd0e5tQqNOYjlqYxExO
	CpPg6wll0us6cTBzj4HmGSeQEuqY0s045ZKnlhvWlW0s/f2DzvC3HGKiE+TY7VBEwafObAP1NYP
	/VTfQ6dv5upC86uiNMmChEzsg952ksk/hPJJYemYMkEneOdzgnmo7Im80gQ/bPg5Q+wqqsdjPP6
	6g3oD/1NUkLIEL4C3Cc54JfPrl/dWZiEEClR36DF9FpUU1weQ6vy27nrVG917NVJVZejvMyOgOB
	Im1CdLWNfUEjmVJ/+E7JhnXldu/Z6ywIOJj/vlpaA+Q2kIEy5q/mrV6F3y0lX4dQqyIEcWu0mhY
	x7a2o7mygsaZr2x4yvoldVr4wVV2RI6nbTw39VJVGq6JEchxFDaCbHy1aCaXDm9QP3+iRTGzpic
	t8nI72MAzJ9bz9kEP5HSAWo2o0
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37739132eec.3.1796191773498;
        Tue, 01 Dec 2026 22:09:33 -0800 (PST)
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37739105eec.3.1796191773005;
        Tue, 01 Dec 2026 22:09:33 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:32 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:17 -0800
Subject: [PATCH ath-next v5 08/12] wifi: ath10k: trigger recovery on PCIe
 MMIO wake-up failures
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
Message-Id: <20261201-recovery-v4-v5-8-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3340;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=TseQfH67eDZBmg6HhvUBlD9xj/BQ23rYJ9LWaQWoSWE=;
 b=jhruwqnSMFJYwzeNQBCvwa2YPzofDyg0/Koc+Vtnll7JGhvzCpXe62hHEU/styf+Cu/RtudPm
 kbjHdXEqTsTA3ESh1d7GtnyCZ2xh8grT1vtEzseBA8928cpCAVmt+rA
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fb61e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=r31ynADB2PxU4kuVuc4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: q9M8mYgZQhDZODBJdPh3hypvuX3KHUwt
X-Proofpoint-ORIG-GUID: q9M8mYgZQhDZODBJdPh3hypvuX3KHUwt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX8V19hii82fdd
 ENBFPD6hrYd2azUKn5oOrMck+EmaoEvsbovHA9rx0ZPX/qIvf2+1RaGdlah2IY9v4Wb42aiSp00
 l5Fpvr1B31T91f1+sdQeJHN6n14Fmnk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX4GBY+Vg3qfO5
 EuUhJLhpVJ+2IVEpp8xxjxTgEYi0wxS1e4hD7WzDv0iqL2ZwGzGjc/xXYFgRJ3k8FcXwPdJGkVs
 5p33uiNl3kSB0EoXvTotdpXa1gSzfIm6w9k4Uy3xC5miF47oEbQ6CEjbapxWw850HUsKaq5yY3l
 /UQ8FOHrJdfrfJS6dP0/s2tpsdIG53GHeTXg2xtKVN4tAQNmxvW3HiY/3TS1gT9dKse1cB+7/NX
 ZmXEh8suXiQpmyEVmd8p9HgSWbJdEAwRmDnFZ4GUP6yEFa6hXIR7BRkNTbnfZciE3zQ5D1h322Y
 Aufqd5EFLhQr7bV9NnYamLmnzVWon94//DwZKRuMEZEysE5afqCTLFs6xifghq7CDfZQQrBWpTV
 O+rEUj7TkG1bbpgAiYDyk3vqd+3ne3kIJahLxXR4I2pWfNAg8EoOUhvTr66rWY/rCxOBnanKzsO
 PrxGn6vdbxJrCZ9FRGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Commit 77258d409ce4 ("ath10k: enable pci soc powersaving")
introduced MMIO wake-up handling through ath10k_pci_wake().

The current code only logs an error when the target cannot be
woken for an MMIO access:

  failed to wake target for read32 at 0x00036044: -110
  failed to wake target for write32 of 0xfffff81f at 0x00034834: -110

When the target or PCIe link stops responding, an MMIO wake-up
failure may be the earliest indication that the device is no
longer accessible. Since it does not trigger recovery, recovery
may be delayed until another path requests it.

Trigger recovery immediately on MMIO wake-up failures while the
device is running. Also abort PCIe wake, BMI and target-
initialization waits once the device enters ATH10K_STATE_WEDGED,
because no further hardware progress is possible.

This triggers recovery earlier and avoids unnecessary timeout
delays that may lead to suspend watchdog timeouts.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: 77258d409ce4 ("ath10k: enable pci soc powersaving")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/pci.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/pci.c b/drivers/net/wireless/ath/ath10k/pci.c
index 335bc7c488e4..0bb80452d17c 100644
--- a/drivers/net/wireless/ath/ath10k/pci.c
+++ b/drivers/net/wireless/ath/ath10k/pci.c
@@ -478,6 +478,10 @@ static int ath10k_pci_wake_wait(struct ath10k *ar)
 			return 0;
 		}
 
+		/* The device cannot wake once it is wedged. */
+		if (ar->state == ATH10K_STATE_WEDGED)
+			return -ESHUTDOWN;
+
 		udelay(curr_delay);
 		tot_delay += curr_delay;
 
@@ -642,6 +646,13 @@ static void ath10k_bus_pci_write32(struct ath10k *ar, u32 offset, u32 value)
 	if (ret) {
 		ath10k_warn(ar, "failed to wake target for write32 of 0x%08x at 0x%08x: %d\n",
 			    value, offset, ret);
+		/*
+		 * The device is unresponsive and the write is silently
+		 * dropped; recover now instead of waiting for a WMI timeout.
+		 */
+		if (test_bit(ATH10K_FLAG_CORE_REGISTERED, &ar->dev_flags) &&
+		    ar->state == ATH10K_STATE_ON)
+			ath10k_core_start_recovery(ar);
 		return;
 	}
 
@@ -665,6 +676,9 @@ static u32 ath10k_bus_pci_read32(struct ath10k *ar, u32 offset)
 	if (ret) {
 		ath10k_warn(ar, "failed to wake target for read32 at 0x%08x: %d\n",
 			    offset, ret);
+		if (test_bit(ATH10K_FLAG_CORE_REGISTERED, &ar->dev_flags) &&
+		    ar->state == ATH10K_STATE_ON)
+			ath10k_core_start_recovery(ar);
 		return 0xffffffff;
 	}
 
@@ -2248,6 +2262,12 @@ static int ath10k_pci_bmi_wait(struct ath10k *ar,
 			goto out;
 		}
 
+		/* Stop waiting once the device is wedged. */
+		if (ar->state == ATH10K_STATE_WEDGED) {
+			ret = -ESHUTDOWN;
+			goto out;
+		}
+
 		schedule();
 	}
 
@@ -3308,6 +3328,10 @@ int ath10k_pci_wait_for_target_init(struct ath10k *ar)
 		if (val & FW_IND_INITIALIZED)
 			break;
 
+		/* Stop waiting once the device is wedged. */
+		if (ar->state == ATH10K_STATE_WEDGED)
+			break;
+
 		if (ar_pci->oper_irq_mode == ATH10K_PCI_IRQ_INTX)
 			/* Fix potential race by repeating CORE_BASE writes */
 			ath10k_pci_enable_intx_irq(ar);

-- 
2.34.1

