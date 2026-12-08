Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723843;
	b=p7fl7eWJUfQD8lqboVoq50sK1apK/AfaB7CRwSvaoVDEvENT7UoVG9/MufwBwJJ1KPjY
	 pe3heDcI7jf8Ub0fhhRvPvEktB2LoP1hfV2xduhdIzPBEn6VYq28ZgspVL/mZHLxM61Yc
	 JhLQtkYSWnrgeZOwOOX/C+wJRPxvBQX5RBD6dJaoG1h5cYQBwbSz9nKeqN27YD5Y6K4f2
	 H7ZUF2xCSmrq7YPI4K51Hze9bC4ctU6MJqK9fU54SQT0Cvjk5caIWv9ray0l2exfWpoZ2
	 4D6mkdKZF8GMnk/olVXonSQBUEaalSig18K4xnzCGH3xrWoRD7fke84t8vBDEaP9DSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ei4lI8c1c03z8IJfXs0AyoXFeWK+yWa4BgtEe4SQxUY=;
	b=LtAiPVXYpxAMCDVWq1GtJxSig52CEs7NPTi9kTBtOBldQ/OzBaPFqZPrAk7uKvlK15lu
	 o7+HCUXFP0fuHS/db5o0ScMZMBMHC38gk+F/H29Ozwh3blYoLYKinnCWU1g5UZpKMBFQj
	 WfhENE5lZGWA8oVSzhKLvUxoMB8zr9GCM2LK38ItKNA4ZOfXjI5chaS7vgzP6VB4oJVbH
	 fhQsTCBOWms27r9SPowVns1vCXpZSc/u23SCF+hoABEBH+m8n0cM9zTk6cq/ejXDIRfAS
	 vL2OUElS7ljdJzUBQbKIPEbUoNmhVeT4NXB2YAAMZxa02RyweKluNq28DPiJmW4HLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OENrDnTE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BMPX5o/C";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199AC606A68C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199AC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OENrDnTE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMPX5o/C
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G6Ys226254
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:57:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ei4lI8c1c03z8IJfXs0Ayo
	XFeWK+yWa4BgtEe4SQxUY=; b=OENrDnTESWmAkadVDkG8HNYWe2KMvHD0QNXRQN
	l+xB2KO3XsP0wEe/FOfE1GT6jQR5/XWWplLbggxqe4oDThuDdhoTTEJljkZIGP18
	/qQjINozBPj9x7DaQRSoyQUjzWyw8h/58A3gntYGJ62SZgGgr4Ym786ilZq8HEIs
	Jr4SfybvK1Rr6vh/IJq+JfzCfGHDt2ierPTvkBo4Uc0+zg1b1oCry7vfAz+A9wmE
	SePxRoeMS0XGekqhDS+26lkpzc1abVEElfw28C4Mt4s5b4JDmYomn00iLUxw6PCi
	5RRv1J/Z3W7RKyUDnNThTu5PccQeqeeoRMtIukYNVIyJvIZw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygc1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:57:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b45655b428so6072028a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796723842; x=1797328642; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ei4lI8c1c03z8IJfXs0AyoXFeWK+yWa4BgtEe4SQxUY=;
        b=BMPX5o/CYIW/2wzZdJZWPmDHlgPFw5NAeKPKkaCDke2pYnOpwJL23VVjqaDUDwU8fO
         IJW31BpDMv5dnrx074fx1TNWnMQF2odxzESjY2UDB11cx9adLHFngLtH44frKckHsZAk
         VezyYFdbuLJYPS7gp2mTf1MnWi7zAoSLPxhP/Kg5W3B9o1gC8Pw6449I1B1s+Ld2CaQT
         zl6nkFNkJsiC+FbmXsyr9fwkg33ixcSn9KXHvetsvLmDi5/8wpjFkkeQDfZCtuRFmD7v
         qiJrh43lDBa41v1VH6f2LgAN+Y2mtQ/eSWirECpKS5b3GGme5YckwNj8UOfPtDVLDQgT
         AQwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723842; x=1797328642;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ei4lI8c1c03z8IJfXs0AyoXFeWK+yWa4BgtEe4SQxUY=;
        b=VJnRCrFmKWdw6dorNBH/yg/fks1FL/GioECKRDK9nEN51L3BynA/kl2qH0NghX+pGk
         s7Eo7MbJqxfh9Y7QTGsnrC273usxwDIbqHkt+G/gUd4JiZMztNas0sbkOxpFE5lhYbqg
         ZVq9t1OqDERtwRdzuak5T/bAIMuYBR14GCD/hAgpMvZ4NkSo9OgLLT7+UN/TjlBK2f9A
         vIrPxc4opY6w7d0WyPoFH6nI0MOoLsQUXzx3HD4aKKadB2mnqBiT5pfV3UzaK9ojyn1K
         kjbb9RavjM8lQCEzFdApLpQJRmswu9Bsg/zd5ofs+3kJWPZURW5osO0+1qhpX5GlM2YS
         0Xdw==
