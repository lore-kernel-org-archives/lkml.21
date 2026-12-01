Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108525;
	b=oz0CVLehwijOHtd7oAIjj+Ql+hlDQ6aicA3R2J30eAXdP0+nZ+nNVNxS6DGlDkTemgzB
	 kqWHeJ4Zp7kaELBSqUzSV8WLS7ezqHtOusAth6kMdURi0u8I7kxRZJg0CL/bbXU4DW8mU
	 mO1y0s8DRpbLGEljYAmudmEP8ovaG7IlqOLe/zf6cQfVv8V9B52zblf7h9kp/Pz0CRUXt
	 URR5oFhZPSzyHYEjCD60gp01oCOYxDi7prMxPzH9hKFydem3bG7dbZOj0YLr7VEgYURZf
	 mm+KfPjXujO4jB1VDOSDyIegI67TstZ50iIYBjjVdlFBrn0IhkRZOfkM7ypMYUhJVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
	b=4FxEeoCxRyfFwcJKuDfkdhcQ6bJsH9qKPtZyCBjgDH9U/wr5ITq2QDGbsAXH2W/qHWt1
	 PCb2AEpoKrSczHjHh5FRgufDk/Vv8S3CNJRpzngL4xMzqZ9LmBIRP6LXAeC4pMnlAXyeP
	 +eOLcdUvdWe994+t9KEd+vcPilD62/05FoXDWH3KGsCIeBI+94XHjvrXPpsu+nNvd0UNY
	 mwlxqAzHl4ghcRpo/a19OhkMFGfkL9rpTOSYZMJAvR9YFMo/PpJCnhG5p1rCPN8MR2Z/t
	 o0UL6+xiy7mtrxPf1XOYL0dKy2uc40CEaMaWW5j375ivW4eK8W4TLTXiwKPav7CykiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhnaMStz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DU5RIbe+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E05606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E05606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhnaMStz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DU5RIbe+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kx6g2580276
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHU
	hxOBKemM=; b=QhnaMStzxw/hJ/brBOf3cuMFFfjK8X9/5vIwIQlVnr08hvMCRmv
	C9AqIL/aRxqJJ71IUzNRWM1iF/ewDfxbS9q43UqPGudy+g/QfKotSd59IM6nKh8s
	9CvKXTfmW/fAKBzvQIeNAPT4yipWBuplHg8/+44/GDFnr9uURn93GbiHWYp+tZWg
	eLqvpUFjxLz63upTgmG+p+HWNYSQrdI6ULG0GxX91ivL6Y8mp5qO1Dkq9ZCKAz6c
	RWVPw7svTCV2jhhpcCRN2ms07QJBkjw7DMHGpShzCaM2vmfi+qD1MzkTATH1TZ4h
	GyRAaGyXAjARNavjmqcq+WcL3O8nfqDLv7w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k36e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:02:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f045e399acso103421085ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108523; x=1796713323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
        b=DU5RIbe+gLrdA0fmj0xBvgwX/yg5O1F/EAYvUhLSnvrSZyL3ZLZOvgw064lby+lFgz
         v3Re6mTA2jkyMdaabdDP4+rMIrzrI1cvPyBqzQAeG7SlzBTUQKZT/BG1YzWiTVejMUud
         UrncmQdg4K2+8k5MXI4S2ppKv9pkoBUb9vmsQnflkk7T2h8UMKaPvm4nsLK25wsuWscx
         diIWNMhNVBznGY6HZvmVDtnLZdQzuMbtjeeW1HLOtBSLuBt4EtXvzOJgTul8lO6PZdCP
         ZwxWibmghPjD2lqk3VlI4TNOmv7K5uZl9kfnp15xOeX8tfTtsRgORC+fvYKAvnpSw/vJ
         5BgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108523; x=1796713323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dc9xsRHTM0c7ElFQL43J8wh7wpyYeerVEHUhxOBKemM=;
        b=pZV+yvX8K/BK5GHwdE5EjNb7WB3AelyBcrch48MK27azaRSE6pTB3sV9cepaRt8Arg
         MSMaDKU5blOYVVUOohUN9Vb3m91fFI7zySy/wej1eN/Xa1XQ0W4YEikReWsJdK42F9h8
         giw6eg+Qv9eyvjkcuxE4jtGMrleP6KWaqqzzEK8zrl+G/NJvPzrxC2wFhCMrcjx0zFn4
         +TCYOnrW/Leja+se9KJjDvPvkUcxSttpVOXDu6wEwTENA1KRHyUfzPZfCW9yzYysT7ZU
         MiMRRBmb3hWXszpj0/szXERUUb1HHnofInQk8/s51+9VAPWs02yYUk+9K4f5RGPsPz7d
         sekw==
