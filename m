Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515643;
	b=RXTFhzepa7RpKCehEEPG44v1jkFzT3DKxXDN23B+w9YscgR0its9vgpZzd43tHE2vZol
	 gWsfvVijGMaWf5obUmcEAKOoweb/Cy41EH18rzDXXpqS4zEqbtNO/cUpdfAWyzzC/6tFe
	 tqMSNCbxEVDl/IWYpPum/BicaODkvCBTA4bhlA1tC03ynMMRQRywxu+18ecIFOeCD2q0d
	 GztxfKOqlG9vi+2TPh7TUWbYIFBU86ykeeP49L+uN7yY0vWb9lYrAq/SFCMRBxz2Xs6Mq
	 fEmf9EziclUoIZb/cv2CC6iQmWvHWgSrCBS1q0+hyxTGZtcLTtz0lTBaM+i5KmUsGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515643;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1j3+RRQKHctTY7dNzp8Lj7SN40KvHLITHhYCzr8mjAc=;
	b=kO7PuHlxlP/iMpSGA8BXfJDKBV3tGVaGWX2BSrc7q7mNXf5aqbe/QM6mBZNYNgfGWw/S
	 t/CYyvn88goCuF0m5dO/h38r2+wnffhoh+ZyelC0xNxTpu51o99wtsvoseRf1AVd8Wwrp
	 1FZlqWkjKRZk/e9ijDfMsKVorrs3jWf2DdwiVNpwi/PLtaxWjOXEoE/kVglHIPTatT/DU
	 n6PeXvmH35k5gHAvzizl/FUfGa78DSrODfveIPdpQfFrahSyk4OmeAD9pUkvRrCYgFabT
	 bRh9Bu9uecHcS/0RTsSknKujjgxl8MsoeBz5Uqc1cW5oX2hARKDcAA71HKM+699AtGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2S55ZhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51778606A31D;
	Thu, 17 Dec 2026 13:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2S55ZhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193441F00936;
	Thu, 17 Dec 2026 13:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515642;
	bh=1j3+RRQKHctTY7dNzp8Lj7SN40KvHLITHhYCzr8mjAc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g2S55ZhQ5YKp2tDp2qcrskrB77kDVZH+CrccrJ+6UjdWT4KvuC6GgcObk8uZKqaPl
	 WiBAdUNQ8fct7G0r14MM2VY9XL9QFESrLB9G1ExKZqHKfuITDln1MiLFT4AQN5Sdv6
	 uVQEfegKvGzsCxZ9JAfb1nom/YRYnQ23pOATAOMMqM5o/KLcOs2+5lWTqU2bCQqnXF
	 jPApoesivuGhML4qENWbuk3N7iCm2SE0dZ/kBD9I2H9Ch5atGkK3LD20ud6pwyKKAJ
	 Ca3Vqazc+NMX2hJBidMRu7yWUlg29DzVseZVP3EO4lxMJha2e/kIJFTZiXhEqnX37U
	 0AOJSFEKZiLiw==
Subject:
 Re: [PATCH net v3] bonding: fix use-after-free in slave_kobj_release()
From: netdev-bot+sashiko@kernel.org
To: baoli.zhang@linux.intel.com
Cc: netdev@vger.kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 gregkh@linuxfoundation.org, jamie.iles@oss.qualcomm.com,
 linux-kernel@vger.kernel.org, jiayuan.chen@linux.dev, horms@kernel.org,
 liuhangbin@kylinos.cn
Date: Thu, 17 Dec 2026 13:54:01 +0000
Message-ID: <179751564147.3147.10963747181545446483@kernel.org>
In-Reply-To: <20261216015133.1142601-1-baoli.zhang@linux.intel.com>
References: <20261216015133.1142601-1-baoli.zhang@linux.intel.com>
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

- [High] The fix is incomplete for the problem it names.

--

bonding: fix use-after-free in slave_kobj_release()

This patch removes the slave->bond dereference from slave_kobj_release().
With CONFIG_DEBUG_KOBJECT_RELEASE, the deferred release can run after the
bond has already been freed. ad_info is now freed unconditionally, which
relies on it being NULL outside of 802.3ad mode.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 042d7c75548fa..a02d9c8218c22 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -1732,11 +1732,9 @@ static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
>  static void slave_kobj_release(struct kobject *kobj)
>  {
>  	struct slave *slave = to_slave(kobj);
> -	struct bonding *bond = bond_get_bond_by_slave(slave);
>  
>  	cancel_delayed_work_sync(&slave->notify_work);

[Severity: High]
Is this fix complete for the deferred release case it describes?

This cancel_delayed_work_sync() is the only cancel of slave->notify_work.
With CONFIG_DEBUG_KOBJECT_RELEASE it is deferred along with the rest of the
release, but the notify work still targets the bond's workqueue.

__bond_release_one() queues the work while it holds RTNL:

__bond_release_one()
  bond_set_slave_inactive_flags(slave, BOND_SLAVE_NOTIFY_NOW)
    bond_set_slave_state()
      bond_queue_slave_event()
        queue_delayed_work(slave->bond->wq, &slave->notify_work, 0);

RTNL is held, so bond_netdev_notify_work() fails rtnl_trylock() and
re-arms itself:

	} else {
		queue_delayed_work(slave->bond->wq, &slave->notify_work, 1);
	}

After that, __bond_release_one() drops the last reference with
kobject_put(&slave->kobj). It does not cancel the work first.

When the bond is deleted, netdev_run_todo() drops RTNL and calls
bond_destructor(), which does:

	if (bond->wq)
		destroy_workqueue(bond->wq);

The kerneldoc for destroy_workqueue() says it does not wait for delayed
work whose timer is still pending: "All delayed_work must, therefore, be
canceled before calling this function." drain_workqueue() only checks
pwq_is_empty(), so it does not see an armed 1-jiffy timer.

The timer can still be armed at that point. That happens if the last retry
failed rtnl_trylock() because another task held RTNL, or if the work
re-armed itself during the drain. Can the timer then fire into the
destroyed bond->wq?

In that case delayed_work_timer_fn()->__queue_work() would hit this
WARN_ONCE:

	"workqueue: cannot queue %ps on wq %s\n"

If the RCU-deferred free of the workqueue has already completed, it would
read freed wq->flags instead.

Would it make sense to also call
cancel_delayed_work_sync(&slave->notify_work) in __bond_release_one()
before kobject_put(&slave->kobj), while the bond and its workqueue are
still alive? bond_netdev_notify_work() only uses rtnl_trylock(), so this
should not deadlock under RTNL.

> -	if (BOND_MODE(bond) == BOND_MODE_8023AD)
> -		kfree(SLAVE_AD_INFO(slave));
> +	kfree(SLAVE_AD_INFO(slave));
>  
>  	kfree(slave);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216015133.1142601-1-baoli.zhang%40linux.intel.com
