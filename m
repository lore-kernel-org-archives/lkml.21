Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020224;
	b=RX94ToZaqBt88MQX7PKcis7Xl3RKmi5stYytT481yWrRKTYUtDf13JQUj2Yywa8B0IZz
	 L1zZSK+SAxF/fSPKquN65un9cjkcVZt23osMV0NGgkY3FtLlaqono89qW3hvCzLIIU6Ic
	 23HvlF33y81TZbRvuatGK8UZX9dI6IwChYoRRrS40Q1iG78lQKASwbSCH0HxEEO2oOkMJ
	 NJcXD1szg71TTAy+QfjTZynziUHWHMZC8asrG6uzGOTfXobeQ252LU/HOCg9SOnzYIFmA
	 S7KU8iMdZyG935Qu9tC/NA6Bm+iQldfX3ZaAa1AIvErjDjzCnlwB3yJT6d66YW4a0gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=;
	b=F9WBE+xnvcYv8Pv0InCPUjq7gaf7bkwoaT0x5+cRnb5Ueq0IM0zCnhyghxvB6AzU9lj1
	 mNTdKOt2AESkPybTyhgNhzmhcXGCJBCaNUkF4vuteeytUF+oBttjfzH45d12Q+uDpVmw2
	 dgGNNn0ZDesMZ12QeM2dv4e+YQr3RaLNdKDgHVmJpG7A2H1AROhY8YIYZPm565+3Rtnyq
	 UayQ8tKOon0dP3PzGpyd9WHVMqpA2tBnRP6xebq88JxqNXgUF4KUWbC7xEak4N262ptJz
	 Dihpu3hpx8dp0CD+aevSiXnf9GgGnSOaYlWHdRbu2wnMQb3ojkCaOwZfEF0fucI25iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WU/emnnQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEKZw3Oc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E237606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E237606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WU/emnnQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEKZw3Oc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLJg1808463
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=; b=WU/emnnQJl+eEku7
	DY3yl5BxOK8usVSyB7uQE/yjtPmedzhgqWUyIpgZaYbgmqeb8FyFgtR21Km/mq3j
	zOeOO6/cZsTxVxYOkGONix2EQz8rNQBMfFM0JYoRio4NrPRTGz/snsTL6ARC+9Mv
	wJXWTY5fisAJz8VqNz31NwUZf/E/wiqHs2QqhHbEYrV8vDtkpieW1RepmDjG7z3j
	MRpOl/U1h/p1fOJV9X7smQMTtaO7CFgfb4YG+zi1w1Eux80RN+/Q4KoSO6QuGtpA
	LzoHpidBFJMV3323jKop6BDN3gBb17x2Vp17V39Xj4qpV1pRDsLEtwP9XJvb+yMc
	0ullvA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u4yhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so8241179a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796020218; x=1796625018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=;
        b=WEKZw3Ocji3bkLzwjTeQoJR1ONlTytpjOstS/6K7sWVsUqyuKdRgus/D8yJzeGTMC7
         wyElCSDvV86cDJVLk8ql+ji17/e+imJqGxbjI4cSmXYPoX1CLRqMX8tsO1BoxlLukQrY
         bi13Me9LRK85a3IBbhoiOOekbPcc3mvKmUZnFQ7S5xyfK19cimmFqCJqtvQkdS5IZCRl
         oj0cDsAsL8U7E+3DerdbVXIsnR4l5HFcBm6Iiv6qZJVnufCCz5UWgRc6SFK7hfTTg1LJ
         /IEJG2ZNxPugVOR+ugA7CYxW2ydPLO1XdT9dcFLwWtl0+bY3jykodCnHfHkM1qoAab9E
         48SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020218; x=1796625018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=;
        b=WYZbJR81kUmS1cSGoffwjz0dTzrWrwG5OvhuPhgIWWzjKOmoQjw4ax7c8/EW+51EDO
         I6jpNoasJyaaKVEZw2Nq6ZXBzMCvJG/yLUmxonmYCwC8gw5HLjKJmayEBgH23aTq/c8G
         hqHCxn8MINNlTPfZ9nDaXfSaRO0gck/hBezDiX6c4zPvuP1b7y0k+rAWpMUtkHzA05A5
         d4xe3MuLl95I2IV8QPtTuinMbXDf8uzkTN8Br6SWE4/L/+5RMdJGShtceoFB24M5DPbt
         COXb1+yCI6ZaF1kID1iSNxizgqNs1iyQbwXpfFUKsx05Ov4ERoA1JmYj+CVKwoOcTzE9
         Eg/w==
