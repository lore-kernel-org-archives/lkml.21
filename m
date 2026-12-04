Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.38.203.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398197;
	b=lMjbYVOQs97wO3e32bzsYVW/xXhcX1So1HhlxY5NYJx6v2mqr8i8hJh/w19QWTkJtHm0
	 DSrWA4QugC7dUadqnnAuxDBjDmwwUwcZ95+Sm4aIaY50ZbMf6rtNqVhay7UcmuOmM6dQp
	 BF+L3jrPUH3T5lEtPcosFdLv62b14ntUQUqGOFh9st7eBdj8x49nzNNsh/jTFv1jEMkX8
	 i04VKCKszktYh2nGYfIFAjks04zq5K3p7hXg3QuOZ9zEPg0PHkX/T0t1k0P0VsEY56IVW
	 AKYfdUsUCyo6OWlG4JeL/+QsNFVgtPBj/yniXlW0GRw6vj1fZn/LvabRvCAlNFbMqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398197;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=fBIP/+CLDxmxstNwLobmc63QiTy9pLmTjLDrl9XoSYM=;
	b=hf0yYg0QxdfGohqqOlJjW1SOy4/J21YI43ANo97cjm9NpM9M4uSlM9fbLm+10/R55paz
	 50hl6vWPtDT+bYq6eqqw2UUVZfUl2IO/GMWk4H/21j8UB0d2JTe+6WOcJRt2z8NbbgSyI
	 HVZF+cwJgcCq8my6Rj/l8NAQDXSk78JlC1I+Us7wh9rP8DQerH5Szx45YzuZrOHxDWtta
	 Jn8DYhmwDBsEpc+VGkzrnobsv5fzaTJVpkiAJMb2JYaKhHZGyoWc822L5VmjiOZrm9Pvq
	 gPw4rhAnFpXlsRgJ2hXf03LPsAaPuODxRUTUY3y6xJMv3WW4W3rdSdKFHquaQai/f6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=MRZEId2F;
	arc=none smtp.remote-ip=173.38.203.52
