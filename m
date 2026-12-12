Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057173;
	b=OKWG7DrioF+poNswn6hwWX7t1tagnjxOJciWo2HxEr0hrx9l6oiHBeEEroVPc6R/3NI0
	 Md2tkRBnPryVZ6b39fu+tZN5X1Om5jRyoEQck062rjG8HZYOl02v65OqrZwBdLOD1urGU
	 yXH1a2IivWMJNoM+dtww1mTeS2HonY9LsludMvlRrc/IAtoEqupKYIcqY0eVIvk+uZLAZ
	 9jIGHADo0LOxiz4V0J8OzHEdIiu3YMWVsYhyYaHR0G/85dNboA1KImddPtfCVH7gyvsc5
	 YYspkhR9WdBj2CyMSbp3FLhHipYeP0iZVr7zPrXO2IlzGbfTOOv33UGi/2Baa3B0chg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KcI+oTxwBdEVgAIhQNGkIDSMoqRCF7yx0tRPL/tox0Y=;
	b=2w0mw7VnI4GiYFwYVlvM4l6L+qYt762Eir6dqeP/xridn9c9VWs1JFqUjSBBVNq2d2LT
	 o4O7/cTVIEKIYEAJPcLuWC1494TlB89ebQwNkB+fTn04EnFApqKdggLjAmxC78MlIRZia
	 9Th2TObzkTBXuBf1G+uE8BeM557n5z1h2rHsAshVgrXu3265rB1PxJw41IFwIiz9OcFvi
	 obp2WRLAZ3zRyyiTziG/f1aShjUvQAEXJJrNdP7o4lZHBUu1pDizIFGf85JEP2EOYvLLl
	 i3ddDWEju3aUxGNjSeOzqk4jDMbV+enkOkILBpVvvBekpmKzvqs51KGpCrxSJ5g+aEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WzU1UYdM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4B5606A31A;
	Sat, 12 Dec 2026 06:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WzU1UYdM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58W1m2983256;
	Sat, 12 Dec 2026 06:32:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KcI+oTxwBdEVgAIhQNGkIDSMoqRCF7yx0tR
	PL/tox0Y=; b=WzU1UYdMeEWezgdIcQsBxiAbACDvOMpgwxm9YHRAEenoy23OkMb
	Jntx00HIeA4b8GiZwjcVZYX1t6zqoqaBcdeYFvU3XrgWVCjbshToEN5jvmATZAdv
	KT9spHquFyH7IlTcB686o8wl84ar3/U1JMH3qnKP6Ea01utEcX41y2LBShOGqbSs
	PQYIISCuw/KSKjMbSUozyYBoIZLor8EbPrWBNuAJEGwClzejstf8VBHM1rZWIa8F
	Qr8Sl/tDvHzXe4q1yw0n/XvLSaLTZDaI8gb2jO/Gvh4qECxK+Y6Bt56TIKVnCZQP
	boQhGPRZiyFqU+2tZdVupsY3yFIV25ZYECQ==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh85rs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:43 +0000 (GMT)
Received: from pps.filterd (nalasppmta05.qualcomm.com [127.0.0.1])
	by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC6Vkrc690507;
	Sat, 12 Dec 2026 06:32:42 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-subashab-lv.qualcomm.com [10.81.24.15])
	by NALASPPMTA05.qualcomm.com (PPS) with ESMTPS id 6BC6Wf0X691463
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:41 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 212624)
	id 9DCA4AC6; Fri, 11 Dec 2026 22:32:41 -0800 (PST)
From: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
To: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
        willemb@google.com,
        Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Subject: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling during format changes
Date: Fri, 11 Dec 2026 22:32:13 -0800
Message-Id: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX7MJBao81MYq4
 tgjMtC1Oi5eXya0O6XmHek8MW8Qt1Sba4+SnUmZFa5Qx08cbc5m6BpdwzQEw5aeFs6U4isq8ZRe
 9CVXm+0xvkcwyEkm7HpnFjvHIciXZbTsaFD3XXUnt3em2sNUTIQ4GwNzAlpMOwXPzBGhWlxTcTN
 Vaam1fTSXS8jGV7SobvKWH21w97ZleXJJ7KnUwuBnpQ8Tv3Q8HpuAz+AGNPwkXMoJ8kQAtEy8PX
 M5KhywUYuzVoqzRp7O6nxtsYsdhbnBsZo0JDZ2Mgc5hsGQ/1zENCtSAlCmUBSoNWVwpnc/Vrahw
 RhAOnxY7by0bCuLie8ERJx8/h4Lq0sutgR2Q7hjL6Gz6H0Xz/YvFAWlUMWEBGGMV/rEkHqVxTgD
 lSPV8I+4FdBZ3U63Y2A6ljM9Ldbz/oPFUhWSTax/UERGi9Mu5XdDAI7sVVR1bXOq7xCwYPktV+l
 qhbGsCm6PiSXlnLmJSg==
