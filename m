Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118786;
	b=5VxZt+Rm8FM+8uLl8l+eGinM7sowrkkV6G0qlwpFuTHb5aWEGxNVxr068QeE7NQFXaAW
	 EikJWicTYs+XWOm6S0ggI9lEXu6rgghdgJy7cs/FIuRsFoLBykJuuB9yEhLhkKmMcNhjw
	 1CKkuZ66hp4m36UDa5PqFr9gzReJ+FyMUqJ+AE+NqrkUOddyWWz602B8fZAqepMIwLdQP
	 j8qQ8FsYexPtTZScHuSuWh44Pu2CwLOpytJspAcw9fKEPIjiwGo0mBTOoA3ZdcdDhmSO/
	 wv6oO2JCRdw6XmRH/m40uHGQSAzmlmZrBtrIS7VS6u8hu+NGXcI+ThtwL8VEc1elOWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
	b=cQYK1irP/ZEmFfDKxwQq0h7scnu0u/PDf2ebskRalsxWIO7ewlj4VPjABn8RdXsa7ijb
	 ndV+DYLqTH5a8HnOtQ+kpITDwvh5bk497hT/ALVPFtsSkchtJBfPGTZJ8hjaFL3uxy6ZR
	 bqCgD9fdiezIFdQR4a14/idVRhE7qC+MNc1RIDTzZKnaDZNbBBBsa/gNrmOoBiZGkLED7
	 Fk75iN7I5BVPmvhQNx4EQhgxEzqoNjrIQsnfJrFmUOH7561Hno0XnEwURX/+TryeVMmM7
	 UayLwkC9GmoZaii2p+jsg92bRdTvDlIqqQEzqcl34g1BxAdk80mFeVAdfmYp7m2Ho0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XlTa/ysM";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C/ZX/2VP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335EC606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335EC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XlTa/ysM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/ZX/2VP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3GRO473942
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CyyzEDqa9/VqdsYZAQy/C1
	Hsb3NNtLg1Q7q+3S4lVk8=; b=XlTa/ysM7xFeLgJw0M2OtRC6mr9hrMLUPipB1D
	99t+J+OOP/4ZEvyvr4p1/h+2jm9cJwOGeWNEftNiLW0C8FvyPkxXk/PRjyUsT8rU
	VosBm+8pCsPfwHmfALjvFvElwqskrRKicjniINd6CuYONqdaqkj9cV7bOcy6YfSE
	RwvtH84fIhwSbKpFP64216sXQlHBUEyH030n8qnXquMnRBOuG35IyWbpeb6H+82i
	eBkwbaaiSD6uWy7kkw7JphjEzJNxYpNtK/4dXv6hlskn4oNGEKL/Q786EA8v2OVS
	gTsvsjWWDinFYYilHzK23KQJvHHpypKA9gAeaxdPCzJkOQcg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnge4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:25 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so1157783a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118785; x=1798723585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
        b=C/ZX/2VPzFpqIUroXVgw62L251Ceid3tSzCwvELiEcPP5SfNmEByNHZSJNJVZqdIPL
         geZoPzPSVJFA78X0tFq+ZguVevJ1OA48DcuBnnKQSq4zIFzOuIOR1yCZ1PHFgahCUtJd
         CK4iZDH8ViqOq5f4WfwGvzOrkY9KjG8m2rIW3v6eG74zgrIJhLFVaFPdKg1NPT/OJGoq
         ZWYylR3y+JldYkmkC5mS2dwoRpbeWPiJWpg0DFZ60sYDqeKgIheY+n7ezVJVRmQkKNbj
         2qQA1qoBIsKx1shXwfxTFW3oAZsfgVRhsyeBlMnwwUt9Bn49FGCOD9N9hX+duNh3KHkN
         NWww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118785; x=1798723585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CyyzEDqa9/VqdsYZAQy/C1Hsb3NNtLg1Q7q+3S4lVk8=;
        b=27O1FnGRhva07Ampo/mVUciMYBrlSnGnZCTd8ZZTrVLZBXMIYXem1o4oxiITRmLOmM
         MGa3J+Le551gEF33q0ENGfOSqTDlRiKrL7lUQrNSzznhQI7SlPtnxgjwol1WOZYNi5Q/
         1C0n6m7lw88k71cSZHWnCW/wYIINq2OniZf0bILjI/VJQNGdwh1UEEcwNStw/TUbEMbP
         tPuQ8jI0unTEdNl0U0guGS/5jLs/qm8Bo7qWpsZFO4SMlFphLqmclaK0OLkyXSm07vII
         qKdgAUnQ6Yl5IerVYa5ZOCDNftQ/ElAMb3A3ThR+oBXRBSIk7HHhwbYpE2XpEsebDjpS
         ThZQ==
