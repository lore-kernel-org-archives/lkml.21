Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257675;
	b=zVPTK94+UqZGLWoNDjRoA1XoEVr12CVFl6w2yJp89cyoXHI0KCQMCxZ7+ylhiHB/qrsh
	 OSOzW1+YaEN4P2kpPWUGTi63f9brAccBgw4AOjXCbamvj8jZFW6hhcI0jFP+9NXhBURKz
	 /J7umkCDBCPTv8QD4LjadmVNGE8bOGcHqWNLpBSoNfLnNDfFm2Flk8W7qsNFmYfVUBLhR
	 CDhKvRP0wuJNX+Yq8c5xo+NzzAlPb1RvmjnyM4MQdKQTJ9474AD+2dOTdms5PepbiYWYz
	 nKi0gUqvllhiQDr15qR1vlt7rJ764yZlrN+WtoruLcqeDzNIhRC6IVVqzBtJ0XTHj9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257675;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=73pBN9DmJibP6nPvgJoiQB3HFdWW8tPWGjJrx/JVUt8=;
	b=pFxeIvq1w/QOwD7j+9+23bgPdFE9buzQV80lmM7KoVj9iTXG49tSXSW1Siz2YcFOSASV
	 YtVYJQGuCn2AD7FzO+wfdlYpXjqSkfHaTkM6oAa20BO8Hl1m+AU3WafwYIvKxw1OZxVCc
	 RHB8zyUihJFHind3Rfo6ziSVdDWWqyIr1FO/16mY49JHkE+iu3W5GoW7TssfrvYHEE0RZ
	 0TpXRaONOR7hnxpZNupbEOB6ckCR6ec2Pp+RKebqUkTMj7LoPvMCOZAHlTGv5t7Wr0jdx
	 ObQHDoZkNRaiq8jMPFTap+3ESZv9KG7yXbg5KCxLdTOfGiNYWdxXPSy6ryOQ7u7I8Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqJbOqRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA28606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqJbOqRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1EF1F00893;
	Thu,  3 Dec 2026 00:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257675;
	bh=73pBN9DmJibP6nPvgJoiQB3HFdWW8tPWGjJrx/JVUt8=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=XqJbOqRfAT7jvVzX0j4iU0Aemkg0Hy2DYJ5JGJWU4sx/X98Pk8kY90JJEResjm7TQ
	 S+NbKHayNLLyuj0becDFRxSCzQ9pqYXSCaBZqMIFHg05Q43TfyFBQojLATmkc3vEo1
	 e7VonEIWx8hqFTF7n6BEHc/ChFrkyTgKXkF8BQyRDzr/ml5YxIkjUs99BgfDwvBgAx
	 FMac/8YUoaSh3sfjFfKo/gmeDxlrkF0vmttM3ZFzLGzefq2lCKIImI/tZUx6VbcJyT
	 EcwTZlnmJATK0/3Be0X5a9ocl/MvPzO7nwNgpWqrWOrNDeV0RSM5GF/TBPtddFhQBx
	 MIXEZgfHICnOg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 4BE64CE10F5; Wed,  2 Dec 2026 16:27:55 -0800 (PST)
Date: Wed, 2 Dec 2026 16:27:55 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: dave@stgolabs.net, josh@joshtriplett.org, jfern@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] locktorture: Invoke synchronize_rcu() before
 rcu_barrier() in chain cleanup phase
Message-ID: <ea46b2f4-c149-4954-8605-f39a98946dfe@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261126084249.17746-1-qiang.zhang@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126084249.17746-1-qiang.zhang@linux.dev>

On Thu, Nov 26, 2026 at 04:42:49PM +0800, Zqiang wrote:
> A currently-executing chain callback can read the old crc_stop=false and
> re-enqueues itself via call_rcu() only after rcu_barrier() has been
> inserted barrier callback. the late callback is invisible to rcu_barrier(),
> so kfree() races with loading the freed crcp->crc_stop:
> 
>           CPUA                                        CPUB
> call_rcu_chain_cleanup()                         rcu callback run:
>                                                  call_rcu_chain_cb()
>                                                  ->smp_load_acquire(crc_stop) is false
> 
> ->smp_store_release(crc_stop, true)
> ->rcu_barrier() start
> 
>                                                  ->call_rcu() after rcu_barrier() start
>                                                  and rcu_barrier() miss this rcu callback
> 
> ->rcu_barrier() return
> kfree(chain_list)
>                                                  call_rcu_chain_cb() run again and
>                                                  load crcp->crc_stop //UAF
> 
> This commit add a synchronize_rcu() between the flag store and rcu_barrier(),
> it makes crcp->crc_stop visible on all CPUs once the RCU grace period has
> elapsed and also wait any in-flight rcu callback to re-enqueue before it
> completes. so rcu_barrier() can see and waits for that last callback complete
> before kfree().
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
>  kernel/locking/locktorture.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/kernel/locking/locktorture.c b/kernel/locking/locktorture.c
> index e618bcf75e2d..665fa79c93e6 100644
> --- a/kernel/locking/locktorture.c
> +++ b/kernel/locking/locktorture.c
> @@ -1148,6 +1148,7 @@ static void call_rcu_chain_cleanup(void)
>  		return;
>  	for (i = 0; i < call_rcu_chains; i++)
>  		smp_store_release(&call_rcu_chain_list[i].crc_stop, true);
> +	synchronize_rcu();
>  	rcu_barrier();
>  	kfree(call_rcu_chain_list);
>  	call_rcu_chain_list = NULL;
> -- 
> 2.17.1
> 
