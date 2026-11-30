Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022748;
	b=i4lphyZF4Q6ptb+VUNPph6ALbE5aJafhez8/hhfqohDon3tu5JzjCw0pk6YDlyhisMCc
	 7ZhfOV+M6Q7EvC0iXKbdNboXWiDJvItrjl576p6GcsICNfEYgaxp2knoZpmITHEBcZ71d
	 kanzo4bve4o9boHOKCsAOm4uWCXp0q2FcFMvJVsLVT79V6FrRQJr7j/JMCBhXjggFOtvI
	 lhxrEqfuMWZdhVMT0LrgjM/bSfNDZTjhiKCeP88sv/fWgqUAGm7HtXknJF6TuzOoZT4Ub
	 bP7zn4pRbvUKQ3OfRNJkEb85C9kouEdWdv1KDdKISMWp2onKMPU2NxDAqUXmqDOJNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=;
	b=S06v10Btb2Kme6O0u7T6AEFM1N8E3A6+DUdBLU3UUbFshaY9RTA1SHADypBe+cJOMAor
	 f+PA/wY5tzukj2JXqJbVg3nYEt2PUeaTx0wwm3YNVoL7IxciPk33Giys0V48o8v4LYTpk
	 jPWALbGYwxGKOlL0WRBPlP12COgUJ4IW30pURyYPckCMJ/7jr2iWGU/BROilXIir2TVPS
	 TZVJ9apNEtnchKGT562mTAex6X4wBzebPGBEun43IP0zKFgrER8JWzpzsjCg2s6JkIY2F
	 LExtrUsOXfDhKv/AJiA3+8AJLGmr1wl5T5UN2YMhEX6tOYrU59I6wJLWcfgvXuLOtjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UXphdW/L";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H7411Kfw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D31F606A69D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D31F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXphdW/L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H7411Kfw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GMGP2653352
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=; b=UXphdW/LHgPgkYn5
	7dzBzGunVkmqE9GQewbdzqnQdMVEVG3Z15vuk4ULoDhK2ej9CQ457i0ZRkjb5Lmu
	GDXo480eG3/wRohsZVFQGaohf+CtME2jQ1bAPU2ZlcidpFQWX2pAYf53gMxn7kPw
	Zwbum2HPZ5I1pYss1zmYnlt6gZYnDNju4GkcDPZ83mL0WywgaXaUdwA8zJf3Dyqt
	7Gc1Ps4D69NXWJbcU29Yv8X6NQIviGbY5GA1KsDIwLr67Af3GOrnqT7mL1NahfBS
	XIgplzfxGT7/vQopCtxaLf6i3OMY/uzixoFI5UQuxAyLwVO4ayXcVDb3ulIPt5qH
	v+CyIA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnendmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:26 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b8cef34b43so11029373b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022746; x=1796627546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=;
        b=H7411KfwrOPVyBA6eYZseDVnG0c1LCQJ8yKXr2gygpzfvzLnOEAd9aHJV/yyzq07It
         fcZWCJ5bL/RT/xKG/xUG1WtFEJseWGA5Ja/qoJE0cG/7/FTWC4H/uehbyVdG6IJkgRYA
         0TgV4jrj8XhXBfJasZAGSwzBvspcyHlHFSAhc3tf+D80ytGESi3ggorwoPna15Tva75w
         xDyLwTOeogzEOYyfvXjnkofhUPXHRA8BnxP3mZarPgErXlcvUwqXRepgTwI5OPf20Yj6
         7kn/LrbPVvDozGgNbr0wC8utviEQPZDA3AW6C2L75l9JIIheaRxyX5z6IHYKDEMU1ABZ
         z0Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022746; x=1796627546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=;
        b=vQqZ8iiIW5/Pph98sRhXql3bDeDTXXShZqRz4n7tW323iJNQTGqYbJuSDUpH4wi1ZG
         fBrO4i5CxVg+fqzRm+GlWy3cE+CkWTfFB4PCcjxebxLo9iiDZsxSKXfqaCDNekhhFrXY
         WwM0xIxjfTm9pzn+RsZ3b3TnbYtEGCo9vr3uRHOYIQ6VLDrPRTLHqMjPoR0kTDbjSUDs
         XzTi0ZjVucSIy0JstgLZhWxYvDszUby6n7oP2p/WERo5uVC+ItL25j9v0mhPBS86HynA
         wH7qOZcFLKpRY57nQM1c8WGdbiWhhPt4go8YHui7ou9grBrEzTdL/a5ciA6JRt4CaZEn
         4avQ==
X-Gm-Message-State: APuU4Z8t7uB7gi8udhWiA7pZhXl1NwPgzXEFgAcofC3g7DQZWLvRPrER
	/405xckTnmp37EoFrrUCaXoYdgEz0MLUtL0hLyQLB+cacLoI7eHjFeRsYwq++mSUp8KQzcvPXnc
	mXwOKIK3PQxhZ4ElBF7QOG8q8hgbHjTjqKI07U3ezM8jmN5IihsRKCTKwrmwsKBm4w9k=
