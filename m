Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207358;
	b=k0obpPJJQ6Z7B7QuZMuBwvl8qQHWj39XB7jMeccphRCxOXh+OQFM4/cLLDa/Ur5aF5dn
	 XeItZMLQADu0h7TRDmM7W0zfUhIP+tVd2Ovtoxq+Xn27RO9IB3oL2ZEv+UXcJfJefXYbY
	 6NgPbA0mVfCezJMAlDqPpX3VgEH/MT3P4VnQlQeEtSv69Nj5BOkcgrmDg71/ovQGEaOzc
	 dTzpH368Llw0pK4bkPFUvVLPN2hl49IwUo2T8SxrhpH7vXG/VsJ1JvJWPgW+YsNPY1hQt
	 q9Qh/vc/a8+Rxjj5gNHnCU1b4aQKMfyYJNg//tipwjQJZmoRQ5GVFsz6D+MQi9HC82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=;
	b=1WQm9IlZjGn/uamPIwyAx3jYd+vEpi6H4I/iEbIsmSFaxHSiuZpf5THFJdEfp8yPcdy1
	 sIx6tk/eYushvKgSpCF4NqsyPro+vBfBuEU/6on0kn/moYWboexvOqBazVm283e+zoOF+
	 5pa+LH49wJb4wW0EO1lzISBP0OY5WyH3QNKCOuH7f36CBxZTOXLu/0LDbPmAzIbCnQhXS
	 CXvk3/HOWA7iivI5dFXmIvp+qh5KkfrZ3q95BvW1ZWKXkdIbfEiIglp+PjV4F3lqh3NXJ
	 VI8CJf8seBqpJzZoMT4i0cMBpHUM+Fad4UQWJ3EGU9SBky2nNFwRnUQVuRiAZYGK1Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYIMVX+M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HnfRFx2s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A7A606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A7A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYIMVX+M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HnfRFx2s
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3623576186
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=; b=MYIMVX+M+8agqG1f
	Xb7cSQnzzkQ8zPk0ibQ7NHEdmhBM5TqZfO07f0fLwVvJIdODYXnSuMNF/uYqWA09
	V36aG+VcgrL5eQEe2b6Qof3tMLxlIDPn/V4y+GgnL5lLd5FI1ocNgPB56fSxagqJ
	9/i1S7GCgHu/3OwSD/4iKHY/X4YHXofenNpCLhtstT/3BBlVuxca/b6AgU/k8REA
	H3n4Rc4hrhx1eEEep639yeB1B61Dxhjmgmx/5Y+oYvNWNL7kviRSO7gu7852YpME
	6VrIhWeWTTGtCgX7WkHtMVLlG/EwUo0R2fpHkI+qMLMpnjlEziyUIQ1VSmm2s0VH
	vH/3Og==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3fc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:29:17 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdec55db650so3230598a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207357; x=1796812157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=;
        b=HnfRFx2se6duyUiu0DrznqLNiYWDjIunj1r7EU4qMFBpo4H9ZB30G3AYpcouL54nG3
         mbd5g6q7UrPRdCzWUMqbHTwOv8fHVU89iLBtGpOBw04i2zrmiZSn+qnNKc75osOpPq8O
         G9+2X5aNxZOM0NHe3iLUZyVaN7pOCDpix/0MJoT5pHLYgpykhHTjFRfWPg6b/4v6m5Ed
         9NCToVasSdchkYdVhII+srGrepi5JZS7sNKy+9embqEH+BdT/vyvyw1dn7LRgaFADkjA
         3YJrrOoyye0rh+qomOupHlWJDulTH2KtRQokDwF8UhJzkFJKTcEP61Pj4PRFD0lNWl53
         I6PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207357; x=1796812157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6HYdaQRU9g/zxOo5yMveGm0MKNQdDIkRen9Hawj6uE=;
        b=nQH8AokcmZIBh7WLQ/FgGmER7CfcIl2dNQiyPV67Ljn594UUYc4uKPRIZSdDTO6Ur1
         ketGVWUQNLtwJMGe0C/W3JD8EbZuZ/E6YiSaQXWoVhy6oMaJTw6Pnw/gH+4P3DgrDKh/
         pTmkQznCjoCy0S2wJoqbxrA0T0kPnY+uKSoU222F0GtD75bjqhKjl93eYE0DswquAOSA
         2xbKD9PnxLFHmyIRtAHDuQHJQbejYDCCBYQhulm91oG7CW1XZhcqPwN8x6sRG+Ndv2aq
         OiWnVd2vXMNbrqjaCK8vvafOG4S8Zeal86bXWjrOoz+u7tiTVvHh/1mc88SN2PcxdsyR
         iIsw==
X-Forwarded-Encrypted: i=1; AL+hErE9JA5EudsVvW8YdBxSBLaDfGWx0cq4amUcqAbI4TfsOZm36VcLz1RmqCM3lzzGoxAB5WeerZkP5VTSgfc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H+piS4nMKn9IKcq8JnIkk/7Tpg7fUEe4de9rXEBxdT4LNl4pw
	7SS5LIk8s+5L2NVgfm0W/GqrqgW3A9BrOUIrnGX8ZyDcKccr1mCVJEabIIvorVBpr2PIOYdKlCC
	m/AL04sZbgPD6VSvXP2Km9DOWzSFS/QhyP+KgBuu1HEdvCk9h9xbgwJO+89uNitdQ0V4dEJS8Nw
	==
