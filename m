Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454452;
	b=3NYoTRTVMfDfGHMMiPPWFN0ZlAfABcGvD2IoiOYPwWpIPYB6Z1T9zZJQELbZjvJ8BOiW
	 bhdi3PWnqoa5cOavm3XiQYywZQuXjDfs7plKU+1XyzeXQmQiCsbMk6HT/NUk/L+T/QHZC
	 tI6NVscsyG0bdJ4+SasPk2W8iziDa19EeTlJ/yYC/uuKJU2QWToOkLxVmK5NY0t3kg8T7
	 2c1HnrKWylpK+2PrMqBkOZaoDL7FcSPNBJ6hPWxhC/NzVOkU3zcbAKdpTY4537c2ldlNS
	 lM+fUbSg0cP46maY5iQ0SJylcIHvo1cZs7FGwynmrwZGj92u8O8UGbqL8wkj8Yip4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gqBe0d/0r+bdMH+qUZwCsfUNPVDnFcz3Ycvs2s7Zf8Q=;
	b=JPLW42nkl9+BGkZVmNIS9od2iwWv5KWICaHaJTAHTyFppFhD2LqniSU5JlINdSHDvGTj
	 IUrwlXolHb72DRTxf0gee2wzd/0VmQRFEuLM3FQ3CS8gd2y79eE46vnJm2LrKx/CwoVrk
	 rPgh+MdlCZx5lOA/OUqGmPwPrUaZ9N448SqRyYYx44RNZm5s9wJWNAE5n658zbcxeVxcG
	 2bruXonSV1q6lJJEkLhuF8J05+VdFCGvCVP9+jHpZWY2QC5O/WON5zZKwvNQwtFoZ9bfS
	 OZ4PUTpNKC/hh50Vs0VDxMcxwI6b78xqOmoAZxQz1gU/4LjGyolp51Rwm0s7NDsFrgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6EEvOzY;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733EE606A6A0
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733EE606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6EEvOzY
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b0803169eso8233485a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454450; x=1798059250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqBe0d/0r+bdMH+qUZwCsfUNPVDnFcz3Ycvs2s7Zf8Q=;
        b=K6EEvOzYcUlFI/jknUBeCQah4rB1c/A1iJuG3zjwFjxx4K8/Flcs3nqJqhC+S+XWL2
         WWZvaA7Y40XDJ6VbaY2fbY3A1vo4yU0OJizuehK8m/bJAFD4cWhi+V+G6yVmcTxQt1PA
         LfIKoqOsRwPJoVfj67k6uy6tCJl7i1OUYgxfYAIAgYWBC0hehLPeDLeCyHHl8G9Qygjn
         M0rG8c/wkY8MASSdHq2/p/6ctT90hGQs2u4p2D1P7JxKzHlv+/QcLxIkzcj/DZaZdK42
         n0UQ6iXI8wUGoVKSUldFJKLy4x9UcTh0se5wvWXlga2givWQ/b6+/mCwF20cK395Vecp
         WJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454450; x=1798059250;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqBe0d/0r+bdMH+qUZwCsfUNPVDnFcz3Ycvs2s7Zf8Q=;
        b=L1yNfUoaA4CbRyo462t/FvbDMZ4C88yHVvFm59RtceHiIjHriruPpasX79o5QaHQYs
         h4UGaPCo8eChDibouDTNM8eIb9S+iKGb44q8xvSaXktnXsJoKuKcxghSICIkWgL3JYzd
         Bt3tXoYAZysNH1orBa7IEcPMHYdd6VFdari8dS8a6Z5XJeig0Xf7mEoTFgdKBeEbXHuY
         Oaw5dy6AdRfsOaiBI73BaDvqP0oNL5FeEI6Xzh1Y28HArSXOW///R8V7FweokrvtKBUX
         yXbK5RYopqcQDcKMJrNNgFCDSFgCnh3dvOwssm2Tjxlvf/xNUzioi76KuS2/voMwEDl8
         pYJw==
X-Forwarded-Encrypted: i=1; AL+hErH2h3A+xsWxquwrS+BP1L9I1+bJ+fMKdaI6e582BgdIE6qcTAKSnrE6scoC9rabA9EdERpmAXf5X0rKSD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8gJVFLwgmxkNbySVzPV0dOx08z+ivSYV1ngSJR+lAyMfE/IrC
	hh3KsclC3viytDC2k9/wdeWWufHrIzXfRZwaA8Nko9/hu97WZf2RUMng
