Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871857;
	b=OvAk8kJqmJnpNuWcMZZeMKsZT70HeEdoSzR+lERaYTjCBO/VqZufiZgUETopkk7fovd4
	 36gjY5UpvbHAIlffrs1URO3mMw0oH5exe7syVGWf90W0onn9MC3dCp3VphsSun0N9oop3
	 H+lG4LyviS1yFupgdedzan5TqeyciqGriPNV7LTw66A53Ao00HleXrRmyMTGurKI8xlz9
	 cZvmbVa0s6D60mVoa/L+seazIrkJT+/nf5DFMnRuN+jxJja/tX23SWPkztoNy7FjGfs/O
	 cetzKKwH2fJ3jStm3aw7perHn/KDCq/x/Y8VqpSqgS/L0e33V9PcI9Uq2UI+cMDrRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871857;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
	b=g07NFIpBPRbBScL8FwjLxiX9Bn9olnSMPI2qp+jorqNMnsC0ri7hphpsh0I8S66MAgJ7
	 UD3Ez/byGI9Zmo/V/MBIYO2I465fhFymehMeLBEiUDjevtKJP/KsgQKZbkfR9qQUNt6nG
	 GZ3YfHTDyJP1LZ8BxmFNjxaJyL2z5wRmDsTP9k+fbtOBzgwO4bvTEM4V06Y/8R1ExCdPw
	 yCKrPYqrMyZS7cW2bgI7+xBphCAUrUrSUmBONCi9QEVw+BQS9syZ+2kdXZbwYh3BwvH4t
	 zgS2mpAgP/SpSDDFJA8vqpHQ5AV93s/T5jCgDi2zKukY/MkfeeNyjNqf+H/IBKa4iSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ygac4Inh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C5vkThAW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC1A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ygac4Inh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C5vkThAW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LdNdE715016
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUK
	FYC/5rXs=; b=Ygac4Inhu3CSw9T/5l8IJ0tD4Iz5tK7eZlMEjIyVFzFMByCUZWQ
	u5s4HXqGDy9po/Y9a3pbu1kNU3soUP4EqLBUzoJtapCaZ0OFnKi1CGKOMWxG2tdl
	psy9R4XvF6g3ybSofCpHW9mem9r8CiuF1m9LtOMrzg2qMtP6Q+Pq2XO0WF4xlkuS
	l7x53G/lD1IVEwQcpXfMFY3u+mIEMWVTN5kFRHthc23D5ySIs/Th0uFv35QpeDcd
	zCRFJBYD80ec/230J/3n7+PtcTBxpRv8fKMQg4tCCd3VL+QPzhzt5lY3yFYTPmch
	1SOJWrKyNiCLWOvIJH0RORJmh8uMr9tHOwQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591bnw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38751f8cc15so2901697eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871855; x=1797476655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
        b=C5vkThAWZNz6IUf38dcwOkr29DzjShCFqfXNDp9zTPjyJgDyKYvcKYVY9K06jVmd5j
         JB8EDIFqfpl9AopGRHilcNhXsAVYlKaLAsEIAhMwx/TCNtgcoSGePRDIAgf2vSlBBdu9
         2xwk8sqguC785yCHrCeV1Jau38rvC/Mz64oRKrPyRW6opRUb0HY6K7VkV9XjDTa85QC6
         gD2c9PcO5gOkRa1uKMRAeezQ0Fe8Kh8/aracyN9Rsy8fJzqpRwhfgWYe1LfRw0i3K6Bm
         /9Ggk8rpW9ErH5qN8lJkG7OD7fVnU2BMcxukBZQLfk9oPb5FUGmudwldcvL4FrFqhFZ9
         qnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871855; x=1797476655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
        b=RZuxozrbHjerJ6fBNAPeRU4zaPPsu49uCgd+XsQdjIgyqjzLukUB8x9ZHM5Esti0H/
         ftUtlaTQyCyYDuHy+smkTeygsxL3+96ZPprbT3e0TKw+RyfVsJtDeyOcuzS5iirj3Bue
         ASucROdbiqyMoupIAuWVZOc3JGMA+EVYQMeNow0ykDFyDJrcTV9cm6sn/q3PN4mQgsPw
         KLMWATUwV8ZdZMRUxnYrmNKh4lxBa7RHbEuHXW35uqrb0vZbIXg0hAiyV8smDAifBcgP
         YnNpkpYEAs8EnTbNHdjIjzpELXJySNpkDi/AWJzE7CO3dk2/H4sv4NyN/dK/zMvqxH4Z
         rJ0Q==
X-Forwarded-Encrypted: i=1; AL+hErFV+ktetfWMtEqUArJc6enpsCHIpwJwcbteKjk6RSDDmUt+GQwYhCQCX4wNbQy8r/wwuBuDMiorbXcZSyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQxzVLf+yW/DwTwuXsM4Z0dOqcDYGnymHgp/fA0hzSjna7nUa9
	fh6GihIbYvABaqwnlqTCUlFSol3ejrfkNPBF34xx++aWjHaSbu16ko7FoR8vWOb3GsyDv9PPSWQ
	rQDzm5BxEyYbI3XnhIsgcX2wfMwajANlglkbH4KqvkGGydonk+TOM2fuxOpuJ7EFTTDk=
