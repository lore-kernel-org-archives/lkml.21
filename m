Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020215;
	b=LBlXGlsJFdzttMUO48XEJU1HWH1qnRjcqcaG1NRmLvlmnxZ6+qCzOt5f8wJ+b2DgiESY
	 B1w6Z1f4nId22ZFWcDpn3kiRikOd/00qlSrjkajNeP8/MOr7CO6TooCVkSRd/B9DVph3Q
	 ohLeEHZMks8Dmyw6grtLqV+aNmhCpJaZc4/vHqMqLwTNirmV5Sf1cWAg2Fe8boy0RmbPy
	 M9j96K6lqqxWsAXqVr7FOuYxw2q/GxwWC9+Hn3tp5/KlT5LQReFWjgIhNE3OSeljqNBQT
	 r90BynT7IzNrgGIzcuy3BoXfs0byR5pYi4CHbjEvDcFhwtsNXlifBNwGXE19omMHzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QhNDBO8pRnpI4PsOl+hyq1eZqKlUcitIC6C2cH1VMsA=;
	b=VJsoih7K8h0GEiFV4TZuXpCDCZc14pIUkRfoh3CMlivxSpj8BubNqCA+OKnE9TiUpWCi
	 Hemj2KDujTZUz8R/AEOmPVWffWhgEX2ECjE0l1FvVPyopQ4cJ2bDqDb/bSYpPhKIhk3Wn
	 S1LuNC5NX2sJGmfY7OB7THga8w+2gTjCsF7d475z6QKRFB+5YcqGalevtTaYjZXigjIr4
	 ZqjUXLPYzH6YM8HXbMEwo7JujizJb1RxJBJeEAHxcIoLgTwOW/Sg+/vahvzjlzD4saaiI
	 E1+P4QTSgKWBi0ThG9pnmxBTup81mlQ4P0cQ3nxX/m4XPUbZ/Tqy1yvkGt2aM/Ua8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7+l1SqQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N9GsFZol;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F016F606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F016F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7+l1SqQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N9GsFZol
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GOVf1808499
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QhNDBO8pRnpI4PsOl+hyq1
	eZqKlUcitIC6C2cH1VMsA=; b=K7+l1SqQGGPQ3ug4JKAXjGKCeygAGEmvkGPazM
	K1GE5vSWOFqunw3pf/lf4ZJhvGSQp+0/ep0aaOB6UmUw5oNnVudkG7dbgNIJWZBh
	oPQmsL3Lzeav2SeADtfEdzvpZEyHxKu+UTWCmr+vSxoACW1Pozy/fKmsHUWF/GAc
	YHivsMjDVA0bVIbKnZCPKD3liZQ0xlri2kvuBJoRe+yEca7oayMOSLqnVNK4q0uc
	CcFwX+24RtLM8gajI5/vBrgWRQ974YpeWpwkVXEVeY9pRKikabN41lGmrxZK5VVO
	pa0XKgrYaXCTxqO4spmSM3D1j7XuJhj6uLumLfqV4XusK2wA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u4yh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:11 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so8241013a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796020211; x=1796625011; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QhNDBO8pRnpI4PsOl+hyq1eZqKlUcitIC6C2cH1VMsA=;
        b=N9GsFZol3ZAKR4p5OmL1tayVao0cg/bLvOySMkAnDiypWtrLus7n3gE8wEHKJhUw5h
         8Zz9pzfMjSZ3Qz6Cu9Ia69Io9e7FbUxuCFrzcbBM5MhDwE+Td/WSaWfwMKDpXBELycxW
         L+dhJ2vx6V6V5l3emXVVz9S1eBuKgNJ92k6xW/emxiVtxcxdK57p2sbdpB/9p6Y0fRsX
         rMl0vLvH2bYIO7+IVWXAQOUUW9flsHMin6ynCC3QaU6wCRA4D8DVm8cZJJQ/SGtdebs4
         vHNpdbfJuy13s3muhoc8VgXU73gaNUg/sCTctI8uM2q1iA97jwsNQCYNJdumcZZLgLqP
         JYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020211; x=1796625011;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QhNDBO8pRnpI4PsOl+hyq1eZqKlUcitIC6C2cH1VMsA=;
        b=zRRiQMQa8rGlaJTUQ0zeJ8NCadisKnZttozWi8KbtU0CTGmM4T3ZBxEs2RNEGais0t
         tPuqp4eNv0q+bDhcgQcdiGpkM/QYKmBDfd3fbrndj9NnScAeBwdCAXgZJpvHnJA8i+BR
         2AGGAVYQu9u2E3km7J7+Xpjn3bLu8JyqI7uKHwXz0JeG0s2mODa17CuDGTQgZUb6Ueyb
         9S7UBfGkVC2Whu1PsNis5A/uqvIyiCJB4xD/+jmQoL0Gx35UqIPjLNvIJqLGjo42pdvf
         +7y5g4K+FZ+cCBIB0cGSLXZmxyXbiFN1QRtqpzzD4F0wzQfO+Vl2xvpEdSGv5fla3Kpe
         c1wQ==
