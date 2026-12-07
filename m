Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639755;
	b=zY7KKLHWUoO/fw5YOFI21Z2Y6S1RTGmyzyeYlpLyK4yDVpeWHluPq3G8RNfkpQj4mRhm
	 hxG6wHj5MpdMyOo5XfQUG8vPGuMkzpt58+9YGj1YwH2SkK+d6y6qoxyAvQF+L2ek2cgod
	 WihP9mkKbfsR/0ysbtSIMq8AuIlCx03JbrTNV0BaYOTAOwlof88jDwCILKDFLk0ROtfHH
	 OKqgZs3JOVEW9Ryq3bJMaAFWK9yjyZFOJZDi/bt1dHSrOnIVBZxEDspGB2rpFbYJxk+hc
	 2OiBYzeauKLuwXE/mb5rJ1GOICE4c//FhH5ub/Cy3cUGIo56j+imxWaLAzFKJuAOThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
	b=ovN1LwZYekfSVoITSKd0QGTgONj7SifuiEg54Dt6rgYZvtRqnVIn1VaiEX1lGGl4dU7b
	 Xeu5IQ5o6IP1ghtdPfFB4Q7e3WLKGGJAKeJDaTEwVoVfjLm6A5j3t/JYTcqbdM1WnlDhe
	 JAgeqjvE5iL58xERx7HEyMQq8Fib6vDHGM6B3VrNSShRWq36NIu8bPiml0zTU9ERINjRw
	 tVIXep4jWGjqxctgWp2OLRYUGiHJjVGzqbOkpPyVOv1JAzwk2mOhAstuNWnNr+rfufcYY
	 1Bm+YPq+2D2cZPa+m/+ni5f0bja7JDnurTUwnZ8BN74BHQAua8m4TWwXnygXnlKl6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot3EuvSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D/P6nFlS";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB05606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot3EuvSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D/P6nFlS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APvTo1528280
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:35:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ydYKII7MldxXY0ocYrM86o
	egU3wstOVIPP5laC6/2dU=; b=ot3EuvSc1Us2ubwoj7IyUqpoFptdqddL+hXExU
	X4zqH/8cDXIoJRUAO8EUlqfW47A859pjFH67I3N6VPVB0X7jkFykCoTRQNfhX4bH
	TA7ASAWhlfnxbnqfZXiqvKpgaAF/0xsodNHAe6uvQbSuPnX/LziHzeDdXHo0tMzR
	blcmFseK0bp18sVR+sTVtz/2xLx8lQCr1BkIfOlrzjjjXiTe1jRfFmlLAnY15/as
	rykbo8sySdlimK52X75YLpidvvJox0jrUBX1/Q4ZD5763mcTGxpo3OMP9A1SuZSt
	SF7qM8XBE1ij17lPF86S257MSy0ktyfNiQ6N3YZBsFMhJqtg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg3rg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:35:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so3176952a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639753; x=1797244553; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
        b=D/P6nFlSvB4GecGglBdueAD/+pFzjcP4RmEehYX6G73blkzDDHNIcwcmWR97y0njLe
         HFCFTHl/gxl8xOfWLwNoB8gDF4011B4PpnJ4v1CpYEjRnL4KLngrTmnbgiqa9j3wuKLI
         cp9dByJ93oxdpDm76c9EShHJVQu/73cWufm4l5D5GQF3JakPTpcoTRCnYMn0EEtGoB4p
         K5uOc9KwodXN3hg2jSF3cChztLBkJHnubbLSlvZdZDwDauSrcc1EXNbAMOC7Cwc69u19
         24IESsN0F6W19CBRKUe8qJJ6wz37JoQe5ilxqVPuQBWHSWqWXlu/Ia81s3LzjighO3gZ
         9ODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639753; x=1797244553;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
        b=gdWM3QK15KGVmyRG1o1vd6rcEN+6qZHYJQLi8krh96hDLu80x5+GHAnXdQdMAfdpfI
         Uiu6AeyBH7FPnhw+XD80SavcljUXrFWWvOJcVpuz+UafzWzzFUN98YEK3QMqOfb1Miio
         X8MOyX5/dB7CfuhntZIVCgu/fm7oKBt60bj4GdOlK/tF+PFDpvGF3aDFhPA+TPYPzCgk
         QmosAVAeRt+GBFTok67LmYGwZbP4XsHqxcShyOywAnYQPAcBHjHteuGwfyX6vJ+zabNT
         tPcfizlZQ5yoVE3vpkY8a2ghE/HXBAX9K9RnYQk/w0SjZIp1IrGrjK1MAZpHK31BhNYJ
         C+AQ==