X-Forwarded-Encrypted: i=1; AL+hErE9e4cetJccT9WTmL8JzKc8OJdQBnuyW8B9gP3mQHA5hJJhDaH7EEL5MbptZecRl34yLO8+/rgB2NdQD1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gYixSeUDjBd3bXOr/gmJ4obO3WYBPcWZq7ZMmuM5O0zPrfoLm
	EWOuzPZq5r/XPQbNGIkd4w5bbJmBw/q1wUy4jGHttKWuBNgDQFzEbnkK/XlmC3Be2GNkkHrrhzW
	GHMLxt39HmZyIcFAjuhYSDmyoDe5YRmV8JT738IojdGZxR8fSzZIrKgZw57JdynVzDLA=
X-Gm-Gg: AZFdTZeDkrt+uhY5+Hi6BDG3yNxEIP44axzNIqmbhpCfYts3gjtrJd5bg2H5ORFju86
	4tYykAS+pQgTB97HH/AI79GQGQ05Us7wzh9Rhj7pdU8SeDvRL3onpIgRFXjt9CQ2BbKbHDudDfg
	MHtY2ozIpNgaXcn4IbBTfez0SyZhCn+QSMHXY0EzifyxGDg8SnGjaTOlhG7v6mOHu8CqnGfqooU
	CezRIX/72ptP3zJ/qp5R3d360Qcim9nWzXg6x0xdRpE6iNAHOU+nHsqsWZSNVf4c0OXrfcYkzG2
	cKis15XyfEn81w2xiuiH9wFiiep63iOrUS/Ctp9XGkXt7cmzdizSXEu/E26LGzOUg7tck4SCC/b
	bI0LTGmM17QQhdJib+mJlP0A8ft666b4Kf3kNbDrwDiBsUunqcoV/RDnMrcHOkmMgLDpouQp/1Q
	y3OZ6rIfiWf1vp/z6A5t02vU52g77uqUIA
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr343512015ad.55.1796108522299;
        Mon, 30 Nov 2026 23:02:02 -0800 (PST)
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr343511775ad.55.1796108521782;
        Mon, 30 Nov 2026 23:02:01 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:01 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
Date: Tue,  1 Dec 2026 15:01:29 +0800
Message-ID: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Yjf8FIlpagjrIwxk1c5MomZ0JImN774L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX71z8AStIzQzj
 KtHwCNaSn/jAIq9jYyNpBinU44icycHw6QSddy+yHt0cvznxltONTFXGcox9NFhdSGKF1lzsRKS
 EmAvOeZ+EfFHzXf0thhg3ROPEPW4TUYrKNByXIlqnhI2NtT/Vhh7bDo7KGTkZsCTp9hA7y2maHZ
 XD0skYme200+DkH3EtYYRgIAmBZhjhBs7zqtl+h/ycDpreHuU78Mx8IbSZeQ90QbTOEoMK7fefq
 Fu3If2PbZw6cxsZzjPJzdSHkZVIb2JOgRJk/hoD9twqCcHbm7z48K+gTtNf0ViZZxewvi1qPXEM
 K3ItRnMZ3gHfkZLc6zmHjkAy5ZOhWmteF4H4Ja9aIh+ZD+0Ybvv8G4zeEuGoP9IvNSW45cm+YnR
 gbhtrBXuFOSe5/+PGvJX0gBQfWjaSA/411SlG9s8sJMnVCN7YDzy4ErdWo5GIkFg8H57yhfJBbN
 F50G5Crk/boQm5vXw0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX89tcUrkmoBdw
 AWd5a/y5peni71m6gIOhNbo5VQH2as03XHeFOEl9OBQ/bfD1yjH/4H0aBNrIuwIQJV0BxQ26LGW
 vPvNvpSDL2JusgAWfmF4rOvQQbvGxhQ=
X-Proofpoint-GUID: Yjf8FIlpagjrIwxk1c5MomZ0JImN774L
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e70eb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nb_m-I5v7s2Ff188lIwA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010027

The HPASS audio subsystem on the Qualcomm Nord SoC has three QDSP6
instances, ADSP0/1/2. They are not independent: ADSP0 owns the resources
the other two need (PLLs, AG_NOC, RSCp, CESTA, THROTTLE, QTMR) and
initializes them as part of its own boot, so ADSP1/ADSP2 can only cold
boot once ADSP0 is up. Their firmware also cannot tolerate one instance
going down on its own -- stopping or restarting a single member leaves
sysmon/glink_ssr notify requests to the siblings timing out, and the
whole cluster unable to recover without manually stopping all three and
restarting them in dependency order.