X-Proofpoint-GUID: doJFZUU43VMXGoMWdpTZwR6xOD3CMYWd
X-Proofpoint-ORIG-GUID: doJFZUU43VMXGoMWdpTZwR6xOD3CMYWd
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1cea8b cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=sI8cD-XPKVeWbmYhKXAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX5zyk6FN5wZm3
 xA/klFI32L80tfXGHE7mXM0QpxX/s4qu3UdZrUhwaa1+JnGJfuq/b8ykOmTGf4/1/Hup5tMKiEM
 d0Lig3iGLsGIyzyNbhmasBPebKpK1HI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120025

This patch series addresses the code review comments raised by Sashiko
as part of the rmnet coalescing series. Changes were tested on QEMU only
and not on real hardware.

rmnet derives the MTU of its devices from the real device MTU minus the
headroom needed by the egress data format. Several problems exist in how
this is handled when the data format is set or changed, which can leave
a rmnet device with an MTU larger than the real device can carry, fail
creation of the first device, or leave a failed request half applied.

Patch 1 accounts for the V5 egress checksum header in the headroom, so
devices using V5 checksum offload no longer get an MTU that is too
large.
Patch 2 applies IFLA_RMNET_FLAGS before sizing the first device in
rmnet newlink, so the MTU matches the data format which is actually
used.
Patch 3 fixes the unsigned underflow when the real device MTU is below
the headroom and clamps the computed MTU to RMNET_MAX_PACKET_SIZE so
that a jumbo real device no longer makes the creation of the first
device fail.
Patch 4 computes the new data format locally and publishes the format
and any mux id change only after the MTUs have been updated, so the
data path never sees a format whose headers do not fit the MTUs. rmnet
newlink now also resizes existing devices and the real error is returned
instead of -1.
Patch 5 resizes endpoints with dev_set_mtu() so that MTU notifiers and
link notifications run and restore the MTUs of the endpoints already
resized when a later one fails. Notifiers can veto the shrink so the
request can fail and the restore is best effort.

v7: Rebased and uploaded on net-next as mentioned by Willem de Bruijn as
these patches are non-crash MTU fixes.
v6: https://lore.kernel.org/all/20261203000152.2083717-1-subash.a.kasiviswanathan@oss.qualcomm.com/
v5: https://lore.kernel.org/all/20261117060737.2764327-1-subash.a.kasiviswanathan@oss.qualcomm.com/
v4: https://lore.kernel.org/all/20261108075727.2031331-1-subash.a.kasiviswanathan@oss.qualcomm.com/
v3: https://lore.kernel.org/all/20261009084351.317632-2-subash.a.kasiviswanathan@oss.qualcomm.com/
v2: https://lore.kernel.org/all/20261008005543.2630828-2-subash.a.kasiviswanathan@oss.qualcomm.com/

Assisted-by: LLM

Subash Abhinov Kasiviswanathan (5):
  net: qualcomm: rmnet: Account for V5 checksum header in headroom
  net: qualcomm: rmnet: Size the first device from the requested data
    format
  net: qualcomm: rmnet: Fix MTU underflow and clamp to the maximum
    packet size
  net: qualcomm: rmnet: Publish data format and mux_id only after the
    MTU update
  net: qualcomm: rmnet: Resize endpoints with dev_set_mtu() and restore
    on failure

 .../ethernet/qualcomm/rmnet/rmnet_config.c    |  77 ++++++++-----
 .../ethernet/qualcomm/rmnet/rmnet_config.h    |   1 +
 .../net/ethernet/qualcomm/rmnet/rmnet_vnd.c   | 108 +++++++++++++-----
 .../net/ethernet/qualcomm/rmnet/rmnet_vnd.h   |   4 +-
 4 files changed, 132 insertions(+), 58 deletions(-)

-- 
2.34.1

