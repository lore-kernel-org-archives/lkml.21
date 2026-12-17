Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525209;
	b=CaV6VGsQouiKzI8FKN2Ru6qPthLKGa1HutAQBsIewYACVC8Ja7nW8gpJ8juEruMCF75G
	 DjAoAaUKNEOYuOrXhd7+FGSmuq1RE99zQT6Ox4S1gyF4RpLvaF5WMFYbBuP/kCF/ihK/A
	 jPmTykJiRs2cO5lBSgVtdZWtgknLUbZDbqKK72rwo16eA/fZ/Uaugx+FmTRz23jWJ3333
	 4ZEU5QP+LyH24dRprlC/OPgj3ggNYLhDy3ygZSEauDXQoASN9KpCTQ/AiHnOsHhmMiyG4
	 Yk5h/0S16ArIoLLmY8N8ZDJzG9xQ3q53IJvW4iTBsiQfUDDGxkaBZaN+iIZfP2SyqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ug/7t2s4bESEdsTC5sGAH4ooBXTw/lCVsmHSh7tGjq8=;
	b=FBK2AdbqmyPglJtpV/yXDtdRhM/sWutbUQ8M0vGGFSPDuhoKD6HzJfsENq7eueEXgsCj
	 XyqFTVN3i4fDr/FVX0HNnewsrTkLAYSOBwFFQcYf45E+HpQcYrwnuBHnToAIy1vuH4K8p
	 VK0cIaOAuls19IxJGfv+Ingj+91qcpCHm0w371przJkcYzWA0sD6UfCgL2lhEl8UYWqPN
	 pnW8I/Tp0wKmzW//9tZ4uwNKw526RIUh7Jt+NYdolLAWNHhn+0WM5d6izOv3bIfFPtd3u
	 1Z6Ry0KrUPE3ceyFvryOl/QZox299btxb2Ttt6Jz2dN5geTZt1sUuTnoPyp+qurO9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESVXHRnW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjzgNUvH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C38606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESVXHRnW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjzgNUvH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFccwD3862700
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ug/7t2s4bESEdsTC5sGAH4
	ooBXTw/lCVsmHSh7tGjq8=; b=ESVXHRnWhfh7knWCgZSwYEwDS8VBOgkEbXqKP0
	O4jqTdIGDVjMSxZPA/3Xqozx1HumuZGTnyOdG4S43zNhSccyhsh2cxyD7MV+iJES
	CAzeWXDqbcoWqJ/9Kt8Crlsu8xfRnQ30xAN7t/XTgMpTC0KhJLUAcLkOZQs7eRzV
	IM7y36mvqFrFaJaSUDGbKSXBqA7jBZg34HAWzbOsI7CfF93WPSGMjdZh4jXAqlp8
	9PF7YJygcMEA0AFtSU0MpW+ggV9pC6FEtBsJXmtaVa11HVilPaeysnLcA+dgvmu0
	u01PWBbYWivcsC77sy9nXeuSHHfAcmnIaOMhtPYxsr62U0iQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq68frh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:27 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so765212b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525206; x=1798130006; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ug/7t2s4bESEdsTC5sGAH4ooBXTw/lCVsmHSh7tGjq8=;
        b=FjzgNUvHJeXWqmtPYbxQf7uuzsIms2QS2oasihwNqufk6sQXmTFWc0ymQX7J+z9Mjk
         2kbzeog/XX3Ge0EsSs41lgwlrKqkXCgWS9IiHsPElbxmXTZWNWFPxS6EpGBtIhyF96kc
         K/ABlu9umlupTL0lDTi83fXzsWmr0t5d3VxwgRb9iTLx5HuXeWIZkfycD/Wx8l+n2wpF
         UiG4q6uI5m6mHecQcmJ0EZsoh43R6d4XVEHjtlk4n9Oubz71d9X0nm/yBtsAlP0S1TDP
         slP/+wi8QT0pFwNgRMI5Fs9eZ7TwdS4ckgEboD+oWxacybQRI2KZ1c/omyTJYgRzpeuz
         kOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525206; x=1798130006;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ug/7t2s4bESEdsTC5sGAH4ooBXTw/lCVsmHSh7tGjq8=;
        b=CFmz7XRKy6zL+vfRCTQxCNGr87ZpaATNXcKxq20a6UMujSAaZGqWzeqxZUi9riYfyz
         wowdzibObw5cgW++657RTKO0+1DNxiJ383OsD+VLmuOuPcYTDZMInpwQas5e2ArZgHQN
         U1FwLEb9kZa7v4laBOFzXsx1AAwyXrxeshhV1BztylY3EhgKxuWra4Jz+P0cmP76KsHn
         qJ8FXTApzGTceQCvfWMJmfMqOC3iJlnyRXDdhLH1UzTiS2TuqNNk8woZrFrMtMX9tMfx
         NYH/IfB4W/WQ+FBmtkqJJiMEhHs1JrUa6v0wLb5RkhRDHn5zP0SxtJlOIi2NvqDS7fdz
         WJ/A==