X-Forwarded-Encrypted: i=1; AL+hErHI4GdAkLlB7qntEwm6mgcelDL8UP8HhdJE93OyH/FAwxFJbLSLjxGje7i1VQp1u9UDLFuW0ljYj+m2Sj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsrmG1bwi77BpSfsbDF2GycObOdRzNfyd+fqRAmBYcV7lVJ6T1
	jcL6k0tKEjG8OwMVavBNSIut7w2ElBZr6FZ3ZKK0axII03VtHNkzLkKvwRuXsXRdFpDnAU0WOlS
	D/gTBn0rmkJyXs5Gxl5G9pNRIIaftq7yVrd35KEiNVyo3jnO6cVlSIS98vdOVgmvmg5I=
X-Gm-Gg: AZFdTZdnbiv83q60UeWiWwokSgGmrb71RiKvuQS9tsKZqxvMU5TPxNLYNMOgvzH9WeO
	zutIP0p1Rjh1hmkX9k0/k1WJwzq5wDZLIFb3Vn1L2og8rUH+KN71uNV0R068dzP3/AFlX6/3q1K
	BmIPAAvZlD6cIYyofB4AFSLyEXOoc1wa1FmmHBQ++8/tAEp4ZbwrGa9l2GOcHH0AjLqz4Goy6mE
	Kvnj0Wusy0CV2Ga++lDCzMjB+UU3HW/fi63wbU57p6R1I0UgROR+brEArpH5WmIwNBw+AwlVPht
	lOTU2nXMiQmhMWYy04UTuu7L6TT8JezTG57hxFVBJUk18aIhamdTgGRqswbJ3Dm6FQgPdT4dUhM
	5nJtC3YlOGI1/yN3dpnGJ35s/CWCu6t9VwXzJ3gSNVrtJ4DzHsU3mGR8885qN5lBRjU04JLuxzA
	xh9Ih6XP9GxEB37uYZFBHr2WWeJKlLjI4U5bc=
X-Received: by 2002:a17:90b:3eca:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b5e0653a1bmr13315209a91.11.1796723841516;
        Tue, 08 Dec 2026 01:57:21 -0800 (PST)
X-Received: by 2002:a17:90b:3eca:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b5e0653a1bmr13315183a91.11.1796723840983;
        Tue, 08 Dec 2026 01:57:20 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbd4009sm3621854a91.0.2026.12.08.01.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:57:20 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH v4 0/4] Add ETM devices for multiple QCOM platforms
