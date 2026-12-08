Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735928;
	b=hrmHMAiQbMQ1PkUQJVZWwE+dqzXvuSKxTH4DSjl/G75rl4V8jK9oFYSY/KtqVh7hpVHF
	 yAZbEdr/na2LxqOqO8QL06G6PPeO2HY2MX0CuBoMQ0JX8TzaxbeoO/MTCMvEUjUpXPRsX
	 xeQGJncEFUCcMUgLxAUNtrA1BZiOKpOOyL/4ZBLbNFMUbTWM2wli30ScKftvb7TzHXPam
	 DoE4OkqNivyD8osu6M9jRqXkXSrSkM1MFrK3oKDmlbfvFOo+o3tEQvU2YVH1bkvcwMpx/
	 /AWbya1GFkQnYMTeLSCgpt6BJPRPvTVXo/bz59DB7KzEu2dGmGScmE72LYBtU2BikfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
	b=LiO94v3nEp+vNLApbuVWUwpkO1wuGJ+Ry2qgaEMADSBOfWlU2i17xX3jLVIml9GIRbpI
	 jxpoyXKor66PNj87pjPrBC6vqrYmpLgZowMoJVUYF3SQyX3xaE2cO01UqUYszOucuA0gS
	 5v/C3mC3s1xwKmtwwLVrqG9y0yCy5Q+Htxvl+M3Lfyhl1YLYWDAVWqietUwRg7Hp43C9E
	 wmJLAxdCB1DdNITIiWNOILFY9FQB0gHtyUTuE5+cOI9ZzeYG5JM8KPfjqUG3vxP/oIrrr
	 9ZO2ZH6CC1VSfbKbVEKMK6rHtYeN1zo+yME2608IDLZbUKo6ki7DS+SpzcYVVtjMtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fyswO3n9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmehRS7e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678DE606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fyswO3n9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmehRS7e
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBnVp228974
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8
	IBzrwOHg=; b=fyswO3n9Y7D7GoG8bUby/6KDpYeMhHmJ7jzX5jYvvPN6TxdB2Mz
	0UeRLaq45clz97qaCTVFf3YeDPCNdEGuP28nIVjn2czhn1uMvT9c2soF9g5fyW7X
	XcNchtfM2WtjBGdnxFZ9XieklcKkGYmuPKY8dFFaIKJPT8cJaslJ1aigtRMZwPlZ
	YGtAweB7QdUmatsLr2XuQ5p7Lf/sWhpXElJvHsXX5ZhVkajUSIfeH3wqPPSEkDnG
	Ag/cT3KbEhRjuO/6qCBViykB1Acis+2P6YksV2Pp9gs7/VqrBD5OJyey5Q8JC+Pz
	+efMF6AnN7xEYQ6h8hZzO/as0ULMceSmufw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3br9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:18:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639e1so751170985a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735926; x=1797340726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=hmehRS7eb9QShtdSS2eecf+v3QKZjs6dxpYROHLbyx0MMLRoJfHroqyxRvWNXxe3kU
         OzOGIUNZJVdSNHUo8YtUKc9KnCKo9ASdaz6lJD5VpdlLhTvYCdo4QebWXkjS2ybfnEQR
         g1ojhIlNrv0J+BQLX18+9WfP7v18f1fBnZGu0chIPSHqXCXV+3YaCjobd56XnmtAa2NG
         XczjjOKxrVw3CVu+l74M7dizz6Hv0IWz0Lv0224rWiGKDvjMuIYErk7rC84Qlr4Koa+Q
         6Quv62BLOaJ79LGT4UTSHBEsH3aKMn7p+bXnk2tEKyE3FOOCTOfA7BLQTbsdIImrnXSo
         /yVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735926; x=1797340726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=tMgunORn5LVODylZvbXA78ce2nQ4G3fAAXwYulPJp1jnZ9nWMPB9+mWSrtzSHgLhm0
         //e2ELriX5zTJ48O9xB3vThGPfLyL8S3ieoAJtFJpPo8lvF3b8mQEZhY8IMYIn9ue8Y7
         2mr7bn62yHmBNL60fRDRB+aRN5KfWTtk3GI8MieIstTP0qiJKulYKIvZqWPECfsK24Aj
         X33q7wPKhduCEN0mbhXjz7J3szOAQ10Hv3OXkXMjyHFruR+b0dzxdcc/ZFfWOn4Gq0Bi
         29Wqj4UajgMJi77uU9CAh7CpYl51F17DViJz5df2Ys56vorGN0RytVupNuhFZ9Rx2zz8
         rqlg==
