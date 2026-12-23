Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043187;
	b=HYocIEx+L6P3H2m2ftGk8BcoQ8FHWJwBzqAI0cs9KECqOBgRuJT6fcCxt6ATuLUNPFvZ
	 4Dwdq7Tnlyb4OuN2VreRDVxxjMZD7Vn0AKbw7nfru7jBJ0I9Q2hRBSh3I1h0+dadR8F0i
	 /aQtmSriTBlidpSgNIlEEipTi87kkmTWA88FhebaItrPGTBXEHNXV4m2bMCPysL8y3TqG
	 tlU3J/NdLfJ8vF6P3tGnFQsql2h8jFdIfA/p3MaCtkNAF/CjfOKRQymL8yLylRpa22OY5
	 nMvDcnjddwL2jVSbkBNsU+bcLtILUrkUPiZL5gbZSvByAGdIeW03munv6I8jyL4fujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043187;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tK4iQlAKbC/x1sz/i0jXmjhJvO6vSjxDj3lNB0cbEbM=;
	b=OvAeKeRLH5xEoIaaUOBNtKpXnWbCPnUyK1WlB0xgpt11ECWbCEL0NGEAvmoiV9Gt8sQj
	 HklxXuXL7yu/iFPaenSuDx4JrW8rH8iMl+lbnSS0N2KCoI1Fk56F93NszvowJDp+4Tb6t
	 +y6EZGk8dEDJKoiuncAc4/y+pavxsty9OG1kZr1fbzK4eIc+qU6AjAblQ3I6eSa9VowSg
	 oGEiOoz1sOEC9b7KWTXW4q3vKXUt4WNXK/2Zy4e6Edv0Hi9kQXvCGuvsiXKcr6hXl6GTC
	 KQg6H/iFy+0d5NTO8ikCNqxSnw32JGSYgJrjkC/HkNNHeZ6M6tBOYTGwrY8a30Ly4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLqmtLaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ADB606A31A;
	Wed, 23 Dec 2026 16:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLqmtLaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08C3D1F000D9;
	Wed, 23 Dec 2026 16:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043186;
	bh=tK4iQlAKbC/x1sz/i0jXmjhJvO6vSjxDj3lNB0cbEbM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XLqmtLaONnmva80zQr3ZlgSF3tSfJyApANycUStAIwrj3gdenLscNzwK6gLrIC3It
	 3YWG2sZvMI1UKh9c/VkoZ/Peljlgr5ysTrx0RqZ4/DlJ/DjXRW9YvIfyrpnbMQ6u39
	 2/uLDhjMdSj9LM/NxCjsB3J7Zy67gL5LJIRfbX+Lp7XQsSOY1OMjqbptSKnNP/osv+
	 TJ0FmAMmLGF81XPlTdKmwUylhZ/yhKq4fW35DxuLX8FfF2LoZa8grZkPkjtvNVSQPs
	 OLd9GC29E6lC4kVfhAht0MARLgydJ4RAA2EftSQLcSrAn4XR/pBoODQn6M6h84DHlQ
	 DvjIBBD5Jh2eA==
Subject:
 Re: [PATCH net v4] nfc: nci: stop queuing cmd_work when unregistering device
From: netdev-bot+sashiko@kernel.org
To: naveh.me123@gmail.com
Cc: krzk@kernel.org, kuba@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lkp@intel.com,
 syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Date: Wed, 23 Dec 2026 16:26:25 +0000
Message-ID: <179804318551.179043.771393742769963136@kernel.org>
In-Reply-To: <20261219160440.10945-1-naveh.me123@gmail.com>
References: <20261219160440.10945-1-naveh.me123@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The commit's 'Closes:' trailer is a placeholder, 'Closes:
  https://appspot.com', not the syzbot report URL…
- [Low] Submission hygiene.
- [Low] The v4 notes say they fix indentation of nci_send_frame() in
  nci_cmd_work(), but the diff adds new whitespace problems: -…

--

nfc: nci: stop queuing cmd_work when unregistering device

This patch adds an NCI_DESTROYING flag. nci_unregister_device() sets it
under ndev->cmd_q.lock after nci_close_device(), and it stops cmd_work
from being queued and cmd_timer from being re-armed during teardown. The
patch also synchronously cancels cmd_timer and cmd_work and purges cmd_q
before destroy_workqueue(ndev->cmd_wq), to address a syzbot "pwq busy"
warning.

> Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
> Closes: https://appspot.com

[Severity: Low]
This isn't a bug, but the Closes: tag is a placeholder rather than the
syzbot report.

Should it be the following?

  https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a

