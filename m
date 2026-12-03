Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276501;
	b=RbLa1ZOBDfs5sfGQAEVVc6FG0VyKfMGz0fx43KH9VhrvJhK/cMmxSM/2zDTjmvfIzJss
	 G6GJJKpqQLnjYFbDqRKp1ovLwXdlv+1i+XjHtNlH3B8j+GKtTM3S2Q7yA27r0BYaFYERE
	 8wJofLYjOZTtVsZIbPmvdvhy9aniAPNRfF/35oiBHeDVnGAlTT1o6hfk6eKQdpaITx4BU
	 BzUnA4GKiIJknk8DldSHGZyWh/FxIDh/JtMTtTc+nm4E9IyMh0ZrJiQllh5xJwb1/re0B
	 3dVmkbAMhtkizN8nkH4m8mpA34Aeny8xUp5Tyqvox6Wmg2sAej0giYzeQn4hrC9+c7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
	b=PJIaRZderLT590dmv+HyUq0NOKOglLbXaIbAZaQ77w8gkgLEnbvrnXjhoyf0m2Pc8O3z
	 w/Hm4rjtnApWH525WlIOV/WECsFCapP1Cqfybhb56QM7/e72jDl2HmsdjzDA47YonKeaP
	 08qOlrsMyb8sziC3QMnexrudpKT2p30V3btZeUlbWLAXhaTqxFMZoqzfCnf22Q8xAgjiU
	 BGmvzTWHl1S8VZefSDuivMAHV8fkKF+u/zH68PYjmn8/MvlBNmOVLUDVIIrDqLOXyyjkF
	 8+nKttIXhUCNhpbGB4c7mpv29vGJZ1a+C8v5IBMDOHgin7gl/zMqbaA6SZopVvNACdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnWu4roW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7XYxTSM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F88606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F88606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnWu4roW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7XYxTSM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336JVa3395243
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 05:41:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=; b=VnWu4roWWMTwQV/Q
	oDl35GkZUyTWhnJ0FZFWQfo0v2LeUGwIDmQvA3V2OzMaSa0hvHZYT1E6FA2bfOzC
	kuAUOjzRpud/dgVrMT665DRQB2SfgcDk45jGb7l6yu9HbmUonRtTnGqicncMm5Tl
	pCEdEGUirbFu7h1xmkjPj7UzkNXBOPzz9kIhS2LFi4W3tbS28r38luFiA31VDAFZ
	cJ0v7azrjWDN1aua6RGT5jAHIUL+FbwdMXXbjwo+ZnJe+wenM7m4LD+GQDXp6JHC
	jSq7wiTQHmcD0ot8fOx0ZImnXwt93Y0izcPhhjBGUDlYI4XQKC8EfMYvDIVyRLvQ
	B8BpQQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr73635-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:41:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so9630882a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796276499; x=1796881299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
        b=K7XYxTSM53G3eI6zNXuqGzfwwOxuaGbypkBnuEZZixYTWiGhr34N9aMnmwCVC1WUlg
         hVOki9TFZjCnKFbeprOfjjkxScVdsqHCB/LTUCJRxJV6TLcSvMQrb3qLvlVXotDyj6SX
         obhyGzKSfAaFzpNJ8/n0QAv0LRT3zNQbRbV5JKE1g9MuUL3iFbaDQc8OjKK/0uufYuHS
         RVN19Vhjj2kXcTOzJN9165ZjbAT+ItQxLkqN2ai7Sp2uX5CEbKLWIESym4MB3PQ7D1R6
         ydw1sm4VFOP0naiiC3k25AYaiv9iYvszueZw0YC5hJIYjbmi7hHa/DEuNLkDJcczpYmm
         xq3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276499; x=1796881299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
        b=iYV3rUyKrUzNVSFnSv0lKOyFslS9oycJs9ROOu9mZ4d2dlk4L4fB+ziCoh4NHvdBfS
         Nv/N8BUjs2QA24zkxZjPLbmgYME4F2+7GiMxKVo/ELgVacjueCtNQbWk1HLR18/1Lbk3
         U6JAXgl1u5kqQzL5ECgjW4E6dNe3NFv3TuwjizDnePZwBCE3mcntGSltMHGCMGHWw4ag
         9hIhrLMwlrI6lLcDOzJBRLfY5+wVytHl6uC/UrVS38f1cZUS1UZUgC0D24SPkHC+8leX
         vJB7WuQJOGBJ0kr+2xHiQgRrqyKMdp/9sRFp1oSNMeRoeWnzqfPMp7PFeHdEoi9bJ6nY
         wkbg==
X-Forwarded-Encrypted: i=1; AL+hErHgU0HL+AfrVmMlI0Jw0pHy0nVl6e2HzNyYekyAF0bAOzyYNP0IkcdR46AwZF9ilUSnXYeLsGhNZb2/z0g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pdZnh77kRRNhuA1vpMD9x7UaeIriRnQWcPXe2xx9aq2KrIj7R
	QdfGuVf/mn/D85lKAXSiHJ93DsH4Tv4TxHaG6NDdxEcfMgPqIU6l57deLsSWm/TUredgnuJMs8f
	A/378QZR8wAQ0Yvm5GQSBzeTBw7raqvuuEPFun94RoV0VA2larWOury1TnlALwZkiEEkuxFZUzl
	o=