X-Forwarded-Encrypted: i=1; AL+hErGlnRC9TO+neB0ulLNEWJj6szuUiQWGAu2ZHjWr0TALIkGy3kHFeoTCXoTaSzu5du+r7EpSaG91QYkLoak=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dslGqbGMb1sJZA5IbUm83tYc4icgyhKmQSh79ACoHZtq42Yji
	xOC6YAumT/mR911U09WpTFJPb61SLxQstPJKt9RQOf5/t98W3g6FH3i0NKc32vZ7SowJq3VZhsv
	2ulreJrwUDsCt4bB2bX62li2vgqDPeFXckLNIMqzutmxYwt9h8XlRHoqmLa/ylmmCNfZdW1EM6P
	I=
X-Gm-Gg: AZFdTZf+hLbM5J/JsFAFdMwQqLmPPcGj8cqf0nO6kC7dHHYWUKJNapb4fNiuBgHOXov
	kTdZwWPIc46zwpL1b+wkAZwJHtDd+SExfFuK8qZKByCIYuH+sh7VB8ktjQoCPtfYA/0KoaM/zeI
	u7RCLV/kvGSvG2cqGgT869JYiu5HxDWcHWSDwTua5yp7obY4UZWK8CfD+/TjgKrgldH3uuHioMV
	TzVP5BZozY/vhSZqPPud/r9hxzf1t4+bsqx9ZM9tMVCycWxduUqOmbkXuP6hTWsoSfBrd77gOux
	cpx5pm9my6IZFfm6EfhyNRov6ifhkxdntjLprBo4o0DLsCsbqoR3KxndloOGtShkLrE0Mqt2P3Y
	nc0SYDYNPsIMfje1woPX3jHjdQYxxvLs0qWnjdLT92AkF8/AMZn7+5CkFgkFLrR8sSgpAD/MeXK
	OlIQ==
X-Received: by 2002:a17:90b:48d0:b0:3ae:521e:767f with SMTP id 98e67ed59e1d1-3b41c95fa1amr29133160a91.36.1796020210583;
        Sun, 29 Nov 2026 22:30:10 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3ae:521e:767f with SMTP id 98e67ed59e1d1-3b41c95fa1amr29133130a91.36.1796020210012;
        Sun, 29 Nov 2026 22:30:10 -0800 (PST)
Received: from hu-mkshah-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50553850a91.9.2026.11.29.22.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:30:09 -0800 (PST)
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Output debug information from RSC
Date: Mon, 30 Nov 2026 12:00:00 +0530
Message-Id: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOgXDWsC/3XNTW7DIBAF4KtErEvE8GNMVr1H1QWGcUxVhxRs1
 Cry3YtTtdmUzUhPevO9G8mYAmZyOtxIwhJyiJcauqcDcZO9nJEGXzPhjHdMg6TpOk90CTPGdaE
 eh/VMC1Ddq5EBONQoSP29JhzD5919ef3JeR3e0C07tjemkJeYvu7Dhe+93w3d2CicMtqD9ShH5
 wdpnmPOx4/Vvrs4z8d6yD5VxAPrgbcwUbGud8xK5h1y0cDkAzMgWpisGBrpBUro0EIDU38YMKZ
 amKqYHoyTSlsw4P7Btm37Bs2N4HK6AQAA
X-Change-ID: 20260714-rpmh-timeout-debug-v1-785f011ce7e3
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Navya Malempati <navya.malempati@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        "Raju P.L.S.S.S.N" <quic_rplsssn@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020206; l=6436;
 i=maulik.shah@oss.qualcomm.com; s=20240109; h=from:subject:message-id;
 bh=17zUl+/5Eue9t92zEjCVCViixgml1yenRFxeukp9Hek=;
 b=GKpzdwXws9K0kpFRsrS+esHEaINAntFS0+/PuvS9nv3BlCYpq5/5PAT1KqyFQ0WPw2UPRO/HT
 L7A98mjp3zlC57KBZrnhvrNX+hsoYS0kDiG32dcuTqE4bFSYc8UXvx3
