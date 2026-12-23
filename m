Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009432;
	b=QdZY28KVgw2rHN+1EIPbckrWoQx/rJOXv/6isNZqvUQ4y62AtOehwbSYfYuCpkpF7V6P
	 35AncUVn8+OcbBxFqkwZ7tDAtcyfbr+H9IKS9LFCw4g2mxbyJRyNSosAUt6sq9UEd9kto
	 zvpr8MEGwt5aQyIYNlCgbk2t86Z1zO23zC9CPcM/y5PUV3Fm8J1kr/Qjtgqg6W82I+xnL
	 sh2cOYIWGhK/YLh7aQ7ZoiGexdMd+z+Qj0iJmSI4VWSyYXXH80FiM/mIHcpDZGucqNwgN
	 9BaZ1E+b4/yxeTlgoaYZ/6a+dShDXUoCi58EODGE/q58k7LpioecCGhNDEWs1GlCgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
	b=e9pZzOqDJqm1AgRwDMCIlhDSbtsxLquzZKRn/E0R/SO86tzyvSWI0qzvoWSOJ3ojz733
	 PRT7qgjDleAHzV0Nz5X4+sH62uM7aEDO9AO8vVFLXZJBdIqg1s1BfX7hQSLBh/d5rkAAe
	 NRZZ3mYX3fWclEZEHpk0xwwqJYx9eK+dgUpGbFu3+QG+emeCWWH3GKx9/focJIqk31taI
	 cvJsddKsOqBz6nhD8DL0HHbIxGZT7SbQU/oNc0yj6cD7mkBsQJy+kkrNgZg4/iHyHP1X7
	 Axj3k0t/U/q719Uq+sO11a/l3VJc75khaNOuOSkf4Rg1+k3HHoT8MS9xzg59tCk3ZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUYS6gJw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJI14KDZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E41606A6AB
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E41606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUYS6gJw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJI14KDZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Qm92528444
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/xjY+RSOGr
	8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=LUYS6gJwNBYX2cWqcMA22T6kG1W
	qCRdzvn0QutLlh9MZGOJ5z2669DLIk6ZccwiKrPPMJTarUFph3i9GpGgjlcjXyu8
	g1EfVVTkgRhvRpDyFI/8Kk8INLdvKJF3tEYHVE2y5CRSmux5Tl7cSwAmgCBrcxRT
	Er6E6yVq8uqUilrUWRiBAVsn8nUYVDgCh808pJb3Wvt0l2vp2DdhGdbdR0CcX/hQ
	dbdMYT2HcS4F1DgMeLvcDhYKdosf4nLTUPe0vEhdULF0ihb6VicPH3Wd2pxvd4Q7
	yyp9HNiEaimp3AGXPXJLtCLRMCxwRUseLbPk3YZeV2vk2rX3kng5StDbTAQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0durbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f55dc6138cso15918015ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009429; x=1798614229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=bJI14KDZEIQEX4K3H4OM+jnoREH/OjNT/7gxji+wHU+EmvwlkliS3Ewh4ECwrb3Xnr
         dcwy7AZlVVcF4bltvmptsD6oSHoDSkJpj+R+rnk15QW8l6WWycZfRawZZmpMcRElCR9s
         LrkB38aX1Dowh+yx3MfnZDBz3+P2sAn+6qrPTtGaHfrCCcRoBB6oIvWfOTbVgPGaXIKw
         j4TZnmQR9KZhmSiKNFdW5F3zb1FAjHH7Z46FWwH5LqkO90s3ktieXhjIhbQGW5FsUv/C
         C4BhZpA242lfv3tvODts7iQQjYZPKGv5w1P6lc4znbSsfLrAmdUzm9tH9fOy1mPNXlOH
         KGyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009429; x=1798614229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=jbla37Yh4/BgVhJyzvfSQpmtghAoLyXZHBHVtFO2LNjssAdk2EiG9HVTzyLf6GdB9G
         6kafaLt1nrBizBHChxJRi2cHNekQm5Nm6ZHg850NHCop3h+OCQVg/ao0hlZoAgT1MkSV
         RKo0lEXsPtHsMzMsi4Fapb23dfHRYH9abhKyiqwPiJBoXfW7tlqq2mgScCLV6Ru69wT5
         UtzcuBHHd232ATFnibEkGntlUB1ZULXaPtxwr8IL7cilGoIRliHhjOSCBlsvXp6cWu0S
         bnYB/5Bv/lFpGdT8kJsCMPAXcAzTnZ3w1S1t/oh6iRJcWpd4tLZRrMUz49uoVu/FkzfQ
         Yr9A==
X-Forwarded-Encrypted: i=1; AL+hErET5BUIt43RGZhSxnpxrDPK6A/X+9C1cUa+t+GLmTjqYrffhauNdK/zydXZpfbba20onoEBVupDqxvysSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJV9Gv8uTvERrJwtbWp3MiX89vUOSi8//mfR3m09JxunpBr5Mj
	ZnF5Em8CDN2ijqktoYixtbLTm/fnJvbHrdk7BNts8mKd1HX9O/WY25ZhkLapXrloUV47MjaOL0m
	yyzEM6KqMvt+HPbvKo1lzYGVOrsxLocPDxIOxMey6POYRLzUn9CZYijDQuwTdU0DzNco=
