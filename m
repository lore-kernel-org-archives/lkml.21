Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314280;
	b=g8q6zR7uAQJMzZOMoPqcZq0Bvpy8ISgyp/oI2K60weuYI0EFwZgluaWmYXe6BeLIb3NM
	 mllplyLLDM6/7Lu43tXChsS0QJ3MRvXdjkqUqYgpZjtKCkUdw3yGe68D0nsfVfHGFcqdb
	 Xwn9ZtjQj9/y6apoy7pNndJR6n0bzykEI9X4vPfroYjmM7KJxJdTkzTgTCDcxiwM3LQu4
	 R7mgPuvSacgq6YKidlCy3/nWgSEyVa+SfCkJDIj6Muh57MqL+VH+GNDolcPJ759gujn/v
	 35aUHk6ObgCqx8qxy224krNu93RMz6tdmSVI2H7RHjVl+4DCTtPunAGVjCiIWkRgCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
	b=qZI+GaelIr+ULI5aHgAb4oep+zQyI4sdhs7037qpLh7l9eBjGkFJopopZBY9qvyB5o42
	 P8Eri/+NcGA7ht1lkJAG88sQlrEcjIBmiWD9hwqj5Wr5cxCJzJ6/HQbc52gZeNeHoQpH5
	 MbMFLynQJei96SuenDbGGM/8ophHf0Vuo2EPklI71iYsg8qdgHeERotK/2w/6zTgLUkfO
	 XCaJshVAFTUm12TqrU/f1C4Vg1uEa9T3mm0iHwxeWcb52zNbPKuX495P9hLx6sNV0GhPQ
	 CNTixvyeCNrP/BYLanu89gPWXO0YmHO0MPUmX/Eb+mbH/C0o4vtE5N471pXOIgKcGlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bguvrBfm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EqbeMZBR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6F1606A687
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6F1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bguvrBfm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EqbeMZBR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmdEG2625371
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=; b=bguvrBfmUyKAnUTA
	zQ2CaVcQmRQF8apIJrkp290h35X6+tVy0W5VbX8aqOD+yirTo0LypJBOyS5yEqnH
	k0mo5nmkw1FN9IHBxGMOgHN9A6w/lKCtzMbbRm9SrjrZDGWzXkxo1L6AlyfWkf8D
	fAdbk2vyABWu1hMy5bt8dWLzJly/XljWMffUjv6np69CHSUG+W7KDK0Ui5Nm0tv8
	TBZXp0KZ15f4CboVjT9b7CsORfxoTCMJuXQevFcR2aPA2S0cZnTn2ZtG27FigO8i
	LgM+aiPvhOEp3UiVCw+40+c4j66/vuVkOIHRBnskTRfprzmBhJr6barDGCTZ8nx/
	/Hajyg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2acwc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:11:19 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a05a4396d2so1189b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314278; x=1796919078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
        b=EqbeMZBRvqfPIygg/q2ZpGYESGxZyANvJhCm8utTx2v5fpSZMMYQ/Yh8KFLssNSdNh
         D3gSvPSUz1dqXOCCh2YwOM5U6WMvVoTQXGhHMoj75KVCs7UN2ZkWjVHaH4qkV9KzBSSu
         NB0BWGq0mcUPa9h1qnCnnRfbdGYAa8T0xllybXVGkNXsIhZuUowhhUure0ATi0K9heXH
         AF9C/4991UAH5wVNXcuXvKeCOMLEE/6shH0RWEa3QRD9h3xBZPDKCfRmZI8uKUTGmqJS
         SoHmbPLYlCKdAAxA7xKsYzjmEyfNhjNQvCOhBeK1CXpnyPlOJDpzFpVymkEFBYfBeJty
         7ySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314278; x=1796919078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
        b=Mj/i59BfprMSAPPRqeU2k2sIwah1fBlZfPPlx349ul7D9t+nqNALvx3hWDn/4Ek2si
         i7RRiBo8kxPOeGs4WXJYIysxFF2U2nHXEgAcCzEtAXH3i9wD9Wuoja4cCYeHGt7I58cJ
         ChDnnLwrdyjpknwG7wDOYQ7mtaVPAcOtaz+jhzYHrsdJ0jltBJKJdonkIiEWeGxr1uzZ
         kLgeh752vCit5M1DhPn9Q5Ed4RtfAmDMC/gIfLE8JUWvOg8HBH0DG3RT0xhtgNcikPW9
         orFmUVErbaS37JMJfV4fHVcXtHS5ZEAYrpTq5iq8PHUjNEkzNhksLk8FcQzMXNTLXvmM
         /SIQ==
X-Forwarded-Encrypted: i=1; AL+hErF/5YwCn5nazlZ/eAsDe75UTEov6fwJe+8V/6GXx2dyg3hsYrnLja2bfbqJkVIa8fdxxutGFh+KeC4xJTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J0a3hYwPI1fDLkzfqCgZVy7bYk7h9gcUkEbmnpvmNqVMMT0HT
	0MjNhLLlDx4ZiaZw3CRujSa8fuT3pC4Xcqay6IUe/E8DBv+0I2iviulM5omkvlLu9gW0/TSE8r3
	WvZ6FguxaoHK9Ew7QM+PgeExSZDQzLZyHUnFvbjiLPnuJece5HM443/4sQeOjm5Glr18=
