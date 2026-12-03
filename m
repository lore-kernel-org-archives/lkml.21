Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276497;
	b=Rvj/61QLmvfwjB1LrXWzrQ9yWJcH1eDLhFM0zrNJnBVUSGCN8wOWS+e5HrZShlVX0+NM
	 kJORd2Miw6Ov6aoGTPciMmlIMmi5LUPZL2z5394IhLxmoUkbVDfDyzkZU2VViQGIqFIvt
	 eb94mdkHhzS5/4flh0NH+s5UC9Va6cZqsquF8RPMKDlv60Dg9ArwoGkiN+GyKs2ZPXkak
	 gtE2H3r0LA4g6i+tyeUUfvaWYyP03VpOAJNMQPCfFwhSeeOK1U51izaFdJS2wjatGycVL
	 XQ+wI2CX/UsF2xutgdGzoBETt3AL45nkICusl32uMwhtL+hpAPffAQ446XesBHu9FVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
	b=LaTapwLuVCh2rIkeSMEVXo3smuQtJwlv8dJe/3/7ex2ke8QRS5Fpsr7PTBrx0obpqRuv
	 AFZJJDfWPWiTPeXREOwChrJJ6Tu0NOHxxVTZhJzyEZWe/KBjAuRHOVxKzSqCxHAKH+AVv
	 UD10grHWfwCui1Y7JPmlrbCNxU0zKT/970/cxF1B7+QoGTAIJuN1ihuI2ChODQgSdmsQA
	 GS8SIttb9aeI6U09JtzdW18E5wnIZuaTGFjoKwJo+edAmeAeR+UlgeaPPa1b1eKw/itlK
	 hDw/gncp5+TCxxpupP44FEi0+m8VexhBoPpWUg3AQDvB8RArVS9TKudPOmSDhsv1Z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWoxeLx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d8Rp2QZ8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E240606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E240606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWoxeLx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d8Rp2QZ8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336Bq62090265
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 05:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g7V6H/YLX4gCsvC4A+qzLk
	PkgSQTCDkOyUVTi+68JXw=; b=UWoxeLx3r6vLiak3f50jH5zBaz5W5AY2fBfg3F
	pwD2rs+/8RHV4FhUbdfVHA/PKDAnDWXr8tCQbQlOWHUKnZ8bdoZUJxFSCtw9Dbm6
	G2XhvVoDFi9CjvkDQtIhtyyLpPgTEbrjIG9GD9r2S2Tp/LGGjS9+BsaL2O0dikb1
	fnB22JPD14ETDyrZ2gHo67PZZto/KkXz76p7hVjLn7YTlVL+QkTfR7uOvO/gZUOc
	A/xVmEKPTgBWu+Ex7em6FBcrER+p0sS2+GyS8sza1P/EhoUm8mipox5xEEIbXII/
	nnK3wVLu9DPhOIXES6BC3nSwApQRALkrKjQxIxMUcfvijWNQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a44u4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:41:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso528551a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796276495; x=1796881295; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
        b=d8Rp2QZ8rEw3u1bPxFOPp7H685aJRWoCKx4kqm9NF8acAonDeuBditiQnlYNPM9MXB
         PRSH0nx4f/dWIiDdBIJzYSlmj8jrj2rqIOHx2lcEWrfp51skQfSusYMbUndNXCT2hfCt
         GCvPVfNefQsQQHIlK/brZNpmcDbvCxLANWIFF1fCi3NjxsJrFSnwAKkGpsNOhLb/aNUt
         qI2pNtN8VIwQwApfnFTWZxq7TZt9e91x/sK0KFSZCdMTNtXwNktGSf9dRE2gyEwE8EmD
         lnYg3Feo/v5aaYS/HHVMTrLZeJCTcFIwP5kNLVJOUOCBKLBPcFXJgnNnzDMZEud4+w3m
         UgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276495; x=1796881295;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
        b=vU2S7/rjju02uh3xUzh2PSkFwSvJSYCZsRZTZzyiDnTKOskgxX5S6hclh8Ici+xHIS
         Zp4kBISrNAXsAKR/YF9Lr7jc7SIaB4zl46Z7y/ShO8Wf/mlO5zjlKk7bMwBBhiKrh3Z6
         ve77XvcNAeCr3DEQO6CtN9OC3fLiI+EiAlQ0e23IMHuO6BSt9cZN/H4Rb+O5xwiidPyL
         34IajvQkEtzO+vIx9JfvVxbR48nd4Q71EVb0M2nU72jMFeUo34WEniI5AA3aBUUPKjZp
         UPwbCmFC11bLy4qsG75lElf/KDHvhZVwR+86YXyaXJsSBqdH9T5PWLKJ0aDmFj7qol9F
         RgHQ==