X-Gm-Gg: AZFdTZfMCobLDNIlR61yL9xuLmstfpYcY6vy0uI9kOUlNKblVLozGAqhPnbA84LlpbT
	/DlHs1dNRMWfD7/vxVe++lPYKTGNHwaNJYXEJD01LS82RAAdl3se6UQuZeYiBIaxB0MKuV3mXq7
	npwd/FbG4XFiL75I9jrC0pgGdZKhUQCq5CsUKdZ+fZwvMj4IoH+oyruiZEyABgYTN2f0Boh2EaR
	W8uzKXwv4XpqOQhFrUsvnW/yYJyiyxd+nh2OlgoCFQUIlsKxdiw4c7IBcYYlxThnyLlGArqN/xd
	dhv89mOUyvz9tfutz1zU34wyfsfOjGoBMq8b+lJbz0AQfafZCpGJbUv178Khj3S5XXyDTCNecCn
	EFm2s1/K6m0KrSX/n7e2wLYKVFXZLfbp+w+4zMOW3dBCYFN+X27U1QSqdnXFvdsSPuqEE8MyNMX
	AnRY5ychEeQkrx56RDMbEkqJCz1yqeSXMxjP0FXWPPS3jb8n+PYuTg7+gPDLCN0/MbrE7EzDc=
X-Received: by 2002:a05:6a21:6f89:b0:3e2:7225:d14b with SMTP id adf61e73a8af0-4014c94c9famr42570304637.72.1796207356570;
        Wed, 02 Dec 2026 02:29:16 -0800 (PST)
X-Received: by 2002:a05:6a21:6f89:b0:3e2:7225:d14b with SMTP id adf61e73a8af0-4014c94c9famr42570284637.72.1796207356072;
        Wed, 02 Dec 2026 02:29:16 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:15 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:14 +0530
Subject: [PATCH wireless-next v5 19/19] wifi: mac80211: define API to
 invoke ST Drain Completion event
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
Message-Id: <20261202-smd-v5-19-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0ff2fd cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uZWMKs7FIPku_Ddw90QA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: EgDx2ricCxIPEJc2gbn9kTZNhU9B21O2
X-Proofpoint-ORIG-GUID: EgDx2ricCxIPEJc2gbn9kTZNhU9B21O2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX4U5OszpK9dh0
 6jMeqycsZGnKofQrBNfiI09OQC8X9h8zvkmls/Y4YstYH7ZDX+QrBjnreqE3xx+ofeSU9dKq2bP
 3Y6K5NZXU2lSa6dvaCKkbiaA/wgml/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX+fQmDg/6UI16
 hfX9NVZC0l3N+RU7mnIM8tgD0gFHRcZ2C8feS+gsnh5Rqazub0ZZbk+n32htcoxnNvEOILMFD+F
 mnleh/TQiLYNhsV+x78Qi1LAqy2OIpLpq3lLkTWfwEYNzGvfjsBkanYIjtZl+BW6rYlLlzjwUk2
 PvQfm6AA8cQmgRoQW/0IleoslHVWwRPsko0a5e29mHUtTYvsUqk7bsCwKHjvV7aztyVhcOjnHXo
 FO0QGFFxP3zyNeIQzm8lnnb0Ls5rAIjXmgW8QtLEZkESvGmAPg15IZ0gEGNKn9YxC2wC/UoQaeh
 unmwqdavzMY0ZmmtNFYFiBFaUZyHcSom/cY9Jd59DQEPbuqIskxRURe4hkuOBjm7P6vgSTJT1KH
 l3ZjdKct60we88szoIVKTATaj21KCIrSV34n6yLT2n3WHJHcPtw0Kg267dXqF1yRNlmCz8m+Xt7
 2n1ZHPA+O3oWLRQwyfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

To indicate userspace the early termination of the DL draining period,
define an API for drivers to invoke the ST Drain Completion event.

Suggested-by: Rohan Dutta <drohan@qti.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/mac80211.h | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 3d0297795081..c3492f733830 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -8332,4 +8332,22 @@ void ieee80211_get_st_ctx_done(struct ieee80211_vif *vif,
 	if (wdev)
 		cfg80211_notify_get_st_ctx_done(wdev, sta_addr, st_info);
 }
+
+/**
+ * ieee80211_notify_st_drain_completion - notify downlink drain completion for
+ *	an SMD station.
+ * @vif: virtual interface
+ * @sta_addr: non-AP MLD address the ST Draining is being completed
+ *
+ * Return: 0 if success, -EINVAL otherwise
+ */
+static inline
+void ieee80211_notify_st_drain_completion(struct ieee80211_vif *vif,
+					  const u8 *sta_addr)
+{
+	struct wireless_dev *wdev = ieee80211_vif_to_wdev(vif);
+
+	if (wdev)
+		cfg80211_notify_st_drain_completion(wdev, sta_addr);
+}
 #endif /* MAC80211_H */

-- 
2.34.1