X-Forwarded-Encrypted: i=1; AL+hErFkcNoPvVzeLXMYhqHpGXQ5bHLZgl0UkFSF/tXss+7rINIcRpJMuVTt84sHaN1JcidWjLmhAutwCupKD38=@vger.kernel.org
X-Gm-Message-State: AB4q+uFANbODi4lt0o3pm49s16OkjCGVh3YU4GpMHGxWMPRHKotYrrAE
	nxFJZt+NmGZeTyBPl7NzoLbhUa11jHoiO6fv48BJZ2MYo/+PU8tpQ0AREkgiB9Ni203JSHfmUhl
	Erf8BxOLETWNG9tBIV+qKPt2ut2qSH2I1zXSPKhzjGI1Q65hen3R0lXKwdCTKgADG/Gk=
X-Gm-Gg: AZFdTZfDaFZGKhT3PWdWtVw/YechnDid1uVzglq8n2PEqPFGMUY6kNFbSZhkTcvkvCH
	qc3iliwUWXEnzMa0O0buPDHixtZ3PuiINbV6ghJdlLGjvyBHDFurdevKSOB/Tj4bVb4yyLDXaBv
	+lORQXvJ9QMmwNX6rXL/QmJ5w+0Pj1EJzxmCHwBLzDUwKGtzuXdJ7wb5v2Q1pFlTP+lxT2oPxjn
	4f6jrkSdRsnR1wY4DHFKTVIYDp2RNfOct2id5mf0QNjheIyzkdkJ/utlXClu6+1JO4pKLkZUVet
	ttVynVhKINtZ+ClaMNMJAD/pvSAnZoc+TYkBQ+APGMjfHDW4md+UK8b0jqBf7F2ETSWbWEj11m4
	6PuQ+nQ4/y3KTCNGgubrxtXUjvdEddHAyo8PCTbZtJCE0dPZb4J2yOA/n9jNjLMcJomyel3ra8G
	u65anKgojApnsU7lEDb3Bt
X-Received: by 2002:a05:6a00:1389:b0:8a3:df84:4c14 with SMTP id d2e1a72fcca58-8f2116134d2mr1656729b3a.57.1797525206023;
        Thu, 17 Dec 2026 08:33:26 -0800 (PST)
X-Received: by 2002:a05:6a00:1389:b0:8a3:df84:4c14 with SMTP id d2e1a72fcca58-8f2116134d2mr1656704b3a.57.1797525205509;
        Thu, 17 Dec 2026 08:33:25 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:24 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v6 0/5] arm64: dts: qcom: shikra: Enable audio on EVK
 boards
Date: Thu, 17 Dec 2026 22:02:51 +0530
Message-Id: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALMOJGsC/2WNQQ6CMBREr0L+2pK2gSKuvIchpLRVvgrVfiAaw
 t0tGFduJnnJzJsZyAV0BIdkhuAmJPR9BLVLwLS6vziGNjJILpWQomDU4i3oWo8WfW0HYudC5zr
 LmlLsOcTZI7gzvjblqfoyjc3VmWH1rI0WafDhvX1OYu399PJfP+WMM6FKrkpnhLHF0ROlz1Hfj
 e+6NAZUy7J8AHP/SOLJAAAA
X-Change-ID: 20261217-shikra_audio_dts-f7a5a44b9180
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=4173;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=8yxcBArG3+xx2VVYasMIdQAthYcEFBKhwZvRKCOXxeM=;
 b=FKGOBkRyIM+QdnebFJgmg4Y9CkczPUgcb4qXCR2UUP4xUbrL3HGUnr0+U//3gqm+vXU4ZJjyo
 awp9AUV/B5jB+2Cv7t1IkZDNuRTQti5ctdL/hlKSL8gOliFjNff9znZ
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX08rNi9ZkDMS2
 z8zuNgbff2/+6RB9kvf+PbgUB1emeA0fxEEbc4sA5b9/v6eUqdfFZr87QJC2gaSx17Y6fVPikoN
 CLCCs4O9lpza/WHE2EQXpb/AgheFm2oVL6sZcJnWN8na0GM1FCjxQOj3sZNT3kwzv7HqdquoJk6
 GSYkkv8QWRfdTjME5G8/on0WSgWqkp/8SyJKbvxMwmoaiJR3JJ+AXZxepiSy67k47fmlJ0vhlv6
 ROwiiZWeryMnq1s26mZXwrzonwk98KuVyjoG3Z/hpuJCk/e8V0H8GE07py6hN8HAJPp9HRTWrtE
 AKmU3+PhEl1HaHqzHXvnDwfw9txcJkiXIUaoU3X+zNpzk9lAHW283Gldx5GsYp9RYDVQMU/r52J
 oNNQXNYrhkjnulz5GR03AMeOJPfqZeFb2VUQF7oWTHfC+2olrW6xBpUC2aB30FqCGw2A+ka44Kk
 /kP2jzvHZvUDB5yeavg==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b240ed7 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=cOPPlsfRk4OuOwDWfwQA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX1wlsgtTFCse0
 SMy1BbwAFcstAOE3X/uB85hvgSrx7iWEstSA3UiH3xTktLsc/e2GfVAnYm/o0dkLutsgxcnfevY
 jfMoY4ULzEIOERAgPOzUb7t0iAPy47k=