X-Gm-Gg: AZFdTZcE+0vshD/1fKokmUCrySAzR45lmYb/T+2j289BXhxGJiV8wWSOgvm7MSkgYPd
	L2tA4fuIuWvWZia2ICq6AD3mS48Mv7FjqOj+K/CWK+/uRILfjvokhqZXYKv3PwQhb9V8o2AI1rn
	alsP5cwgIYexZaITG0j5pgMtnFnjPa+6Agg3q0VUJzJgBX2a2I/MurtJqEffPS2Sxk1wIR2YYsz
	BlxvqoDcV6H/J+F0C2t+cw9yJBd7HaSqSmiXkVdU5Abye+Sb8Wr5t5ZEcTkr8tgsKIoTnenWC7k
	8/7s5fXyC63YuwwW4ueW8i1d4IpiaT5C/fuCIg1nWo2PZ12dIo90ptOgzF4dTN/UiDoKnvQsbRW
	Ipyw4M7sKs5PB0wqKRvDJJwoQZGa7zqOk1HGHW0W9hEK6QKupKDGAM5esJkvBmyMWlqNT2GfM1s
	0nJCLRmgHgJ0cYVepX3B+/AhbKIdMbFVtiBTw=
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr31415042b3a.42.1796022745626;
        Sun, 29 Nov 2026 23:12:25 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr31415003b3a.42.1796022745069;
        Sun, 29 Nov 2026 23:12:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:24 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:30 +0800
Subject: [PATCH v2 2/8] coresight: tmc: split ETR buffer sync from hardware
 state readback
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-2-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022725; l=5302;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=gRoZQLdGrEPdQWPfGGZ2dU5uB7hEiy52AUV21C/YpNk=;
 b=pWFBQskRJ2Z4dShdQA1LKbuT6C4m4kNWW7QdKcI/ZXDEFXGJQd9/OiCQKOt62kmHB8yEQU93e
 r7Itterdb2JAhZzSpsKzl+ApsFBA+RmVJq0VOE9HQswcAl9Z1X7Zscq
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: ukyf5l5DXhwYpIF35oKnunQpe77jMPSJ
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d21da cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Bdb5H6vzMyk8F2SUJDQA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX3/rZYFD72j2+
 p6gcMeMHnjrF2I5uaxNt+tuSlF3SkMMyw+Yi2DXFILF7ZtoRWlhTb9Jil+N88MzkKDZYeDf7vDB
 PkjMarCv4g4mziNC9jIp36LZ/YbxEB+EvPlNIfiexSPSh/DRkF+hK8gmhi+5asAYOPVKcKMI0qn
 Jl6wDYSWOXrdQzPCRFo4v0edGllMuDMIHarv35UZX3WxC+Wb1GehkQOc35yJuJy1R4w8WGFAqgk
 7kEYToYkDICQ/9BFxq5MNzaEIJxqFDjb/06ZuOfSO1wQK82tu/SiWKvz9QBJUzEqYvGTQ83adZO
 Ol/OcX137FS/v2I7O129cPAlsRo+yLK3m8TtVLexhBRehH3VB0GXOWY2XbK6bjmvTOFRN1nNNvw
 b8zUNPQCq1EH2CJsWVhzI9ilMBoftvHg21pOj2pihE92WAgYRsKvpCpXxei5W+GdCDFvxbbWnPe
 10pw8HnsJ4jOzvOpKfA==
X-Proofpoint-GUID: ukyf5l5DXhwYpIF35oKnunQpe77jMPSJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXwKrIvzyvaCQ6
 5vifZe4As0Vw3cRjsWYFkiNYozQ3/Y9iQVTOxw9NmT6ezQ7+CP7iOkxgDwZ2vUCx0QFyI5GuNFp
 CU2ZWypsU+A0IvbE07yffLPLynrRfD0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

tmc_sync_etr_buf() reads RRP, RWP and STS from the TMC registers and
uses them to update the ETR buffer offset, length and full flag. The
register reads and the buffer update are independent steps.

Add struct tmc_etr_hw_state for the RRP/RWP/STS triple and split the
sync into tmc_etr_read_hw_state(), which reads the registers, and
tmc_etr_sync_buf_from_state(), which updates the buffer from a given
state. Do the same for the sysfs buffer sync. tmc_sync_etr_buf() and
tmc_etr_sync_sysfs_buf() keep their behaviour by reading the registers
and calling the new helpers.

This allows an ETR whose RRP/RWP/STS are obtained by other means to
reuse the buffer sync logic.

