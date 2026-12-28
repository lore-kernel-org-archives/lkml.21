Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417610;
	b=gKh4YrQKT3AQ8ksGGZMoJOq/ElgcoTeMrVarSzZ7W2T1Kjnm2ngBQrzSSP1HlcfzSRa9
	 IOap3FaaztbF+r7Pwwdh7mazKL8Tmu4KrIGcaXwBqCQTAIh6gsfVBSIrdyDKPuLuF3GOX
	 92J5poBwN0N2tpBiUzxaYdmd//wQ4AQ0+zArLKZzpETfcn3C7FVw+23pxbDwxnKrUDvZi
	 hwyqZYLNDI3UTpUXY1hvtWbg2D+dIYwMXJD2h+tJT1Z8f6gUVrxUdST0jmExFcsrSopmx
	 uYdXUd2Z9F/yGs1Sap4/kCqBkCjWnkPNHYSB96YRiCYSjK0lWCmZPcfCp8btjW1NAPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPJIR1oxeiwEa6LDlVWQgOeVKXjEh9aP+1as7oQV4pE=;
	b=Z8mcScK18YDhptRV/9+U62CSz8LB+mjk+3dqlCKDqNvFNjQo8Bytmp1pMdF8MJXnlZPx
	 7BJWSPU5rJ1VTEzFRxVB/cogvNXhCowTixNuS790WuiY0hyv6niBtv/HuqLeifTK8NzQt
	 iRHgcvjOpTjzvmC5eTgCfN0GwOv6qU0RAJMTP7GAQfjEDo2KqnGja6JP2xb7XDWSU2CA9
	 iLNkaMAUTV2omQ7A1bCn2Ee3vsEKvaL4S7VSQoOSbBLgBxLPZB/34VSLIHf+PxmMQXJ78
	 rlBbkvMAJOe3ERtK3xGWl+0Q9B7daCq9Cw4PK658dLLS12xJA4eUEkjCnckO6GS5Jig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uweKyrGp;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DFB606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DFB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uweKyrGp
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f77259413aso24466845ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798417609; x=1799022409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPJIR1oxeiwEa6LDlVWQgOeVKXjEh9aP+1as7oQV4pE=;
        b=uweKyrGp3WV400syQOjgvGRCJgnT5jz083goCQDBJP5TmwgermdKpGA4ZxoHiFbhZL
         PPYm2AGqZCv6vi2zn6qeznMU/IFxq6P00olBSI60P79zBsYRb2nPKXBORkp8dF9m7ROb
         /zGMUHRvsycDfVbiHfJLpNQQ29wWddPkGfyeFpXEWLJTcQColfddTFWk1cCXvkf8yAsQ
         jKPf22H6PxHIzGALJbWRI4x6dzAjAnT65ChgYAP+yrdO+wFPYLr2FsUt1gm14nv7dHFe
         4RPvkrKJ+rjpyzyRcY/XsI5DEXr4whqn6FLQT/+ma3F69WO2g4Z8s+4Vs9TYv/wSwb0W
         98BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798417609; x=1799022409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPJIR1oxeiwEa6LDlVWQgOeVKXjEh9aP+1as7oQV4pE=;
        b=EuEsoOjIA3viWcJ0+0orbyvLEbGhh3prAwjL0iIfc++BbxLJzP/40hkegSSwRysUzi
         fqO6Lh5/5Fw9XM7i6DFD95DrR5iuoKduwAhrLovJoNB9cAmgmfQkviKP/bVfucjAB4vu
         0l1Azv2uBX0mmBJc4LZvjxKwPY83QHXLhnqvBHmfI59mv0CzBgprzvpiqAeqXwA24YBp
         KW92RfjjpfDhfSYSM8ot2vBrSgedndpBzLQoDb6JxCubdTHoeAtMDB8DFprpv73qtVbe
         3Z71pEUqyw9DBNlElS29RH1w5d2uuEXJXTLrQRCz1z6AXUk4NwYdtnd8iCdM1dGHMp8y
         7JLA==