X-Forwarded-Encrypted: i=1; AL+hErEmRIc1wPbe4rYmQJ9h4gzWpc6fga8nTD+TOrtpmdPB7QebCeE1J1DLwK5M/pRxTHg6OBeRGACFBA3lk3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ddE/AdpiioNLsA0qoUuDeDdOQIRVtc8n3eH7+CabqXnlR2l9z
	GV00c6uWLVgR/5NlsrqBQoxLRz1SoZMMpsl4WW8ba4Vh81Pv/5XuA15fnyHtiEWT/I1o5Yej/+E
	Bf/TN7tJSKqPPuDcwi+0czEBVq1R/5sqB3IQp/YtCUwu8gZmkmGhNROuL1PIMZLZLi8c=
X-Gm-Gg: AZFdTZdqU2fvONqR4vEJer5KednmPZi4LIpK/Mn7ZT3w/Hpe8lQHIulRSqPqj9Uam/w
	L2kvj2u34Us9QPKsGbiwOqOcdQ8LpYOEFeECGdn2bifjmxs/U6KyFgb5YYYRSzxQtHKEzfqwGMj
	vXXPt65UDe6ecI4uBJpGfBKcy1pCY6a0thHs0TgUl62XFnk5dC1zMRjsKg+Qx1oqbP02zB5SXou
	2oyuiuJlvRpsJh+xJwRkwvkb64dLXDRVdN40OHx0C79sWMtknBhnRP35SbAF9OxwnQgTyGdGL3S
	t0xga9bW0FeVtCwDhzuzfP0+zSlz7wRDJ6RN+9wXgKJCRmvkgv/EuMjPujUAxuxWP+y7DykB42p
	4Euy8fP5jfkITwSl6WDgVdTshm+/5fJ3F8DUVAKcuXnPmYp09bCbFsKO2nkuu8S5RWH7v+AiPYu
	IKPcB4oQ==
X-Received: by 2002:a17:90b:5685:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b5cb65b942mr725484a91.16.1796276494961;
        Wed, 02 Dec 2026 21:41:34 -0800 (PST)
X-Received: by 2002:a17:90b:5685:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b5cb65b942mr725468a91.16.1796276494425;
        Wed, 02 Dec 2026 21:41:34 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:41:34 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: fix session setup and teardown ordering
 in probe
Date: Thu, 03 Dec 2026 11:11:28 +0530
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAgBEWsC/y2PwZKDIBBEf4XivAiii+KvbOWAMBhqI7gDpqxK5
 d9D4h67Z/pNz4NmwACZTuRBEe4hhxSraL8ItVcTF2DBVU2lkKqVomPe5IKbZRumGVhCV/NxYT4
 cbBR2kHronW4VrYANodof+M/l1Ah/e71RTpPOJgOzaV1DmUinRuGEUxK0VaoFKcdx6K2Zu++uV
 zC7QXswXr/Rn2BBgIlcS9nyxPkSSvMLGOHWJFz4ts8825XfQtwPfg7eOzzXvoH/v9FUh/iELMJ
 R6OX5fAHmPGAdEQEAAA==