X-Forwarded-Encrypted: i=1; AL+hErFKNRBQSUfAM9nV6TDwCM8pTtGqh0eSo2aXrFiFvPYPqlLBgGAfHZe7TlGaNODLhJNYTRvjit897WBmpJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+89M+rMDiCW2JWmNGpwAW63/CGpgSKnKfARw9tSD2snK1hP0OW
	C9amh0NVihP6XY4x3eqJ2UvITHk29/16jw9vZEH3GRTNNGDEB3n/i5qzTyq/KeKxg0u96ttlFXx
	90HxpEVN8APgM0fyC4leBnyk40nQvUNh+f51AWteeiwOC7j3uHyhpEPyvEmnoxEWF+2w=
X-Gm-Gg: AZFdTZfO0mGkvsrf/ZnQH57DfpAHb1uFs+wZINLjoQnHE4ZQxZYQhdvMt7VibvJoIDL
	Laq7K1n/IIuZPxlijnt6I0HteOk23fpgZ+HTteu2kilU4Xa5SezMdtFp7kSEI4zjtveQbkraNfm
	Y9rr/jy5qui/hzfjHZfkuyHxxOL2Vm8W0WUe+0vFBdlmnYl0mBumDCa9VYdR3BMRY+kpn9JTy0B
	DByjm3MRk7Uhd5zms2vPyEhS5XCJ+yu18v0C6JDBgVvqvMEu2uh8sa1hivCsLPj9rX1HuYQZfzB
	7UKFxCyiwWyUlCYBEzCnf/aibdpQM3U/+5Qp5M/3yjIz8yUKtgzbZmCoWztwhpwfqIW2HbBiSd5
	0Js4WWHTH0vYlBI7nwA7be8yYHmFCdyw333B0ZmCl37uFr19FjsrDuaUD/Sk7Sxf4mK8mnrmDab
	mh6ZFRWpS71uwW12ffsAmBgLRwoEKArys=
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055746985a.23.1796735925535;
        Tue, 08 Dec 2026 05:18:45 -0800 (PST)
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055742185a.23.1796735924992;
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037728e0sm42154681fa.7.2026.12.08.05.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
Date: Tue,  8 Dec 2026 14:18:28 +0100
Message-ID: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX06aCYWTEvn52
 LjwTpLue3xcll2oodmND8RyqePFrNNasi8ykI96CsGN08UfCYw4EEeYluxnHPJIXjHoisJS81zQ
 VX73TjdeNuwTq7ubZJeiS73Lkv15M5sHkGiQDCRdxLn0DxVTDh3L2CuJbuPW5+gpdNh/zM8thBE
 AFcttI4d23X1y5o3bH0qCF5uzTVu5AbdCVDYhZm4hE2otLzjUfNZLQqPlTTQnhFCCK1i9gg/kWR
 0sbkeJp+HQCLR8SBRjHxmkm+KVqdFG7Gx848Xc2y/c/cGLcVUjvW7wxAcaAK+l1771qE6eKNjIB
 DBC3VPq/zKx+8DW2YIPVVCNhJusoSyHyfoZdQjDTJ7LiRGMeeR9h7YdY/DnU9AvvQPncLX4M0Qs
 gj/JvH7XBjgHqAcm0EnuAuFh/Et2gxG2mu/cavO+uFcOXSYLRdmbneMVPtdPsp5emvZC8hqWzXy
 IoIghkNSZp1xvBtR5vg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b1803b7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BbXBxWs0C9zC-EYhXv4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: TU3mKDFNDFLsIdZHOKjm6H0-A7qf8vsS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXwESayKmjIqzp
 x1eAPO3JCo63PSBqTHgV7XajudLNc3vvurQb0UFcF6f5u5AjdDbaITdrRzNUq6M+LDungcRfW6I
 4WAex8XCYSeg+kK8sgMMxeCAs0VuKps=
X-Proofpoint-GUID: TU3mKDFNDFLsIdZHOKjm6H0-A7qf8vsS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

The message that is printed when a supplier is waiting for a pending
consumer may in some cases be misleading. More precisely, when a supplier
represents multiple providers that share the same OF node, one expects that
it's the provider's device name that is printed, rather than the supplier's
device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
know the provider's device at this point. Instead, let's improve the
situation by printing the supplier's fwnode, this should at least avoid the
confusion.

Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Moved to fwnode instead. - Saravana.
	- Updated commit message and added Saravana's reviewed-by.

Geert, I didn't pick up your tested-by as the patch is now using fwnode instead
of the the OF node. If possible, please re-test.

Kind regards
Uffe

---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..9ac1f18c6b2e 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->fwnode)
+			pr_info("%pfwP: sync_state() pending due to %s\n",
+				sup->fwnode, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 

base-commit: a171744d9ee20093c44ba17fbf1928bc8bb427c3
-- 
2.43.0