X-Forwarded-Encrypted: i=1; AL+hErE8Iy68rwHBz5runG+39jx/pTIrt/3zNImEvayr0i4K33M1jqzsx8Qctz6blH7iAbFqaV5hgGtBsH+LHZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z90F+gVUI4om+zog98lrWp4GaRLUPkzy0AQi1fTr0z7rK75eWEn
	RIYClVFtL8SP5bz3TB53WubEDOukG0bgnPkQDTEOcOoWFMYpHy+PaNqZJb2WxjMg6q9SzzAqiae
	CCJJxPzxhBzTlXKAgLg0T4+uUstV4jOBz60ra9N6jc1GuEXGtcDwx1WXAMEgT3PFWAyA=
X-Gm-Gg: AZFdTZcbsFT6JZUHZwUNp7n0a2DRlgYGjEdyCK825qDY96TygZ7AnIuHDawmPB8YOzh
	vuNuj1h7m7MR9M7GxzjeCoGCkCXsKdNf/4yzDsZ+jJT/OThfP0o2CvSp2VFGgCjL8d36LKnJErz
	+ZNA6DsJxneOQXYMBpnDyPWurRSU34gczq0qPwO33pExJQdCFPtSqH8WKar5usdwJm88JIfmxue
	Y8asuMu1jZ7G+hzudtJCZ6Segnz40mIPUmaN+7PaTfcrdeTBnpEr20DlwssP1UJ5hV+KCRm2xCG
	yGtzToxqHCAhltOfasAU2wLeivTyZX63s7+8kQcIVimAEN34NFDb+1a6ryREDqrATJby2nD8PUm
	C6h8ckWGl/FhVCIvZNG0TrTOOhll6v0GeuFBdSyhwrY0naUWWAWTm3et/PTg9voOXvbLIlDIeQr
	f0yA==
X-Received: by 2002:a17:90b:2e8c:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b41c8e105bmr28440660a91.17.1796020217758;
        Sun, 29 Nov 2026 22:30:17 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b41c8e105bmr28440615a91.17.1796020217032;
        Sun, 29 Nov 2026 22:30:17 -0800 (PST)
Received: from hu-mkshah-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50553850a91.9.2026.11.29.22.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:30:16 -0800 (PST)
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:00:02 +0530
Subject: [PATCH v6 2/3] soc: qcom: cmd-db: add reverse address-to-name
 lookup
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
Message-Id: <20261130-rpmh-timeout-debug-v1-v6-2-72c91b569a26@oss.qualcomm.com>
References: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
In-Reply-To: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Navya Malempati <navya.malempati@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020206; l=4099;
 i=maulik.shah@oss.qualcomm.com; s=20240109; h=from:subject:message-id;
 bh=XdDlyx4VAwXwHIqmkORqlhv99+xF2FncddTfVcxmCUc=;
 b=piet7Hh/U6m4GLJ5e4R1EAVjJhq7mnckFGVy/En4e54Fl26RUadC/+CiOZz5AVppcXnRUm8h1
 kQHk7k5+7jSBMFKcfkbMT3+MROjALGLaWN8w70CJiO3F/RMZoyqqG1c
X-Developer-Key: i=maulik.shah@oss.qualcomm.com; a=ed25519;
 pk=bd9h5FIIliUddIk8p3BlQWBlzKEQ/YW5V+fe759hTWQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfXzmiExx4p5eQm
 kVD3FPFLRn8ZWl4YBcNGA/xn8d8zN8Nf/Oj0q7UeZxqlO6PXQNWLYDOhD30/5fyYvOc8oHPFLN7
 av4bpr/36bDuMqMcMecAEyAmn9RiUckYYAgbayPGEULSUDgsAwcvjSmqdMvICGQQOwEZ4fTL0S2
 ENRXQdSXqBeKtAnyfqtNiVkQlnwHty9imtEczdQOE8uPINOPtBvFFyrqlKowsqlzqKS9R5s7dJm
 +zedDPPBzz6eIq1SBNpt+DNk7N703AVLTvXOvo4nV+hoKS+MxAs/aKGQAqfRiP2+c3/bmKZQMYx
 F0ZcOHH4ylX8K4GGEt5BJMXJgApawT8qdJawr++24PMJyoBuGLpdLXAOY2QcEQawKfNhWJMEvD5
 Qsqz3MhUkv50uYVpBdd8E7vg+V8OPa8b8OtvXLD9hYZUchuTLD3XJwrSElPEKKQnP5WuIXZ08oS
 0Ykkumha8dzbDjVIYEg==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d17fb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=1a8ZsbFLG5WLaQwJOl4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX2EAvuygRZXs8
 x51ilSCluU2xtqy0gRvEKg+oT40Q26iEu5OsShBgkdWBeocpx5c7rJ2wMcvc+HD6fPdSwdnkLRA
 USsm/H6Mx8NZtngCISxtEQ/c/h8nRwM=
X-Proofpoint-GUID: YOFaVar-3a_7DYz-dYYGECTxfTD6JuV6
X-Proofpoint-ORIG-GUID: YOFaVar-3a_7DYz-dYYGECTxfTD6JuV6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025