X-Gm-Gg: AZFdTZcah/LePalqwE8Sq1odkQ+r/JrSuSyXRy0H9856SgjXzv3JLApkSgMsEOQplXC
	Xlp1ilX4CnLeXZ6eXtvWHtK1jY7YcNzsqyyrcxaz+d7Ft+2L7aCN/lGCS2ZP0j38vOWWafXJVNm
	3GJdUqhHTdp7YbWl424BUlONEboiEhqkXmqLBQ353igEZYvKJWc1JnYiTPtTTxFuY81mABsOKLN
	QRk9vJUt+Vy47GGVXcuHU0wnmriKuoPC0i6EnfTK/5XRsy0azlhBFQnefWs+NXcVx6mjx87e5LM
	5j4DlhcP54/0Mx02DJG88LMDl2WcZYfSWdq4pSqm27R2MIjmc1EANtxXe+U3YkpbMIjDpG15ekZ
	6vSSgfqI9kzWh4ieX2JP0x4F2vX8N2msD+x/8zBmH3Ul1sTYsdbNEliooOHvDMQdErR9afNXJNi
	KBHKyv0BJg8A==
X-Received: by 2002:a05:6a00:c1cc:20b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8dcc49f1f37mr1768059b3a.16.1796314278474;
        Thu, 03 Dec 2026 08:11:18 -0800 (PST)
X-Received: by 2002:a05:6a00:c1cc:20b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8dcc49f1f37mr1768028b3a.16.1796314277980;
        Thu, 03 Dec 2026 08:11:17 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:17 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:53 +0530
Subject: [PATCH net-next 2/3] net: wwan: qcom_bam_dmux: use DMA transfer
 size for RX packets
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-2-abc2e80a03af@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=4729;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=4zJDwPiQ2Y5g0jB3p1Vur9XWQ6cI2I6g8YmKBPD78MA=;
 b=LflvObbr0Y3KzVs1zZITcnqXkz80gBhJqVaO5Q4LkQDDFZnVmhunsDwuurQAwMDMfa6Np5WET
 jva0XafiMQfBsEvOPcgCzTslpn0csYCBksY3ZUovnuUATjV1Y1+vbou
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX5ttcaPukqRXA
 sabpQqFgIYGD/2OUgdGN731Wl3LuH6Jlev+qvYIzcysjptg138+n5Xq7Cs9L2XpFUL0B1oxitOV
 r1Q6rPNnulL0d2WJhD1FgbolnwZRwxsXmFHaoxm1E0NfVDp6ez9XI3t/QkU6VQc6iBUJ8oZoWew
 WfIoxHKtnnrUYeamcdZf+HQPi4HgPvBNlIB/OtTjtTbJ514km0Ddk3KN5pEDXGLfbpAEzmFHS3/
 UQnMbdoqEN1L+veUkWwP0m3S/B3sG8oVzDj0XioKSV/wpzNITrhVga5XVQXCVDwlIkkRd6+ARM6
 uOTntfmaBDqeZHO9Hj9TaB1dKBVR0YWZeqdts7s+Ila1KGGBphDjp2dXgAQu+Buiads62oTEL3/
 fMLkjSBvuNCZZs2fjqmoIpgmyi2sGTBZ7hh6w3INapNHo3SsPbHqrUc75EcNHo2tIUYhJ3eZOZt
 6YMAWSKuwBFSdqfAb2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXztZ+MKKJWXJ5
 PA0qHoQb0WYhx5kAzj3a3cOZ4gptJXEDbXtpMqwSVq40h7YSGTP0kOcPmc152MTp/qe7LiXSqut
 4sb+jkA9xhVgzcq+mhJncfvbbaVyilA=
X-Proofpoint-ORIG-GUID: 9trYXqdt0-OxZbJieonG5ojde6KRofGU
X-Proofpoint-GUID: 9trYXqdt0-OxZbJieonG5ojde6KRofGU
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1194a7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JArnCqfNtgMhqekc5IEA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

With QMAP, the multiplexing protocol handled by the rmnet driver, the
modem sets the length in the header of DATA packets to 0xffff. This
means that the payload fills the rest of the DMA transfer, which can
hold several QMAP packets. The driver treats 0xffff as a real length
and drops every such packet:

  Data larger than buffer? (65535 > 2040)

Get the number of received bytes from the DMA result, and:

 - drop the buffer if the transfer failed or is shorter than a header
 - take the payload length from the received size if the header says
   0xffff
 - drop packets that claim more data than was received, replacing the
   check against the buffer size, since a transfer cannot be larger
   than the buffer

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/net/wwan/qcom_bam_dmux.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
index e1cc3038a724ee2a3eba4a9d97715f1f5966452d..a7d05b1b8b1230d1d54e9a7abcbc16a16681797e 100644
--- a/drivers/net/wwan/qcom_bam_dmux.c
+++ b/drivers/net/wwan/qcom_bam_dmux.c
@@ -30,6 +30,7 @@
 #define BAM_DMUX_NUM_SKB		32
 
 #define BAM_DMUX_HDR_MAGIC		0x33fc