X-Forwarded-Encrypted: i=1; AL+hErEvX2ieCHuhf2XHBHWJasQC/EhkdhbufcihmNlHcoA/xh/giSZH+sgpd9MdMCI3xQatS+P5SBZy4RdQAG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbzfQIU23GCum0cEWAMPpl1u6EjKJm+vZgnoll0UY5EYF5E+vE
	srPduD93bCE2N2rlB4y6G7RL9OUsBF8n3YeG6En+Xc2zaUEZ3mzUYcJH
X-Gm-Gg: AZFdTZf+wn8EeVzB5b/UmC2av6rk2eHQx/LqhFML5DiQjhQg5R7hiFBea89vS5AqRGN
	0Ms4nsXueGmeO0Al814ZXiAsCY6OMbVJSipDboEDkKicaEWIjnZ99C1X9VRXLJphZdkiJA0sEEj
	z8Fu1ambKT3f4mXQJ0nDkSvv9GFEalg/oEwy+JcVo/FMkbvJwLEWgO+ad7s3EJL5egsVkJlTw7S
	75fjja0PvWvPlMK+hZS4oII5bo8i1QjHDV4yt3wv1odDu7lgPBQE3y5VrIbh6Kpo9MNMV/pf6mr
	ayvtwFak4pQuqJC7xLfIhpw2BOdYK9KNWg/awpMTvgJudbDydSdOCklDH03m07dBHU7sQEbVuiM
	WDSR2YY7W7DWl4xwrW3AHj9bjuX4vkEHD9Y1u2IhBZFNqJGAYLTpg9yz+AyHMsHaiOdpLu5zu+z
	6Pht3SZSIwOuxVajF1PagL8hJngsasRFH1g3WyJoVKR6PGSSf1TNRw/1X7KFaMszGgoiS8ggJrY
	iaRGhILGul1b5PwAt0Na1/81cMzL0NBUHjuKzK7GCuYdXjMRbI2kUI2YcWvGGxgvIn5f4b26aio
	F+a2q6SkDUfMoZ+h8wIHP74i7XEv/IMfBUcM3aZ1kd1briZ14dyRhJR33DHzDEnTTPUSBY8FkKR
	g6bzhr7s/usMJAHu0oEDwT+xqMHrBwRvQeSq9kSw+Is7yU89oU7zwTEHJ
X-Received: by 2002:a17:90b:3990:b0:3b9:5cdf:685c with SMTP id 98e67ed59e1d1-3bbbb7ccf69mr14942885a91.66.1798417608771;
        Sun, 27 Dec 2026 16:26:48 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm29666162a91.1.2026.12.27.16.26.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 16:26:48 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next] RDMA/cma: Honor the initiator's IP route MTU for RoCEv2
Date: Sun, 27 Dec 2026 16:26:44 -0800
Message-Id: <20261228002644.31915-1-evanfengff@gmail.com>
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

From: Yifan Feng <yifan.feng@bytedance.com>

cma_resolve_iboe_route() derives the initiator's path MTU from the netdev
MTU. A lower IP route MTU can make its RC QP send RoCEv2 packets larger
than that route permits. With soft RoCE such packets are not fragmented
and are dropped on the way out, so transfers time out.

Save the resolved route MTU in rdma_dev_addr and use it for a RoCEv2 path
record when it is lower than the netdev MTU and still fits a RoCEv2 MTU.
Keep the netdev MTU for RoCEv1, whose packets do not follow IP routes, and
for a route too small for any RoCEv2 MTU, which would otherwise fail
rdma_resolve_route(). Clear the saved value when address resolution starts,
so that a resolution without an IP route lookup cannot reuse an older one.

RoCE hardware drivers do not consult the route MTU, so a hardware
connection over such a route can work today and now gets the lower path
MTU. For IPv6 that includes the interface's IPv6 MTU
(net.ipv6.conf.<dev>.mtu, which a router advertisement can set) when it is
below the netdev MTU.

One setup that can work today fails with this change: ocrdma rejects a
path MTU below IB_MTU_512 in ocrdma_set_qp_params(), and a route MTU of
352 to 607 bytes on the initiator now gives IB_MTU_256. Such a connection
fails when the ocrdma QP is moved to RTR, whether ocrdma is the initiator
or the responder.