No functional change intended.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 52 ++++++++++++++++++-------
 drivers/hwtracing/coresight/coresight-tmc.h     | 12 ++++++
 2 files changed, 51 insertions(+), 13 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..3f1b4f5b011c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1019,27 +1019,31 @@ tmc_etr_buf_insert_barrier_packet(struct etr_buf *etr_buf, u64 offset)
 	return offset + CORESIGHT_BARRIER_PKT_SIZE;
 }
 
+static void tmc_etr_read_hw_state(struct tmc_drvdata *drvdata,
+				  struct tmc_etr_hw_state *state)
+{
+	state->rrp = tmc_read_rrp(drvdata);
+	state->rwp = tmc_read_rwp(drvdata);
+	state->sts = readl_relaxed(drvdata->base + TMC_STS);
+}
+
 /*
- * tmc_sync_etr_buf: Sync the trace buffer availability with drvdata.
+ * tmc_etr_sync_buf_from_state: Sync the trace buffer availability with
+ * the ETR hardware state in @state.
  * Makes sure the trace data is synced to the memory for consumption.
  * @etr_buf->offset will hold the offset to the beginning of the trace data
  * within the buffer, with @etr_buf->len bytes to consume.
  */
-static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
+static void tmc_etr_sync_buf_from_state(struct tmc_drvdata *drvdata,
+					const struct tmc_etr_hw_state *state)
 {
 	struct etr_buf *etr_buf = drvdata->etr_buf;
-	u64 rrp, rwp;
-	u32 status;
-
-	rrp = tmc_read_rrp(drvdata);
-	rwp = tmc_read_rwp(drvdata);
-	status = readl_relaxed(drvdata->base + TMC_STS);
 
 	/*
 	 * If there were memory errors in the session, truncate the
 	 * buffer.
 	 */
-	if (WARN_ON_ONCE(status & TMC_STS_MEMERR)) {
+	if (WARN_ON_ONCE(state->sts & TMC_STS_MEMERR)) {
 		dev_dbg(&drvdata->csdev->dev,
 			"tmc memory error detected, truncating buffer\n");
 		etr_buf->len = 0;
@@ -1047,11 +1051,23 @@ static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
 		return;
 	}
 
-	etr_buf->full = !!(status & TMC_STS_FULL);
+	etr_buf->full = !!(state->sts & TMC_STS_FULL);
 
 	WARN_ON(!etr_buf->ops || !etr_buf->ops->sync);
 
-	etr_buf->ops->sync(etr_buf, rrp, rwp);
+	etr_buf->ops->sync(etr_buf, state->rrp, state->rwp);
+}
+
+/*
+ * tmc_sync_etr_buf: Sync the trace buffer availability with drvdata,
+ * reading the ETR hardware state from the TMC registers.
+ */
+static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
+{
+	struct tmc_etr_hw_state state;
+
+	tmc_etr_read_hw_state(drvdata, &state);
+	tmc_etr_sync_buf_from_state(drvdata, &state);
 }
 
 static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
@@ -1187,7 +1203,9 @@ tmc_etr_free_sysfs_buf(struct etr_buf *buf)
 		tmc_free_etr_buf(buf);
 }
 
-static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
+static void
+tmc_etr_sync_sysfs_buf_from_state(struct tmc_drvdata *drvdata,
+				  const struct tmc_etr_hw_state *state)
 {
 	struct etr_buf *etr_buf = drvdata->etr_buf;
 
@@ -1195,7 +1213,7 @@ static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
 		tmc_etr_free_sysfs_buf(drvdata->sysfs_buf);
 		drvdata->sysfs_buf = NULL;
 	} else {
-		tmc_sync_etr_buf(drvdata);
+		tmc_etr_sync_buf_from_state(drvdata, state);
 		/*
 		 * Insert barrier packets at the beginning, if there was
 		 * an overflow.
@@ -1206,6 +1224,14 @@ static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
 	}
 }
 
+static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
+{
+	struct tmc_etr_hw_state state;
+
+	tmc_etr_read_hw_state(drvdata, &state);
+	tmc_etr_sync_sysfs_buf_from_state(drvdata, &state);
+}
+
 static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	CS_UNLOCK(drvdata->base);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..c3eec5e75fd0 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -167,6 +167,18 @@ enum etr_mode {
 
 struct etr_buf_operations;
 
+/**
+ * struct tmc_etr_hw_state - ETR hardware state needed to sync a trace buffer
+ * @rrp	: RAM read pointer.
+ * @rwp	: RAM write pointer.
+ * @sts	: TMC status.
+ */
+struct tmc_etr_hw_state {
+	u64	rrp;
+	u64	rwp;
+	u32	sts;
+};
+
 /**
  * struct etr_buf - Details of the buffer used by ETR
  * refcount	; Number of sources currently using this etr_buf.

-- 
2.34.1

