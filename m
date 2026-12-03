Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256153;
	b=Yq6TsSXYYtEvy7yn71ymvHjWZIu1dHaWMufMOPEoZYHNo/w/hbxFFxEd+URX7DAzRRKW
	 hMhfhgc+T6vIpHeLJzE4giYLGffC9jSaYxJ+LLwTzNa1G9dluHkZ4++n3u07F4McHAhHv
	 29Kzmc1CshAUamyQ1Gl44BWYdgiLRUt9qUSEP89Fc1E05jlFjlsDhPac3ib223xvXjteQ
	 Tfw6ZewCpVTmY2kIh4KdCeYPHPGEFLUx5v5AUt7c8W5/H1Az09RPA+XxeOst92UWkz++Q
	 UAU0cxwM4Fgfptg8jyE9EtiMNf/ewabGKvQHvicCZAbVcMM0WK0swzlDnsR7oAIxb7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j6q6RlAiCt3bkuROU2Bnwm3BAXMPH75JeT2pX4vMg2E=;
	b=EK2AQidfWgdSNbqNr9RcVfjPES37hbinYI93/HIv87FweswmO2hGLjVi9+xc5jg/lfgR
	 Kvf4Zx0CWZrHlYbDjc//XviaPBm1tITal7yzuoJkKvHzUPDA5SrgyjkWpmgXYFJvZ7uyR
	 G0rAdzKxA1U9/LYzo79kR0raFopvVoFbZMxCXB+fC2eqckgb2feR6EBuC3iAm8h6BJc+H
	 mvJwjFCLFsUrTHibxQdA3ZEMwWWmDg2XLdrIt4QrhFAyAz76KE63EEh/rCiCVv2Ky7ApI
	 sTa895U8j5J/0WlzFurl+pJae8w65z1J1E6gTfl5cDUNuTC0OTEy9/Br5IsHc1seZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B04oh/+I";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0D3606A33A;
	Thu,  3 Dec 2026 00:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0D3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B04oh/+I
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LH1H9125096;
	Thu, 3 Dec 2026 00:02:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=j6q6RlAiCt3
	bkuROU2Bnwm3BAXMPH75JeT2pX4vMg2E=; b=B04oh/+I+g06XxnjmB+XG4Mf6Kh
	XZdWU8bFUJQFHNKK8UfUTAsr5fWnwOBqV7FKjMurG7sTpbQy6oVqONXFpov2qAOM
	u5Izert4sxGTADYXJleK4GH3BU1imt5rU6gIf/oWs+9b6HqhYnRSDVdllR9C1d3I
	aw2DU9M+/2AXxVWMnqy4P1U2Bc8FCeXO075vbSIUhMGB5p/7rTKHdxyoCDDjcA20
	uZ3SswdZSQ+YlcwghDgpjCG6u993tQ1uGp/Cy7JjBAyXiydAwmiIQoE8nqVIOG9+
	vDliW7flqWooHXSw3XP0LHLk1ihuWj2AbeXeHDoGHXjjVZNfVHtQY9FAEGg==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ejcf7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 00:02:24 +0000 (GMT)
Received: from pps.filterd (nalasppmta05.qualcomm.com [127.0.0.1])
	by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3021kE1873815;
	Thu, 3 Dec 2026 00:02:23 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-subashab-lv.qualcomm.com [10.81.24.15])
	by NALASPPMTA05.qualcomm.com (PPS) with ESMTPS id 6B302NS91874216
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 00:02:23 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 212624)
	id 252F8AD9; Wed,  2 Dec 2026 16:02:23 -0800 (PST)
From: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
To: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
        Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Subject: [PATCH net v6 3/5] net: qualcomm: rmnet: Fix MTU underflow and clamp to the maximum packet size