X-Gm-Gg: AZFdTZdvNp3UeU7emzDSac+kLyOI4uUhyVhHxR0sUxz/mlLwDAOP1jFTnB7dLpSU794
	Jov6YRXxuXOxSjm84avRa7vvtrQ3rzdkjF2YvG+GJy9aJslB2XIHvPwXpgowTdCUnSD8uKkbRtX
	iGoGpmlhQKzVqow1GDWV1VdDwcFBZJhBEpmlUNeU9nNxFybypypjKxdeDJsFTUJN1ptzEfPjpe6
	Mp9PFnNATmP2mc5nG2lOG681czEWpbY4g4tqYJS6qu3PfkALcURQkSggnQqv8EsV3MqTsOSEwE6
	k+U+GJ3yeoDbtEWUVbkDNp6kJ1GT7FuSSAr+/RU3aUOiHXjP+43LZfwZap5ETIcmUKX3gaEqSZx
	0bUwELv896wbECd9DljJbttyvZ/qfct/YgjiNHObybUFGFuRVM27LwWNlSBcLnnPe+I02MkF/8h
	KzC7AvPg==
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr13159554a91.31.1796276498695;
        Wed, 02 Dec 2026 21:41:38 -0800 (PST)
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr13159531a91.31.1796276498161;
        Wed, 02 Dec 2026 21:41:38 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:41:37 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 11:11:29 +0530
Subject: [PATCH 1/2] misc: fastrpc: create ADSP duplicate sessions before
 registering devices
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
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-1-b5e56e5c895f@oss.qualcomm.com>
References: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
In-Reply-To: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=2984;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=aI7PVbNXWmTOV7lsf3l6vlZzZQpcKj2D+MlPqCWadEU=;
 b=lRLBSp9v0Quo21niis/R7IOLvdVvqSC5uZWyFgCbjDAZVew0AScvI21tpP8eQ0i3hkRA5Vf+i
 TtWbBEdw7qCC6tAMZkpUXUIuQxDSvD83cvzlrLtouppRZkxFz1Rg9YP
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX9gL8hCE8LhHy
 HmRa7IDgiE2mMZcB6gJqitQPKJj44TQgDfztcaxyrA5Dj+4bMJ1GIchbt4E1y7RXWt1lB6JBzTd
 ZnSRvNn23gdMF6EzELindLKxYdMsuc0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX8fyB6YO2kinK
 3V/9Xem8mkYtRvAFDJsajUdshakpAsr+rb/FP4N73Kfri6dksWbaSUGTLV8dWPhE1zcLoSes9zM
 /8yfxMV6F4WMli90pMChTBw/4ut70JtzX0SpVCZdjqxj2ypgfkjPzPlLtHNXyWSUuuUkS9UbtNA
 MFzWi4l13PGrVQ8DAUPDZCxGeBhAALFh2zqcEJOaO5flkYQla64wnjbGJVvmJHC3OFZXykYgWUf
 w4ePbqsHZP+TKfQ+C2O98UJ9eXjUNaK8zbqM87w8vOIgGQTq9d6qo2M+ArpSr//ibCPUhcUtS65
 BP5x5dspOll9QLTx0jAC6tsQaVpT/+KIZFEr1O+c/35BjUZNOsO9NMDA9xlworQL6kCzptH496w
 +r4ZILnvkDVvJzoySIkzENuSTAcjcHB1x/Eb+fn2kX7kX9kuLG28dBSvN5tsrQl/BZKr4N9y3RY
 htm6FDv11aeGAwR8AwQ==
X-Proofpoint-ORIG-GUID: RR34juNt3s4drFIUKw75T8ssCxa5uzQ3
X-Proofpoint-GUID: RR34juNt3s4drFIUKw75T8ssCxa5uzQ3
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b110113 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=neqngfxrCFBh09NJJuwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030022

fastrpc_rpmsg_probe() appends the ADSP duplicate sessions at the end of
probe, after fastrpc_device_register() has already exposed the device
nodes to userspace. This leaves a window in which:

 - an open() can only be served by the real CB sessions and may fail
   with all sessions in use, which is exactly what the duplicate
   sessions are meant to avoid;

 - the duplicates are memcpy()'d from the last session. If that session
   has already been handed out, the copies are created with used = true.
   fastrpc_session_free() only clears the flag of the session it is
   given, so these copies can never be allocated again.

Create the duplicate sessions right after the CB devices are created
and before any device node is registered, so that the session table is
complete and unused by the time userspace can access it.

While moving the block, drop its local 'flags' declaration, which
shadowed the one already declared at function scope.

Fixes: 112dc91edd51 ("misc: fastrpc: move ADSP duplicate session creation to the driver")
Co-developed-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 1dcc8602a380..cb0972722e08 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2792,6 +2792,21 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (err)
 		goto err_free_data;
 
+	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
+		struct fastrpc_session_ctx *last_sess;
+		struct fastrpc_session_ctx *dup_sess;
+
+		spin_lock_irqsave(&data->lock, flags);
+		last_sess = &data->session[data->sesscount - 1];
+		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
+			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
+				break;
+			dup_sess = &data->session[data->sesscount++];
+			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
+		}
+		spin_unlock_irqrestore(&data->lock, flags);
+	}
+
 	switch (domain_id) {
 	case ADSP_DOMAIN_ID:
 	case MDSP_DOMAIN_ID:
@@ -2819,22 +2834,6 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		goto err_depopulate;
 	}
 
-	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
-		struct fastrpc_session_ctx *last_sess;
-		struct fastrpc_session_ctx *dup_sess;
-		unsigned long flags;
-
-		spin_lock_irqsave(&data->lock, flags);
-		last_sess = &data->session[data->sesscount - 1];
-		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
-			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
-				break;
-			dup_sess = &data->session[data->sesscount++];
-			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
-		}
-		spin_unlock_irqrestore(&data->lock, flags);
-	}
-
 	return 0;
 
 err_deregister_fdev:

-- 
2.34.1

