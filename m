Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859201;
	b=5ICY27/WCnKFTvTXED41sc5mRQ178VIGVSbD/GsA4WIOZ1Hl4NTSG1AOc2+V6/qdOHjD
	 Iivly0Ntou9VAN9qIeiWZDFQGIiNKZlVv5gx7DAF+MD30GqFfpJ4d+1Q9EyrBauFPRz0t
	 G67EHP4lOCJGTj09C7K899lz/DYIB+wpYe5YAGZ4K1g7ogHYbyfLNwR7xxJrjbu4E7nR5
	 Box8Gnb0Qntng4Lprtl1WBXBnJzV0GCiZMSjlckAVB1U7PhAcQGCsVxmffXlwQl1c71Db
	 LqF1KDwZqbNNKWAi8XvtaLdHOMxGMwnNfVCRCnAI7S6Kf5HRkfPFseA50g2qFwBKGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
	b=FMkMi5GBVD9iYNCidV+jOoVJE+Wrjk0U6qPDG8/dFTqewS0wcZlgdekpjduIVnRuESsL
	 U+0dI7DPCAjHrXw5c03BNUP8NO//yidWZz82TT6rRlhgrofYVmIKT18DM8tWVbvhj4i/m
	 268inIw0Nqs4Pvy0hrT3PSB2zrJqU5wZvGg4MY7bBmtNkuTsZVUw8c+RoP8YCUdgZwJ2d
	 Nxb+a0iQzEkUsS8yHtSk8GpXFHzuo5Vmcl7QwRkffYFvT9LjiuJ9URtQrvd16iIrgpq3o
	 bX0HM1J28rmWd0/vB3jh8IaJPKojpHORCJnlEoij6PH0EkhUdi3x/9wco35PzIezkmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxPm0adR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzTufR0y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB3D60A2612
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB3D60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxPm0adR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzTufR0y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUsrd344893
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=; b=dxPm0adRnpBA0SrU
	mg7EzzDsycwsMExEGzh1XvNGXzuFwMyMpOcbKLbdLkUx0Rz5KPDlxtwHRrLOO6gI
	g6j6a7cz+NMHblN1gvIi/oai/F+P2CLmsF77zFqKuEjWeNIkI4CkZ5CriHfcZeqr
	o70arrUJDRAUtRSrNIuNkutkstEtQVBxBPuueGTy+3KfPDYvOwI10Va6nOkV6K83
	8oZMjtlFrj+yUWtfHnTg3djsxMHF35yUNre9wS/TtCWTJ7+VANe1c6+Trqs2bfVj
	597O1jPUHGKb3oFKTdtchCtEUH+0FCgdCHTk7zmaFHiz9r9zLxtdvL0J2GJpk3OQ
	HFYcqA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0f1q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so3163328a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859198; x=1798463998; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=WzTufR0yv686ugaduHGl/R8NQNyUQ4Hlh8iOoWFq7KtZWWJyC6J0t+njOkT3T5kIYD
         NmEoyqSS5UYd4eNh7HaA35dVh3JyyyarYATM4jmRRsrtLfSSHqm1k3P8bHQ8LGg6XbuA
         XK3sT2LQ/dGeszqhtxaU/DcS1evYS1wssmQZljOMnD7zgLBnHAD+5Dqq5VD8jgC03hOL
         FsBedNklRQosXNdczcaagN1AFWaKiSX0SiJp1ur4azF/jJtpj06xu3wyyEDZ6wu/2Ah6
         K18jmUhlnC5251dehP7TUWLNQS/BEL37s9YJxaOQFV4l4jSdGqoxmTrgzso71Xw32qi7
         e7Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859198; x=1798463998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=l38x02Iq82fQHn8Zbz2XeP6reMnX3M0B8RtsqLlslsUq2ehYPp0FE2yiHZ0ZJwB18D
         8dipzsLHkTI8edX/EvjHAJmefutWRJEN3YHEfjBwZ6GIIHRvIk6BYA419ShMJtOjrwxx
         s3urBkN6t9MJmoyG7kzPcwu5QiNY55GUL79trvkco0T/zgJB/4GIfDTjgC9gmFXQaIBm
         rFICXFH3EGF/lGuCoG4gUyWpXo3+y/AB10gSpJncKeP9vg3cEN/T3kiZK7fgbvSm2RX5
         g7VxNlRcJT1TY2uMpFy7DBvjoydSGsrxKm8HSsRV2q+APczSv5WtKa22frcWJJGhGFEF
         xmOA==
X-Forwarded-Encrypted: i=1; AL+hErGryDUb2AotmuUrYGdASOptWcPbIRP4Zp/hl80XsnO2RjzoT7O4hRjhu7bXONVXJ9XISYLMIipJSeMnjSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6sZuM0XSaytGfPv35XXOdVHLnG8G/mQh4zBlsuQnV2KP4c92D
	oKv0Y61qAjxHJBuqoeNgHfD3YC/lZCzW/Nbd2ChlRfnJkLh6k1ht9+aCqbyxo8hratQzNtrQoMG
	fNM1TOdOUrtbnTUwm6wRTi/C9cJHiQZqRn5OXm7N7nKEvuI7a7ntIdhwHj3E78TEmAw5ZbJkJzz
	o=