X-Change-ID: 20261203-fastrpc-probe-ordering-fix-80c72974d916
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=1751;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=xaHHnbxNncbg10D4zQDCFFpGhzSU+QhSGvZemhq7Unc=;
 b=VVeQ8wLLVapydeNRZXiaD4Jf39cCgG/6zoNoEFRRbbjqOw5It2xrRQ53xSkYGej9lFuleX/u3
 0V5esDywLCtBkJgZwuQMrW6Zu+wG6XeEOocCpganxllz6/UBn/6VwKR
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: gcwSFzZa0lk7_FjzmHPUmWB0ts3mMFJM
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b11010f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0Z_WDeEtUimSRE4mzAIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX5qsr/0tI0q1J
 mvjB/zvtIdMZEdJhBAiRNbGyaRFLSupK6pDToxDpadxu6gUbihqRKPurpVcL3TtzPJ+ay+dUFP+
 rreZ4IUaGGKv0SXr37vkVkN/C6fMU0zbxWr9c7hsRxlH0jqzaIKbidtNxhuzJ6Oqd6J0FKtHAVd
 K9HeTj6QPAKaRlggYy1em+qfWViVLlKMmxzDqz4MVfy7xsn+KgjIBzcTOGUrfAEpQHioccNq4C7
 TcGZzAr9If9HkcHd505HHJRyGzkf6UIiiW4pgVMSP570sK4Ati+1w7yYS4qU8dE73xVWFx9UZIk
 OQ+C20/uaRuAY/8JAR202Ww0NuhYSwVoG6DLW2RB6fW4tkz+thk8KN2mn/9cwexSve1/hLjwUYa
 eiSJ3rw1qAsowrazxW/fKYI9GtbYZFbrFyhp5j2E14AFb9NxUkDEc2vdNYZIrujVqiFUDDCFcRU
 rN120Z+yU5xB35rn3Rg==
X-Proofpoint-GUID: gcwSFzZa0lk7_FjzmHPUmWB0ts3mMFJM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX+jIymM1caEHl
 B3SSD7l/FP0k/ObLfPr8VfgjJll5lOvEsvQSFOgwoQuILaT0q+6SZVg9e3NaD02qHkXPrI6T4dw
 A9+kF8TThM4yPUsGeIyT/+oTCI2EzN4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030022

Commit 112dc91edd51 ("misc: fastrpc: move ADSP duplicate session
creation to the driver") and commit 81b3908cf7b9 ("misc: fastrpc:
iterate CB nodes manually instead of of_platform_populate") were
developed against different layouts of fastrpc_rpmsg_probe(). After
both landed in fastrpc for-next, two parts of the probe still reflect
the layout they were written against.

Patch 1 moves the ADSP duplicate session creation ahead of
fastrpc_device_register(), so the session table is complete and unused
before userspace can open the device. In the current order an open()
can fail with all sessions in use, and a duplicate copied from an
already-allocated session is created with used = true and can never be
freed.

Patch 2 switches the probe error path from of_platform_depopulate() to
fastrpc_cb_devices_destroy(), matching the helper that now creates the
CB devices and that fastrpc_rpmsg_remove() already uses, so the
sessions are invalidated under the channel lock before the CB devices
go away.

Both issues exist only in fastrpc for-next, so no stable backport is
needed. Feel free to squash these into the original commits if you
prefer that over applying them on top.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
Ekansh Gupta (2):
      misc: fastrpc: create ADSP duplicate sessions before registering devices
      misc: fastrpc: use fastrpc_cb_devices_destroy() in probe error path

 drivers/misc/fastrpc.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)
---
base-commit: 3680d0d62e9c661e228874cab35346ebd79feaf9
change-id: 20261203-fastrpc-probe-ordering-fix-80c72974d916

Best regards,
--  
Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

