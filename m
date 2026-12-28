Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447462;
	b=q+CldPoECfWDPfBkiqIYoOD8eHf+EhxbL4xglKnmlFEtrITo7uiC3PhRTZCpYLXRefDm
	 MCjrfqpdsUlTuK0OssnCkhRS2PepVU7wapnWqqCzHLHlIjh84ZcbLpRfjkdsxUV7vakYT
	 Ar6gMkSTqqfH3LVcGnH4pL557aJj6YI5VUkJHsghzD4gzQVG1HQW6haVWTvzNSPf0VLrM
	 RrsO/yXYoNiDtQMFqkfld3Ypeg73nesxt3fzFAzuOK6qRBD95EmjlFHYBVmCn44ht+5JC
	 zYm9uvw74dTiUwYAjzoj5UxLHx0IZw3t5bCuDYh7FFfXik8BpQcbMiJyttlXDBfJM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
	b=roDNpp2kpCpvvEN/FHDBceUrGh3O3xNT291wmie4kISJehtbaMAUqVIp5DhJyuML7WxH
	 cHhCrlPvRZ6D2XOjDPmgl3BYXuiql2TFDSL9yquyPKu43lGhTNfWTCkq2E0udt71kTFuR
	 I3spOG1RtVP8UfzwE5W0IJ7LDtzojH71Ef/UqLrvf9anUVo98Ad1aFaoOIsQh32QXwfw5
	 VNYU9ljd72JVOkBNHNuzrL5ZZQEvWgSAUsuAdRUkzoGw3XB+X90GCf20NQXljjB6lu2/p
	 SDj2MPa4GutmCdc//u0ZF3rI2IcMtm8ztzqdmLdoD6uN10g48OeQ6yMmm47EjH/OnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJxmLK80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SZkD2N/s";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCB7606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJxmLK80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZkD2N/s
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxMR3495457
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:44:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19
	hi0KcNWo=; b=IJxmLK80Z48Eb1rtFuhPqy0K2El5vcX94iLtqsqgjO3yEvb5CkT
	Ha54/+XyERC2llS0Owr6digcBDLHBxk7QX/1TVeahim1vF2Gr4OAnVTN/53o6YP5
	MdKz1N3vwYtQm83vSVsd3R0Z+XK4NUQvPf3WeBs7Ddx+vJIGqBbnj/8FCT4fvLsf
	luFFXBkevjXoAGi7774nn5nsQS8cG6kHn2SIqw8fll3T5SrAwbmDmuvEc1QIGaer
	iXQR2ZScz/gQGbHV6j9aFOkQRRovC/W0vLuSD0k2bPZvZbYmwiLcp8cOO4WkEvOk
	MFijLX+8hJ6cHJdByftQwNOiidUBkgd/zcQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fcqb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:44:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so7483062eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798447460; x=1799052260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
        b=SZkD2N/sobUrc+miW8ZMGogvqI4/hVzJoUY1cDSYhJr4fEeQ3d/jc2UEAH+M6gf7J9
         DlTAQo5iesac+qc+55h1woz/nFjvADmgrVsE8AfpRtwW9MBU75Xv3dl8zrL1MtC8YaOm
         BWqcCdK2oSsIGseB8EYaBsmmT5C1Il31FK3RZ1+fDuirFQ42y1+wlQAhk69c6xAxcAKJ
         a0LyoXfhCIoEmATBb6jxC6suxHCXT19rWVTi3y1d+jpUtIWc1U/xNRB2EQHAzv0N6UPg
         rhkYpFx/b9YzNMt5quy7RunTEvSSqOY15HgRa5uMQpbjdqjYAPZpwyasA1eB5oAqXpUR
         p40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447460; x=1799052260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
        b=h13KGPMZX7lldeW63FRpN7vCLKLwZ0EjZOqfNlbTpnOFat3NCCmsG5tmszPqQLtD3W
         sRYz5aVm2TMFkPqe5Le8vn2rH4asN9pVoYSs2F9LAMvnhGCIcAww8u4xkmEST2cgyUCl
         pT1zamdzjr2jh8asUsFCGpVlcKCQ7kvcEScycFaRR0XnSH16sqZ9rObWaMWr6KfUwZhb
         k9C+QZXWuPKJ2VOorxI8MqfMWLwB3RqGqqHZBeyxeK+lq9kD8HsJJAb2sbLtZWCY2tsh
         oOWZZZxUjBNWOMzbmztrVriilzR9jM4vHOstmYZ5mAlvejW8mD3ExlfIbwwPCzBN4XHI
         tjfQ==
X-Forwarded-Encrypted: i=1; AL+hErEWmar2SzyQZDMtBJdmTZ4/A93ezVGvTK8dPhttpJSO8dyuAJY9YeXNaVZSC+tL+GbPltgl5dO5DhBCiMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrFszzSWkoEtu9Gc1+2msHAn6cjHGvgnc0trI//L0B5RdyNixE
	N2itKEw//OOewFfTi4lybh3EN03vniUZ/OTIFCk4i4kgJjmIh/2NwaNXTES8HAv7mkZ40Kfhakz
	to+2s+qbFtfn8fril29AJX1KOfgSEG6g582CtknzChTjWf2hsUzR579G7shY6AsdeBHw=