Received: from aer-iport-2.cisco.com (aer-iport-2.cisco.com [173.38.203.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD80606A32F;
	Fri,  4 Dec 2026 15:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=MRZEId2F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2313; q=dns/txt;
  s=iport01; t=1796398196; x=1797607796;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=fBIP/+CLDxmxstNwLobmc63QiTy9pLmTjLDrl9XoSYM=;
  b=MRZEId2FggNzUfqSDd2pMdC/U+MynaZEnyWmpgH3O6Je/1GGSMu3ouj6
   dTy9JaSgovizTfDIIqCqJx+yQjaXALCm0Bm0zoSWcMy101W1cwO2f5ymV
   3e+1nCAQR+7ClFL3500LOTZ4IOZCtOCbPYEmYcw2gLumAYkZC0hCTkH2I
   Ep+0B310GA+9lUhRapCJWYqMdJYV6mmzNsY5yPvVpEEx6NYCGlZpGd3XR
   r8fWrYcdqhE4VmUgOya1+ftD5tj8C/YhtzEN4VYPz8/FvcT8lEcy3q2jO
   PPHIwlv+rypOLH+Tt3V4HkLW725l+PdyfJkLOpxDwF0IsKTB51iqcD6OV
   Q==;
X-CSE-ConnectionGUID: JfGr1mCnSZmoPfcf1atKxg==
X-CSE-MsgGUID: 737otHW7Qmag+j3FZ2Se6A==
X-IPAS-Result: =?us-ascii?q?A0BFAgA52xJr/85K/pBaHgEBCxIMggULgleBVUNJhFmPU?=
 =?us-ascii?q?4IhmEuFYoF+DwEBAQ9RBAEBhQUCjiQCJjQJDgECBAMCAwEBAQEBAQEBAQEBA?=
 =?us-ascii?q?QoBAQUBAQECAQcFgQ4ThlyQEwIBAyMEUhAlAiYCAkYQBgESgwKCdQO5Bnp/M?=
 =?us-ascii?q?4EBhH7ZS4FoAQsUAYEKLoV0gm4BgXKECjuEQycbgUlEgRWDaogfgmoEgxwSg?=
 =?us-ascii?q?laXLgk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyHXAMJxIpF?=
 =?us-ascii?q?y9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkuCAAIBRkEOB0VTCSVDE?=
 =?us-ascii?q?kckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJjwbB?=
 =?us-ascii?q?4EMJx0bFw4CKAYVIQuBCxoFBzQYDUgRLDcGDxkEPQFuB5R6gi1gEnUaJVqBL?=
 =?us-ascii?q?y5JlhZJjV1roRGELYFpoBEzhASTZpMJLodmkHQjgjahLVmEa4FoPIFZMxoIG?=
 =?us-ascii?q?xU7gmdTGQ+OKwMWkx0BvAQnMj0BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:YeR93K+BnJLhQPbtNsGbDrUDfH+TJUtcMsCJ2f8bNWPcYEJGY0x3n
 TQYWmvQPPrcYDPxL9EkYYrlpB4HvpXRzoBrHQc6pHtEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpIs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kUM6ICo+NcB1p88
 PsgJjsDNxmfpPK5lefTpulE3qzPLeHiMZlavjRryivUSK57B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6YPXWjOX9PYH46tPyhmnjkcz5YgFmUvqEwpWPUyWSd1ZCzbISJJoLTHa25mG7H/
 T3B40TGXSgfPdPcy2GrwCiXi7HmyHaTtIU6UefQGuRRqFGa2GEWIBEfS1a+pf63lgi4Vs43A
 1cY9AIgqq0z/0ymUJ/4UnWQv3+AuhMZUfJfFOo17AzLwa3Riy6UCnUBRyxMdPQludUwSDhs0
 UWG9/vpAiZqq5WWRGib+7PSqim9UQAWMGULTSwJVw0I55/kuo5bphvJQsxuD+2zg8H5FC/Yx
 y2Mqm41h907lccB2qO61UrKjzKlut7CSQtdzgHWWH+1qwB0foioY6S25lXBq/VNNoCUSh+Gp
 ndss86T8OwDE7mTmyGXBuYABrek47CCKjK0vLJ0N5As7XGpvnWkZ40VuGw4L0ZyOcFCcjjsC
 KPOhT5sCFZoFCPCRcdKj0iZUazGEYCI+QzZa83p
IronPort-HdrOrdr: A9a23:3APhWayMBVI+WCQ1EQ28KrPw2r1zdoMgy1knxilNoNJuA6ilfq
 eV/cjztCWbtN9/YhwdcLy7UpVoBEmsl6KdgrN/AV7dZmnbUQKTRekI0WKh+UyCJ8SUzIJgPM
 lbAs1DIey1IFRkgcP9+QWiV/Qt0LC8gdmVrNab4ntzQQRtcq16qz14BAGSD1FsSGB9dPwE/e
 Knl616jgvlX2gLZcKmAXRAde3Cq9rX0K/CW3c9dmYaAM3kt0LT1FY8eCLopSsjbw==
X-Talos-CUID: 9a23:H9HHDmPGKg+y5O5DeidI7hcRMcYeQHja9HnbLRaxFUV5R+jA
X-Talos-MUID: 9a23:wV3L8waQfQPDV+BT6GSzgy1CC5hR5q2hS0JWv6dcgMTaHHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64644610"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 15:29:49 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id D81C71800021A;
	Fri,  4 Dec 2026 15:29:45 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Fri, 04 Dec 2026 07:29:25 -0800
Subject: [PATCH net-next v6 5/7] net: add dev_addr_set_sync() for driver
 address updates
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
Message-Id: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-5-ca38950bbe07@cisco.com>
References: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
In-Reply-To: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398167; l=2345;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=+fjUDLomxcq9eb8AZNhPZwG+j8ZhLSzxXcwvhkgpB4M=;
 b=B856ptJNAxZHvLmjUKp7c+wp25z3xLWWVMfGxMlxh1kCoF/eF31x0zkaOjXwXOhqAWcUOmVsq
 2ARfmR3X0idAcYMWI0LbRuV/Ky/O5Jvc5bF4K1bPdbDlLepyRVnDv1P
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: aer-l-core-05.cisco.com

Sysfs and SIOCGIFHWADDR hold dev_addr_sem for reading while copying
the primary device address. Drivers that publish a new address in
response to firmware can bypass the write-side lock taken by the
userspace MAC setter.

Add a helper for callers that already hold RTNL. Take the semaphore
around dev_addr_set() so the primary address and its list bookkeeping
are updated through the normal path. Require callers to enter before
taking the device instance lock, and leave notification and hardware
programming to the caller.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 include/linux/netdevice.h |  2 ++
 net/core/dev_api.c        | 21 +++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index b5427b953229..5f3f761e821f 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5139,6 +5139,8 @@ static inline void dev_addr_set(struct net_device *dev, const u8 *addr)
 	__dev_addr_set(dev, addr, dev->addr_len);
 }
 
+void dev_addr_set_sync(struct net_device *dev, const u8 *addr);
+
 int dev_addr_add(struct net_device *dev, const unsigned char *addr,
 		 unsigned char addr_type);
 int dev_addr_del(struct net_device *dev, const unsigned char *addr,
diff --git a/net/core/dev_api.c b/net/core/dev_api.c
index 437947dd08ed..081e9cb063b6 100644
--- a/net/core/dev_api.c
+++ b/net/core/dev_api.c
@@ -85,6 +85,27 @@ void dev_set_group(struct net_device *dev, int new_group)
 	netdev_unlock_ops(dev);
 }
 
+/**
+ * dev_addr_set_sync() - publish a driver-selected device address
+ * @dev: device whose address is being updated
+ * @addr: new address, with dev->addr_len bytes
+ *
+ * Serialize the update with sysfs and SIOCGIFHWADDR readers.
+ * The caller holds RTNL and must hold neither dev_addr_sem nor the
+ * device instance lock.
+ */
+void dev_addr_set_sync(struct net_device *dev, const u8 *addr)
+{
+	ASSERT_RTNL();
+	lockdep_assert_not_held(&dev_addr_sem);
+	lockdep_assert_not_held(&dev->lock);
+
+	down_write(&dev_addr_sem);
+	dev_addr_set(dev, addr);
+	up_write(&dev_addr_sem);
+}
+EXPORT_SYMBOL_GPL(dev_addr_set_sync);
+
 int dev_set_mac_address_user(struct net_device *dev,
 			     struct sockaddr_storage *ss,
 			     struct netlink_ext_ack *extack)

-- 
2.43.0