X-Forwarded-Encrypted: i=1; AL+hErFezTedrZDffUg2ErQZXLG41H9bFxKPLzuoEJ7f7sVJH8rLbiLB9qiJJ+uOqzp4MOd0NgP+Sn6f+bS2WhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAkj27iT4mvtvS81JXkCUTgUD3a3CSLNCHEEM9xMZhMJHG9Kpb
	LNlaHnTrboQAu1AOsO8oaz2Ki2xMhCdjKMSHTn8IsjdQRKGX3rfpSlzu0pwlnMqPKmqW/hESmfE
	SgwUGS+ciJf5SRZ/KF5bKDe5dnZirVzvgJPymlfdx9LzHfBZ8lMjfAgXVqFdvbkCdy44=
X-Gm-Gg: AZFdTZfsLxLqenFtbHE/dEh+TJd0xw1Nxk2mv4mmz0Wv6yHQa+E/+PHKPXEkRBp1is5
	GOFL4n6FVDjZlNCWrQnXDb+QdUlQI/Z0nZw0/uR8e2DLHwRIpdPES/IZuE2dXh8ZziNIU6Dm4BC
	0TeKiHReBbd/II063keQgzdvlt90hgrl24qktFMYA+muyzZ5XjIxXzUOfFuevjqeLrYe30a8+jG
	Hye1xddo5bXeEOSTxgAcV6O/DbCUuAYKvqxeQL9p8rE51kG6i5FwhEqyWq6oa2ro+McqgtfFaiL
	6ljdPEhCH+IX/0S/PXwHTaUWVSQFIFKRTD1AnxTBIsQ5L+4KOTzRiQqB/JIiIx8c0ebgUEjtNMJ
	qmKCSP5uYS1yApQkXlprEAy+ziZZIyZDGdEzqub/vXQ9Q6plwtG5Uek6ET+AgzszQs5lgrhIuk7
	3NO6MynKfZ44phoBIYPcRq0uaJhjTd6I4G85CgQxFO490NzzucOGLiuHt1g8eL
X-Received: by 2002:a17:903:468e:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f1ba0c8bc6mr86526095ad.14.1796639753485;
        Mon, 07 Dec 2026 02:35:53 -0800 (PST)
X-Received: by 2002:a17:903:468e:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f1ba0c8bc6mr86525895ad.14.1796639753035;
        Mon, 07 Dec 2026 02:35:53 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:35:52 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Subject: [PATCH 0/2] remoteproc: qcom: add secondary GLink edge support
Date: Mon, 07 Dec 2026 16:05:32 +0530
Message-Id: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPSLFmsC/y2O3Y6CMBCFX4X0emsKDC1yte+xMaQ/g9tdaLEDR
 mN8d4t4M8k5+XK+eTDC5JFYVzxYwqsnH0MO5VfB7K8OZ+Te5cwqUcmyrAU/jz7897TOc0xLT2h
 jcDrd+40OOHIQIBtzFA4BWV6ZEw7+9jb8nPZMq/lDu2yzHyLhZc3qZcfYhET6re6KXVxJHqPhH
 21+4j6tiV+BC64doG2cAyP0dyQ6XFY92jhNh3y2faMJ+Vb4pSs0GqMqBaAkiFqAcE1bWVmCat3
 QDqCVGY7W1ez0fL4AbPH0rh0BAAA=
