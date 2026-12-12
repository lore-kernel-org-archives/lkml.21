Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057175;
	b=0X1/aFhGN4AEY0GZJd86y0pAVii8AjtnDDl19zeQvYGRk+6SNiu+Iv9yF97r4cmGFhDU
	 WypRxpCCQHjlk5fGtflPKWFRxwCX3Ubza6jQ6RzJmRAfbZ/GG01j5Ag2tbwpdMDoG4MiU
	 ECG+7R65OIPP1kq4o6hvPWzhqQAIE6sy2G9TwhPnd5AA5g6RTti3XdAfZqh6ln/exdr75
	 CX75YHv3SgXea5p2KHOxic7HYPMO3ENh2u4GvmbqEihyxIZlKphUIn+W1dEnK/qJHUgcb
	 t/asoPvnzMa0xjiA5xouo4VF5b2IEz71QKJBuR827DHtzN/RuAlNjSoye290UIK9wHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bH9mN1NZrsnwTjEtXhPIPiHDBm/vJ/4qfrHPJSPyNcA=;
	b=Zny+xMv/oDJtRtxxJr5xZLYGNu10/20XoxH4Ll/dhaVCiCjkgPauKr8AhY9eiJt/SvXy
	 9fI2dOl/75iegEt7O9FlFuxKfmgbSO7W/jwbP0M2K238HIa7BsYfy0WD4JHmy19tsVdNZ
	 2oaKdzn4/euN9+yXJcQbLeYYE5r/TSTDmDXt51O2UBKfWYPibyTfBBLI1b3g2gI997c9R
	 IJcfacmtnhf0nzIIqC/UsK6WVCP/7qcq0YoXiPGkJMuWw2dRTmmR31JKJ+c5ZCP7gyMYx
	 WiqSQLQiw+4O+AUCFG28UTAs8L2SlBi8huFDG6R+yJ8XiDnrXk7H/aj33hgWGh4Ow+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQwzMdZV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FE6606A687;
	Sat, 12 Dec 2026 06:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FE6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQwzMdZV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58xVe3809936;
	Sat, 12 Dec 2026 06:32:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bH9mN1NZrsn
	wTjEtXhPIPiHDBm/vJ/4qfrHPJSPyNcA=; b=GQwzMdZVKBjYluQAe8iAiEAzZm3
	rM9PxdHzwLCJmbU9f90agKM9Pz/IAT1jJdsZr5RUv2Z6KiKhoNGy6B3qfmuAIMRg
	VkcRFgbeWgPNJWWGiy77TFhlnd+SGlePhpqkKKouIKbNHZoCwyR06j8pt3+My6u3
	tXonVl3OY0duUMfBsQsWJctODF3Ynse4mSd6cKuinzXdYxJcbmH4zqaKIcdzESP1
	XyA94eqv4pfAIfNIKGzNrB5Sq7ciX3LE9EsFDrXZ0gW+PDXzhnIw4F5P+wtR4iL8
	AaObUu6qG9DWWjjlsHKHN54uBXPH43MpG+6R/LWVMeDWHd0j8/bkKT9cXHg==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk6055k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:47 +0000 (GMT)
Received: from pps.filterd (nalasppmta01.qualcomm.com [127.0.0.1])
	by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC6WkWR669504;
	Sat, 12 Dec 2026 06:32:46 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-subashab-lv.qualcomm.com [10.81.24.15])
	by NALASPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BC6WkJ7669497
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:46 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 212624)
	id 25699AC6; Fri, 11 Dec 2026 22:32:46 -0800 (PST)
From: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
To: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
        willemb@google.com,
        Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Subject: [PATCH net-next v7 3/5] net: qualcomm: rmnet: Fix MTU underflow and clamp to the maximum packet size
Date: Fri, 11 Dec 2026 22:32:16 -0800
Message-Id: <20261212063218.630945-4-subash.a.kasiviswanathan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX4G/Ctn46vq53
 5dFiWDbFoHAtp+EZzaSDprUKv+qflUCyrmAjJMbT0+4zDaWOkFoKpD+rQehw4dhUOvRlwXUckY4
 HikDnPr8e4VCnMMH8j37QbkLAZ2/wvPrfQeKS3bbnU7Zg++JPvZpj134wLAggLRGckkfOuxjuNh
 l09T5XLH4yDRsK3KJtj66BXKS0EsFU5XHU+7U2hrwUa3Dd245FqWPdt2Yr5E/W3EMKea+NNEYDA
 1ZTdF0vV69ZcThP/Lb6lJXiHe1gamRGSzpYGV5DVTDZD3CspJTJl95+/5MzhieLWSpImClaplGy
 AqV1MtOdIl69LdLmLybhGhvYqTnAVQlEE0o/hSjntTkvO7mIoHiyPYvDTlZLx1ZcbnsOzihoyh+
 WcPnZYa0alrRfHWO0jS76vth6MspQAFSnToeDdeCkJDqSAaRI35jgytOAiQ7B/mekRUGGq6qdv6
 AzfghUCIZXVwNg4Uuug==
X-Proofpoint-GUID: CAH2qoOjo1b87KJeKZcGjOGKgAlaDkRF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX0wosjKRsPBwj
 a450JBtgI0KsWU+uufjYMm9JikAHvtSvSjjRTIGU8GMq6do/oDW48lYpaCFM0Nrln5GGhZ+t/In
 EdNDLwWKk69F9EO46XXCZGdqYz/lZpo=
X-Proofpoint-ORIG-GUID: CAH2qoOjo1b87KJeKZcGjOGKgAlaDkRF
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1cea8f cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=CJtKzH9IZ1lB9C82RxMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120025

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
v7: no change
v6: https://lore.kernel.org/all/20261203000152.2083717-4-subash.a.kasiviswanathan@oss.qualcomm.com/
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