X-Developer-Key: i=maulik.shah@oss.qualcomm.com; a=ed25519;
 pk=bd9h5FIIliUddIk8p3BlQWBlzKEQ/YW5V+fe759hTWQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfXwXXpenzKegay
 FnXnmw88WhEuX8PpPA4VE9CY90WiZToaGeO2YeudDOyXNxknsNRp8DYa8Kd/6OhSBGi/JjggLcX
 j6EjDjhZafLoANQhyRVYDqKi1q3LVhJwiaKVp7FxrCE0GnfLoncwb/D2UtpuBaX0kkA5Zz03N16
 tvhFNP7cIxEZTMBOcQc7mFjRPsf2WUO1Mg+TWcb8wsleu+HVGGUhjcC2Ic/GRlKtJrlk9tzlcPZ
 fC7SfI26dbSr0wCSGG1Psv5krOxDSgnrojQS/QAUfWWKcBpSdMwBd0Gdbz4MjrNTXpJ9zU6sKdU
 ltrBPYeCXV+FqriT5j6PZkG6IzMx+IUEJMh5OKgW2Tnr5HNoXHxGzyn8p3OGEorWYkx0tFMrNzR
 NU3goaHi/ecbWIcR0bI2vO0pIVSP38wLoEEg8iwLVjA9K0a1yMegAVnbGcZVMRoXfzqBrW3IJ0H
 UJvOGhAvTSVPAEJp1IA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d17f3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=LpQP-O61AAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8
 a=rU_MHKta2NtSVbKbnMIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=pioyyrs4ZptJ924tMmac:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfXzCmghrb7WxrH
 wuqWIqXNY//gvlIF+AsBT6ik33XVrkDK+jbdWVETBpX60OM5RmVtmUI1tttS42vWtluHIrKFdxH
 /nOcEp9P93uhjcfwD9fqvMrOLr3IxrI=
X-Proofpoint-GUID: 0SUCLjT6j2ODmkfu-d3GwgEMG-GhZaqQ
X-Proofpoint-ORIG-GUID: 0SUCLjT6j2ODmkfu-d3GwgEMG-GhZaqQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025

RPMh transfer timeouts are hard to debug — the only indication today
is a WARN_ON() with no record of which TCS was stuck, what resource
it was voting for, or whether AOSS firmware or completion IRQ handling
delay caused the hang.

This series adds structured diagnostics that fire at timeout.

When a timeout occurs today, the only kernel output is a bare warning:

  WARNING: drivers/soc/qcom/rpmh.c:386 rpmh_write_batch+0x190/0x2b0
  Workqueue: events_unbound deferred_probe_work_func
  Call trace:
   rpmh_write_batch+0x190/0x2b0 (P)
   qcom_icc_bcm_voter_commit+0x33c/0x500
   qcom_icc_set+0x20/0x34
   icc_node_add+0xf8/0x118
   qcom_icc_rpmh_probe+0x194/0x540
   platform_probe+0x5c/0xa4

This gives no indication of which TCS was stuck, what resource it was
voting for, or whether AOSS firmware or Linux itself caused the hang.

Patch 1 adds cmd_db_hw_type_str() to cmd-db to decode the accelerator
type (ARC/VRM/BCM) from an RPMh resource address using the existing
SLAVE_ID() encoding. This lives in cmd-db because SLAVE_ID() is a
private macro there and the address encoding is cmd-db's domain.

Patch 2 adds cmd_db_read_name() to cmd-db to reverse-look up the
human-readable resource name (e.g. cx.lvl) from an RPMh address. For
VRM resources, which have up to 4 contiguous addresses per resource,
the match uses VRM_ADDR() on bits [19:4] so any sub-address resolves
to the same name.

Patch 3 adds rpmh_rsc_debug() to rpmh-rsc.c and wires it into the
rpmh_write(), rpmh_write_batch(), and rpmh_read() timeout paths.
Per-command output now shows the accelerator type, resource name,
whether the command requires a response, and the decoded TCS command
status bits sourced from the CMD_STATUS_{TRIGGERED,ISSUED,COMPL}
definitions:
addr=0x30000(ARC/cx.lvl) resp-required sts=triggered+sent-to-aoss+resp-received.

Example output on timeout:
  [    0.132051] qcom_rpmh Request: tcs-in-use:YES state=2 wait_for_compl=1
  [    0.132057] qcom_rpmh TCS=0 [ctrlr-sts:BUSY amc-mode:0x1010000 irq-sts:WAITING]
  [    0.132082] qcom_rpmh        CMD=0 [addr=0x30000(ARC/cx.lvl) data=0x8 resp-required sts=triggered+sent-to-aoss+resp-received]
  [    0.132098] qcom_rpmh HW IRQ 37 is NOT PENDING at GIC
  [    0.132104] qcom_rpmh Completion is done
  [    0.132108] qcom_rpmh Accelerator(s) at AOSS did not respond

