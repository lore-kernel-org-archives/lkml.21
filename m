Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327238;
	b=A+1bVT8ba0qglyjWYgol060wJn0OvG0ee+vQyE9mIyG1kxSiRYEJHAoPdQP0krldZFNv
	 sEo5/XUzPD/C75xMbhf67Xjv2HIoqE76jMQVHEMl1Mauwa5GQKfo9fpV++cDH1tuNOVsf
	 pMzO3BCHALzaF/QRbDdQ8064FcSZZKCMUY+CAqNWxjie/uMkln03wgElOCuL/vl+8AYJl
	 S/0nD4Hw/A9V1rR/XLAGRecfjZCIUW3hKg49j3to8l2318FgB0sxolrN3KYzomkkqp48/
	 9cr7j9SNRwEh4A7phnZWpdQ+7+zWKPITT+xnhSafpQtKRBSCjB9vxUO0P83ItqpWfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327238;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nJlP8vMfrArqInWKeAK6zoI08O8ei3HZvNL1+pqmVbE=;
	b=PmyatCmUi3kAoqx91NIR5ov9s8o05jjYnv/sa9GGwx/li56aqx5Xx9VPJDvPQyF3v4vI
	 ljMXnvy9CfXeEaN8JxWVNvldDlr8MFem7d4MbzMwm0oNJS8c0wpH2d84gb98UuzASX7w+
	 cN6nwtpQZg9JJgb99xv4db5UVpR9rcin7pmo7kQhZqpOHbSnkAzH5hOixhu0TtvywQ8v6
	 RSL+vMbEz0OQV0SDGwHxik3BD/vv4fol1zqZauy6wKLR5ZeJ4GjwrymTx/KpIGBeIGvr4
	 OtHi+CHPp+gox6FvKNwi3RnaSvDYkXmy7JFZrKW5G6Omdpxwxu8CNxsYgJzmFmu9N2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrgzeC+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B8F606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrgzeC+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8FC1F0092B;
	Thu,  3 Dec 2026 19:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327237;
	bh=nJlP8vMfrArqInWKeAK6zoI08O8ei3HZvNL1+pqmVbE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QrgzeC+hi4Qo2BKrAGH9Zg8LvIhGmTd4/jZtZkqgFt7dNM40Bjb8Vk7xpJGmwQYg6
	 p5jLT7RmUXfvIDkWh0PGTIM5o+/n8NGwNcQ3JwLk+Jmr5J60H1AIE5ZDfuXDOSD8YD
	 ICqiRn3Q+XaQt4hvCVhetsOrn4SiwDzBznDJrqZlSaIoCpZxn3FpwpU2Yk4G6fXvhP
	 t41KMMp8Qjqzo/zIQWWJ6QoK23B03y2bXPdEXfPQwzle+iDaAQmlmyCDMgBGODRRIz
	 tYKLoZ8iNoS1WjkfAIFKew86IYBlojZUDL51WpsZ5RQ4iFap0OCS4mn6IaW0NxX3ZI
	 ig9Vl9v/n4TUQ==
Date: Thu, 03 Dec 2026 09:47:16 -1000
Message-ID: <839c27773cd17f59e207f5ebcfb1f7f1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: jiangshanlai@gmail.com, syzbot+a73d496b2c6919c3f12c@syzkaller.appspotmail.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] workqueue: Fix false leak report when lockdep is turned off
In-Reply-To: <20261202025250.372140-1-jiayuan.chen@linux.dev>
References: <20261202025250.372140-1-jiayuan.chen@linux.dev>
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
Content-Transfer-Encoding: 7bit

Applied to wq/for-7.5 with the following change:

- READ_ONCE() is used for the lockless debug_locks test.

  --- a/kernel/workqueue.c
  +++ b/kernel/workqueue.c
  @@ -3511,7 +3511,7 @@ __acquires(&pool->lock)

   	if (unlikely((worker->task && in_atomic()) ||
   		     (lockdep_depth(current) != lockdep_start_depth &&
  -		      debug_locks) ||
  +		      READ_ONCE(debug_locks)) ||
   		     rcu_preempt_depth() != rcu_start_depth)) {
   		pr_err("BUG: workqueue leaked atomic, lock or RCU: %s[%d]\n"
   		       "     preempt=0x%08x lock=%d->%d RCU=%d->%d workfn=%ps\n",

Thanks.

--
tejun