X-Gm-Gg: AZFdTZepyud/xB8AlEPbwJ3OVZeFxkEu/01o5eswYTn7ObEfzIKCKqIDQUyanN65Jjj
	QFDDJE424blrRUB4iwgTUskFb55Fnm/M+ooVXrECwkUQ5PBUhJvsZu+ybb2t5F8H9i7fXvJT0NT
	xxvQ07g2r412CZV/6nJ6yQ6Cw2YPAoArhVnJYcKy0Csbgyi6Yk6HI8MQW4ljaO0E9sf5uKCupLd
	XK8DiToi69vDunnTKvWiUBS/9N5WUU5EiVxchB5yVIP6i182az5t36NkTD+8UqqHlqnKwAjhNuM
	r7QPuFMu6d/gzgGhSPuVuVSAR7vDT/voSf1ojjQY6VUckTHgWdj6PkILyZ3pXbaq7c+2pFAKAog
	2F4xiGaAtESxL1GDVE1pvUyLNPHXGqKnhoCIXg0B9nPqAe1+txEk1jzng8lMtpymh7z+cSezYqu
	jacdUReEG7GKIyeIOX0SFD
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974589a91.13.1797859198427;
        Mon, 21 Dec 2026 05:19:58 -0800 (PST)
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974564a91.13.1797859197963;
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:31 +0530
Subject: [PATCH v8 3/3] MAINTAINERS: Add maintainer for Qualcomm's I3C
 controller driver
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
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-3-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=1160;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=HI8C5XfkRlKeQAqMnrZVxsKQPmAwF+zm7gTnExYrX64=;
 b=h5+dN30RkFmk1kYycjl8miAy0FZfBPvsJxuAWxbUEGMyx1nkuxcgtp9IIONxSOLP6jU8g6wII
 I0Hd8TaplW6DYvKS+8eMdGQUkp8gGHXh4K0wm3yL91Z/+t5cjEt1Woo
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1UpDjTKxrgBO
 CMRSy90x8+wCL9B5GERHz/3G2zCimWW26DQqNrToAIrWlEb8M38qRzO4d3l7E3dQ5e756ONIlRS
 nQzhBBoUvcpCdpouKml5noVr2Gw0jFt+KrFEI1zqUeRP2ml6FhIhpdEfB8qblqrH8qV1i5yuxr+
 zXOto1Z7qmyoll85yrgHypn2YZaBkqYQKWOftgqVNyKLrwcbmNpBxOhgzuGPpXG8gmCbBGU77a6
 gHYzqWdF+IMGJnO4o4EAft37wDiBWYrebe1l0QETsix7I4HTU3RFhxN0no12md5GCO8Fe/+QuUY
 EO0s4aGL3YNvp16xHQXd+ZRow/c0VvI4NqHvxfmA7gwLbxoJiZ1VG2BvSs1oSI7s3faNqsyhp7Y
 kJHtnvfFo9WL/kfXx9GsCZpwFnkV/1QG395X3rWMyhh9lj2BsrTkhvyDQl90dEXZtNK0IsKtpFo
 proTfSAPxIfykSn0+5w==
X-Proofpoint-ORIG-GUID: dWaG0UQWcuRdRnQ8y3QyfUEp7QuJtlwP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXxfKLvRrMW1bM
 Ji3nVQDZsgZTirL2usnVs4PQ+I35EradEHGNLh5pH974byGu0kP3Xzw5Y5RpX4sxirGJ5rj7IXe
 vhs+1H9SsJBo8z/4M3Ev3B+eFVYsk5Q=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b29277f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8 a=LDBv8-xUAAAA:8
 a=yC-0_ovQAAAA:8 a=tiOelxa7q5ZmzYUgxBwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=1CNFftbPRP8L7MoqJWF3:22 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-GUID: dWaG0UQWcuRdRnQ8y3QyfUEp7QuJtlwP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add a new entry for the I3C QCOM GENI driver to the MAINTAINERS file.
This entry includes the maintainer's name and contact information,
ensuring proper maintainership and communication for the new driver.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..34f072e03182 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12904,6 +12904,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/i3c/cdns,i3c-master.yaml
 F:	drivers/i3c/master/i3c-master-cdns.c
 
+I3C DRIVER FOR QUALCOMM GENI CONTROLLER IP
+M:	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+L:	linux-i3c@lists.infradead.org (moderated for non-subscribers)
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
+F:	drivers/i3c/master/i3c-qcom-geni.c
+
 I3C DRIVER FOR RENESAS
 M:	Wolfram Sang <wsa+renesas@sang-engineering.com>
 M:	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

-- 
2.34.1