X-Forwarded-Encrypted: i=1; AL+hErEewQQ282wBFnkeyXHMKlJKVMY8xzJnKeOmD4AMP7xbu6W9gpqG4UniG3APhMgPOwAAx3DQ8HRasoFYe3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0a2b1xA7lc4uqIWoeNycAQMmouGYFa4XBBkucnGXzf8ODwZaD
	B1QPNDiqcKLMBkW0fx7W30JyTL9M0TY8ZoZW/T1qKQaXNrpGQzHywJNUQqIAxbhtD+Qh6NOZlUq
	Ig+XWHDqC5+m30xqD/sIQw4RoNuI9gpgtCrrt0vOy5Dp8NJUPAbuSttbtt25A/F2Roks=
X-Gm-Gg: AZFdTZcUgXo9149LfcsFI6pJ0Qxb1cuP+BCDnpwc16deLLPqswhpwMRgFY+pVlIjjDe
	APz2VZ85TIyHbC57hl5ifFuuVjteMHWVUCBeGW/4rSdAjpTgX/HOUFJMDrZ9qwS+WeEjRMmAnb2
	Ix95YNYQs8X97VHdbI0y4rDvzZG1IYbHSo0WaRkSz2/TRihxg6FhaJcm+DmLoqgkx06KRp5NKpj
	yq09EknPeWblb+PEG6TBMcQk9+3wc2uWGwHkpTiHTxOD1FDw0dwpDHS/beXeeSlMuJTrfIETBGZ
	I3QaCIjBgosKCFfJWHSnL4OMhhbEuZd+67Vhf8SrrZGByAlFYWAUb0qmVQ1VEuL9Yy+tNTV02cR
	MWmlWCXXWpQR9ToZAp+XjZaS8L5nEeT4lyePk5jaS7/CVabRmLBU8iiHc/UYZ0+yhw5exUiJoi/
	LMUXlo4yS3UCzyKGOc2oUhVPhaiD9b9PfidYnoXRTKHI+SbQTr/BI4alQsUKlH4rWdcQorIkZHb
	msEKEEUiw==
X-Received: by 2002:a17:90a:d890:b0:3bb:a232:e89f with SMTP id 98e67ed59e1d1-3bbbb46d9e6mr7383412a91.34.1798118784542;
        Thu, 24 Dec 2026 05:26:24 -0800 (PST)
X-Received: by 2002:a17:90a:d890:b0:3bb:a232:e89f with SMTP id 98e67ed59e1d1-3bbbb46d9e6mr7383371a91.34.1798118783883;
        Thu, 24 Dec 2026 05:26:23 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:23 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Subject: [PATCH RFC 0/4] mailbox: qcom-cpucp: support multiple regions
Date: Thu, 24 Dec 2026 18:55:50 +0530
Message-Id: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF4dLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMz3dyk/ApdA8tEw9REkzQjY1MTJaDSgqLUtMwKsDHRSkFuzkqxEMH
 i0qSs1OQSkAFKtbUAbHx6zm0AAAA=
X-Change-ID: 20261126-mbox-09a1ea4f2354
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=3445;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=od1EPeFyKwPHSzTIzKI1R8meiGV89X5EbJefGneps+E=;
 b=QwCZqVNecZFIT5sxU1OfG9b7k2LtA/p83/qDpQmKbd0XHs2zmggbyVyxxGas1u0qEXgXGauAp
 v+tie0A55JaDz8+ruq23Ipjl1u2w1Pp5wbvJj3hHFmXrV2uDpyvOF/1
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX4mogZTVLEr9Y
 8RIZyI+LU+cKA3lNYGS/ZDTGDGbIb1qC+5+FGt9vnewZAlX3jVMwQf6F1ULvuaEJlbKCMg8eK2s
 GRNhABGnhJzZJCnqnKpQFGehmdfN1TYIRx0U0cyA5WndXqSPC5qXGTAGlgUu6zoEwhLuyFaoLHV
 sQf9rhMFw9osD8X6B7PO6l/dVi03BBKleWNfs0SQt7Ov386ZqOktYYvOw9eHrYCc0waj6msHrX+
 meXw7eZ/qI1XWkEmsM1B6O/ovvDomp3ytfeStukU0xWgB/X4xgETkQgmNDLSuMJP71vLvbProZl
 DFFGZ9ppdgafB2YM1tkYcTQMkSdYWnAVnJDTzVNfTQHufQT6NPCWAxFXMu0KmEkmIUFgMY7ja63
 H9kIYAHsPko+4oxwe0/H06WnHmki/XjX2EFpK4rXz664UR7Zp+6QtHNXgnzWVpuNbGBmNwg5a7P
 NSK6QzoKldxSYcrbsUw==
