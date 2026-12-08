Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739379;
	b=nW0cLaDLpRoHftg7mw5z/UNFHlx0br9KoBJERCr50SflqgzNum7JvfUjOy8k/i42iNZB
	 38BgutZKjaKUJv90cAN0zMhtYKRd4HRsZ5IMWnBBRa4DNEW2zylgI7jvgCNLgrKC0DMdW
	 SdBKs1X5MovV/bPlYM8l+SfJpfo7zNgmxbymj/6Sqm1A0D157MCjGoThqirSxmUSiXfEi
	 HRyFkbJCqwnQq1dRB4+8U8LmaN8sxjfpUWC5mrbRK8sVW2K0oOTxEva/d6UVUB+htXQFQ
	 e3MSgUvuC1czJ2Ko3q6577GVXmgcE5T3poxj9/N2DSQrrKo0bJE3NQoWblWStQoWnwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739379;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=9M49xFa9TXFdLDx4Gf5HGRRJT6mvOdwElQDpMFPPDOU=;
	b=aeat8JVXliKPlQm7f/IBLXm2c6P2Kj6zNzG4ubkxEb6vIwR++ngGQvDbDe8J1DvHWbEW
	 KN28oykXuqbZy8gCRc+cUBcq2iXfvWl8RrcGqhLfvAUp8c6oZKYd3ZVnb3naNEwNmWNJM
	 hWNnQ/xJko4m2Bjoa7fl9/MQ2Cn8k5n5mQazVJX/Jyl59mizYXNlRbwHmmcQqpJtcuR0/
	 LcwOYrlbkAnuhgKnHLF5xETDcRS83ceyDVHISHggxILDLS2miJloc1fGYNd0jqZHvym19
	 mOeCMj6/PhrgrQY6D/KngpkNuv9wifmz8iX62HAOIAkwojHOMnfJiZQDEvqDnDB/BIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=W1dmSqRd;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DB6606A698;
	Tue,  8 Dec 2026 14:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DB6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=W1dmSqRd
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jkLc15sD6zcl;
	Tue, 08 Dec 2026 15:16:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796739361;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9M49xFa9TXFdLDx4Gf5HGRRJT6mvOdwElQDpMFPPDOU=;
	b=W1dmSqRdvR+y5tEmp05OpOBTjTZl2QUkgI6CM4chfdt8dNhU/+uz+WTKHfgQKkobPcFOWk
	7fxLiS5RMHsKWCRD1dBsEemTbBKDnu7Qmq+xJio0rb7Ekf5g315xeGbS1JcBB3uta5OiPr
	cUJgVdUTSU5WY5UU17cqgFNW7/Y9Y4EXUAOH7ZNK4c2GDGRL6fNjmHsxF8u/r6ijqVo2AN
	htk3lHHnv/4pyUFyiLRS9Rc87ALQwY9tdU+N5Q7u7tnAcmqZr2vzCfO1sSVGqu1TAF8lh1
	4fCMVaiSmhT9vagX737O53DgFGWw7y9Kwqn5Ww2TSmEGO4ky/txniI2unLNljw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	antonio@mandelbit.com
Subject: Re: [PATCH net-next 2/2] ipv6: allocate the flush serial under each table's lock
Date: Tue,  8 Dec 2026 15:15:49 +0100
Message-ID: <20261208141550.380197-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208105623.GA919883@shredder>
References: <97a514831d146250ac95222f55ee5a9334b624d1.1796382778.git.ralf@mandelbit.com> <179647124393.3146.12155290401829441082@kernel.org> <20261206102533.195090-1-ralf@mandelbit.com> <20261208105623.GA919883@shredder>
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
X-Rspamd-Queue-Id: 4jkLc15sD6zcl

On Tue, 08 Dec 2026 12:56:23 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> We can avoid bumping the serial number if it didn't change since the
> last table was walked. It's safe because the check is done under the
> table's lock: if the counter didn't change, no node in this table can
> have a newer serial number.
>
> Untested:
>
> diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
> --- a/net/ipv6/ip6_fib.c
> +++ b/net/ipv6/ip6_fib.c
> @@ -139,6 +139,8 @@ static int fib6_new_sernum(struct net *net)
>  
>  enum {
>  	FIB6_NO_SERNUM_CHANGE = 0,
> +	/* Allocate the flush serial under each table's tb6_lock */
> +	FIB6_NEW_SERNUM = -1,
>  };
>  
>  void fib6_update_sernum(struct net *net, struct fib6_info *f6i)
> @@ -2337,6 +2339,7 @@ static void __fib6_clean_all(struct net *net,
>  {
>  	struct fib6_table *table;
>  	struct hlist_head *head;
> +	int table_sn = sernum;
>  	unsigned int h;
>  
>  	rcu_read_lock();
> @@ -2344,8 +2347,11 @@ static void __fib6_clean_all(struct net *net,
>  		head = &net->ipv6.fib_table_hash[h];
>  		hlist_for_each_entry_rcu(table, head, tb6_hlist) {
>  			spin_lock_bh(&table->tb6_lock);
> -			fib6_clean_tree(net, &table->tb6_root,
> -					func, sernum, arg, skip_notify);
> +			if (sernum == FIB6_NEW_SERNUM &&
> +			    atomic_read(&net->ipv6.fib6_sernum) != table_sn)
> +				table_sn = fib6_new_sernum(net);
> +			fib6_clean_tree(net, &table->tb6_root, func,
> +					table_sn, arg, skip_notify);
>  			spin_unlock_bh(&table->tb6_lock);
>  		}
>  	}
> @@ -2367,9 +2373,7 @@ void fib6_clean_all_skip_notify(struct net *net,
>  
>  static void fib6_flush_trees(struct net *net)
>  {
> -	int new_sernum = fib6_new_sernum(net);
> -
> -	__fib6_clean_all(net, NULL, new_sernum, NULL, false);
> +	__fib6_clean_all(net, NULL, FIB6_NEW_SERNUM, NULL, false);
>  }
>  
>  /*
>

Thanks, that keeps a flush that races with no writer to a single
advance. I'll take it in v2, together with your nit on 1/2.

pw-bot: cr

-- 
Ralf Lici
Mandelbit Srl
