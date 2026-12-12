Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057176;
	b=VVSNYpjC9jSJBwcK4dj/6PNXaWHLAS1Bi16i7+Z10lS3XVoHrobgNH40B26brAn0Fxnd
	 JhJapbc9z6dfx+XIu59BZjgqeSXl0e5us+Ed+nPLQVAGB05PSR4G8C+VpFgg4fotAC6xu
	 pfW6OMXnbAdR2vvZM3cfvU9cSJSYimzaAkvYgyXhGWToit0f4NdmFNRC+WUGjXzHXxJgl
	 K0FB469OKdNLCdo6tQg8LeyhFCDywxyPb8d0WkfRBgX3VvLvMf/1OcS082jZSiC8dBDtg
	 thpO7DWf/25l5AG7rF6anW4X39NqHxTr/2esJNIXppeU8k47o8QWRO76YCB2Ih4Xuhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057176;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rx57Zrge6H+e9dlCyGExdrpyAhRPOfiy1L5QgiCrtvk=;
	b=y0ogkTGp1NTU6WuVROF2/p0v6R34pHTojLAAAHV+x7qnd1zijg0Nkqnsra7Bu0KsBoPG
	 0iUqncvhXUKGkBbBMR8kTy4kO4xhISCSBzNNs6Ma+YUup0TuEKxKDOrazyLfH/aBwydpJ
	 DNgO6UgRn3EFpRoZZscQh1Tbbti0VVDsHW5cKptVzCshWQbhlEr94hrnT0tEFQkXcCOZe
	 H1wDhoJUIA2pcI3FFWdDCijuH7VhrutfFHdKpTuqpkeZz5Sd5jbHHINxVilXOud/r6jOx
	 Zfu2D+csOHOsV7L+51iVJVFKbwaPJ+y7u2YZjk0U+qEl5gsyXm7zXBrkmimmCSUxGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNpLUHRg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3973A606A6A0;
	Sat, 12 Dec 2026 06:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3973A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNpLUHRg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58VHg2231807;
	Sat, 12 Dec 2026 06:32:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Rx57Zrge6H+
	e9dlCyGExdrpyAhRPOfiy1L5QgiCrtvk=; b=DNpLUHRgBLtZx0biyQYwImli2Sa
	EFKJ+jnV78/s5Ev+iVr4md+SJUZnDG+9zNboKMbq9eTt4/kvc9L4W6JZbOISbEVD
	2v4PDuh8QmyzJKdD3cLHa+nHEt4WWxC6GywMEX3QR9mA4RNSaT4JoQrTF5QujJHv
	nxxfgbi3W0hqf2lnmoC2L9t3cjOhYJCC0vKzlE32bygb/nZTB1wF6/O1u+NiYzLe
	DJbE6w+PBJfSV99oIR845tTKlbR9MUCJ4uUkBqQBFwwYFoz6KkbPnhpYu3vowurz
	ZDE+XT4lNwcBM85cw3QJ+WgkDvWi4jqF7xi1kkp0HMU7e8qDpkvYaC5HwUQ==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkr55s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:48 +0000 (GMT)
Received: from pps.filterd (nalasppmta01.qualcomm.com [127.0.0.1])
	by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC6WmDp669517;
	Sat, 12 Dec 2026 06:32:48 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-subashab-lv.qualcomm.com [10.81.24.15])
	by NALASPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BC6Wl3h669510
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:47 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 212624)
	id B498DAC6; Fri, 11 Dec 2026 22:32:47 -0800 (PST)
From: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
To: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
        willemb@google.com,
        Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Subject: [PATCH net-next v7 4/5] net: qualcomm: rmnet: Publish data format and mux_id only after the MTU update