X-Proofpoint-GUID: mmzSCv_kWW3kRk6-9vdF7qucwQLLg8ve
X-Proofpoint-ORIG-GUID: mmzSCv_kWW3kRk6-9vdF7qucwQLLg8ve
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2d1d81 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XmA_So0b5NJ8bRjr9t4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX/1vvtT2+Zsq7
 RMo513NL+krfsOrfdkwcCu5pviyr4FAikTwh5IgmZwsyLIdxg49oiIoeLPAlyd4AKqdLScAp6qY
 veC79ySm1jD1F19eYqMdL+GVphZ8kFI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053

Hey guys, this RFC series extends Qualcomm's CPUCP driver (qcom-cpucp-mbox).

The existing qcom-cpucp-mbox driver supports 1 RX and 1 TX region,
but the hardware supports multiple regions for both.

This series extends the driver, adds support for multiple TX regions,
and allows for sharing a single RX region. (Note: this series doesnt 
implement arbitrary RX/TX region, it only implements shared RX region and
7 number of TX regions, doing arbitrary regions for both RX and TX would 
require significant reworking. Also note, I choose 7 as a driver unenforced
upperbound just to get dt-validate to play nice)

The additions are backwards compatible, the #mbox-cells: 1 property is
retained, in the new driver, the cell value now encodes both the desired
channel and the desired region as opposed to just the channel.
The lower 8 bits of the cell value describes the desired channel and the
rest describes the region. For example:
    mbox: mailbox@xyz {
        compatible = "qcom,x1e80100-cpucp-mbox";
        reg = <0x0 rx 0 0x8000>, 
              <0x0 tx0 0 0x8000>,
              <0x0 tx1 0 0x8000>;
        interrupts = <GIC_SPI 34 IRQ_TYPE_LEVEL_HIGH>;
        #mbox-cells = <1>;
    };
    mbox_client: mbox_client@abc {
    	mboxes = <&mbox QCOM_CPUCP_MBOX_CHAN(1, 3)>,
    		 <&mbox QCOM_CPUCP_MBOX_CHAN(1, 2)>;
    };

where QCOM_CPUCP_MBOX_CHAN is, 
    #define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
    #define QCOM_CPUCP_MBOX_REGION_SHIFT		8
    #define QCOM_CPUCP_MBOX_CHAN(region, channel) \
    	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))

A competing/alternative way to implement this would be to set #mbox-cells: 2.
The first index could be interpreted as region and the second index
would be interpreted as the channel.
To retain backwards compatibility, we could check if #mbox-cells: 1, then
assume the region as 0 ie the first TX region.

The series:
1. Updates the CPUCP mailbox bindings for this representation.
2. Adds a DT-binding helper for the new encoding.
3. Extends the driver to register and manage the shared RX and multiple
   TX regions.
4. Updates existing mbox clients to use new representation.

Boot tested on glymur qcb.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
Sivansh Gupta (4):
      dt-bindings: mailbox: qcom,cpucp-mbox: support multiple regions
      dt-bindings: mailbox: qcom-cpucp: add channel and region encoding macro
      mailbox: qcom-cpucp: support multiple regions
      arm64: dts: qcom: update SCMI to use new mailbox encoding

 .../bindings/mailbox/qcom,cpucp-mbox.yaml          |   8 +-
 MAINTAINERS                                        |   1 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   4 +-
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |   4 +-
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   4 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   4 +-
 arch/arm64/boot/dts/qcom/nord.dtsi                 |   7 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |   4 +-
 drivers/mailbox/qcom-cpucp-mbox.c                  | 277 +++++++++++++++------
 include/dt-bindings/mailbox/qcom-cpucp.h           |  11 +
 10 files changed, 235 insertions(+), 89 deletions(-)
---
base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
change-id: 20261126-mbox-09a1ea4f2354

Best regards,
--  
Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>

