Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577042;
	b=v0oBCyj96zO+kt7q7eubSLJz2+7nAhP0rKXrLGTuXTxFrzVC56Gi4Aojh7GSDNGoq7R6
	 OpcSQm3JhOYVSgIVvTbxhuxfNcmRJLiMv0J3pzCsap5FUkqyD7e3Gy98eOUBMsLcAShUe
	 5TaLC/xw1wg2HrOm2ot9cM7Gr/hT+kPURAK5L52xawIa4cnfe5JFPajY5TC+3+mTetDRH
	 Rotmcwwcmdve3uSAt8mpEdKhGP5cvFayjFn0Tbf3JkKnvcEfNZsMYh6n0TLpj0dmteI5p
	 P1BmZ5Q/eHYY0l0CJEeoWdqLBv0meg6bOzPRwmeiIK56kRqH/28Ads/PGexRqIf5/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
	b=2xcKHgznDGYH931d2sM9+6pGvdRClBjwI0BuZtLPVr29K8NlsiKhaqAr+29AGD6qU/0g
	 rkWDN4sNHwmzltkScAt2cHJ50kGAtSc5cxz5q/kmEdEtm33l4Nzkwz3HZu+me4/liV/yM
	 9c3JjHsU0NCTZQS2AmUi6vhoX2DxJHNjAl4dbcWEZHQzSN6gcXoRKvzYXASO4osIL+2My
	 VZe4v0DDpPMIsuoa3YwZdeBnnsC/M/UEus5wwcImMMkINxnYJSGGZlTA1tDYhZuiyZqnA
	 Grp07LlL//wqehJLPg0WqiLpunN0+vVuvf7GQjS9w9f5VkqlKCLqbf0zzo97iiG4hZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=sQF6kPHn;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6A3606A6B6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6A3606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=sQF6kPHn
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so2464571c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797577040; x=1798181840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=sQF6kPHnhxUld2qBtovFdo6+S0vAEdk3LCZjhWSIqRMH7bOsT12N63kJuCWD04p1IN
         FdPIOY4iTLHZFkX8F239hqUsU2tXVRenBAN6R4yb8ywaNBJ5E2UhPNAvZgL01nt0Osh+
         f4xhZv9+yAHBoOrttR7lwbm0dJDtfduq/qi+bByzDmFHFVeU3qrTulnvKyXc2gzgqjnY
         IqXaNrNkrAVio4Nr1hvMqOTUwKy4NDUg10/aHrLbPGkmW/ci0VA46SG9/p8Fbvlop9/h
         jLOi/WdgGvcNANVKc/J1RMqvExvvx6vcxqYlgTos8nI67jH0Ir/tqUC+ipI+MBjmWmd7
         xmUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577040; x=1798181840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=tXGIvj0wrSKzAkMpbtjz/nYC+VMR2y5aO5QNeITQ3QWd7IGGj/m0YIC+g63SYrtzd+
         nqPyaSdU4lnlPRHERoKYXI6S6yOAwp8onr7mp3B6dw93nEFKEBVLVkKyfaXTMCcBQ1PQ
         EcKTIGgyBl+QmqCc99x2cfSLpy/Rev7COdydBeYHaMYwh52AdnaNOS1/Waxmx5BfHlVd
         TL513KEj5YazWD+tfzNEZ1yjIm+0/W1NhghUBDM76GOpbw99pTaaWqkpJ45ZInOk/CPa
         A6vODWoENWwfWx+NErjP9C55vYe0X03VJVFvjlVl7dUgRg38DR3pi8TFAxA6MgFeiuQv
         MQag==
X-Forwarded-Encrypted: i=1; AL+hErFmImbUSkKQH37Aa4GjD6BloY194DUaHhSbPnXDhfJiaSHOwA+9x8/8V1jMWkJUi5Yi+BewU2rpUnOD4A4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5kbHQqgPVS3rKhnOjO9nguCZS3duEuwCtIVeqtRS21pnhG9nn
	EGg09PceET6A7W1wcqopJ08JOfKCapWiNpxriO2gVcp/Q7/T3SVJC/q98PDeTWDTNQ==