None of those shared resources are visible to the OS. There is no clock,
reset or interconnect provider for HPASS_CRM_COMMON or the AG_NOC bridge,
and the AP has no register access to either; TZ programs them on the
owning DSP's behalf while authenticating and booting its PAS image. So
there is nothing for the three instances to reference in common, and
nothing for the clk/reset/ICC frameworks to refcount. What is left is a
firmware sequencing contract, and both cluster membership and which
instance owns the shared resources are inherent to each DSP instance
rather than to the board. They are therefore expressed by the compatible
alone: the qcom_pas_data of every member references a static per-cluster
descriptor, and ADSP0's marks it as the root. Instances whose descriptor
names no cluster -- which is every PAS instance on every other SoC --
keep qcom_pas.cluster NULL and are completely unaffected.

Two invariants fall out of the hardware, and are implemented
independently of each other:

 - Root-first bring-up. A dependent member's start blocks until the root
   has booted.

 - Coupled, two-phase teardown. Stopping or crashing any member takes
   the whole cluster down. Hardware testing showed that whichever
   member's PAS/TZ power-off happens chronologically last always fails
   its own graceful shutdown ack -- both the sysmon SSCTL QMI ack and
   the SMEM-bit/IRQ ack -- regardless of whether that member is the
   root. So phase 1 fans the stop out to every participant concurrently
   and waits at a barrier for all of them to finish requesting and
   awaiting their own ack while the cluster is still fully powered; only
   past the barrier does phase 2 let each member actually power its
   hardware off. That way no member is ever asking firmware to ack a
   shutdown after a sibling's hardware is already gone. On a crash the
   cluster is then auto-restarted root-first; an explicit stop leaves
   the ordered restart to higher-level policy.

The remaining wrinkle is that a cluster member must not send SSR notify
to its siblings, whose firmware cannot handle it, while still notifying
non-cluster peers such as mpss and cdsp. Both notify paths therefore
suppress receiver-side on a cluster id: sysmon (in remoteproc) and
glink_ssr (in rpmsg). Since RPMSG_QCOM_GLINK does not and should not
depend on REMOTEPROC, the id is a plain opaque "void *" cookie on struct
rproc, plumbed down into the glink edge rather than looked up through
struct rproc from the rpmsg side. Note for rpmsg: this adds a cluster
argument to the exported qcom_glink_smem_register(), whose only caller
is qcom_common.c, updated in the same patch.

Changes in v2:
- Rebase onto next-20261127.
- Drop the qcom,cluster-root DT property (Krzysztof); cluster membership
  and root now come from match data.
- Use guard()/scoped_guard() for locking (Konrad).
- Drop the of_device_is_available() check with the property; an unbound
  root yields -ENODEV from qcom_pas_cluster_wait_for_root().
- sysmon: also skip siblings in the sysmon_start() catch-up loop.
- glink: return NULL from qcom_glink_ept_cluster() for non-GLINK
  endpoints.
- pas: signal root_booted only from the root's own start/attach, fail on
  a crashed root, and raise the root wait from 1 s to 10 s.
- pas: enroll a concurrently crashed sibling in the coordinated stop,
  and leave its stop and restart to its own recovery.
- pas: pick cascade members under the cluster lock.
- pas: withdraw a participant that rproc_shutdown() doesn't stop, and
  leave the cluster before cancelling stop work on remove.
- Link to v1: https://lore.kernel.org/r/20260815132541.1575121-1-shengchao.guo@oss.qualcomm.com

Shawn Guo (8):
  dt-bindings: remoteproc: qcom,nord-pas: Add ADSP1/2 compatibles
  remoteproc: Add cluster field to struct rproc
  remoteproc: qcom: sysmon: Suppress notify between cluster siblings
  rpmsg: qcom_glink_ssr: Suppress cleanup notify between cluster
    siblings
  remoteproc: qcom: pas: Track HPASS ADSP cluster membership
  remoteproc: qcom: pas: Sequence HPASS ADSP cluster boot root-first
  remoteproc: qcom: pas: Enforce coupled stop/crash for HPASS ADSP
    clusters
  remoteproc: qcom: pas: Add Nord ADSP1/2 support

 .../bindings/remoteproc/qcom,nord-pas.yaml    |   4 +
 drivers/remoteproc/qcom_common.c              |   7 +-
 drivers/remoteproc/qcom_common.h              |   2 +-
 drivers/remoteproc/qcom_q6v5_pas.c            | 648 ++++++++++++++++++
 drivers/remoteproc/qcom_sysmon.c              |  23 +-
 drivers/rpmsg/qcom_glink_native.c             |  26 +-
 drivers/rpmsg/qcom_glink_native.h             |   5 +-
 drivers/rpmsg/qcom_glink_rpm.c                |   2 +-
 drivers/rpmsg/qcom_glink_smem.c               |   5 +-
 drivers/rpmsg/qcom_glink_ssr.c                |  36 +-
 include/linux/remoteproc.h                    |   3 +
 include/linux/rpmsg/qcom_glink.h              |  10 +-
 12 files changed, 749 insertions(+), 22 deletions(-)

-- 
2.43.0