RPMh resource addresses are opaque 32-bit values. While the slave ID
in bits [19:16] identifies the accelerator type (ARC/VRM/BCM), the
lower bits encode a resource index that is only meaningful when mapped
back to the human-readable resource name stored in the command DB
(e.g. 0x30000 -> cx.lvl).

Add cmd_db_read_name() to perform this reverse lookup by iterating
the command DB entries and matching on address. Unlike other exported
cmd-db APIs which go through cmd_db_get_header() (which calls
cmd_db_ready() internally), this function iterates cmd_db_header
directly for address matching, so it calls cmd_db_ready() itself.

For VRM resources,
which have up to 4 contiguous 4-byte-aligned addresses per resource,
the match uses VRM_ADDR() on bits [19:4] so that any sub-address
(enable, voltage, mode, headroom) resolves to the same resource name.

Also export CMD_DB_ID_SIZE so callers can size their name buffers
correctly without open-coding the magic constant 8.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 drivers/soc/qcom/cmd-db.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 include/soc/qcom/cmd-db.h |  5 +++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/soc/qcom/cmd-db.c b/drivers/soc/qcom/cmd-db.c
index f1f9d947710a..d8c4f958107c 100644
--- a/drivers/soc/qcom/cmd-db.c
+++ b/drivers/soc/qcom/cmd-db.c
@@ -287,6 +287,51 @@ const char *cmd_db_hw_type_str(u32 addr)
 }
 EXPORT_SYMBOL_GPL(cmd_db_hw_type_str);
 
+/**
+ * cmd_db_read_name() - Look up the resource name for a given RPMh address.
+ * @addr:  RPMh resource address to reverse-look up.
+ * @buf:   Output buffer to write the resource name into.
+ * @len:   Size of @buf; must be at least CMD_DB_ID_SIZE + 1.
+ *
+ * Iterates the command DB to find the entry whose address matches @addr.
+ * For VRM resources, which have up to 4 contiguous 4-byte-aligned addresses
+ * per resource, the match is performed on bits [19:4] so that any of the
+ * sub-addresses resolve to the same resource name.
+ *
+ * Return: 0 on success, -ENODEV if not found or DB not ready.
+ */
+int cmd_db_read_name(u32 addr, char *buf, size_t len)
+{
+	const struct rsc_hdr *rsc_hdr;
+	const struct entry_header *ent;
+	int ret, i, j;
+
+	ret = cmd_db_ready();
+	if (ret)
+		return ret;
+
+	for (i = 0; i < MAX_SLV_ID; i++) {
+		rsc_hdr = &cmd_db_header->header[i];
+		if (!rsc_hdr->slv_id)
+			break;
+
+		ent = rsc_to_entry_header(rsc_hdr);
+		for (j = 0; j < le16_to_cpu(rsc_hdr->cnt); j++, ent++) {
+			u32 ent_addr = le32_to_cpu(ent->addr);
+
+			if (cmd_db_match_resource_addr(ent_addr, addr)) {
+				snprintf(buf, len, "%.*s",
+					 (int)strnlen(ent->id, sizeof(ent->id)),
+					 ent->id);
+				return 0;
+			}
+		}
+	}
+
+	return -ENODEV;
+}
+EXPORT_SYMBOL_GPL(cmd_db_read_name);
+
 #ifdef CONFIG_DEBUG_FS
 static int cmd_db_debugfs_dump(struct seq_file *seq, void *p)
 {
diff --git a/include/soc/qcom/cmd-db.h b/include/soc/qcom/cmd-db.h
index 34adc04eac94..d03d64f3407d 100644
--- a/include/soc/qcom/cmd-db.h
+++ b/include/soc/qcom/cmd-db.h
@@ -9,6 +9,8 @@
 
 #include <linux/err.h>
 
+#define CMD_DB_ID_SIZE		8
+
 enum cmd_db_hw_type {
 	CMD_DB_HW_INVALID = 0,
 	CMD_DB_HW_MIN     = 3,
@@ -31,6 +33,7 @@ enum cmd_db_hw_type cmd_db_read_slave_id(const char *resource_id);
 int cmd_db_ready(void);
 
 const char *cmd_db_hw_type_str(u32 addr);
+int cmd_db_read_name(u32 addr, char *buf, size_t len);
 #else
 static inline u32 cmd_db_read_addr(const char *resource_id)
 { return 0; }
@@ -49,5 +52,7 @@ static inline int cmd_db_ready(void)
 
 static inline const char *cmd_db_hw_type_str(u32 addr)
 { return "unknown"; }
+static inline int cmd_db_read_name(u32 addr, char *buf, size_t len)
+{ return -ENODEV; }
 #endif /* CONFIG_QCOM_COMMAND_DB */
 #endif /* __QCOM_COMMAND_DB_H__ */

-- 
2.43.0

