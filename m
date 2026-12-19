Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653808;
	b=iQAZtPGBMdDHhQ2v6qq5uePHh05hO1rCxdb0BTY/FL3dq21IP4J1cEFrHU5VvlBFQc6Y
	 N7jVeFgRVDwbH0t74iubjQ2vGe+vMfDLGZb7pSFTnm83H6yHiliLoncNcJZ3OA0mWpcS0
	 GF1dMoKeCocIYMwKQqrPGJejSKh9QsYAlgLb1pmy7IjwWZCG5RczUJjoKT2R1lEeDWITj
	 wfGLh+5eFH1mn28ZSvAjhgHyCj0lKQSzbx8lzZaWAAZ19La2vq6ZjrTupKi3p/TiMW9/X
	 eNuEkLem+844ZhULOMvQNX+ybylSbjIoZtfr5Ijf0Fqfqkg5hvFXuHEdl2g34pvpt5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
	b=4Heoh/hZnTYXiwJixLqczOHF1Wzth2Qf5sv7jJJ7mqGhAjTlqspbOW8VtKduRg8GNEti
	 dGhz/gL6oD6lQ+PlzKxlICpK1L9FxshPkQlMicvwybCKoBmDMNTnNpdUNxefagUPZ64G4
	 81DlSrnUWh09t8S8vhRFLYfPUZ/akpYnS9vYGT6Pv3MHhu+PXPXLSp7TGHST2A1ty3IuX
	 8rL+IzRZ3samW065kwr74G7ed2/Dk94G9f8+V5oaHRzv9AzWNUlnOXSSd5+fx24Ej5P6D
	 exUCjHM21DSjEWizcXh/NnmKWU3E8gTwYqG+AtUWXlWLMSDRyLS5tMnWYkJi4pZX5yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1F6606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1F6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ4BhrC2387758
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bTVH9+VxbJRgbXw1UWMQ4d
	6jXRFq+ciTxcvZdrCAzfk=; b=PsOcLYErttaci82yWg66pYWj3NPxNKDC49UiLH
	LU3YyAw6+wxh6mApDCiwQs1iWV22AqXZXx5MIxf7vNXPdu5smth4dcwIeqPU1oEZ
	geFf+tRCAZz/Rb6dn9OLe2OFp6fzUeX1XJmczooY7DFZu160cMEsLgv6iqB4Pc1g
	OwRrZc+AuZkYDEuP6gJcZu40aNb75fmB+qUd8kbG15cUKPk9MwAxx40OQh8shkKO
	dNOYAjYGkYMJTzIn7/J/7wIACbuDm/DrqD16yPKsK5rOMjlqGriQQSNQw/LbJAH9
	5zmi84datS0JU3A4u5s98kiQoKuLrsyzgCNL4cGkLLDnvEng==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf80a9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso912091eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653806; x=1798258606; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=RKx76BqxM3nRJ9rWBKZl8cCR2XDTkELeoTC8OVS/J49G9agCzfnQvZ1fYJPgIyzCqn
         P+S9AE+emP4VcypsPXWs6qZzfBD2EsaAm+3cBt93pmNWH+GykMr6bh8cWjM9wWRLRSwT
         +sNjU39W40J1wa/QXr7utUi9i4/xNLcZQaqhJVHwEek0x61KGz3Lc/cwG7//6afTeUNA
         wM11ttavVyQSw0ZEFzJ/qbSM3H0s8tFW1344cxn8/QcTgugVBw9+Ij9hlbjk3pASrrfD
         5mvHh+2ttg/73wDe1wnlkLRIveLsq3ucnH5c0DDhTwsUZkxnJArIJSWiCJzoXtdudefg
         g6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653806; x=1798258606;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=nLxw7n4XjyfzLmpS6ZEZSH5nhMoEWtt6jyNxo5vk/FObAxwNu+aRkhkOwdwoW2qHl7
         aVTHOcDm0euMUYDYoMatH1lNE4oD6SXR4CQ8n3kH7jgmkdHdnNYsHdqZx2OkUX7USrM7
         H1UC6fBZKXXgCob1vflOJ+NpNcimz4b1NmPdZcag/XdacVxsr+zq+xFG5yebm+jDq3gn
         AgcKCaVjaBoW3T+7MzKLO7Igdsw5GXv4k0KRYwP8u8PEf/kyNe4P2ae0+X0YOcvaiFZ4
         MR4f30B/m4i42wai+L/FvyOxPrPEeoosWYpA5b1/Y4AcyP2f+r74dAxSIv4C6PbF+n8G
         6Yqw==
