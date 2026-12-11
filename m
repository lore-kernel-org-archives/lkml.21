Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965197;
	b=IK3r2JvcjUp5c5xGkCQUw2FS0qPsTftOahCSdU+EcEFFcrvbqg/ASbKuKbOAiAj/X7rY
	 sHtViDF9Tv49SGVg8DqFgxuRrDUKbY9Bm8fTsKjSRs/NV3kunkiVvX6+IfI4muq7zI60k
	 q/rp/LBWPQ3CDtWey5CZMej7c1Vg98Z6i8/AuVkyG0SdYJtVH38oAmKKob27BPvJ7Bkkw
	 BRHtkTteo5Yp8li/zyBa6IfvPdoYv2T+SIcjQNqcpR29Z0YM1z7nGDfoQwlM9owFvL3AB
	 gV6mVBesnqeU+tKaIwKfDREQcraADZyPJXPWr6u1lYd1XDM6MPcVqaiG9V0P0bIiN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965197;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S28VRXGJZA9D654hNMZsAdJ6O9q8Y63Qi5YgD1Rjjpk=;
	b=z0RzOW4lf2jj8XheLQX52gnyI/+aYv6YjL04qsB8GMe+T3MxF/l7IndyMwTKc03fsfby
	 O33fhu4QA0lMO87RMJaj3ytLARJ9zMyuRcQqHK9bcTbTx+F/A3zolYkTXwf941wWpVLbc
	 C+uoKykjGxsCv1LlXnqnP/uqgw4J1Z3xsEYW3VUM4KZ2PIm6hAdrhH9Q41Pdb1SVwsUun
	 5xqDQ8g/iaBeDXq22EloTmJ3C+ORUdwRjhrSEomIfF0qS/kfyCkH4jXfBViXcP7Q7f9G2
	 QZllp12D/NQEOYidKR/tfBDZdxASAbGd26M+RXiiuQBjmp3+bAg/FMlrx4dFd60NYWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfvdTbkc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E211606A325;
	Fri, 11 Dec 2026 04:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfvdTbkc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72241F0093B;
	Fri, 11 Dec 2026 04:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965197;
	bh=S28VRXGJZA9D654hNMZsAdJ6O9q8Y63Qi5YgD1Rjjpk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UfvdTbkcrnDW5xBFI0x47op3UH5WbbWd7bLHWGfH6YVhX2sMlDMnmljSjV7Fq2KCP
	 HHOnCGqIEdFj7c9Yg5ntnomjQqgFqTIw+7b8w2m+0je2fUdP3TWwmEcub80gHojfm3
	 Z3EwqPuEokvj2PndfcnMPBoHWotgdgNteg6GCs0dzZw6KQh3eX3zQfJWXFR6Pd5RlL
	 dCaJLHr38TQwZh3onOkisgrcsUSDXcEF2abmPiITD+9PqY5ysQbMzRujVdbD0RAG3g
	 EEF5HF6IdjdAv5tJO5zOIFlqhHxSyYK38N6kklPCSwRCFAp5KOl/ynzlo+6bBAfZIH
	 6/Q4Zv5GBj5WQ==
Subject: Re: [PATCH net] net: flush exit_rtnl cross-netns unregistrations
 before teardown
From: netdev-bot+sashiko@kernel.org
To: jiangjiehua1@huawei.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, kuniyu@google.com,
 zhangchangzhong@huawei.com, yuehaibing@huawei.com,
 linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 04:59:56 +0000
Message-ID: <179696519635.3148.7373688897985817885@kernel.org>
In-Reply-To: <20261207135745.8352-1-jiangjiehua1@huawei.com>
References: <20261207135745.8352-1-jiangjiehua1@huawei.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix treats flush_workqueue(rtnl_net_wq) in
  ops_exit_rtnl_list() as a guarantee that every cross-netns unregister…

--

net: flush exit_rtnl cross-netns unregistrations before teardown

