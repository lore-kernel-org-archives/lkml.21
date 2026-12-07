Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648417;
	b=OVgL2OEfh7kkCzg3wHOf4+LtInD/cqJKTwNjANa3lg4L8dqXOYze5k7XYU8J9SjoLTLl
	 d8vGm2onGKt5vi4Jly8pWJ2SXnZ7ctk62As6SdiYrA3oOQYQOK57rP77Nd+yr5SB065iD
	 k34orA0DcA3u4qYwSjmHR9VUm4z9etQCWij4kIFcbHU2829q7zQ2gBfEi24Lj6LjxcF+g
	 O6pHqB2b0dEIO4Im3tTB0w/dL6qitRg5PKBbOTiTcr09hrdkPhs/Xu4lvrhJB5AGIHxBQ
	 WWQbS7n3+BkQlE7sVzL5cuvgVP7H251SHQCRN3UBK7owChG0b2ryKk9S/aUpnt6p19g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648417;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qtS0vwtZPX3naTybeLcgBoVQDr3nRG/rG19rNdKht6s=;
	b=MzP8X7qNihIDuZNqPHWaYttYl1joYIpglXOl07fxUVb9Xjyc2Sg11D4uiStmxA33lBdc
	 FJmfjxtQmxc6ff+OdUtAM6Xp46y5V/xQjLGnQcD88F87Gec9kscIXwrnc3jutBO6y9Rs/
	 Vco40aGJyvZh3gJT2dp2Q4J9LpCdUkvHnbaeYJoUYt4WoxvysCqpQRjmGNNVQ2k29e0a9
	 mWZ/hT2UPwYltbe4aKZnA89Q3YpCLJ/SnlccVMZLP2hjOWyVhiuFhr9CcjuAdj5E7kODU
	 3luruPE0lfasoLOhPLAOHWslG+jBEJIWjfIoF/XvGkIENH4MLkIL7woexFXwztCqWuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Tf2Oopwq;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD6A606A31D;
	Mon,  7 Dec 2026 13:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Tf2Oopwq
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qtS0vwtZPX3naTybeLcgBoVQDr3nRG/rG19rNdKht6s=;
	b=Tf2OopwqyCeJFXgB0Pb+6OXeQCP1YLUgUZsTt4pJ2VF1FbSkWUCle6bAIoGePYmMOCAKCBzBa
	MPdDsEtNI/Ta7HqNEup/yBVm1a49ES7HfSKkvBONcVxZyKZ1riC6vkZNABMfgpA34P6RA6XYc8j
	YP4LZAVWJyiLIg2lq1Bqubo=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jjhx32jgKzmV73;
	Mon,  7 Dec 2026 20:58:31 +0800 (CST)
Received: from whupemp200008.china.huawei.com (unknown [7.152.184.21])
	by mail.maildlp.com (Postfix) with ESMTPS id 227EF4055B;
	Mon,  7 Dec 2026 21:00:05 +0800 (CST)
Received: from localhost.localdomain (10.50.85.93) by
 whupemp200008.china.huawei.com (7.152.184.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 21:00:03 +0800
From: JiangJieHua <jiangjiehua1@huawei.com>
To: <netdev@vger.kernel.org>
CC: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Kuniyuki Iwashima
	<kuniyu@google.com>, <zhangchangzhong@huawei.com>, <yuehaibing@huawei.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net] net: flush exit_rtnl cross-netns unregistrations before teardown
Date: Mon, 7 Dec 2026 21:57:45 +0800
Message-ID: <20261207135745.8352-1-jiangjiehua1@huawei.com>
X-Mailer: git-send-email 2.33.8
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemp200008.china.huawei.com (7.152.184.21)

With CONFIG_DEBUG_NET_SMALL_RTNL, unregister_netdevice_queue_net()
defers a cross-netns unregister to the target netns' rtnl_net_wq.
geneve and bareudp queue one from ->exit_rtnl() for a device in netns X
whose underlay is netns Y.  Y is torn down before the work is flushed,
so a packet still reaching the tunnel does its outer route lookup in Y
on the cleared loopback_dev:

CPU0: cleanup_net() for Y             CPU1: xmit on X's geneve device
 ------------------------             -------------------------------
ops_exit_rtnl_list()
  geneve_exit_rtnl_net()
    unregister_netdevice_queue_net()
      queue geneve on X's rtnl_net_wq
  ...
ops_exit_list()
  default_device_exit_batch()
    ...
    rtnl_unlock() -> netdev_run_todo()
      loopback_dev_free()
        Y->loopback_dev = NULL
                                      geneve_fill_metadata_dst()
                                        ...
                                        ip_route_output_key_hash_rcu()
                                          if (!fl4->daddr)
                                          dev_out = Y->loopback_dev
                                          __mkroute_output()
                                            __in_dev_get_rcu(dev_out)
                                            /* NULL deref */
    rtnl_net_flush_workqueue()
      ...
      unregister geneve in X

AI review flagged this; it reproduces on v7.4-rc2.  KASAN reported:

      BUG: KASAN: null-ptr-deref in ip_route_output_key_hash_rcu+0x173/0xeb0
      Read of size 8 at addr 00000000000004f0
      Call Trace:
       ip_route_output_key_hash_rcu (include/linux/inetdevice.h:239)
       ip_route_output_key_hash (net/ipv4/route.c:2745)
       ip_route_output_flow (net/ipv4/route.c:2972)
       udp_tunnel_dst_lookup (net/ipv4/udp_tunnel_core.c:255)
       geneve_fill_metadata_dst (drivers/net/geneve.c:1682)
       dev_fill_metadata_dst (net/core/dev.c:777)
       do_execute_actions (net/openvswitch/actions.c:1317) [openvswitch]
       ovs_execute_actions (net/openvswitch/actions.c:1606) [openvswitch]
       ovs_packet_cmd_execute (net/openvswitch/datapath.c:705) [openvswitch]
       genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
       genl_rcv_msg (net/netlink/genetlink.c:1209)
       netlink_rcv_skb (net/netlink/af_netlink.c:2584)
       genl_rcv (net/netlink/genetlink.c:1218)
       netlink_unicast (net/netlink/af_netlink.c:1361)
       netlink_sendmsg (net/netlink/af_netlink.c:1920)
       __sys_sendto (net/socket.c:2283)
       __x64_sys_sendto (net/socket.c:2286)
       x64_sys_call (arch/x86/include/generated/asm/syscalls_64.h:45)
       do_syscall_64 (arch/x86/entry/syscall_64.c:89)
       entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

bareudp has the same issue through bareudp_fill_metadata_dst().

Flush rtnl_net_wq at the end of ops_exit_rtnl_list(), after rtnl_unlock()
and before ops_exit_list() frees the devices.  rtnl_net_flush_workqueue()
is an empty inline without CONFIG_DEBUG_NET_SMALL_RTNL.

Fixes: af3634d4ac65 ("net: Add per-netns netdev unregistration infra.")
Signed-off-by: JiangJieHua <jiangjiehua1@huawei.com>
---
 net/core/net_namespace.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021eeab13..a61b4800c0fe 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -188,6 +188,7 @@ static void ops_exit_rtnl_list(const struct list_head *ops_list,
 	unregister_netdevice_many(&dev_kill_list);
 
 	rtnl_unlock();
+	rtnl_net_flush_workqueue();
 }
 
 static void ops_exit_list(const struct pernet_operations *ops,
-- 
2.33.8