Date: Wed,  2 Dec 2026 16:01:50 -0800
Message-Id: <20261203000152.2083717-4-subash.a.kasiviswanathan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203000152.2083717-1-subash.a.kasiviswanathan@oss.qualcomm.com>
References: <20261203000152.2083717-1-subash.a.kasiviswanathan@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX4v3F2vjwDnid
 Jok2FpOTBklQRpO7Ga+OXKIha/LSFpVW7+91HuB/5ZQSsrwFGAax2zTUw2Q4LA0AOp8OBPlaux4
 MGXqhFbQqKqhvPwVrIF2jzAjaULr1Ok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX4FOss05+snjI
 WPgkUpRqd/6wkNNCb7DE6dV8dEguLO9YD3qVhit+AO4LE0vw+//5IO5vVtSu8bUbDoDAoQjUYSY
 R3NJILwdsQvJ6iaUZ4FJVVJCPRB4BVI+o23mWoBcA6JKME/R3YJJOM4gQ/7mxEdAWdP+qIWtlM7
 /X4vSoczwNYIhNQp3r+QIqTMrAw6UF62G0ldsV59BULM7aO79u9BFzxlbU9pwVmooquji9V6EY1
 nhET3PF1h5MzBc7Nd8SYkWphH9WZZBTkdyozmvvDZRRst+xlpB9relFgtJ5WViPn4WXO49ijnQh
 sXQu038fyrj+/oRVdugPo1LATZ02s3wnjbQmIaEB3Qw7i9NGp2XyObN6D7u1ihPoM82H/kYm6Oy
 aGWlyAL4DvBbk8+3mAX99HRCDLmvkuZLfZWA8KnTk6lpxORkIp8kqLrB1yShkLwNI755ZExlApO
 hGuoZGlPrDEJaY8Yq4g==
X-Proofpoint-GUID: x70JqwRQKP2hbSvZaDOP17LV3LhfBoO4
X-Proofpoint-ORIG-GUID: x70JqwRQKP2hbSvZaDOP17LV3LhfBoO4
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b10b190 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=CJtKzH9IZ1lB9C82RxMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020095

The MTU helpers subtract the egress headroom from the real device MTU
using unsigned arithmetic. A real device MTU smaller than the headroom
underflows and results in a huge target MTU instead of an error.

Additionally, a real device with a jumbo MTU makes the creation of the
first rmnet device fail since the unclamped value exceeds
RMNET_MAX_PACKET_SIZE, while resizing an existing device clamps it.

Add a helper which computes the largest MTU usable on top of the real
device for a data format, rejects real device MTUs below the headroom
before doing any arithmetic and clamps the result to
RMNET_MAX_PACKET_SIZE. Use it for both new and existing devices and add
the same underflow check to the other helpers.

Fixes: b7f5eb6ba21b ("net: qualcomm: rmnet: Update rmnet device MTU based on real device")
Co-developed-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
---
v6: Update the minimum mtu calculation to use min() instead of min_t()
as both arguments will always be non negative as mentioned by Simon
Horman.
v5: https://lore.kernel.org/all/20261117060737.2764327-4-subash.a.kasiviswanathan@oss.qualcomm.com/

 .../net/ethernet/qualcomm/rmnet/rmnet_vnd.c   | 58 +++++++++++++------
 1 file changed, 41 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
index 984c66bee863..63bbbe34c524 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
@@ -80,6 +80,20 @@ static int rmnet_vnd_headroom(u32 data_format)
 	return headroom;
 }
 