X-Gm-Gg: AZFdTZdHK4y52ayvvEPZyN09OyheEVUzeS782h8eoJF/fagbON5VDU69lkBSGyI7CwZ
	H2xTqeyyP0RG1lbivg6lka51bMZ1nI6vGE8kBvFRv4LNegqJ+8/RYA6fKGORKekJX+3lJu56HqH
	x86HxCAGd62gOwtvfsBDonmRuLkkrLVTelt745I3mpw2tmQHY1/vb8209xF5ruNM9KYtgqOywVF
	WIYW9LbxUAHuOP+S9aBcyub0KgKVfpIgiegX9GYzbYfuUGVRn6XP+GAmF/Ty36qAIqzI/u9gagD
	Sm6Dn6Imehb7C4GnXwuO+N0ehkK4F0XE57240+4fqxQ8WGhWP2ceMvAlXXJyq2wPXRGXnLpPVip
	MPil1hTtkGxKA90YlvDYinWj76O4osk+yDQRcVhrKqsJGf9zX0VWzeuVaD4UyORuZOcxjoDwerv
	R74Gw05QiKNToXsTO8c5YrEZL+DPcVrmGUPWnxyXGO7N9MAgXz
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr32136832eec.4.1798447459591;
        Mon, 28 Dec 2026 00:44:19 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr32136798eec.4.1798447459072;
        Mon, 28 Dec 2026 00:44:19 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm24969432eec.10.2026.12.28.00.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:44:18 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com
Cc: swboyd@chromium.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] remoteproc: qcom_q6v5_mss: Release the QMP handle on probe failure
Date: Mon, 28 Dec 2026 00:44:16 -0800
Message-Id: <20261228084416.1684755-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-GUID: mneYdVPMabwbQdPxuk9T1IeaaFJ3sbrl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMyBTYWx0ZWRfXyyMrB4eoiKUV
 xtmFLwunA9ykj9Kw1SE6WtsVeEReyLoREpp3UBZUF+Vaev8hicuFJIrlegaN097bkQtejzz3aVM
 PlpJT7Si4fwku+1Ky5q586H8XKto2x5gji0s52jOA6gyfUP3pKbO+pf0Y2gcx1KnweETsCFZKGt
 zuMgWeUbtbfmejcU9l08eDq229XoZbkUSEDa7L4ZcG2CbKTvLuW1K4GcfuHwNZN1HsNQJeKlzP4
 rK1il0SZddBf6qsqqjHN5dq3bYQpMu4wzWLapdju6r6+f6Ar7e3pnBoAsAcBaEFuTdSkDnprp/g
 CtHEdc3W+wChe6DUEAwtSaIq7EByT7nzXTy+R5A//V+Jf2A6rKUmEIXRMCv6xIpUmN5nGpV1fqp
 tto5VDAqKeRTUXGQPerSFtpPMks4u/cR/D7OSPuZpuFQyw1jujelEU+XtOyMuPGbUYH6Msxys5U
 j488OjRmG7Pq+E3DCtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMyBTYWx0ZWRfX23OB4Q9Rhj9y
 OeabKzzKCX36UXlZdDijKh4tT8oNnLIsnj/fPNC+mxID7R8Pb9/JBmI8cZuyYV3ajRYtdwdbpom
 vmR6Lirike9p/QRbWWz1J+5nD2ZOr+g=
X-Proofpoint-ORIG-GUID: mneYdVPMabwbQdPxuk9T1IeaaFJ3sbrl
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b322164 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_OlFNElW-vjv4vAap0MA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280033

q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
QMP device with qmp_get(). The reference is dropped by
qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
registration or rproc_add() fails later in probe, the error path removes
the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
leaks.

Call qcom_q6v5_deinit() in the error path, after the subdevices are
removed. The earlier qcom_q6v5_init() failure jumps past it, since
qcom_q6v5_init() is responsible for releasing the reference on its own
error paths.

Fixes: c1fe10d238c0 ("remoteproc: qcom: q6v5: Use qmp_send to update co-processor load state")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Link to v1: https://lore.kernel.org/all/20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com/
---
 drivers/remoteproc/qcom_q6v5_mss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index 0bb9c26c0460..8302fdab3fc0 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -2231,6 +2231,7 @@ static int q6v5_probe(struct platform_device *pdev)
 	qcom_remove_ssr_subdev(rproc, &qproc->ssr_subdev);
 	qcom_remove_smd_subdev(rproc, &qproc->smd_subdev);
 	qcom_remove_glink_subdev(rproc, &qproc->glink_subdev);
+	qcom_q6v5_deinit(&qproc->q6v5);
 detach_proxy_pds:
 	q6v5_pds_detach(qproc, qproc->proxy_pds, qproc->proxy_pd_count);
 
-- 
2.34.1