X-Gm-Gg: AZFdTZew+DB6s6a4Uv5mHBW7IzFUTfmPFTD+EfJgKFFOb9h89rvnUzb8KJBuKdWCPUs
	R0CjOru+joqdjIveMi+3OQbqN++BmW7Lag5M5GLYoe/diTuf7EowEzl34tnU64rJUaokHGTr8zX
	Twp9DCTr+IEl2LK0qkP2NwuoYEp193g4jdA2qmgeJRcucc0LmwtKwkf0grDb3LMU8TO4R9lRS9i
	MQi8E1QfBg+cRapxTkCgSajhFlU2IUY/dGfUubO6Nt45j5SkgyE66sJ6VdAoKVjiTad5Yud0MO3
	hcwGFy4VB/wH0JYVLVprxAuJZfS0i5JsK4fWqkOJ5KnS4LCPvX82eBUlSojocMl3Gp5SuYJ7U+A
	XF+NWLhY11OvHzEju5E9ssk1SyOWsjdEQOtq3B3CkNvdeAW+OGZRDpHcGdnD56PRa26NV28ioHh
	UyLw6LdgCT2fEdajP++m1x8W+nj+VosryhIuYMWZKx9iPZYOk=
X-Received: by 2002:a17:903:1a0c:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f7722820b7mr31842305ad.40.1798009428809;
        Tue, 22 Dec 2026 23:03:48 -0800 (PST)
X-Received: by 2002:a17:903:1a0c:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f7722820b7mr31842105ad.40.1798009428212;
        Tue, 22 Dec 2026 23:03:48 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:47 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/7] wifi: mac80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 23 Dec 2026 15:03:34 +0800
Message-Id: <20261223070339.2177493-3-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-GUID: rsFOBpRj4vag3nzkgi4EcxmxFND6Gmvh
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2b7255 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=wOVc4LG05g-LnUb9HfUA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: rsFOBpRj4vag3nzkgi4EcxmxFND6Gmvh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX9LvTkKYPKbT7
 asM6nAzYpb8+rrixJgf/zmfPSLgTYjOHjnFaucXal5rzHA5mp5oPVsxOn680NwuhOPETl4kSFmv
 Tg6SuBoiZ2SgRbqjxlgqIGJagv8cWzs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX80Voaih0FI7K
 Xr4MFcOdZJozduYIoJGI0O8aKkodZ6V1IjOfN6VSDCFnDuVMYtjmf57AQ6KfFFI4D3YN+cFVWdn
 w3BcL/kCHkQ4fqi/d102h5VlxhFSUyBG4XYGFoF1yBdgftYMO6eokVbBwewwqJZbTWcK1jQCOtp
 8uwwpXWqC4Z+Hvcp2ag+Jj64ByYdz7JemvswrP+J15im4jlxRCZCihfsGvNsLSk6lr7BM81m9/z
 mNrfrHi4IWLUvdrbUIumc2izxIOv+s74DfDaXgYzGRlbSSsHHsurcFrLWS2c4Q0mBKI8AYQUpTc
 Sw4YjwcZ5/Q9N3m5MJKMscQm+Aj1xyYnp/OsLDP/Iy3z05STrfBAGaAqizDDO9qxNyY9uv3M3xt
 tErRL/BcouJ4gYmYIGuGws4LD4xZVNfjtZnHZBS3xFRjnMzpvxFDiKUp9+MPCzBOypqXE6uHye2
 fF3sMUsGIqEVM3snOyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

ieee80211_ifcomb_check() unconditionally rejects combinations with both
radar_detect_widths and num_different_channels > 1, even when the driver
sets radar_detect_chan_limit_override. This prevents mac80211 drivers
from using the explicit DFS multi-channel opt-in.

Treat radar_detect_chan_limit_override as an opt-in gate in
ieee80211_ifcomb_check() so that drivers providing channel-scoped DFS
handling can register DFS-capable multi-channel combinations. Keep
rejecting such combinations when the driver has not opted in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 net/mac80211/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index dd00f126f037..10e1b210b3a2 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1113,9 +1113,13 @@ ieee80211_ifcomb_check(const struct ieee80211_iface_combination *c, int n_comb)
 	int i, j;
 
 	for (i = 0; i < n_comb; i++, c++) {
-		/* DFS is not supported with multi-channel combinations yet */
+		/*
+		 * Allow DFS-capable multi-channel combinations only with
+		 * explicit opt-in.
+		 */
 		if (c->radar_detect_widths &&
-		    c->num_different_channels > 1)
+		    c->num_different_channels > 1 &&
+		    !c->radar_detect_chan_limit_override)
 			return false;
 
 		/* mac80211 doesn't support more than one IBSS interface */
-- 
2.25.1