+#define BAM_DMUX_LEN_FROM_DMA		0xffff
 
 #define BAM_DMUX_AUTOSUSPEND_DELAY	1000
 #define BAM_DMUX_REMOTE_TIMEOUT		msecs_to_jiffies(2000)
@@ -467,7 +468,8 @@ static void bam_dmux_register_netdev_work(struct work_struct *work)
 	}
 }
 
-static void bam_dmux_rx_callback(void *data);
+static void bam_dmux_rx_callback(void *data,
+				 const struct dmaengine_result *result);
 
 static bool bam_dmux_skb_dma_submit_rx(struct bam_dmux_skb_dma *skb_dma)
 {
@@ -482,7 +484,7 @@ static bool bam_dmux_skb_dma_submit_rx(struct bam_dmux_skb_dma *skb_dma)
 		return false;
 	}
 
-	dmaengine_desc_set_callback(desc, bam_dmux_rx_callback, NULL, skb_dma);
+	dmaengine_desc_set_callback(desc, NULL, bam_dmux_rx_callback, skb_dma);
 	dmaengine_submit(desc);
 	return true;
 }
@@ -500,21 +502,23 @@ static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gf
 	       bam_dmux_skb_dma_submit_rx(skb_dma);
 }
 
-static void bam_dmux_cmd_data(struct bam_dmux_skb_dma *skb_dma)
+static void bam_dmux_cmd_data(struct bam_dmux_skb_dma *skb_dma,
+			      unsigned int rx_len)
 {
 	struct bam_dmux *dmux = skb_dma->dmux;
 	struct sk_buff *skb = skb_dma->skb;
 	struct bam_dmux_hdr *hdr = (struct bam_dmux_hdr *)skb->data;
 	struct net_device *netdev = dmux->netdevs[hdr->ch];
+	unsigned int avail = rx_len - sizeof(*hdr);
 
 	if (!netdev || !netif_running(netdev)) {
 		dev_warn(dmux->dev, "Data for inactive channel %u\n", hdr->ch);
 		return;
 	}
 
-	if (hdr->len > BAM_DMUX_MAX_DATA_SIZE) {
-		dev_err(dmux->dev, "Data larger than buffer? (%u > %u)\n",
-			hdr->len, (u16)BAM_DMUX_MAX_DATA_SIZE);
+	if (hdr->len > avail) {
+		dev_err(dmux->dev, "Data larger than received? (%u > %u)\n",
+			hdr->len, avail);
 		return;
 	}
 
@@ -574,15 +578,29 @@ static void bam_dmux_cmd_close(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
 		netif_device_detach(netdev);
 }
 
-static void bam_dmux_rx_callback(void *data)
+static void bam_dmux_rx_callback(void *data,
+				 const struct dmaengine_result *result)
 {
 	struct bam_dmux_skb_dma *skb_dma = data;
 	struct bam_dmux *dmux = skb_dma->dmux;
 	struct sk_buff *skb = skb_dma->skb;
 	struct bam_dmux_hdr *hdr = (struct bam_dmux_hdr *)skb->data;
+	unsigned int rx_len;
 
 	bam_dmux_skb_dma_unmap(skb_dma, DMA_FROM_DEVICE);
 
+	if (result->result != DMA_TRANS_NOERROR || result->residue > skb->len) {
+		dev_err(dmux->dev, "RX DMA failed: %d (residue %u)\n",
+			result->result, result->residue);
+		goto out;
+	}
+
+	rx_len = skb->len - result->residue;
+	if (rx_len < sizeof(*hdr)) {
+		dev_err(dmux->dev, "RX shorter than header: %u\n", rx_len);
+		goto out;
+	}
+
 	if (hdr->magic != BAM_DMUX_HDR_MAGIC) {
 		dev_err(dmux->dev, "Invalid magic in header: %#x\n", hdr->magic);
 		goto out;
@@ -593,9 +611,13 @@ static void bam_dmux_rx_callback(void *data)
 		goto out;
 	}
 
+	/* The remote side may leave it to us to use the DMA transfer size */
+	if (hdr->cmd == BAM_DMUX_CMD_DATA && hdr->len == BAM_DMUX_LEN_FROM_DMA)
+		hdr->len = rx_len - sizeof(*hdr);
+
 	switch (hdr->cmd) {
 	case BAM_DMUX_CMD_DATA:
-		bam_dmux_cmd_data(skb_dma);
+		bam_dmux_cmd_data(skb_dma, rx_len);
 		break;
 	case BAM_DMUX_CMD_OPEN:
 		bam_dmux_cmd_open(dmux, hdr);

-- 
2.34.1

