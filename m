Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057178;
	b=QlxgF6P1QbeGdRM1+G21s8t9IAlNTVKdlQ7/Ffm3V4Jt/rWiUhyXlom5ojbbL16xoHLt
	 7T0ojH38Qw16QxKkS3nmdCbby+eCpORgb/ELgwbqhDdyMHjpDBJ4W3gf74fNI2FIj4PQ8
	 J+O1+jkVIdSR7rmDdHwYuK7HOTqW3QM+/FuCUaZIBC68Di3FKr1jnreyUb9mxyGGUMTj3
	 xIjNO8+1AenjD9pUifcPqgOapbMmAy8fMjXbctku1Wz6AvW+zsRE2C7ddl0zWTv1NfN+k
	 7gCrD7sUE06ZNuAwNrjrCbPE2yfW0ULKCMCKhYx7gupJoMPDv8WGGHEl5DZY9JgzX0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SiLhiYILn4/OW7j4GHOAaQieOY+JUgokfhsKwtryrMo=;
	b=hUHOvDHel7TRfvqkLZo/99wxgG0rXyLF8Cavpqxp/ozToXKHnhdCkgK66QjTMUjLwyA5
	 StjPQ6KbGEazbJp2cDOQbWRyqHkoPG148RDYBhjxfZFSNLmO8IZNwAvyDEhFdmtGzmT1y
	 sZzuj40qOqht6OfhVaIIQnvsRobLaCjkykd7Y1pLuCq2m/IHMaXGTLZ3NijoJcioyjeUH
	 N7GtIcu1/9Rrie1Ivq/d/ZLcIea8u0saxoPy36jyiCeo56HIAwLxBo5tRN9FwcPNLxxIZ
	 1X22KuS3f0E5D4zOu1wSejAwBRfzFx6Zp+FsAdHo/W6+TCPjeoYruV36Opupv5PwC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b70WTSRr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138E2606A68C;
	Sat, 12 Dec 2026 06:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138E2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b70WTSRr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58dDE3806726;
	Sat, 12 Dec 2026 06:32:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SiLhiYILn4/
	OW7j4GHOAaQieOY+JUgokfhsKwtryrMo=; b=b70WTSRrA7RwP6llsCf+aEv1i6y
	EPhd+KMjTViwHeUMYcgBS5Lv1/pzdcqctDYGyktLJOQfGv6A83qmfv6jN0bzdFIi
	8McsLOquWZJdo+ncKIU7bGHQly7C8ZVgfnqn5rkqZ623qPA8oeqtvQBfhiLD4OLj
	S9LW3BSs8/ux9H3GmZQUR/f4ZSa0k43WY3viP5J9UU4O5U+5BziCN45RIiBIalJK
	z1wiqc+RU/lwDtXcf6XeDY36ndZErL5zW5T5pnMqZ0ewKBk5pu144cmo9i/OWGMq
	4wnFkfAChk8k6O836ysjDaz24/OBpDJfm2WtxwLVt+hTmfSxTILwTNuoHzg==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk6055u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:50 +0000 (GMT)
Received: from pps.filterd (nalasppmta02.qualcomm.com [127.0.0.1])
	by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC6Wne3783810;
	Sat, 12 Dec 2026 06:32:49 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-subashab-lv.qualcomm.com [10.81.24.15])
	by NALASPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BC6WnSG783799
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:49 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 212624)
	id 43A32AC6; Fri, 11 Dec 2026 22:32:49 -0800 (PST)
From: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
To: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
        willemb@google.com,
        Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Subject: [PATCH net-next v7 5/5] net: qualcomm: rmnet: Resize endpoints with dev_set_mtu() and restore on failure
Date: Fri, 11 Dec 2026 22:32:18 -0800
Message-Id: <20261212063218.630945-6-subash.a.kasiviswanathan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX314ooaGMvRSj
 mKsLGxZBiBVEulHbATiskzW8Emwa19mribLVnRbj7qUJSD5NJHFVWM3eA9WZ9EadW6EO+2/TnRu
 17K1BU6kFuQqsxkR4hcbXowSYIrvYNNwS3VyuGxZ8UfK87hwxuRtYGj0b/m/4RtVqYZ1I2/3e8z
 ule7z3i+wPQldPTSslzzwRmCLrX5q+dTW0kvv31wmRpSShzvlEOAz4UBot/BaUqDLed2wtAcZrk
 U88ZYQbDy9HTyHrrij1j5tNfUwXm3frF9VnXDZtrWJ1P1z0Z0KgpuzoO9d9UcNJiegfc9TotdxK
 n6AP2p0JTfDJNsRhny/j2NgjwbFGGyfw5K5yQbx4eWVG25RhdiCiydFwNHPvONmqO2SUy+38Jah
 yfxWVb+qTcVaM0tIR+OKulwHRcVsyEMjzhWH4eRQp8M13pQxZXdC98qgFFrO8AJhSlW/Qy959Zr
 mOffIxow9alPcwPXOJQ==
