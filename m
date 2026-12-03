Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314286;
	b=oqa4J8cApb6tlp079j4YLZOfgPOQuEUYpgn86Vl3jSub/FwPuJiJdzM+Y1QdBYknBWql
	 LdunLK/3etobRWqGV8QiF5x+RLgFHrrT+cbXaKYQSMhC9LGN8aaSEzyoNlkHzzt92VOSM
	 RSodG46WQ3tk2BJrZY4x+0x+iT50B+HxKDcJRZnpMWaEUcoQFhzODXk8piLuQ0xPdB+s/
	 xxHhpipr5zYeaBfBzVQhgmZs4BGW3cI52gEL9XQKpBM8WW13Ojdir5xZsDs/XpuGccdhC
	 rq5VCb5l8pYL5AX7509WgQioMOb1Y04a5SF9ikIz4uybd7wpDBoSnK1rL9yovkTMchQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=;
	b=rF7fQ/PI3l0KLLU2JwoXo87DpuiihLWq4Pf3LYZ3DEC/KXcD12SdCAM1ouUD8waj8ufG
	 hcdcDJ41XJSxQBz4cErEFBfaq11SE08oQEokPQe9bckwQ/Nxv9l6xfw34354a92QXy1Va
	 TOO67aKxlPKXAFjqdWNjvZgZcHcjbHYSGGOxSDXlJnpYXJvJTFI4u7bDXEzefI6KUhicl
	 yuSgKZDF9q/kPhifTKwg0Y0qR9/uBNtYblUVv/WjRkRdMov7ILABKZd+ioTVMqUqm8mMj
	 s9I1f/3UnZ30Y+oMkXnLLgqUoqINweqqesk6vt+GAT/wHDudF2sOLdJpid4BtnBDicg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jr8NJcNr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8JLJ2d2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3962A606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3962A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jr8NJcNr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8JLJ2d2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJJT165205
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:11:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=; b=Jr8NJcNr2RCM4/Sz
	z9VD4aR/0Vh74NP6wQajnhZjTWbegNiFNQjXWVDHK9cGEfhgpK++Ikvx5W9wuZrh
	LEBAO/ij2yrqyq7cltW7C9LmOG9TLFAPfzBAxoEssfKG56mcXEvh8v6swLjCkv95
	ROL9Jv2yMIL79sFZCbhHrj0udKA6JwGWtsa8eF4WYpaRv0BKBJZwcTN07klCStI5
	LbtAQdoCDUn5spf6qSvO+i37yoSGVA62VQ8gk6xq3gw2yP2CQGS7UVllY0YyNiih
	KnwChur5bZoN8m0w80g0lS4XePaqt5gnSs6K0EuC5L+9q4Y5gPrqScRuTq+bCPap
	e9Mgow==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a6v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:11:24 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8dc6a7e891aso1761b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314284; x=1796919084; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=;
        b=X8JLJ2d2zihvxRhA1uEcLePT0k77OXZWdyPNq9BsYGbzFxl7H14/PDQF5W/wBz0fLW
         MMsRLy6MXQrlkGLWZvALkI6gClTvfmuCMraK2En09o80qFZyykgxQaRk5HRTbaTeqG5U
         R4i8E6tz7zWrAOkUFcv//ndbe5Bo4OOCX84y+/OfSITUFu/2SKAVOqspQb1bM5qqUW+1
         fq5QpkmZmnpDSkMY83GH6euXeLE3tjAAnmS3W8ag2Tdx+FWPr9G/GwhHnrj82u7CJ9i8
         8vanAGhC70dt3Szoj23J6qh6Lcvr2A6eCfx1u6lhn3TiiDZ9D0si+gOqkdh94Fqe6Zcm
         mNrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314284; x=1796919084;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=;
        b=JfTX57coPri8TMrP1xvKYVj5ew2kpZKUbkTzDSAhNMoptNVjWDc79Tt8xyl54fQbHQ
         eAvuUqPqZFsmFxXIeUt/iaZuKr1PXZfd/mll9xBWRoRMN05Pfzk6eNV6qWgdJHS3/kPe
         +qFOKy68CuSkrHx8//6bp3a8uh6irWT/zoYoGHaqv81HlU5MZGHnz/U//v5Bf8AN8m0n
         /JsVmFsQlqWHHl/q/T2Ap7jtCjBgRa+rxZ4cYMJeC52evBXDGT7D/Mewi9SqN2Xzbekv
         dw1u4LuqFNF/bvAW0OwKmWl6vD7GhodTrGBm8v3Kv8wh+ckEvCAmfsHS5j68TucssXlK
         ThSQ==
X-Forwarded-Encrypted: i=1; AL+hErHG2LFjeca8NG9ynAp6Qr28kQgdRVjHADClumH2YudbqgPzo/G4hcDL1ejNIsWZxoh6KdqOd4+qtZ71214=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HyNR1fteb3wfA5rsUtt0xi0TRpLVMboscwXzhmpAky2ZT4N33
	cEOzWqiw77hpM4eRZlOEbKUa1iwZxbQMpH2OmH+vBAp2ww5+hHaKk+kLZtfwOuMooXO1SFDsQlR
	o9aWOxYj9vT02O7V+WWWHnHd/djINcBk0CTty/XLtnz1O8+f8bzk4yMbgAOh5JV1MvAA=