Date: Fri, 11 Dec 2026 22:32:17 -0800
Message-Id: <20261212063218.630945-5-subash.a.kasiviswanathan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX51DLmW76dlxe
 U2/lh0iZ5Zc9LAHoobRYA7P0sW/63DyLu7zyFrYhUFQ2O7X/RWlkbFtl5V8HT60cmW2BHFe+Syv
 p3/vnb7G56Qla6TM0NRg0/YABOTc4XM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfXx0XN9cNb0wjz
 XTaWDZ2uXSb+kyqH+4jhbGa6VcRIvXnLTQkJzMaxKPuUzAV05PN1/I4nvnBimzKU02GEYvaY2LP
 cAYQ+xNryrlgNbWbAKXjlSxICXp6FClolSjw7Uyw5JSWEMS+kDhnf/6V1aUXL5kIwHxG+m8Jvch
 4tr+R2iP134K6ZYJlR9PC9KYI6wrYum18vnAfPQFnZXbgWhhUGsi7LxJXBV3z0cWf+3C0SbZDeE
 m7MdE02WTMmc8VktPg9II3+RR4KzmgXRmYIZU5WpgfVrd5oqcRd1nd/qfv/k2JsFcsPUwjx0U8U
 yC6OF3bMpsGj7GrjK2+RGKVqfh9WN0P62+PUeakadFicraqc+mxwg5UXAjYUpk9NmS6dXrRn800
 3ixHtZZUCGJk3CqNQoAy1+kdHgB2BZWp3Ru94/h16xlD3lEDFAXocQNlZQJsTbS/MH+tXrQNGTt
 821C+Vr4O0zQKA8D72A==
X-Proofpoint-GUID: 6-KXo77ejSqxTdcVfzNiSX7ouRXsbyYb
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1cea90 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=zMVAJWGL3Ejzn47avxAA:9
X-Proofpoint-ORIG-GUID: 6-KXo77ejSqxTdcVfzNiSX7ouRXsbyYb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120025

rmnet_changelink() publishes the new shared data format before
resizing the endpoints and reverts it if the resize fails, so the
datapath can briefly observe a format whose headers do not fit the
MTUs. A mux_id change requested in the same call is also applied before
the resize, so it is kept even though the call returned an error.

rmnet_newlink() never resized the existing devices at all, so a flags
change which increases the egress headroom left them with an MTU that
is too large for the real device.

Compute the new data format locally and pass it to
rmnet_vnd_update_dev_mtu(). In both rmnet_changelink() and
rmnet_newlink(), publish the format only after all MTUs have been
updated so that no revert is needed. rmnet_changelink() also moves the
endpoint to the new mux_id last, once the checks and the MTU update have
succeeded, so that a failed request leaves no partial change behind.
Return the error from the failing MTU change instead of -1.

Fixes: b7f5eb6ba21b ("net: qualcomm: rmnet: Update rmnet device MTU based on real device")
Co-developed-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
---
v7: Fixed merge conflict due to commit 4f89bcfa1e16 ("net: qualcomm: rmnet: avoid stale VND access on TX drop")
v6: https://lore.kernel.org/all/20261203000152.2083717-5-subash.a.kasiviswanathan@oss.qualcomm.com/
v5: https://lore.kernel.org/all/20261117060737.2764327-5-subash.a.kasiviswanathan@oss.qualcomm.com/

 .../ethernet/qualcomm/rmnet/rmnet_config.c    | 58 ++++++++++++-------
 .../net/ethernet/qualcomm/rmnet/rmnet_vnd.c   | 10 ++--
 .../net/ethernet/qualcomm/rmnet/rmnet_vnd.h   |  2 +-
 3 files changed, 44 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index 029f3daa7041..86e722082bab 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -171,6 +171,13 @@ static int rmnet_newlink(struct net_device *dev,
 	if (err < 0)
 		goto err2;
 
+	/* Update existing MTUs before publishing the shared data format. */
+	err = rmnet_vnd_update_dev_mtu(port, real_dev, data_format);
+	if (err) {
+		NL_SET_ERR_MSG_MOD(extack, "Failed to update MTU of rmnet devices");
+		goto err3;
+	}
+
 	port->rmnet_mode = mode;
 
 	hlist_add_head_rcu(&ep->hlnode, &port->muxed_ep[mux_id]);
@@ -180,6 +187,8 @@ static int rmnet_newlink(struct net_device *dev,
 
 	return 0;
 
+err3:
+	netdev_upper_dev_unlink(real_dev, dev);
 err2:
 	unregister_netdevice(dev);
 	rmnet_vnd_dellink(mux_id, port, ep);
@@ -301,9 +310,14 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
 			    struct netlink_ext_ack *extack)
 {
 	struct rmnet_priv *priv = netdev_priv(dev);
+	struct rmnet_endpoint *ep = NULL;
+	struct ifla_rmnet_flags *flags;
 	struct net_device *real_dev;
 	struct rmnet_port *port;
+	u32 old_data_format;
+	u32 data_format;
 	u16 mux_id;
+	int err;
 
 	if (!dev)
 		return -ENODEV;
@@ -320,12 +334,17 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
 
 	port = rmnet_get_port_rtnl(real_dev);
 
+	if (data[IFLA_RMNET_FLAGS]) {
+		old_data_format = READ_ONCE(port->data_format);
+		flags = nla_data(data[IFLA_RMNET_FLAGS]);
+		data_format = old_data_format & ~flags->mask;
+		data_format |= flags->flags & flags->mask;
+	}
+
 	if (data[IFLA_RMNET_MUX_ID]) {
 		mux_id = nla_get_u16(data[IFLA_RMNET_MUX_ID]);
 
 		if (mux_id != priv->mux_id) {
-			struct rmnet_endpoint *ep;
-
 			ep = rmnet_get_endpoint(port, priv->mux_id);
 			if (!ep)
 				return -ENODEV;
@@ -335,32 +354,29 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
 						   "MUX ID already exists");
 				return -EINVAL;
 			}
-
-			hlist_del_init_rcu(&ep->hlnode);
-			WRITE_ONCE(ep->mux_id, mux_id);
-			hlist_add_head_rcu(&ep->hlnode,
-					   &port->muxed_ep[mux_id]);
-
-			WRITE_ONCE(priv->mux_id, mux_id);
 		}
 	}
 
 	if (data[IFLA_RMNET_FLAGS]) {
-		struct ifla_rmnet_flags *flags;
-		u32 old_data_format;
-		u32 data_format;
+		err = rmnet_vnd_update_dev_mtu(port, real_dev, data_format);
+		if (err) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Failed to update MTU of rmnet devices");
+			return err;
+		}
 