Tested on x1e80100-crd (Snapdragon X Elite CRD) with linux-next
next-20260811.

The v1 of the series is at [1].

[1] https://lore.kernel.org/linux-arm-msm/1581504972-22632-1-git-send-email-mkshah@codeaurora.org/

---
Changes in v6:
- Fix timeout diagnosis and completion-race handling,
- Avoid unsafe request dereferences with a trylocked TCS snapshot
- Initialize GIC IRQ state
- Retain completion output without IRQ data
- Always print TCS number
- Sort #include
- Store the IRQ before requesting it.
- Remove Assisted-by tags from all patches.
- Link to v5: https://patch.msgid.link/20261005-rpmh-timeout-debug-v1-v5-0-7b9c457a191c@oss.qualcomm.com

Changes in v5:
- Accumulate AOSS IRQ status across all dumped TCSes instead of
  overwriting it with the status of the last TCS in patch 3.
- Print "unknown" when cmd_db_read_name() fails, avoiding uninitialized
  or stale resource names in patch 3.
- Handle irq_get_irqchip_state() failures in patch 3: print UNKNOWN for
  the GIC pending state, retain the completion status output, and report
  the error code instead of drawing a timeout diagnosis from an invalid
  IRQ status.
- Remove redundant ERROR: prefixes from dev_err() messages in patch 3
  and update the example output accordingly.
- Link to v4: https://patch.msgid.link/20260913-rpmh-timeout-debug-v1-v4-0-e94d3e416ea1@oss.qualcomm.com

Changes in v4:
- Use dev_foo() instead of pr_foo() in patch-3
- Use str_yes_no() in patch-3
- Update Timeout print in patch-3
- Update rpmh_read(): kernel doc to use rpmh_read() - format in patch-3
- Link to v3: https://patch.msgid.link/20260812-rpmh-timeout-debug-v1-v3-0-68c0a40dce23@oss.qualcomm.com

Changes in v3:
- patch-3 wires rpmh_rsc_debug() to newly added rpmh_read() timeout
- patch-3 moves WARN_ON() within timeout condition
- Add the reviewed-by for patch-1 and patch-2
- Rebase onto linux-next next-20260811
- Link to v2: https://patch.msgid.link/20260717-rpmh-timeout-debug-v1-v2-0-81ade4fcdb49@oss.qualcomm.com

Changes in v2:
- Drop patch2 change from v1
- Add cmd_db_hw_type_str() to cmd-db for accelerator type decoding
- Add cmd_db_read_name() for reverse address-to-name lookup so that
  per-cmd output shows the resource name instead of resource address
  (e.g. cx.lvl instead of 0x30000)
- Add callers in rpmh_write() and rpmh_write_batch() timeout paths
- Use pr_err() for the opening banner and error conclusion lines;
  pr_warn() for intermediate register dumps
- Read CMD_MSGID register per command and print resp-required or
  fire-n-forget instead of raw hdr= hex value
- Use CMD_STATUS_{TRIGGERED,ISSUED,COMPL} field descriptions for status
  bit strings: triggered, +sent-to-aoss, +resp-received
- Use DONE/WAITING for irq-sts instead of COMPLETED/PENDING
- Rephrase "Possible lockup in Linux" to
  "IRQ pending at GIC but not handled within timeout"
- Add more details in commit text
- Link to v1: https://lore.kernel.org/linux-arm-msm/1581504972-22632-1-git-send-email-mkshah@codeaurora.org/
---

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

---
Maulik Shah (2):
      soc: qcom: cmd-db: export RPMh accelerator type string helper
      soc: qcom: cmd-db: add reverse address-to-name lookup

Raju P.L.S.S.S.N (1):
      soc: qcom: rpmh-rsc: Output debug information from RSC

 drivers/soc/qcom/cmd-db.c        |  65 ++++++++++++++++++++++++
 drivers/soc/qcom/rpmh-internal.h |   5 ++
 drivers/soc/qcom/rpmh-rsc.c      | 106 +++++++++++++++++++++++++++++++++++++++
 drivers/soc/qcom/rpmh.c          |  14 +++++-
 include/soc/qcom/cmd-db.h        |  10 ++++
 5 files changed, 198 insertions(+), 2 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20260714-rpmh-timeout-debug-v1-785f011ce7e3

Best regards,
--  
Maulik Shah <maulik.shah@oss.qualcomm.com>

