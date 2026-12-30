Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615076;
	b=4DwUBSAR16Ukh9+QiA2L0o4Zzgp5t4TBB2eWSYcxQrcZaK+5gdp7/TL+pbmS75vqmotx
	 KDzMa3Q+sbZx50CFhQSY7C7J/lhKnyn6aWCvovFigSz1pwIw6uVJdffyErqqFASsTvotM
	 EdJIjtxhGG7U1WfdOjqqJ4BvmLlOKB2SvRIJGTnfj6uRWAlgMRU5s2zdx90Qo33YI4aZD
	 41Gvuz/IlG51OcBe4lXAjNh3/ImDaTYt18nT1TP0D02h6H7U4tcm2oIC4rKv4uZWCkxgA
	 kURYqxvBFuemgTIPWP+ls2XqkHFe6Glm6h0VHDjdkMQXINXse9/XknuKdxrmi56/4kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615076;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AUn8JK5odQAFLpsT3wIdCOfA+7WV345tCRjbP3TADTo=;
	b=vygB9+41u2RHeFd3g6xWPwlepbktGDSKAlTQ1XAUkbjiyJD0jqO9uCBZOATLMdojzlbP
	 LmlpfN7nyJ4jCg3C2PgXMqIOLx1GASyA3DO5g+3sUQVGD67ONv998k5qtycIO+weYAiKS
	 Ei0WHHsMKBhSHu2dcoXIqJA1t0kb4j2Y3/giAslODhZA6yNypZESdnIUNbteqMLPd5WhD
	 +5EOoOXElTLi4KF1vLRC+ZXb1q2NgjDFxUKzfRCdAhxs5XFLl04RJbtFq0aD8mcGFavQ1
	 q4jC+qwSIdRQJQvjaq3LorkklgSM/FEjeu1S1m++DV4e+JV3woVpE+TR1vFbf7zKXMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Tg48OZ9l;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75775606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75775606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Tg48OZ9l
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798615066; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=AUn8JK5odQAFLpsT3wIdCOfA+7WV345tCRjbP3TADTo=;
	b=Tg48OZ9lnkJrxU/DMgSwTq2lhMtqat2bGh5x6f+B813ZWSS443Rfc0oW9Ul7M6lq15N+RPOSoqirxYyqb5wTh2CYxIXUQQJJOGQ3fp6B4yHueNe+471bQBJ6tuMA0cK5YMAU8OtLAFHLiB8WsYckUgi1ica/qdDhVUCOdLk3AW8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XJ4kZJz_1798615065;