-		old_data_format = port->data_format;
-		flags = nla_data(data[IFLA_RMNET_FLAGS]);
-		data_format = old_data_format & ~flags->mask;
-		data_format |= flags->flags & flags->mask;
 		WRITE_ONCE(port->data_format, data_format);
+	}
 
-		if (rmnet_vnd_update_dev_mtu(port, real_dev)) {
-			WRITE_ONCE(port->data_format, old_data_format);
-			NL_SET_ERR_MSG_MOD(extack, "Invalid MTU on real dev");
-			return -EINVAL;
-		}
+	/* Nothing below can fail, so move the endpoint only after all the
+	 * checks and the MTU update have succeeded.
+	 */
+	if (ep) {
+		hlist_del_init_rcu(&ep->hlnode);
+		WRITE_ONCE(ep->mux_id, mux_id);
+		hlist_add_head_rcu(&ep->hlnode, &port->muxed_ep[mux_id]);
+
+		WRITE_ONCE(priv->mux_id, mux_id);
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
index 63bbbe34c524..defad78ff598 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
@@ -431,14 +431,15 @@ int rmnet_vnd_validate_real_dev_mtu(struct net_device *real_dev)
 }
 
 int rmnet_vnd_update_dev_mtu(struct rmnet_port *port,
-			     struct net_device *real_dev)
+			     struct net_device *real_dev, u32 data_format)
 {
 	struct hlist_node *tmp_ep;
 	struct rmnet_endpoint *ep;
 	unsigned long bkt_ep;
 	int new_mtu;
+	int err;
 
-	new_mtu = rmnet_vnd_target_mtu(real_dev, READ_ONCE(port->data_format));
+	new_mtu = rmnet_vnd_target_mtu(real_dev, data_format);
 	if (new_mtu < 0)
 		return new_mtu;
 
@@ -446,8 +447,9 @@ int rmnet_vnd_update_dev_mtu(struct rmnet_port *port,
 		if (ep->egress_dev->mtu <= new_mtu)
 			continue;
 
-		if (rmnet_vnd_change_mtu(ep->egress_dev, new_mtu))
-			return -1;
+		err = rmnet_vnd_change_mtu(ep->egress_dev, new_mtu);
+		if (err)
+			return err;
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.h b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.h
index 5d54c24f5c8c..901ef36900ac 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.h
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.h
@@ -21,5 +21,5 @@ void rmnet_vnd_tx_fixup(struct sk_buff *skb, struct net_device *dev);
 void rmnet_vnd_setup(struct net_device *dev);
 int rmnet_vnd_validate_real_dev_mtu(struct net_device *real_dev);
 int rmnet_vnd_update_dev_mtu(struct rmnet_port *port,
-			     struct net_device *real_dev);
+			     struct net_device *real_dev, u32 data_format);
 #endif /* _RMNET_VND_H_ */
-- 
2.34.1