The commit message lists several paths that could queue cmd_work late.
It does not say which workqueue the report showed as busy. Could it say
whether the busy pwq was on cmd_wq or on rx_wq/tx_wq?

> Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>

[Severity: Low]
This isn't a bug, but the author is "Nave <naveh.me123@gmail.com>" while
the sign-off is "Naveh Medalion <naveh.me123@gmail.com>". checkpatch
reports this as a From:/Signed-off-by: name mismatch.

The version notes below the --- line also repeat this block twice:

> Changes in v4:
> - Fix indentation of nci_send_frame() in nci_cmd_work().

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..c1a9d393c9c4b 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c

[ ... ]

> @@ -1329,6 +1333,14 @@ void nci_unregister_device(struct nci_dev *ndev)
>  
>  	nci_close_device(ndev);
>  
> +	spin_lock_irq(&ndev->cmd_q.lock);
> +	set_bit(NCI_DESTROYING, &ndev->flags);
> +	spin_unlock_irq(&ndev->cmd_q.lock);
> +
> +	timer_delete_sync(&ndev->cmd_timer);
> +	cancel_work_sync(&ndev->cmd_work);
> +	skb_queue_purge(&ndev->cmd_q);
> +
>  	destroy_workqueue(ndev->cmd_wq);
>  	destroy_workqueue(ndev->rx_wq);
>  	destroy_workqueue(ndev->tx_wq);

[Severity: High]
Does the data path have the same teardown window? Only cmd_timer and
cmd_work get a final synchronous cancel here, and only cmd_q is purged.
data_timer, tx_work and tx_q get neither.

nci_close_device() does its last data_timer cancel under req_lock. It
then drops the lock and flushes rx_wq:

	timer_delete_sync(&ndev->cmd_timer);
	timer_delete_sync(&ndev->data_timer);
	...
	mutex_unlock(&ndev->req_lock);

	/* rx_work may take req_lock via nci_deactivate_target */
	flush_workqueue(ndev->rx_wq);

Frames received while NCI_INIT was set during the reset request are
still handled in that final rx flush. If one of them is an HCI command,
rx_work queues tx_work with no state check:

nci_rx_work()
  nci_hci_cmd_received()
    nci_hci_send_data()
      nci_send_data()
        queue_work(ndev->tx_wq, &ndev->tx_work);

A CORE_CONN_CREDITS_NTF does the same in
nci_core_conn_credits_ntf_packet():

	if (!skb_queue_empty(&ndev->tx_q))
		queue_work(ndev->tx_wq, &ndev->tx_work);

nci_tx_work() then re-arms data_timer unconditionally after each frame.
This is the pattern the patch gates for cmd_timer in nci_cmd_work():

		nci_send_frame(ndev, skb);

		mod_timer(&ndev->data_timer,
			  jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));

tx_wq is destroyed last, so tx_work can re-arm data_timer while tx_wq is
being drained, after rx_wq has already been destroyed. When data_timer
fires, nci_data_timer() has no teardown guard:

	set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
	queue_work(ndev->rx_wq, &ndev->rx_work);

nci_free_device() then frees ndev without cancelling data_timer:

	nfc_free_device(ndev->nfc_dev);
	nci_hci_deallocate(ndev);
	...
	kfree(ndev);

Can data_timer then fire on the freed ndev and queue rx_work onto the
destroyed rx_wq? Skbs left in tx_q (for example when credits_cnt is 0)
are also never purged. Does this leak them?

Userspace nfc_data_exchange() is already blocked by shutting_down, which
nfc_unregister_rfkill() sets. The trigger therefore needs frames from the
device during the reset window. The commit message names "nci_cmd_work()
can restart cmd_timer after teardown has started" as part of the fix.
Should data_timer, tx_work and tx_q get the same handling?

[ ... ]

> @@ -1630,10 +1649,15 @@ static void nci_cmd_work(struct work_struct *work)
>  			 nci_opcode_oid(nci_opcode(skb->data)),
>  			 nci_plen(skb->data));
>  
> +
>  		nci_send_frame(ndev, skb);

[Severity: Low]
This isn't a bug, but this adds a second blank line before
nci_send_frame(), which checkpatch flags.

The patch also removes the blank line after nci_cmd_timer():

	spin_unlock_irqrestore(&ndev->cmd_q.lock, flags);
}
/* NCI data exchange timer function */

It also adds a blank line before the closing brace of nci_rsp_packet()
in net/nfc/nci/rsp.c:

		queue_work(ndev->cmd_wq, &ndev->cmd_work);
	spin_unlock_irq(&ndev->cmd_q.lock);

}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219160440.10945-1-naveh.me123%40gmail.com