Date: Tue, 08 Dec 2026 17:57:02 +0800
Message-Id: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAG/UF2sC/6XNwW7CMAwG4FdBOWOUOKEBTrzHtENIXIjUkDYJ1
 SbUd5/hsBOXDVmy9P+y/N1FpRKpisPqLgrNscZ85WDWK+Ev7nomiIGzQImd3COCCwGoJQh87Kl
 Cnwuk29DiOBBMPicYB9e4TRW86rYn5Y3ZyV7wx7FQH7+e2scn50usLZfvJz6rR/s/Z1YgwaPbe
 Y24dUjHXOtmurmB79KGl3hwM/4SSqH9G4FMGAzG8rjOuuPU4gtCv0FoJqTU1uou9CevXhDLsvw
 AuOx0JrMBAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796723836; l=2724;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=1uceMx/cTc8/zRgRoXu0fxfAZPvPv6GO/o2ACV3IHrQ=;
 b=xPybI3rjKuxKqxgmrbrMsTvMSR0RaFQadtA9bYJh10gJ6xQ/jmQzQnyXPYCjzlObEm3ZJmDDo
 cW5YTfMZKZfBY2blfOAHj1mn8IDMziVM3Td3CV5TcgKpIBmodXON2Vc
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXz84+vTgUE0wE
 DrbOgSIoc7sM2oAdeByXcYLd/MM7qVXDGuThx5c6uj67EssiaEO1QkfsHEbRCaCd9vjYGBcgrJ4
 ocmTnqTB1LX1eMy7NmlKqkoO0kmB2GIBN/Pi1n7qnwJjJWqBSHvASNVPOq8SKzVwCwzf2ad5ZYw
 bkI50VIcTwbAqelnm7gT/7lPHhLbzXn+c20YvafB44fQn0ns/vBLPkQdse9SIQbDSHpaC4xPITd
 rnWKYVdPKZ1SeEUwMJ19zankRexqI2ugTpjsYX8A2rPc3rIUOnGsppFL4YxoC/K02nKaKf2Dv2V
 WH2/tf6abcFJuYwglDwXqeHRcfIk/RhNNgVHnJYr1nmumMd1HMWVT7lZNsngH5a3jHwANuPGg66
 QWucYr/wldLLOPEP4n9u3d93LS7AGkzsYcRqsCs1/R2qFcyoxHfnJpxvDrNqvpTkaMOI7WDI408
 VTjc7Uu4zHO3K+96eIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX9OekELkSUjrb
 CRJ/4qaz9obbaRrxCKfC625wlnG7JMf5f+aXjrBAaIEy5HIq7X01WPmDiiHR/vmg19l0drw/f2U
 Dz0sxMR3ZhKW/gdh8Eie2FDxB3quTBA=
X-Proofpoint-GUID: zAwpz3xqSq2ajFBBtc0gQXouxSf6bwMx
X-Proofpoint-ORIG-GUID: zAwpz3xqSq2ajFBBtc0gQXouxSf6bwMx
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17d482 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=a4JZCUgKJB_DV2klplAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

This series adds CoreSight nodes for the APSS debug block on multiple
QCOM platform, covering ETM, replicator, funnel and TMC ETF devices,
to enable ETM trace on the CPU cores.

The replicator, funnel and TMC ETF nodes in this block sit on the CPU
cluster power rail rather than on a dedicated always-on rail, so they
need a power-domains property pointing at the corresponding CPU cluster
genpd. Exercising this property correctly depends on one related fix
that is in flight:

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v4:
- rebase on next-20261207.
- remove the dependency.
- correct the port number error in kaanapali patch, tnoc:port54 ->
  port33
- Link to v3: https://lore.kernel.org/r/20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com

Changes in v3:
- glymur: fix the order of the node funnel@12080000
- Link to v2: https://lore.kernel.org/r/20261127-add-etm-devices-for-multiple-qcom-platforms-v2-0-42d47474a67a@qti.qualcomm.com

Changes in v2:
- Rebased on next-20261126.
- kaanapali: use cluster0_pd/cluster1_pd following the cluster power
  domain split (Konrad).
- kaanapali: drop the planned qcom,skip-power-up for ETE nodes; the ETE
  binding does not allow it and the driver already skips the power-up
  check for system-register based trace units.
- purwa/mahua: delete the whole APSS funnel port@2 rather than only its
  endpoint, avoiding an empty port node.
- glymur: also delete the cluster0 ETM/CoreSight nodes on Kalambo, which
  is derived from Mahua without the first CPU cluster.
- Link to v1: https://lore.kernel.org/r/20260922-add-etm-devices-for-multiple-qcom-platforms-v1-0-c2a8c3225a2e@oss.qualcomm.com

---
Jie Gan (4):
      arm64: dts: qcom: hamoa: Add CoreSight nodes for APSS debug block
      arm64: dts: qcom: sm8750: Add CoreSight nodes for APSS debug block
      arm64: dts: qcom: kaanapali: Add CoreSight nodes for APSS debug block
      arm64: dts: qcom: glymur: Add CoreSight nodes for APSS debug block

 arch/arm64/boot/dts/qcom/glymur.dtsi    | 1184 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hamoa.dtsi     |  884 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi |  567 +++++++++++++++
 arch/arm64/boot/dts/qcom/kalambo.dtsi   |   16 +
 arch/arm64/boot/dts/qcom/mahua.dtsi     |   16 +
 arch/arm64/boot/dts/qcom/purwa.dtsi     |   12 +
 arch/arm64/boot/dts/qcom/sm8750.dtsi    |  599 ++++++++++++++++
 7 files changed, 3278 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260922-add-etm-devices-for-multiple-qcom-platforms-c165b1c4480f

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