+/* Largest MTU an rmnet device can use on top of real_dev for the given data
+ * format, or -EINVAL if real_dev cannot even fit the headers.
+ */
+static int rmnet_vnd_target_mtu(struct net_device *real_dev, u32 data_format)
+{
+	u32 headroom;
+
+	headroom = rmnet_vnd_headroom(data_format);
+	if (real_dev->mtu < headroom)
+		return -EINVAL;
+
+	return min(real_dev->mtu - headroom, RMNET_MAX_PACKET_SIZE);
+}
+
 static int rmnet_vnd_change_mtu_with_format(struct net_device *rmnet_dev,
 					    int new_mtu, u32 data_format)
 {
@@ -88,7 +102,8 @@ static int rmnet_vnd_change_mtu_with_format(struct net_device *rmnet_dev,
 
 	headroom = rmnet_vnd_headroom(data_format);
 
-	if (new_mtu < 0 || new_mtu > RMNET_MAX_PACKET_SIZE ||
+	if (priv->real_dev->mtu < headroom ||
+	    new_mtu < 0 || new_mtu > RMNET_MAX_PACKET_SIZE ||
 	    new_mtu > (priv->real_dev->mtu - headroom))
 		return -EINVAL;
 
@@ -322,7 +337,7 @@ int rmnet_vnd_newlink(u8 id, struct net_device *rmnet_dev,
 		      struct netlink_ext_ack *extack, u32 data_format)
 {
 	struct rmnet_priv *priv = netdev_priv(rmnet_dev);
-	u32 headroom;
+	int new_mtu;
 	int rc;
 
 	if (rmnet_get_endpoint(port, id)) {
@@ -336,11 +351,9 @@ int rmnet_vnd_newlink(u8 id, struct net_device *rmnet_dev,
 
 	priv->real_dev = real_dev;
 
-	headroom = rmnet_vnd_headroom(data_format);
-
-	if (rmnet_vnd_change_mtu_with_format(rmnet_dev,
-					     real_dev->mtu - headroom,
-					     data_format)) {
+	new_mtu = rmnet_vnd_target_mtu(real_dev, data_format);
+	if (new_mtu < 0 ||
+	    rmnet_vnd_change_mtu_with_format(rmnet_dev, new_mtu, data_format)) {
 		NL_SET_ERR_MSG_MOD(extack, "Invalid MTU on real dev");
 		return -EINVAL;
 	}
@@ -387,17 +400,17 @@ int rmnet_vnd_do_flow_control(struct net_device *rmnet_dev, int enable)
 	return 0;
 }
 
-int rmnet_vnd_validate_real_dev_mtu(struct net_device *real_dev)
+static int rmnet_vnd_validate_mtu(struct rmnet_port *port,
+				  struct net_device *real_dev, u32 data_format)
 {
 	struct hlist_node *tmp_ep;
 	struct rmnet_endpoint *ep;
-	struct rmnet_port *port;
 	unsigned long bkt_ep;
 	u32 headroom;
 
-	port = rmnet_get_port_rtnl(real_dev);
-
-	headroom = rmnet_vnd_headroom(READ_ONCE(port->data_format));
+	headroom = rmnet_vnd_headroom(data_format);
+	if (real_dev->mtu < headroom)
+		return -EINVAL;
 
 	hash_for_each_safe(port->muxed_ep, bkt_ep, tmp_ep, ep, hlnode) {
 		if (ep->egress_dev->mtu > (real_dev->mtu - headroom))
@@ -407,22 +420,33 @@ int rmnet_vnd_validate_real_dev_mtu(struct net_device *real_dev)
 	return 0;
 }
 
+int rmnet_vnd_validate_real_dev_mtu(struct net_device *real_dev)
+{
+	struct rmnet_port *port;
+
+	port = rmnet_get_port_rtnl(real_dev);
+
+	return rmnet_vnd_validate_mtu(port, real_dev,
+				      READ_ONCE(port->data_format));
+}
+
 int rmnet_vnd_update_dev_mtu(struct rmnet_port *port,
 			     struct net_device *real_dev)
 {
 	struct hlist_node *tmp_ep;
 	struct rmnet_endpoint *ep;
 	unsigned long bkt_ep;
-	u32 headroom;
+	int new_mtu;
 
-	headroom = rmnet_vnd_headroom(READ_ONCE(port->data_format));
+	new_mtu = rmnet_vnd_target_mtu(real_dev, READ_ONCE(port->data_format));
+	if (new_mtu < 0)
+		return new_mtu;
 
 	hash_for_each_safe(port->muxed_ep, bkt_ep, tmp_ep, ep, hlnode) {
-		if (ep->egress_dev->mtu <= (real_dev->mtu - headroom))
+		if (ep->egress_dev->mtu <= new_mtu)
 			continue;
 
-		if (rmnet_vnd_change_mtu(ep->egress_dev,
-					 real_dev->mtu - headroom))
+		if (rmnet_vnd_change_mtu(ep->egress_dev, new_mtu))
 			return -1;
 	}
 
-- 
2.34.1