X-Gm-Gg: AZFdTZdGLWU7eKK6JrJweCyCekHIubzWaZVrgWak6HhEmyewkd66i/AvRiwsN+mnibb
	SHLNUdyKqTyohmcPZi0PXrgYki0nmDeM2P7vZYyA4ANGm1z6R3+znmlM8zeRFWC+ZKzNNNZOcOR
	DwSPm9RUJM0WlALLyx3f1TRi6YAq8tsSG6w+ZML3VHM44pVpEdnteyO6LrGUOTFl+hR/lzk9f6W
	mVgofTu7agMVcvtP/MD25v7Zch+xCMp8KG5XH1kVfRzrx+xoZ1lvDv/22Ab0l3Rl06QvFY8P+Cl
	uJzPv1TaBQSP3CRU2+9L3URXImBb76nwTwTRxu5iWHhjbtbp9zEY5Y15kmV4m37JuKgONuaeRQD
	PB8wLtbS2lzjaeA7+8WdqKK927RYqlEN1ro+i3GyC05cYgYNiQK0MtHV+/t8O/kN0A5IigJoo+r
	foKodr9cA1lqiUeHok/dc0ktCcZpcGColnjlkgT6my3b27BmqQCP64ICCmPLAInWmJS1s6If54W
	+WKM8MB+QX2RRyPquF6iTVXD4Rk0B26eWoa13/M+2IYV50UN1Tkq9XdFY1taj4oEc0GCeH2zjBo
	SwQDhLnCTMJV7JsabNVkKv+AV+OdjF3uoVI5+CFwyC39WXgQOl+M7kJgrVTyucseWJPqBLYIOnL
	5k8oXS1EcYT900hKL2102rqSxZRaTYwq3IssWA2GMMRqltpTZuOap87pz
X-Received: by 2002:a05:620a:414f:b0:94e:49e3:9ef0 with SMTP id af79cd13be357-94e4a034aaemr319054785a.63.1797454450342;
        Wed, 16 Dec 2026 12:54:10 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f7bfsm264306085a.23.2026.12.16.12.54.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:54:09 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next v2] RDMA/core: Use the local IPv4 address for RoCE GIDs
Date: Wed, 16 Dec 2026 12:54:05 -0800
Message-Id: <20261216205405.60391-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

roce_gid_mgmt takes the IPv4 address of a GID from ifa_address.  For
an address with a peer address, ifa_address is the peer and ifa_local
is the address of the interface:

  # ip addr add 10.9.0.1 peer 10.9.0.2 dev veth0
  # cat /sys/class/infiniband/rxe0/ports/1/gids/1
  0000:0000:0000:0000:0000:ffff:0a09:0002

The GID table then holds the address of the other host and not the
local one.  rdma_bind_addr() to the local address fails with -ENODEV
and rdma_resolve_addr() ends in RDMA_CM_EVENT_ADDR_ERROR.

Use ifa_local, both when the addresses of a net device are listed and
when an address is added or removed.  Without a peer address the two
fields are equal.

Several addresses of a net device can have the same local address:
10.9.0.1/24 and 10.9.0.1/16, and now also 10.9.0.1/24 and 10.9.0.1
peer 10.9.0.2.  They share one GID, and removing one of them deleted
it.  Keep the GID until the last of them is removed.

Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: keep the GID while another address of the net device has the same
local address. With v1, deleting "10.9.0.1 peer 10.9.0.2" beside
10.9.0.1/24 removed the GID of 10.9.0.1 (found by the Sashiko review).
The same loss with 10.9.0.1/24 and 10.9.0.1/16 is older and is fixed
too. Rebased on for-next (00beefb7c437).
v1: https://lore.kernel.org/r/20261216035309.96056-1-evanfengff@gmail.com

Tested in QEMU (arm64) with rxe on a veth pair. 57 steps add and delete
addresses (with and without a peer, the same local address two and
three times in every order of deleting, secondaries, VLAN, macvlan,
bridge and bond above, MAC change, link down and up, scan at
registration) and compare the IPv4 GIDs with the local addresses: the
base is right in 19, v1 in 46, v2 in 57, and no step that is right on
the base is wrong with v2. rping over a peer address fails on the base
and works with v2. KASAN, lockdep and kmemleak: no report.
irdma, cxgb4 and usnic read ifa_address in their own code: not touched,
no hardware here.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/roce_gid_mgmt.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband/core/roce_gid_mgmt.c
index 59a504b648d5..b57337541b35 100644
--- a/drivers/infiniband/core/roce_gid_mgmt.c
+++ b/drivers/infiniband/core/roce_gid_mgmt.c
@@ -398,7 +398,7 @@ static void enum_netdev_ipv4_ips(struct ib_device *ib_dev,
 			continue;
 
 		entry->ip.sin_family = AF_INET;
-		entry->ip.sin_addr.s_addr = ifa->ifa_address;
+		entry->ip.sin_addr.s_addr = ifa->ifa_local;
 		list_add_tail(&entry->list, &sin_list);
 	}
 
@@ -921,9 +921,17 @@ static int inetaddr_event(struct notifier_block *this, unsigned long event,
 	struct sockaddr_in	in;
 	struct net_device	*ndev;
 	struct in_ifaddr	*ifa = ptr;
+	struct in_ifaddr	*other;
+
+	if (event == NETDEV_DOWN) {
+		in_dev_for_each_ifa_rtnl(other, ifa->ifa_dev) {
+			if (other->ifa_local == ifa->ifa_local)
+				return NOTIFY_DONE;
+		}
+	}
 
 	in.sin_family = AF_INET;
-	in.sin_addr.s_addr = ifa->ifa_address;
+	in.sin_addr.s_addr = ifa->ifa_local;
 	ndev = ifa->ifa_dev->dev;
 
 	return addr_event(this, event, (struct sockaddr *)&in, ndev);

base-commit: 00beefb7c43778cdada3dd1162fa31d86263ade0
-- 
2.39.3 (Apple Git-146)