X-Gm-Gg: AZFdTZfw2FZFq7GOuOdAJ/4kjklmdyCQ4Atcyz2jwUN/VweVtqC0X/uPmm+SiMXUhJv
	Y1ND0wEszR1VeCav4gBS4ov+Ks5NeEo/yBGo2Kx83NZRLMzxdLyJFr7HnqCAYQ2uq0QGdJICSdf
	LT2P8jcpU1m6dwskBJgtQvxeFTVerKO1hmEL0R1SNHsrD8GedNDkCWD4fqjl+n0xl5KQ6MgKTsT
	+sC8TZP71HVdxieqIEMhVUed2hrb5eHBBTONf+7DrWKVSlJ2HirTQrlB8z2qudrcQK4SaMKy5Xa
	CXXyJ0pAKS/SwsPuzcn6C34WSQFSjUnKdeMvITElSw4ExO9zwpgOdxfXxmmeenquXAE8kEV7zJP
	URazSXgCI58e9ip2dhV5O7Qe134XXhqjVdjdQ1Dfgu9oUKuN/SqVwKjra6KLpSTz0wXIwdYoiBU
	7SujRaUlkZGg==
X-Received: by 2002:a05:6a00:1911:b0:89f:2b65:2a1 with SMTP id d2e1a72fcca58-8dcca636a02mr1620887b3a.8.1796314283779;
        Thu, 03 Dec 2026 08:11:23 -0800 (PST)
X-Received: by 2002:a05:6a00:1911:b0:89f:2b65:2a1 with SMTP id d2e1a72fcca58-8dcca636a02mr1620866b3a.8.1796314283272;
        Thu, 03 Dec 2026 08:11:23 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:22 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:54 +0530
Subject: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=2855;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=LeZxAuAXlvbglAvO4nDz2/99cmcEnvriD3B3dW8Pi+w=;
 b=9oFhESqhNBzsP3AcaZQACJ1/JkpIOLRcUxDoS+5KqwVn4DhCsa//XzQwiHQvwYq5DB+0tdSgy
 VbvT9jyKypMBqudAnUHjhhHaRWr5hLrSDTPVufoNY9aUNQnH9LD50Io
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1194ac cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Mw0BT7xyJJOBBMxq2-oA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: JWWRpJ3SpOuoadvAClQE4RY-W4oh0rzw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXwcSpZ6KE3JjX
 UrgV6CKz2vRjCSqEevyw/rbgVv0z+KVcadsCMvYxt+b6bhof13RVZT0H7a6Ec28AQ8oxFvIT/c8
 QLSZ8Y2wOYkfpcTrMnE56RoR2R5Rm94Kl1HXNU1N6eTDOnhgmb+QtEVGxcdp+CIo+eKOYGIz+JO
 +d4GCDhmHIkws30DGkltFwkIVM6LKR8x1t4otrnLyCt8AO6/egYmt+MsjJDI1ekqSP0x+Mz57zi
 AoE/IZ2MmNZVWHenxVlt40jAeuVHqZwIQEtm2VX5MwtR/5NmWWmoTFHlESV0Y3jOPYI1xgAv0rN
 7+qOa+pJI+e48YrAxBSh+2IEBrwUJ6w/FpIVCDc0e+rTleqcj7DQXpQp0sHC9ZuIKrB5fFMsSex
 bGQ8i+Z22xRTeS9pzalZya0wPlgQdx/I9MtsBRbuPfz+kHLI2QRwCORRe+vgcPb94WgW5iHnczX
 MV2VUI6aCPykLNOZMWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXw4WhIqkgdkSO
 536qMLFxJxP322XKfPkDoMqxSEO1aobWfXQLZv1nBcUK2IYfrLH+8qzHhkc2Cz0EZct2dOtpCwC
 L5nohIt0fKSbyGMIw+ShBgIGbW07nDM=
X-Proofpoint-GUID: JWWRpJ3SpOuoadvAClQE4RY-W4oh0rzw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

Newer modem firmware can use QMAP to carry several data connections over
one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
bit 1 is set in the signal byte of the OPEN command it receives. The
driver always sends 0, so QMAP stays disabled.

The modem sets the same bit in its own OPEN command if it supports QMAP.
Remember the bit for each channel and set it in the OPEN command sent to
the modem. The modem always opens a channel before its network interface
is created, so the bit is known by the time ndo_open() sends the OPEN
command. Firmware that does not set the bit is not affected.

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
--- a/drivers/net/wwan/qcom_bam_dmux.c
+++ b/drivers/net/wwan/qcom_bam_dmux.c
@@ -32,6 +32,9 @@
 #define BAM_DMUX_HDR_MAGIC		0x33fc
 #define BAM_DMUX_LEN_FROM_DMA		0xffff
 
+/* Signal bits in OPEN commands */
+#define BAM_DMUX_OPEN_QMAP		BIT(1)
+
 #define BAM_DMUX_AUTOSUSPEND_DELAY	1000
 #define BAM_DMUX_REMOTE_TIMEOUT		msecs_to_jiffies(2000)
 
@@ -90,6 +93,7 @@ struct bam_dmux {
 	struct work_struct tx_wakeup_work;
 
 	DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
+	DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
 	struct work_struct register_netdev_work;
 	struct net_device *netdevs[BAM_DMUX_NUM_CH];
 };
@@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
 	hdr->magic = BAM_DMUX_HDR_MAGIC;
 	hdr->cmd = cmd;
 	hdr->ch = bndev->ch;
+	if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
+		hdr->signal = BAM_DMUX_OPEN_QMAP;
 
 	skb_dma = bam_dmux_tx_queue(dmux, skb);
 	if (!skb_dma) {
@@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
 {
 	struct net_device *netdev = dmux->netdevs[hdr->ch];
 
-	dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
+	dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
+		hdr->signal);
 
 	if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
 		dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
 		return;
 	}
 
+	/* Use QMAP on our side of the channel only if the remote supports it */
+	assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
+
 	if (netdev) {
 		netif_device_attach(netdev);
 	} else {

-- 
2.34.1

