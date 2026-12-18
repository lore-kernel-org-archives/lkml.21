Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625813;
	b=w3UHdHRbXQmoJ9dJ/aGWSKQ3sIjftgGpG2owy2pIDov7L1LA8bS9y5m2yrqTxPxHNp9n
	 ELekIyOWtzZc1pw/7rGQNWg1pJvwUjxnlLCJx8zyg8RrrEsE2dABm5rYEj79nXxV6u4TG
	 nM1we5B+ZgzL9B9z2KEvKb1eydoPgev1qwOM3y9RxBz0kKB3UBaHGH7lyQmdjRlD+8z5w
	 a2BfDP0q2L660mCYHZuM4jwmN1qQLEi2efRbKQSBfeS2EocTyXYjCZTKG5OPqaXBPADJi
	 GLzcnbx2dwBO1usNe4xMMnMbK0LcOTHuKsjfkHOwrV1lWFAY9vl/IJ+zpOa55J/jOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=u7qsB/fawGkTzgTGxBzQ+hw+h57b6uSvmJ1Iv01ESu8=;
	b=TrgszjSTn5RsiGaogGt2jabb85r8+Eacjijpuo3Rz2HY5UUkYyU7bqEVU3YG6526z6++
	 H8lNlm6M1dbH2Ozapf3daUcGRZ7ecyi3w3EPM6xM17Jv7yuSTPU56RFnMDpavrHwTu3LK
	 Z8nhhJ8fEu/vGVU1gNba5XsagDu2I9lhxtYzK5opQGS8IXZCqHXTHUQvwSh6LaUWV7uBC
	 cNbkFKkjgxv9i6z4yyrTHjwYhUsmG9TuN2PAe2Qji307mtWG+kSyNW0nPAyr1PgukPrBF
	 vrI8M2tPh+xzvOe5BvjdagAHEkBv7ucJ2RKmDSJnQXf1Ao7a6/J3WuE5AkVb5dwK0SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFkl7x37;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5204F606A331;
	Fri, 18 Dec 2026 20:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFkl7x37
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EF71F02836;
	Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625813;
	bh=u7qsB/fawGkTzgTGxBzQ+hw+h57b6uSvmJ1Iv01ESu8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NFkl7x37I8i+943sw/ubnZEROR+mQzillxT616JEpe7gJMo0/HqJ1IcCP8g8Exdkf
	 kG9HwW8BLi62R8QDJ7xqiWtg5gvEo+HNSrkLC9uI2YQYYhApXyLQjxP5YBio2cEMmH
	 pmlFAXRH7GWKl+u7WtduFeNd3NwUBmhSIzywEs5VLHscV3ep05+RhtcZy83I6sF2YH
	 3bSUTUMmKVfnHvgBgeCUztuo4JrrdrKUFbtXqtlJMIkiDeLNIKUDTioqbFvliLnWun
	 boq2QwKiVmjbU43i2M+YiEY69vC6IBU/jZeRJGwHQROcyaKrnMbkz6mnpvhKaBh+de
	 vFu95MkWd3ROQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D35392ED58;
	Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] net: hns3: shut down timer and work in
 hclge_state_uninit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179762581149.1942103.16804015435017817828.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 20:30:11 +0000
References: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: shenjian15@huawei.com, shaojijie@huawei.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 yangshuaisong@h-partners.com, kees+treewide@kernel.org,
 chenhao418@huawei.com, tanhuazhong@huawei.com, linyunsheng@huawei.com,
 lipeng321@huawei.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 16:02:26 +0800 you wrote:
> hclge_uninit_ae_dev() calls hclge_state_uninit(), which sets
> HCLGE_STATE_REMOVING and then drains hdev->reset_timer and
> hdev->service_task with timer_delete_sync() and
> cancel_delayed_work_sync().  The misc vector interrupt is only disabled
> later in hclge_uninit_ae_dev(), so an in-flight hclge_misc_irq_handle()
> can still run while this is going on.  On the HCLGE_VECTOR0_EVENT_RST
> path it calls hclge_reset_task_schedule(), which passes its unlocked
> !test_bit(HCLGE_STATE_REMOVING) check and then re-queues the work with
> mod_delayed_work(hclge_wq, &hdev->service_task, 0).  Nothing stops that
> rearm once cancel_delayed_work_sync() has already returned, so the
> cancelled work is queued again.
> 
> [...]

Here is the summary with links:
  - [net] net: hns3: shut down timer and work in hclge_state_uninit
    https://git.kernel.org/netdev/net-next/c/9cadffe375dc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


