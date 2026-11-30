Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048380;
	b=CrypRgqkcRL77oc7dxYOXqxwGMgw25rS/D1ygVbh6kl0oOUuYmdnU+TyHRau8YABVuV3
	 2zptJzErvb1ynnV3s4hXCaAFsYhAk66bmiSwfVZLwPTwA2NvLlmBZfR2R4G1/nUkArwtR
	 zsNCQbkmJJ4u+Kw6xkHvJAA4MAXgEEOUjCbqPiyqe2XIRcmCCBGilSBHeLY7LCkLgip4u
	 W1rwWN8k3KM1iLJnh3dEMHoX/X/xty8FyY64r+E3scdz5hl73e3OTScIV3MagqajRoKBR
	 UvTh8K8DusnwgSpXuQ+fLE8KVZ8KDk48m53OQ847eSf0wVI09kjhIF6+1+M6CfHdW3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
	b=jvj9Ici//WJ0e2+ibDY0iG+kaOIYudFVO9WJbx5qA3445LzHT5vaaY5iadtpph5U59rw
	 9SLsPoy8Kb+3OV5PqMsO60EON4a5yjw3+h6EzAQuVYcA8tO9LgStEzV2ehfOZwKDqw25h
	 W5vLF7aRupT+x05VvXlOnOT+2NBKdtycPIctLMuuuzaqMQv93ww/uMp9eeEqdU9ZWmc9A
	 NgapkGkjJfugqUhgvlJtl+pVhauFhQnYeV7JvOhWqNCkedA+Ydbl8+0WFxVAPwG8knuOO
	 9HpBaFl2t95CM3UoU7PLb2VRDdt/3Dv0HDowqDioOO7yTt2ujOV7saorKib62mXwlqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2CgJbJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItzaCNyI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA7D606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA7D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2CgJbJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItzaCNyI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD84bL3703063
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=H07Y5W0ejgBtS+/a87E9eX
	QyO7l4F6rCtOYRmoNnfkc=; b=d2CgJbJUylPkUXomlJD/DKMLavl5+HAv+9sLnE
	LDm++YHKwQ8/27BTsbPvVnFYqizD80tPbZRhkCBlSXVWT61s0KGd5Kuk2d2cpLrA
	kR0bIxV7FLbECZs9gT1+l+wFGCfe+4l0BhXFZHcIxg5GhgQoGnPE0UCBSHBPb5E3
	VTsq7mNcT8nLxrhVwJGITnY8XxKomq5AFKvnhn2QF7JLO+xYrmrLCmfgYxM0s4in
	FOPpf0wz8J0iF1htWKynHXoBqHOfCnNqduWXGfPK+ZFKRXb0/FLpG8szbSKRJI93
	CRnULyhXrRwOzjnXCUxJT3RRO9CiEVNwRBy9BnKcmUuSvX5w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygqvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:38 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so13656442eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796048378; x=1796653178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
        b=ItzaCNyIs4MAl3IniYXGJ9N9FkhallmcAnLRhcHkZBonajKTsKOPPe6UZ5k544Ob0L
         QDQzbpojiYAdx6d5qVE7XEPekKpGKlZtPpckyTY8l2VO+EpIj++O6j93JG3VsD1cBMRQ
         InTNnjFNxcKj6iOLnC/CJiEmDq0CHpexicwTTRFcCKEvgIJmkXtrmFaddR3eY1+VzVzZ
         UOrHUW6e7k8NMCgONrVsWEYgt7YXgw8T+QM+zNIRuaLQYXb0oB812Kw1s5U5BPCurb/y
         +RQJe656Hyvb3K3hH7wSrfj6oMTS+wBkMBpACQVIEh1fHxhn5wMCTx8ouJecEqDZqbwF
         C6cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048378; x=1796653178;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H07Y5W0ejgBtS+/a87E9eXQyO7l4F6rCtOYRmoNnfkc=;
        b=ocDHKMyOXxx4VcVFsx9ot8U7aHbbMX+0pydluX7Gqp1Pi6xJzg1WGIb7gqUmaX69jW
         LiYr9ePbW9yah5G7WHmgBgy2Ldyo9X76ytGTfSfhg5k0biU0RNKUNP3jUxfcB90svtFc
         XSWJ1T3Qi/SyWHH9Qs4af7d4bhmqKpQg7tT6+xoqsES5iD4wIb6YuvcqSGCt8cH5mcTl
         4KZY4LUO0xtoIsrxoH8FcpExHd7JYdcPYXyZWgA9bXamiuGTQaGOaxQbgWknnS21FXFr
         9u0trPciP5ltkdGhDPzCiXP2l9dMvo5dl9BRFjeiRbguCSv8ZrN4mUyBqszmz842HNmM
         osAw==
