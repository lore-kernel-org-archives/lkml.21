Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306770;
	b=eJgHLePBuxPVtmCB6Fc7qyX5DFl+Qg3ejzw0A0C1z0f68ZiYiEGPcK3sJEXZPPatrnUQ
	 AQFWAL5ry5GCgEZdEfToVFzyvIRfdyukqcbO77lSQ/UdmD7oMbqydtLAxPXSzmwmYbwsQ
	 nk34ELLfRQ8/dZc7v0YWQW60TySM0n7Hdao4OHiqQP7+Vf9noEc5B5fii2oQevL5tgsQZ
	 eqb4d6zppgcxggMdvyRbZjE37QB3O48bLO7AoWfj4XS7VdNgslEZ1KJXBsBZipThJtkNg
	 IAgJNcnMiyFA4ACqOrz2Cwk94sMtYYpdb5JuGyhfZzgU3P6DjgegNWu3JuM3I6C3dGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306770;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Lp/YVVR2FyseWTpBPbnqK1kgVPP4Gg7GOYiOF/NIkiI=;
	b=xhcjB7nOMU5EdGwUTdvd9Mq3y1Zv7PSIuZxOKf9AwrGzZrEU7wzZJFKu4CxczUtSloFa
	 dQPmYeIV1p/3/MUiizEWMmzuf9RVDuB3RYYoKyWzyTr/o5xdDTpdxNIkeYL29vwSAg69M
	 HhbsQ+DBE/NiXTJbn0h+1C7cKP8G0vi9+yBfgQKv2uP2EsDncerdB4WFN8WJJObu73WUX
	 POB0/1AYFGC2imivMyp+u2+y24YVJKWw5lqOwpk0NdXeLwpKMMzsGOYra2hQxPPKZ7WN8
	 4AJUxrfyO1ztgjC6ykmVG0Gxp78p4OCFDPUyqs3grwHImAiC47NXzP1uZ86AG2VVAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="awS/gmqA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9729E606A322;
	Thu,  3 Dec 2026 14:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awS/gmqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93D121F00893;
	Thu,  3 Dec 2026 14:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306770;
	bh=Lp/YVVR2FyseWTpBPbnqK1kgVPP4Gg7GOYiOF/NIkiI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=awS/gmqA67qXxyPAbaGLE+ixMAazOFNepBboAOHU8gYwlir+2ti77DZGTodetHNAo
	 DkkFOZ4Vc9G9iNJkqx7TcTT6B297IHM9P1agWwJIRqTF+ENwmo5P4A3nMzKwNmDy52
	 7HQqZQ0WnJTnnjiXULEEJkdWK9QrHnYTYRTWMUqx1SN6sj885U3lf96RPyBNiae32e
	 u77UkWQEZYld8DFPc2uijlZ4uOr7vZa1yYgihWrK0E5hNVTdPhWEFNd42kwNjaA6Wb
	 nRP0SUCXTfmS2vAAtlgMTgufQNe1EVuEOyjjKb6MK4UFNB1I+kpxxH6J+l12peVu/4
	 pAx8t9qPVBQ9w==
Subject: Re: [PATCH net-next v2] mlxsw: spectrum_switchdev: fix wrong list
 member in flood rollback
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: idosch@nvidia.com, petrm@nvidia.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 14:06:09 +0000
Message-ID: <179630676913.3146.11195765689296855371@kernel.org>
In-Reply-To: <20261201140545.1572541-1-zihengw03@163.com>
References: <20261201140545.1572541-1-zihengw03@163.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The v2 changelog says the Fixes: tag was dropped as "non-
  regression".
- [Low] The commit message for "mlxsw: spectrum_switchdev: fix wrong list
  member in flood rollback" explains the mechanics: rollback now…

--

mlxsw: spectrum_switchdev: fix wrong list member in flood rollback

This patch fixes the err_fid_flood_set rollback loop in
mlxsw_sp_bridge_vlans_flood_set(). The loop now iterates with the
bridge_vlan_node member instead of the list member, so it walks
bridge_vlan->port_vlan_list just like the forward loop.

> Use bridge_vlan_node so rollback computes the proper container address
> and walks the same list as the forward loop.

[Severity: Low]
Could the commit message also say what the old rollback did when
mlxsw_sp_fid_flood_set() failed?

In struct mlxsw_sp_port_vlan, list links the entry into
mlxsw_sp_port->vlans_list. bridge_vlan_node links it into
bridge_vlan->port_vlan_list:

struct mlxsw_sp_port_vlan {
	struct list_head list;
	struct mlxsw_sp_port *mlxsw_sp_port;
	struct mlxsw_sp_fid *fid;
	...
	struct list_head bridge_vlan_node;
};

So the old loop walked the failing port's vlans_list. It called
mlxsw_sp_fid_flood_set(..., !member) on the FIDs of unrelated VLANs on
that port and rewrote their hardware flood membership.

The check against &bridge_vlan->port_vlan_list could never match, so the
loop never stopped there. When the walk reached &mlxsw_sp_port->vlans_list,
it treated the list head as an entry. Since list is at offset 0, ->fid
pointed at mlxsw_sp_port->qdisc and ->mlxsw_sp_port pointed at
mlxsw_sp_port->default_vlan:

struct mlxsw_sp_port {
	...
	struct list_head vlans_list;
	struct mlxsw_sp_port_vlan *default_vlan;
	struct mlxsw_sp_qdisc_state *qdisc;
	...
};

mlxsw_sp_fid_flood_set() then follows fid->fid_family and
fid_family->flood_profile through that garbage pointer, which would likely
oops. If it doesn't oops, the walk goes round the circular list forever.

A bridge mcast_snooping toggle can reach this path:

mlxsw_sp_port_attr_set()->mlxsw_sp_port_mc_disabled_set()->
mlxsw_sp_bridge_ports_flood_table_set()->mlxsw_sp_bridge_vlans_flood_set()

It triggers when mlxsw_sp_fid_flood_set() -> mlxsw_sp_pgt_entry_port_add()
fails because an allocation or a register write fails.

Documentation/process/submitting-patches.rst asks for the user-visible
impact even when a problem was found by code review. Could the changelog
mention the possible oops or endless loop? Otherwise the fix may look like
a cosmetic error-path cleanup.

> v1 -> v2:
> - Retarget from net to net-next, drop non-regression Fixes tag, and add
>   Petr Machata's Reviewed-by.

[Severity: Medium]
Should this keep a Fixes: tag?

git blame shows that this commit added both
mlxsw_sp_bridge_vlans_flood_set() and the list member in its rollback
loop:

a6f43b1dad800d ("mlxsw: spectrum_switchdev: Simplify mlxsw_sp_port_mc_disabled_set()")

That commit is in v6.0 and later.

Documentation/process/maintainer-netdev.rst says the Fixes: tag is
required for fixes regardless of the tree. That applies whether or not the
bug is a regression.

Without the tag or a Cc: stable, stable kernels from v6.0 on have nothing
telling them they need this one-line fix. They would keep the rollback
path described above.

Something like:

Fixes: a6f43b1dad800d ("mlxsw: spectrum_switchdev: Simplify mlxsw_sp_port_mc_disabled_set()")

I couldn't see the v1 review discussion. If a maintainer asked for the tag
to be dropped there, please disregard this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201140545.1572541-1-zihengw03%40163.com