X-Proofpoint-ORIG-GUID: QDRJGCjiuURP_avf1J2mtqfucG9zueMq
X-Proofpoint-GUID: QDRJGCjiuURP_avf1J2mtqfucG9zueMq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065

This series enables the Shikra audio path on EVK targets by adding the QAIF
CPU endpoint, GPR/APM/PRM services, SoundWire and LPASS macro nodes, and
board-level sound card wiring for CQM, CQS and IQS variants.

Shikra EVK variants use different audio components and processing
architectures:
- CQM/CQS use an I2S-based path with WSA885x amplifiers and
  PM4125 + Rouleur codec components.
- CQS uses modem-DSP based audio processing.
- IQS uses a third-party MAX98091 codec with modem-DSP support.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v6:
- Fixed the issues reported by Sashiko.
- cqm-evk, cqs-evk, iqs-evk: describe the DMIC ELDO rail as a
  regulator-fixed with an enable GPIO and feed it to the VA macro
  through vdd-micb-supply, instead of forcing the pin high from
  pinctrl. Drop output-high from the pin state and rename it to
  dmic-eldo-en-state.
- cqm-evk: correct the QAIF AIF unit address, aif@b5 -> aif@b7, to
  match reg = <AIF_TDM_RX_2>.
- cqs-evk: correct the q6apmbedai unit address, dai@183 -> dai@b7.
- iqs-evk: correct the q6apmbedai unit addresses, dai@153 -> dai@99 and
  dai@154 -> dai@9a, and fold the two &q6apmbedai overrides into one.
- cqm-evk, cqs-evk: override the PM4125 codec through the
  &pmic4125_codec label from pm4125.dtsi instead of re-describing
  audio-codec@f000 under &spmi_bus.
- cqs-evk: add the missing dai-tdm-slot-tx-mask to the WSA speaker cpu
  node and order the capture link before the playback link.
- Link to v5: https://patch.msgid.link/20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com

Changes in v5:
- Rebased on the latest upstream tip, as all dependent driver patches have been applied.
- Added QAIF defconfig changes, as the QAIF driver has been applied.
- Dropped patches 1, 2, and 7 from v4, as they have already been applied.
- Link to v4: https://patch.msgid.link/20261026-shikra_audio_dts-v4-v4-0-cfebe0809467@oss.qualcomm.com

Changes in v4:
- Rebased onto the latest tip, as the SoundWire changes and new QAIF DAI IDs have been merged.
- Added Reviewed-by tags from v2.
- Fixed need-pick issues reported by Konrad.
- Updated the commit description as suggested by Abel.
- Link to v3: https://lore.kernel.org/all/20260917-shikra_audio_dts-v3-0-9a49e1ca6370@oss.qualcomm.com/

Changes in v3:
- Rebased on top of AudioCoreCC/CSR dependency series (v5)
- Dropped v2 patch 2 and moved it to the driver series.
- Updated the defconfig patch description for better clarity.
- Link to v2: https://patch.msgid.link/20260910231642.1794948-1-mohammad.rafi.shaik@oss.qualcomm.com

Changes in v2:
- Added GPR node for audio IPC
- Added QAIF CPU node
- Link to v1: https://patch.msgid.link/20260910231642.1794948-1-mohammad.rafi.shaik@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Mohammad Rafi Shaik (5):
      arm64: dts: qcom: shikra: Add soundwire and macro nodes
      arm64: dts: qcom: shikra-cqm-evk: Enable sound card support
      arm64: dts: qcom: shikra-cqs-evk: Enable sound card support
      arm64: dts: qcom: shikra-iqs-evk: Enable sound card support
      arm64: defconfig: Enable Qualcomm QAIF driver

 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  | 206 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi |   5 +
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts  | 235 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts  | 170 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra.dtsi         | 172 ++++++++++++++++++++
 arch/arm64/configs/defconfig                 |   1 +
 6 files changed, 789 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-shikra_audio_dts-f7a5a44b9180

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