Fixes: c865f24628b9 ("IB/core: Add rdma_network_type to wc")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested with rxe over veth in QEMU (x86-64, KVM), for-next with and without
this patch. Timed out before and completed after: a 900-byte rping over an
IPv4 route MTU of 600 or 700, over an IPv6 route MTU of 600 and over a path
MTU of 800 learned from a router's ICMP message, and 3000 bytes on a
9000-byte netdev over a route MTU of 1500 or an interface IPv6 MTU of 1500.
Completed before and after, now with path MTU 512 instead of 1024: a route
MTU of 1083, 1084 and 1119. Unchanged: an ordinary route, a route MTU not
below the netdev MTU or below 352, and a local or zero destination. A
RoCEv1-only device (rxe changed for the test) keeps the netdev MTU.
Not fixed: a lower route MTU on the passive side only, and the first
connection over a path whose lower MTU is not learned yet; it times out as
before and leaves the route exception that later connections use until it
expires.
Not tested on RoCE hardware; the ocrdma case is from reading the driver,
the only one found that checks for a path MTU below 512.
If that case is not acceptable, the change can stop at IB_MTU_512, which
leaves a route MTU of 352 to 607 unfixed.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/addr.c | 1 +
 drivers/infiniband/core/cma.c  | 8 ++++++++
 include/rdma/ib_addr.h         | 1 +
 3 files changed, 10 insertions(+)

diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/addr.c
index bdaa3eb83bcc..26160713c181 100644
--- a/drivers/infiniband/core/addr.c
+++ b/drivers/infiniband/core/addr.c
@@ -572,6 +572,7 @@ static int addr_resolve(struct sockaddr *src_in,
 		rcu_read_unlock();
 		goto done;
 	}
+	addr->mtu = dst_mtu(dst);
 	ret = rdma_set_src_addr_rcu(addr, dst_in, dst);
 	rcu_read_unlock();
 
diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..b15f771d7abf 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -3299,6 +3299,7 @@ static int cma_resolve_iboe_route(struct rdma_id_private *id_priv)
 	struct rdma_route *route = &id_priv->id.route;
 	struct rdma_addr *addr = &route->addr;
 	struct cma_work *work;
+	enum ib_mtu mtu;
 	int ret;
 	struct net_device *ndev;
 
@@ -3344,6 +3345,12 @@ static int cma_resolve_iboe_route(struct rdma_id_private *id_priv)
 	route->path_rec->sl = iboe_tos_to_sl(ndev, tos);
 	route->path_rec->traffic_class = tos;
 	route->path_rec->mtu = iboe_get_mtu(ndev->mtu);
+	if (route->path_rec->rec_type == SA_PATH_REC_TYPE_ROCE_V2 &&
+	    addr->dev_addr.mtu < ndev->mtu) {
+		mtu = iboe_get_mtu(addr->dev_addr.mtu);
+		if (mtu)
+			route->path_rec->mtu = mtu;
+	}
 	route->path_rec->rate_selector = IB_SA_EQ;
 	route->path_rec->rate = IB_RATE_PORT_CURRENT;
 	dev_put(ndev);
@@ -4144,6 +4151,7 @@ int rdma_resolve_addr(struct rdma_cm_id *id, struct sockaddr *src_addr,
 	ret = resolve_prepare_src(id_priv, src_addr, dst_addr);
 	if (ret)
 		return ret;
+	id->route.addr.dev_addr.mtu = 0;
 
 	if (cma_any_addr(dst_addr)) {
 		ret = cma_resolve_loopback(id_priv);
diff --git a/include/rdma/ib_addr.h b/include/rdma/ib_addr.h
index 811a0f11d0db..a135e43b726f 100644
--- a/include/rdma/ib_addr.h
+++ b/include/rdma/ib_addr.h
@@ -44,6 +44,7 @@ struct rdma_dev_addr {
 	const struct ib_gid_attr *sgid_attr;
 	enum rdma_network_type network;
 	int hoplimit;
+	u32 mtu;
 };
 
 /**

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