X-Proofpoint-GUID: klb5rdzDYU0-UC9rrk5ReZXCtDBGjVrT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX4FJuQZizete5
 ZFz5jz5SmjbAOap7ecOvWUbALpWgtxtyM9mOtHg06z/sBQ69ZS1rHKn+SHvJppnpudZAr9gIxlP
 1t2ThugcpuNAqIiUXd9pNHNcYXqfXM4=
X-Proofpoint-ORIG-GUID: klb5rdzDYU0-UC9rrk5ReZXCtDBGjVrT
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1cea92 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=0lpeYnUDUzbK5HhQ34UA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120025

When a data format change requires a smaller MTU, existing endpoints
are shrunk by writing dev->mtu directly. No MTU notifiers run and
userspace gets no link notification.

Resize the endpoints with dev_set_mtu() so that the normal notifiers
and link notifications are delivered. Notifiers may veto the change, in
which case the request now fails. If resizing an endpoint fails,
restore the endpoints which were already resized, ignoring any errors
from the restore, so that a failed request does not leave their MTUs
shrunk. Restoring the MTU does not recreate state which a notifier may
have torn down while the endpoint was shrunk, such as IPv6 addresses.
The data format is not yet published while the endpoints are resized,
so the restore is validated against the format the endpoints were sized
for. The error from the failing dev_set_mtu() call is returned to the
caller.

Fixes: b7f5eb6ba21b ("net: qualcomm: rmnet: Update rmnet device MTU based on real device")
Co-developed-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
---
v7: no change
v6: https://lore.kernel.org/all/20261203000152.2083717-6-subash.a.kasiviswanathan@oss.qualcomm.com/
v5: https://lore.kernel.org/all/20261117060737.2764327-6-subash.a.kasiviswanathan@oss.qualcomm.com/

 .../ethernet/qualcomm/rmnet/rmnet_config.h    |  1 +
 .../net/ethernet/qualcomm/rmnet/rmnet_vnd.c   | 26 ++++++++++++++++---
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.h b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.h
index 26c1d8bccc14..49d08ac6c77e 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.h
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.h
@@ -19,6 +19,7 @@ struct rmnet_endpoint {
 	struct net_device *egress_dev;
 	struct hlist_node hlnode;
 	struct rcu_head rcu;
+	int saved_mtu;
 };
 
 struct rmnet_egress_agg_params {
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
index defad78ff598..ea08c71e0e35 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
@@ -433,6 +433,7 @@ int rmnet_vnd_validate_real_dev_mtu(struct net_device *real_dev)
 int rmnet_vnd_update_dev_mtu(struct rmnet_port *port,
 			     struct net_device *real_dev, u32 data_format)
 {
+	struct rmnet_endpoint *fail_ep;
 	struct hlist_node *tmp_ep;
 	struct rmnet_endpoint *ep;
 	unsigned long bkt_ep;
@@ -444,13 +445,30 @@ int rmnet_vnd_update_dev_mtu(struct rmnet_port *port,
 		return new_mtu;
 
 	hash_for_each_safe(port->muxed_ep, bkt_ep, tmp_ep, ep, hlnode) {
-		if (ep->egress_dev->mtu <= new_mtu)
+		ep->saved_mtu = ep->egress_dev->mtu;
+		if (ep->saved_mtu <= new_mtu)
 			continue;
 
-		err = rmnet_vnd_change_mtu(ep->egress_dev, new_mtu);
-		if (err)
-			return err;
+		err = dev_set_mtu(ep->egress_dev, new_mtu);
+		if (err) {
+			fail_ep = ep;
+			goto restore_mtu;
+		}
 	}
 
 	return 0;
+
+restore_mtu:
+	/* Restore the endpoints which were already resized. Failures here
+	 * are ignored since the original error is the one to report.
+	 */
+	hash_for_each_safe(port->muxed_ep, bkt_ep, tmp_ep, ep, hlnode) {
+		if (ep == fail_ep)
+			break;
+
+		if (ep->egress_dev->mtu != ep->saved_mtu)
+			dev_set_mtu(ep->egress_dev, ep->saved_mtu);
+	}
+
+	return err;
 }
-- 
2.34.1