X-Gm-Message-State: AB4q+uG/2YosmXYP63k1MyxdwE/Oz+I5MS60mAsdl2UaXvPFmwnNVZ9g
	BQop1+TLcr9ogz0wMEXfAGFfasY4zJqi999+cnCcayMaDczHmglBj3u6csE75QfpsmlB0jnjNIY
	Wm/mhGipyo8LmVN+yPJGnny3Zbxgou39uG+tp8NHM6eTUA2R0oaqKxO1iO8HwL1p7l4M=
X-Gm-Gg: AZFdTZdOlljDgehyUbJDobjPqE6NXva0lJr3Me+iXNVSOPm+5Q2mjZeiIawxnG9Pczl
	gWPEj3cmpRrPVBuxkOTP9+IIMMzeFlDzw+MXE9wRxdMTsUAB1wOlcRel4BWtktPrq+RaqQOpGvq
	2SUIZ2yuJvkD7dBH++G/nYsXkItmnf6J4dgUZNFI54GoXTlJUNqkasQLzzQt9phpSAFwAozVQ0f
	FbcMlkQ4UTNePE4j+H8So98hc+Imw+qHx5Ph34c44ZoDRZH/3O7gQ+c+JecypQLWLl2HpDTkTIA
	tRQWrkP/e6XLFh3A2w+CUIGbthXYPFqWqlyz+TvDvOtkWxZfBbvFADf+z1nLTXesbonl0e6Cps5
	smwRIMMNumkOT4ETTiqEA6cglumGryNQMjMdjJ5eDjezR6pb39OiRpalPMQGwcuzFSFFzOcKx5r
	pXbg0Js9qRJcg/vqG1OV38qwowPolbmyStwXxEVtsxcVgeyzClexKpYnraWjYtt//XKncFV2Kfi
	Y+uHOBftuCpP2YDjA==
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578979eec.16.1797653805831;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578912eec.16.1797653805181;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:44 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Sat, 19 Dec 2026 09:46:32 +0530
Message-Id: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAFJmsC/22PQQ6CMBBFr0K6tqZTaQVW3sO4oGXQSZRCiw2Ge
 HdLTVy5meRP5r38WVlATxhYU6zMY6RAbkjhsCuYvbXDFTl1KTMppAYBB07W8lJB3ZtKa111LF2
 OHntasuV8SflGYXb+laURtm3mhYIy8zROSoLgEbjgRomj6HqDpRYnF8J+erZ36x6PfRps00X5U
 /wqRJlQqLWRUKNUFv6g7281j9Mz/TV/+zHTBuTbEc1NMeAy8yyWUCXi/QFJOwVpEQEAAA==
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: MCDtfCg6kOEaZ9dt3h7j1wIZvfZf66hm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX9i3EBvEbwEMn
 2RihFuq5FOlp93Zn5LQaGGh0r/nb6Cfazu2XI+GmKhsvW8LASmFA0zSE5OWqnPrTHSPCig47Z9j
 qWdPmutDhtR9PfJnKoPCT6QPlegsQm0=
X-Proofpoint-GUID: MCDtfCg6kOEaZ9dt3h7j1wIZvfZf66hm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXwqLM+o4rhy+G
 LoqHbkaf/lMXGEMS3/84VLhsh3PgSw/yZ5ZzCFjStANwZOWoyQGxyJVF6L5+5EG5l8fuLTVHn+f
 H9Pyskf9+QAjVEp/rGjyrZIJ/DF9+jtiLf2cTp8/B3Tvwjxus5RZfREA395RoW6DXe+I8XAjgjW
 oy3bvF/IZBQhyae/7gz9hivNgKR7ETBTkihGlz8/bzlfjz0FnF4lcqp3k68QXMjrBlVNLymom85
 ij3Ulet2Eqnr8jwoKTqfITUAf6Hg1okrKSIZMEDpcARA3h3lAD7powr4gkAZ/L4ZN49zi5gi2jo
 bAG7mt/bSkZGU3Rjnx1M6ohW7oZLVHVnflX7Z1ffNd3e+h29i0RWmt72oxhFclmd/nZCe9RMCtm
 MhTWOwp5qUcs/ZvKJAGkgZ57HRAB/pYYc0/OZd0fPaySb43uTWQdvUZlfjSEN6qInctTIWwo5XM
 hrz1hZRQUr6tJxCPBbg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b26052f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