X-Forwarded-Encrypted: i=1; AL+hErFCmhR1rN/gV9JrQbpnxHbNuro+MI5c8b6wEtx5vb+M6uLrv1Uw1nGOuYBRVeA01Ic5Qq+3K1guoqnS3lw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aTydUJFo9dcOdKYONv2m29TGGFg2pziXa7f4xYit3SPrrdgJI
	/QR3X9HkEAMvkhSoQYguCP9fsRSXJ7Ir1Q8y5NCpbeexNBc9rZAGeFId15wZAvufOyxWpPa/AM3
	jNCz09G4ccqOW9gA8i5MjERbMNch573vuUUBzTvvSLv7WZXp2zWqwfBlxawGhomd/d7I=
X-Gm-Gg: AZFdTZelG33AngolLH9HiNhyraDxElLHY6xo0ZKXtpchxVSZS6ivv0jJENxeG+19soJ
	KfmfQIc+jBSS788t0pPssJ8OKo0FU/l0bbLLs2Kd3G4ZozLL+4O0NYgIrfFEVfP9xGOicZjVQYN
	VOI96kjVuQKjNzUGvytBkVM9UtaHRCjmd8rCGquvTgooebLc4xBLVCYwwL6Rv6+6ZFgIA19PBsu
	ctv2pRnuABBbTbJC9YOIqV0TY0nt7tUsFp3igO05YPgnLELm7TTW29nT/MaFnVERpJA4zV97MDm
	gGWW3H6qRLHhiU9bDqMu9k5aUkxvZSJ1HRyY/nz4tu3IuXikb3yZBWJNdEqo4iDg/U2ehxf89SF
	AfoYBxJdOqiDxbJolM8t84vKwCDaD14rQIZlYnJQo4usgEjTSaT7KxRJor5PQcTsvdHPRibtvXF
	r/4l1Y0axbIlOA09q1l+6EU07dap4ex4AL
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr33901409eec.22.1796048378054;
        Mon, 30 Nov 2026 06:19:38 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr33901376eec.22.1796048377523;
        Mon, 30 Nov 2026 06:19:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100235157eec.23.2026.11.30.06.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:37 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Mon, 30 Nov 2026 22:19:14 +0800
Message-ID: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX1TgDhq3Z1yYQ
 6E1mju3rjam6OD/Q90IRN4mhH5Kn8nD6BwtpELn9D30cSk92e1RSiMIhqeJ0uiAeGqr9tZFuBTH
 MQ8OIwGFwOrgnbCrYdcLz8N0VRGZSINHs28Tb4ObaW1ck4KdRHhpACA2SBFJNgsW52Zm1EP5w6W
 YECymx8k2ObVEpwqNN4kTfmg279JYAkAdNkjM76kGw/pt8GnGds67kOmQNNqU7LrXrL0Flrsczm
 HTMShKB5hE2ZCmv+Ho4DoouikyRYWKnqerwm7sXE6MHkiNvpM0GBTvTeB9vKmC0EC3kTXRsTgDY
 1JTk9U1UZVtC7+uiKNWy+Mzn/d43vkpABsEsNSfdyn23OhT7RADaM6pDLFnBzdfD7n4hxXYD9AC
 uZJ4EPE+aOofoFwfMG7/7nckpvK35GD3BzBeU3B35MVZXN2vbaZjjp8v4pBGpvz0/vUG9HSkE/0
 hXLI/FZ547cvyVbr+bg==
X-Proofpoint-ORIG-GUID: HlfvCrqYGINQgFQLqM-lpCFUr7FS9EeC
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d85fa cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fbWrLbZvLUc08MCw8dcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX1E5Px/N83h7L
 G9lPFof9POto55/HQ2u4nUVb4xioprwa7MlX8cttSms4EciyQuugpEljYDTE8LTH1JPSHeVhC4Y
 20laVrFrZ34dHtXuGjldFWJLykEbVIk=
X-Proofpoint-GUID: HlfvCrqYGINQgFQLqM-lpCFUr7FS9EeC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300056

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Dependencies:
- [PATCH 0/4] Fix the TraceNoC probe issue on QCOM platform
  https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3081 +++++++++++++++++
 2 files changed, 3082 insertions(+)

-- 
2.43.0