X-Gm-Gg: AZFdTZdBXPxgS91cFFXmCHFIjPzpggQx64j7sm0IrVf4vJSrmo7PWEoME5i1PpueUFp
	yK7KFQrop4IOmXt9qwuGrDMcVmGCJoaw9LL14qdbNgQ5C4scc0UZheJHjADfV1/G0RdqSABsBWS
	alE7UbqvUDDXdUL5fNWkgDlCAWGPAvMtaLNSWZzdURNb0FTZvwbIVQRyFwjcH2EqJ71otXuDP6e
	HltvtHKxUdbcpSYtbRufwKBlnC4sll3jczKtlVRNPuxpEWgzZk09PO2mQDytJRMAXGCVcHH0Bsa
	nVCzd4sugf93XqZ5GOwGxSxgHqB4Cft/8js+aHXENxaR7WPpcLHhNEmMAQ2MNA+EmI/xPxh/1a2
	G8ClJzUel25s4g8WpU/fwdtsmpZTkEp9y9/mq8EyH6W0IPCShc93nbC5Th3Iir3L7X06u8L0cM4
	tTNeRbyKmlGoIi4XELH1OIl/9hlg9g6lBa+ojJEqOJu8KGmZICsmDZHYsAnTMICvf7YKUbpOuEX
	O6FJv9Q1A9hcMNmzw8PTJbvDSxPJG2nvEMchdZjgDIcRtbKrOI0Y5HbKbXqF46w/LGLkNj9qFAb
	aVuO0h8rWjQ+BITMHfgtXaOA6UYY73JPtj1JqR0pp0QymhE9FczyUMkIkI+PxqO8xrMH/ZXk2+3
	I8C2KNa8+hidKr6x/xEMYVy6bwkASqBQl
X-Received: by 2002:a05:701a:cc0f:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1be985ba153mr1063264c88.6.1797577040457;
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm24220548c88.4.2026.12.17.22.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+ea8c0b8f07b41260@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: interface: cap the headroom inherited from the lower device
Date: Thu, 17 Dec 2026 23:57:11 -0700
Message-ID: <20261218065711.483203-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

An xfrm interface copies the lower device's needed_headroom verbatim in
xfrmi_dev_init().  The field is an unsigned short and xfrmi_dev_setup()
leaves hard_header_len at 0, so LL_RESERVED_SPACE() can reach 65536 - more
than the u16 skb->network_header can hold.  skb_reset_network_header() then
truncates it to 0, skb_network_offset() goes negative, and the unsigned int
__skb_pull() in neigh_connected_output() turns that into a ~4 GiB forward
pull.  __skb_flow_dissect() dereferences the result.

The lower device is attacker-supplied: netkit takes IFLA_NETKIT_HEADROOM as
a bare nla_get_u16(), so CAP_NET_ADMIN in an owned user namespace is enough
to create it and the xfrm interface on top of it.  A VLAN on the netkit
device launders the same value through a device that does not set
IFF_PHONY_HEADROOM, so honouring that flag would not be sufficient.

Cap only needed_headroom, with ip_tunnel_limit_headroom(), which already
guards the same computation in ip_tunnel_bind_dev(),
ipip6_tunnel_bind_dev() and ip6_tnl_link_config().  The adjacent
needed_tailroom copy needs no cap: it only sizes the allocation, and
skb->tail and skb->end are unsigned int, so a large value wastes memory
rather than truncating an offset.  Transmit still expands the skb when a
packet needs more headroom.

  BUG: unable to handle page fault for address: ffffed1024448000
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 0 UID: 1000 PID: 201 Comm: exploit Not tainted 7.4.0-rc6+
  RIP: 0010:__skb_flow_dissect (net/core/flow_dissector.c:1215)
  Call Trace:
   <TASK>
   __xfrm_decode_session (net/xfrm/xfrm_policy.c:3525)
   xfrmi_xmit (net/xfrm/xfrm_interface_core.c:570)
   dev_hard_start_xmit (net/core/dev.c:4088)
   __dev_queue_xmit (net/core/dev.c:5104)
   neigh_connected_output (net/core/neighbour.c:1665)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:296)
   ip_output (net/ipv4/ip_output.c:437)
   udp_send_skb (net/ipv4/udp.c:1200)
   udp_sendmsg (net/ipv4/udp.c:1481)
   __sock_sendmsg (net/socket.c:798)
   __sys_sendto (net/socket.c:2281)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Reported-by: co+ea8c0b8f07b41260@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/xfrm/xfrm_interface_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..9c06d420e336 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -791,7 +791,8 @@ static int xfrmi_dev_init(struct net_device *dev)
 	dev->hw_features |= XFRMI_FEATURES;
 
 	if (phydev) {
-		dev->needed_headroom = phydev->needed_headroom;
+		dev->needed_headroom =
+			ip_tunnel_limit_headroom(phydev->needed_headroom);
 		dev->needed_tailroom = phydev->needed_tailroom;
 
 		if (is_zero_ether_addr(dev->dev_addr))
-- 
2.43.0

