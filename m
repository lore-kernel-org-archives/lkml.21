Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420195;
	b=yYq7v2ugSs/NoZ6o2LNRewQeimw0bqZVcH9Hij2d3nXaDlnyYAp33UpIJcJ5fqiQa1lp
	 JPH41tH0x3fq5V/nWmjvUIviUjOiKjGCxPE6gQ4bBg4whYCPVZ1XwuqDlGesRLf145Sxz
	 HuH3PcWgzFb9g5iKuMhk7r7DYyqgdiEnIQK/sjWshNN0Iourhp8YLv+wgqhpL8VqI56uf
	 xQDKNOZMkJ+Cb85s3bGKxXcfUMHsR/G29eZUjj4/o0Epe4tgGhkRhlmHw6IaA4OeYhigQ
	 V8uPxMkJLHTpnpRzD9cPIirfkvHgMlu1Jh2wDB3dALIxN0QrKxMsqbW821DtDov4zZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CvkUjxGPobBGgZSQzmNHXWNkEy5qDyANMcb2nPN/jeM=;
	b=RUnhQ3huw9sbibnHZNwcvo+ZVKygR9aojFmZ6Udg4UxN4E7073A7qPMACtZEJWJw0qig
	 MhY0qQguxdY29iVT++u4/LrF8hph2TVIVWJEFYhEygJ3VeUsBqXYYaLjsboSJNVujU3z0
	 ZbdghINkKIoqzO073TxfwArAGcX+T0v7ly1kUPe8X0wpsKPVA2a2lVrninIbuiiwyeNJk
	 XupcIOXLNdsPockYNrfZLGAMVw50KIbr4sXnFS/5lPXn+yEVijrp89jzVS8By+IqVPvng
	 NV88nSCdymi/92N59YvvCc5Di0c09IinXi4ivJdurzxUYOTPtvhrJ9Roakta1BWl+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ8BhKMa;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC60606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC60606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ8BhKMa
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f776e574d7so45610075ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798420193; x=1799024993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CvkUjxGPobBGgZSQzmNHXWNkEy5qDyANMcb2nPN/jeM=;
        b=dJ8BhKMaeRSdGDs5XGpnKdFxkk4WZZs2xy6Ik562q5yydk9EgvBEf1zQfsx7K4ycyX
         MyFiBZLER7CfsvAdSu6inj1tDE7kR6i8/nmx1hT0+1KEPeZI9tBrFHIpNShv9Aj3W+Q5
         bApJ4wnDrGCQO0anhjceJ7pP3xh6yKVOtPsctY2HJqp87Qcuw9JQY0niMrf+NTkei4tL
         IhJQvxzEDv+C25GOOQvZf7nLCP7u9dh5OrktITmZp5D4wL+FdMConn16bZv1R05U9Yoo
         gMZMv49Q0KBFwE1xzL+fjLtZkaJh/tMmF/k4MWJDaaUkTQdF6a2Y0UCoGzSzMpbMHJQt
         pn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798420193; x=1799024993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CvkUjxGPobBGgZSQzmNHXWNkEy5qDyANMcb2nPN/jeM=;
        b=K8hBZ9p/Di96bXhm8mAMgOIb1JIB7/fTCLJbLHMzmEF476RFsXMucNIkOmcSLuZhyE
         Qu3EEOBL5OWKBEuqb+3GqMxlyHTNgXoupTeXoqpwkyYKYg3J7VASxFPE5h0hUkvpBShB
         yAyQBXci2aTALq8t8KFEoLeuhGGI1/z9Sm2SUYvk4hZsecRWiG994L8xZV8BHedyt4Es
         K0qTJy2oZg1VxH0pxkLRIDrXsw5e+f8owmJhLkVdpoW1dfLGbSFx8bUft+w5GfeR50FV
         9pVf0WvFQIc02ifAKuOGuiwdUU63/l0MInmBeICoXG7/z9OsQRwKLoxAQ9aihN9WVUM8
         xORw==
X-Forwarded-Encrypted: i=1; AL+hErHjcfiEo0KUEFSxJlprBNDmp/kkum580Kj+Z8XD5IgLmr4JUi5367ezm5N8dur4Euwsvpdko088BOm3+h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuPeGukaeXlckunbaGQen361nqZ7kKIUvN5qKf7BgCoezXbv5i
	Kdfk/DV5lW6sHB7Ig7wyAFVGgEO5z+mcdRVSKsOW7mML86TwOg9t3OU3