X-Change-ID: 20261130-glink_support_secondary_channel-40465b90de4e
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639748; l=1704;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=6UqN79udh4B8F4+SaZXyzeYyJzeg360uMppTaMMRsBA=;
 b=UGZVit/L/URqOKr0ls15pPw9LvpAHJiOQQYnnc5WsEk7oxZ13GhKAoZFHGWCuNiPsBUdZ4EnE
 CchLye9To2ODivHhErvoNLMA9+fPvWFJTHtel4xH+EI/mCnMkSOZoLg
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxxgfFTSoTSv3
 D2GabA4Drm4ZcE28dRXKqeSvtEfcOg0AXJzpNwgiXovVaSbr583q2246g3Id9wYYnQ8Rp5esXzS
 Ue+9EEiyE2elXDlB5cOAsdg/w+cz5uY=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b168c0a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=1lyGIAwXWNzuuY4U80MA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: foFdtDXB9ShDhbjX-ePNr_UKsT7rkjcP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXwHXII1Cnib8Y
 o90CR84HvUG7KRSHToM4Lej3PGkKZgpqCBeXLA0VRio7k1pSiHnwPg0W6+azB7X47bHoDWOnJ61
 8+/t4jeB+OkfFOaL55wc3zH2HtHHY4qZQqbq36FMBEu+ADj89lSR7P7ngmk+b31XNPsF/w8Jswj
 KaHnm0d1UvFI/Th6yPlO53YwFvOYBug+uQV9610PEcoLAI0p9LZa1VA1COOikt+i5a4qptSWUci
 2atTklhUbf6PSF4DKSYYgTA4HNvAIG/Jq7r9IWCUP9zO7T1w80EX0UjnV9hFoFAPO4q90bwIGNA
 47NCuwMlH/e+pGmqo8HTWQB2v/YNLJ7nrDa3Pfjcokg3tCF0sWuybmL17jn3bHXhN2WeiQpqmQX
 0mp4bknNAXmDXrT+xnO7xCR4KQ49Nk0oeGBzu+rRjU/+gf6cSFhIDZGsC7TUULeP58e3yjJVLpW
 bcPz01sCYsWz1uLjpHA==
X-Proofpoint-GUID: foFdtDXB9ShDhbjX-ePNr_UKsT7rkjcP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031

Glymur OOBMSS runs two Zephyr processors, OOB-TEE and OOB-NS, under a
single PAS remoteproc. Each processor exposes its own GLink transport.
The PAS driver currently looks up only the default `glink-edge` node,
so it cannot register the auxiliary processor's edge.

This series adds an optional `glink-edge-secondary` child to the Glymur
OOBMSS binding and a generic helper for registering GLink subdevices by
child-node name. The PAS driver uses the helper to attach the secondary
edge alongside the existing one, while preserving the existing
`glink-edge` API.

The binding reuses the generic GLink edge schema for the secondary
node's transport properties.

---
Anvesh Jain P (2):
      dt-bindings: remoteproc: qcom: glymur: Add secondary GLink edge
      remoteproc: qcom: support named secondary GLink edge

 .../remoteproc/qcom,glymur-oobmss-pas.yaml         | 20 ++++++++++--
 drivers/remoteproc/qcom_common.c                   | 38 +++++++++++++++++-----
 drivers/remoteproc/qcom_common.h                   |  2 ++
 drivers/remoteproc/qcom_q6v5_pas.c                 |  9 +++++
 4 files changed, 57 insertions(+), 12 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261130-glink_support_secondary_channel-40465b90de4e
prerequisite-message-id: 20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com
prerequisite-patch-id: c5db58e32a1a06a033f49f1f8d8832ea547d0fc4
prerequisite-patch-id: 068357139f2f3cba004884774bbd1ff95aae3a4f
prerequisite-patch-id: 4910ca982a4d29664cc703b6970735e25a06e3ba
prerequisite-patch-id: 1344a9623a44100b40b29f49755e65de5523fcb7

Best regards,
--  
Anvesh Jain P <anvesh.p@oss.qualcomm.com>