Received: from 30.246.104.171(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ4kZJz_1798615065 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 15:17:46 +0800
Message-ID: <237d2591-2a3b-4ccd-b191-e6f0674e310b@linux.alibaba.com>
Date: Wed, 30 Dec 2026 15:17:44 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ocfs2/cluster: free default configfs groups on release
To: Heming Zhao <heming.zhao@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: mark@fasheh.com, jlbec@evilplan.org, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
References: <20261230070347.10241-1-heming.zhao@suse.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261230070347.10241-1-heming.zhao@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/30/26 3:03 PM, Heming Zhao wrote:
> When a cluster directory is created in configfs,
> o2nm_cluster_group_make_group() dynamically allocates both a struct
> o2nm_node_group and a struct o2hb_heartbeat_group (via o2hb_alloc_hb_set())
> and attaches them as default subgroups of cluster->cl_group. When the
> cluster directory is removed, or when configfs_mkdir() unwinds after
> link_group(), o2nm_cluster_group_drop_item() calls
> configfs_remove_default_groups() to drop the default groups' references.
> However, neither o2hb_heartbeat_group_type nor o2nm_node_group_type defines
> ct_item_ops with a release callback, so config_item_cleanup() clears
> ci_name and returns without freeing either object. As a result, both
> allocations are leaked on cluster teardown, triggering kmemleak reports of
> unreferenced objects allocated in o2hb_alloc_hb_set() via
> o2nm_cluster_group_make_group().
> 
> To fix this, Add release callbacks for o2hb_heartbeat_group_type and
> o2nm_node_group_type, so both default groups are freed when their
> config_item reference count drops to zero. Also initialise the node
> group before linking it as a default group, so the item is fully set
> up before it becomes reachable.
> 
> Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Assisted-by: Gemini
> Reported-by: syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=9920ce8b8f9a33afffaa
> Signed-off-by: Heming Zhao <heming.zhao@suse.com>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
> This patch was generated by syzbot[1], I reviewed the code.
> 
> [1]:
> - https://lore.kernel.org/syzbot/d76fc987-f751-46ef-93fb-3ee761b31f25@mail.kernel.org/T/#u
> - https://lore.kernel.org/ocfs2-devel/6b33be7c.00b9346b.be1cf.0768.GAE@google.com/T/#u
> 
> v1->v2: revise the commit log to remove redundant content.
> ---
>  fs/ocfs2/cluster/heartbeat.c   | 10 ++++++++++
>  fs/ocfs2/cluster/nodemanager.c | 18 ++++++++++++++----
>  2 files changed, 24 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
> index 77e3dec0609b..0fbc2a17dbbc 100644
> --- a/fs/ocfs2/cluster/heartbeat.c
> +++ b/fs/ocfs2/cluster/heartbeat.c
> @@ -2374,7 +2374,17 @@ static const struct configfs_group_operations o2hb_heartbeat_group_group_ops = {
>  	.drop_item	= o2hb_heartbeat_group_drop_item,
>  };
>  
> +static void o2hb_heartbeat_group_release(struct config_item *item)
> +{
> +	o2hb_free_hb_set(to_config_group(item));
> +}
> +
> +static const struct configfs_item_operations o2hb_heartbeat_group_item_ops = {
> +	.release	= o2hb_heartbeat_group_release,
> +};
> +
>  static const struct config_item_type o2hb_heartbeat_group_type = {
> +	.ct_item_ops	= &o2hb_heartbeat_group_item_ops,
>  	.ct_group_ops	= &o2hb_heartbeat_group_group_ops,
>  	.ct_attrs	= o2hb_heartbeat_group_attrs,
>  	.ct_owner	= THIS_MODULE,
> diff --git a/fs/ocfs2/cluster/nodemanager.c b/fs/ocfs2/cluster/nodemanager.c
> index 91f8fcc6193f..0389966a634e 100644
> --- a/fs/ocfs2/cluster/nodemanager.c
> +++ b/fs/ocfs2/cluster/nodemanager.c
> @@ -419,14 +419,12 @@ struct o2nm_node_group {
>  	/* some stuff? */
>  };
>  
> -#if 0
>  static struct o2nm_node_group *to_o2nm_node_group(struct config_group *group)
>  {
>  	return group ?
>  		container_of(group, struct o2nm_node_group, ns_group)
>  		: NULL;
>  }
> -#endif
>  
>  static ssize_t o2nm_cluster_attr_write(const char *page, ssize_t count,
>                                         unsigned int *val)
> @@ -652,7 +650,19 @@ static const struct configfs_group_operations o2nm_node_group_group_ops = {
>  	.drop_item	= o2nm_node_group_drop_item,
>  };
>  
> +static void o2nm_node_group_release(struct config_item *item)
> +{
> +	struct o2nm_node_group *ns = to_o2nm_node_group(to_config_group(item));
> +
> +	kfree(ns);
> +}
> +
> +static const struct configfs_item_operations o2nm_node_group_item_ops = {
> +	.release	= o2nm_node_group_release,
> +};
> +
>  static const struct config_item_type o2nm_node_group_type = {
> +	.ct_item_ops	= &o2nm_node_group_item_ops,
>  	.ct_group_ops	= &o2nm_node_group_group_ops,
>  	.ct_owner	= THIS_MODULE,
>  };
> @@ -712,10 +722,10 @@ static struct config_group *o2nm_cluster_group_make_group(struct config_group *g
>  
>  	config_group_init_type_name(&cluster->cl_group, name,
>  				    &o2nm_cluster_type);
> -	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
> -
>  	config_group_init_type_name(&ns->ns_group, "node",
>  				    &o2nm_node_group_type);
> +
> +	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
>  	configfs_add_default_group(o2hb_group, &cluster->cl_group);
>  
>  	rwlock_init(&cluster->cl_nodes_lock);