X-Gm-Gg: AZFdTZdKvCP+Pc1c3+PPnOfLRDYYwW5WkxbJj5uouR3I6WOTb95895HFPO07TRaEIo2
	fPgCDKJlosGP6DC9h+kcy6dD0edqPXe0EtwQTYUtArN69GBsjdilOI37GOY0tp/L3xpzInj1Xsb
	MUaM9OXq4M+q7xATxMBNdkEJySa8eLDMBPP3t6u3liqseyEuUNfiYuX1OVuU3x2QfgR0Bgo1GMz
	GnhdfXRv4yKzIaoqFv7+gE3xr1qqKy57aQ6p07DelE9xWS5NzRUgsVM4mO7fs4vhOm873iacXiq
	ZVeW6DtDk6E/DXCmlAXcDFp+iJnOHwdvI+5dI94Uw6lTBfvJ+HiPYV2QOAzxTpfvAZ/nqUuEnPx
	1/++L5wE4wxmQqn8Yxqk0X+acSx05GB05spCrrYGJkL9qsAh6piI7vBPT1RV9NLugUNblM21IdF
	M39xLxk5SDDceGwGdd/oHGgx+U5mN+eVeFOsxUzKICy3vpGW8ljnaFBm1PtQ+Gqlf8UMJGkgKX3
	bxgw8Q6fLaMhrSpsxFh9XfRu3RJMsHASE+sZ0e7yAXz8c4pjLeltrwziIN0YJvIiEhBRpDjjyI8
	pLMYaE4eLEffiJiFd112ovSCPBnagj/VyGzF4R1YIVYEkyMUQvJtTlnyj1c0hrbso4i4ilkJ1Ri
	jMAiGcfgPwOJDJtv9+RLy56jicL+Ss5fjSLGCgm8LzoB7wEuYcAGK
X-Received: by 2002:a17:90b:3c41:b0:3bb:6ba2:4b11 with SMTP id 98e67ed59e1d1-3bbbb8df270mr14740475a91.65.1798420193254;
        Sun, 27 Dec 2026 17:09:53 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm1561275a91.12.2026.12.27.17.09.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 17:09:52 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH rdma-next] RDMA/cma: Balance IGMP joins and leaves for RoCE multicast
Date: Sun, 27 Dec 2026 17:09:48 -0800
Message-Id: <20261228010948.72225-1-evanfengff@gmail.com>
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

RoCEv1 multicast does not join an IPv4 IGMP group, but leaving a
full-member RDMA group decrements its IGMP reference. If a UDP socket
joined the same group, the RDMA leave removes the socket's membership
and silently stops its traffic. A RoCEv2 join can also increment the
IGMP reference before an invalid MTU makes the RDMA join fail.

Record a successful IGMP join in the multicast object and leave only
that membership. The leave cannot repeat the join's test instead,
because the default GID type can change between the two. Skip the IGMP
join if the MTU is already invalid.

The flag is set before rdma_join_multicast() adds the object to
mc_list and is read after it was removed from that list, so the race
that removed the earlier field of this name does not come back.

Fixes: c012691508f5 ("IB/cm: Remove cma_multicast->igmp_joined")
Fixes: bee3c3c91865 ("IB/cma: Join and leave multicast groups with IGMP")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested with rxe over veth in QEMU (x86-64, KVM), for-next with and without
this patch. In every case a UDP socket is the only IGMP member of the
group.
RoCEv1 (rxe changed for the test to offer RoCEv1): after an RDMA join and
leave of the group, by an IPv4 address or by an IPv6 address with the
same low 32 bits, the socket received nothing more before and still
receives after. The same when the default RoCE mode is switched to v2
between the join and the leave.
RoCEv2, netdev MTU 300: the failed join left an IGMP membership behind
before and leaves none after.
Unchanged: a RoCEv2 full-member join followed by a leave, by a leave in
v1 mode or by the destruction of the ID, and a send-only join.
A kernel with KASAN and lockdep gave the same results without a report.
Not tested on RoCE hardware.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/cma.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..058b19b1558a 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -352,6 +352,7 @@ struct cma_multicast {
 	void			*context;
 	struct sockaddr_storage	addr;
 	u8			join_state;
+	bool			igmp_joined;
 };
 
 struct cma_work {
@@ -2005,8 +2006,6 @@ static void cma_release_port(struct rdma_id_private *id_priv)
 static void destroy_mc(struct rdma_id_private *id_priv,
 		       struct cma_multicast *mc)
 {
-	bool send_only = mc->join_state == BIT(SENDONLY_FULLMEMBER_JOIN);
-
 	if (rdma_cap_ib_mcast(id_priv->id.device, id_priv->id.port_num))
 		ib_sa_free_multicast(mc->sa_mc);
 
@@ -2019,7 +2018,7 @@ static void destroy_mc(struct rdma_id_private *id_priv,
 		if (dev_addr->bound_dev_if)
 			ndev = dev_get_by_index(dev_addr->net,
 						dev_addr->bound_dev_if);
-		if (ndev && !send_only) {
+		if (ndev && mc->igmp_joined) {
 			enum ib_gid_type gid_type;
 			union ib_gid mgid;
 
@@ -5057,9 +5056,10 @@ static int cma_iboe_join_multicast(struct rdma_id_private *id_priv,
 	if (addr->sa_family == AF_INET) {
 		if (gid_type == IB_GID_TYPE_ROCE_UDP_ENCAP) {
 			ib.rec.hop_limit = IPV6_DEFAULT_HOPLIMIT;
-			if (!send_only) {
+			if (!send_only && ib.rec.mtu) {
 				err = cma_igmp_send(ndev, &ib.rec.mgid,
 						    true);
+				mc->igmp_joined = !err;
 			}
 		}
 	} else {

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