X-Gm-Gg: AZFdTZfY9W+UIfvHkP36z/rldMOQcqjs36dZFv/+hKV3F1uPP/Mar97O2OAV2E3VgJ+
	KbY1r0LAZMRPgeq3+f9uRwXA14xOtBEHd/9XO0isfacbOEVjhhgVxR9soa3020JjmfBRIeR1tfF
	wuWL14fR9u5NwKblU9iEEjqXwzm8hPLgdipmsSSXfj20zb4Rfty0T56LlcF1oqno/0YqGlz51Sc
	FTzTLdIxuVpaO4JXTbvFZVRgrthxa7bYMIZxXf9DCHhU+opytHuvNt/z/vRKckKaBIoUQed/whA
	ESQ0M/rANQd+0U0G/9xXdBagJTyp5zY1LoKiAn6i9DlFx0n91UCeb6dOQR2mGZXMgysueWgjHZF
	47C0ZYcG1aRNPeZtzkCVlyEdHfN+/36qa8m9puQ5AmzvNaZERbiZLiZhZuVx+CXuOC3JH+iVtR4
	Dw3CqyHK2mzjj8wN7xMDgcCAjsW5He+0fy
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr4042389eec.0.1796871855434;
        Wed, 09 Dec 2026 19:04:15 -0800 (PST)
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr4042373eec.0.1796871854930;
        Wed, 09 Dec 2026 19:04:14 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:14 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/2] soc: qcom: socinfo: Fix SA8797P and add IQ10800MD SoC IDs
Date: Thu, 10 Dec 2026 11:03:56 +0800
Message-ID: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: eLi7GQIihkoJj5gBNNHwwoNg6yJjegEq
X-Proofpoint-ORIG-GUID: eLi7GQIihkoJj5gBNNHwwoNg6yJjegEq
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1a16b0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hsUIZ0zCI9tBNbYca6oA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX+CA6GVaq17V8
 wXzv9pRan/W4rp8jlgfZlpacw7Jc9rxmFwfS7aeu0RFC9PXZk2c9VDPOJGhYxyBVFGBS/BoboqC
 Yf9aKVQho2F1HHjXCisntuzkNuf1R6E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfXxYCae9BBzIK7
 tq+8MTvhS8nifgsU8VGk6Igg9KJXXOXxaCcjyRa+Hl2tfYujFCq6qZZcge0vIXT5oWklD723fQR
 F5WWpao+290M2je5amkxY0LXvv1zlBwUfGcxUV9H9OwbbXnKA7Xi6p2byo4U5WWDYBiKV2PhzeK
 R5Ebed8DMSY8wJKgPs7f6vW/kD3JkqyT9nJQUWH3r8yS058hdzkkgHlJQZuqi/YV/KIhSJ135Q7
 xqKzgetdF8JjkwhxvEOxW348kXob1YpEL6Nwef5dkQ8o05DEiENykQ5BWXU0PxqUB0vq9sOrJRC
 fWq1hw0zdvgD9j4/S27PWx52gJir13RHVoCtYfi4VahpvfImy3T0m2wxOtlcpO9m0QoQQuLlGDI
 6Q0BySlTsPDwckdbBp0TywUJsmU0vR4vYo6k1zUMSajQbmFCDI5IHtpRXvfALhAm/bvQnXjHPKY
 lvxFvpddrjCYatEK+2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100011

The Qualcomm Nord (NordAU) SoC ships in several SKUs, each reporting
its own SoC ID through SMEM:

  - SA8797P    648  default chip info variant of the family
  - QAM8x97P   690  Snapdragon Ride modules (QAM8797P/QAM8397P)
  - IQ10800MD  798  Dragonwing Robotics module, e.g. on IQ10 RRD

SoC ID 690 was added as SA8797P, but that ID actually belongs to the
QAM8797P/QAM8397P modules, while SA8797P is 648. As a result, boards
with these modules report a misleading "SA8797P" as machine in
/sys/devices/soc0.

Patch 1 corrects QCOM_ID_SA8797P to 648 and adds QCOM_ID_QAM8797P for
690. As 690 is shared by QAM8797P and QAM8397P, socinfo names it
"QAM8x97P" to cover both.

Patch 2 adds SoC ID for IQ10800MD.

Changes in v2:
- Rebase on next-20261207 where Krzysztof's cleanup [1] landed
- Merge the IQ10800MD commit message into a single paragraph (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20261114133304.989635-1-shengchao.guo@oss.qualcomm.com

[1] https://lore.kernel.org/r/20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com

Shawn Guo (2):
  soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
  soc: qcom: socinfo: Add SoC ID for IQ10800MD

 drivers/soc/qcom/socinfo.c       | 4 +++-
 include/linux/soc/qcom/socinfo.h | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

-- 
2.43.0