With CONFIG_DEBUG_NET_SMALL_RTNL, geneve and bareudp queue cross-netns
unregisters from ->exit_rtnl() onto rtnl_net_wq. That work can run after
the underlay netns has already been torn down. This patch adds
rtnl_net_flush_workqueue() at the end of ops_exit_rtnl_list(), so the
work is flushed before ops_exit_list() runs.

> diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
> index 217021eeab131..a61b4800c0fee 100644
> --- a/net/core/net_namespace.c
> +++ b/net/core/net_namespace.c
> @@ -188,6 +188,7 @@ static void ops_exit_rtnl_list(const struct list_head *ops_list,
>  	unregister_netdevice_many(&dev_kill_list);
>  
>  	rtnl_unlock();
> +	rtnl_net_flush_workqueue();

[Severity: High]
Does this flush guarantee that the cross-netns unregisters queued by
->exit_rtnl() have finished before ops_exit_list() tears down Y?

flush_workqueue() only waits for rtnl_net_work_func(), and that work item
does not own the devices on X->dev_unreg_head. Any caller of
rtnl_net_unlock(X) drains the list itself:

net/core/rtnetlink.c:__rtnl_net_unlock() {
	ASSERT_RTNL();

	unregister_netdevice_many_net(net);
	mutex_unlock(&net->rtnl_mutex);
}

One such caller is an unprivileged SIOCGIFCONF in netns X, via
dev_ifconf() -> rtnl_net_lock(net) / rtnl_net_unlock(net).

Suppose that thread takes RTNL after the rtnl_unlock() above but before
the work runs. It splices X->dev_unreg_head in
unregister_netdevice_many_net() and unregisters the bareudp device. It
then blocks in netdev_run_todo() -> netdev_wait_allrefs_any() with RTNL
dropped.

The work item then finds nothing to do:

net/core/rtnetlink.c:rtnl_net_work_func() {
	...
	if (list_empty(&net->dev_unreg_head))
		return;
	...
}

Even if the work wins the race to the list check, it only does a no-op
lock/unlock with an empty todo list. Either way, flush_workqueue()
returns while the device in X is still referenced. An OVS vport is one
example: it stays in the datapath until dp_notify_work runs under
ovs_lock().

cleanup_net() then goes on to default_device_exit_batch(), which frees
Y's loopback, and loopback_dev_free() sets Y->loopback_dev = NULL. The
wait there only counts devices of the dying netns:

	wait_event(netdev_unregistering_wq, !netns_dev_unreg_pending(net_list));

net_set_todo() counted the bareudp device in X->dev_unreg_pending, so
nothing waits for it here.

Next, an OVS_PACKET_CMD_EXECUTE with OVS_USERSPACE_ATTR_EGRESS_TUN_PORT
reaches output_userspace() -> dev_fill_metadata_dst(vport->dev) ->
bareudp_fill_metadata_dst(). The IPv4 branch there does not check
bareudp->sk, which bareudp_stop() has already cleared:

	if (!ipv6_mod_enabled() || ip_tunnel_info_af(info) == AF_INET) {
		struct rtable *rt;
		__be32 saddr;

		rt = udp_tunnel_dst_lookup(skb, dev, bareudp->net, 0, &saddr,

Can this still reach ip_route_output_key_hash_rcu() with
Y->loopback_dev == NULL? That is the bareudp case the commit message
says is fixed.

geneve does not seem to be exposed on this path, because
geneve_fill_metadata_dst() returns -EIO once dev_close has cleared sock4.

Would it work better to wait for the unregistration itself to finish,
rather than the work item? One option is a per-netns count of pending
cross-netns unregisters, waited on via netdev_unregistering_wq like
netns_dev_unreg_pending().

>  }
>  
>  static void ops_exit_list(const struct pernet_operations *ops,

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207135745.8352-1-jiangjiehua1%40huawei.com
