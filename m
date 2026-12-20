Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727635;
	b=TVAozePn5bqxNNOe7ZChABpb93MCJf5ZhF+Jy0G57JleuuEfNAxge4/ont7Y2E2PunQ6
	 fQYWauoH1X5pYf+8ECHU1YUCsx9S5zw2cBknkMYeLL2ZE7iizb+w+758GetPAmB2IZ+K7
	 n3NTEBK+26ADw8fYgnwyZhcGtdyiGCdhEmF8O7E6CeMgRb505xX4P6+nYuEaX61Lbw3RM
	 wdBHhsRFa9fQ5fKQHKfmwza1zbG0gzJt43wmr9SdG4Mp+2eW4aGVsiG/uW+4zYwjcq/I6
	 WS6MM3dc2GkMZRgfVOw4yV6nkE7lYibvI3YrXMardzQhlpI6lm3m4o6YwYxJADlKFXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727635;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kNlQDxyGvq0Yo2NAaMRaCkxAv67lQKUHNxWfVHN+e0k=;
	b=vI2wLJPtVlBqZA4UB++SDixdjzu4eKi/9GYQnSksHH91VDhdXSQwyImldiGKefSg2xLS
	 unzGpjeqGCztnto+db7Pp5GojAKTglKKf62v5rBGUSSs+pI/xAK6OvZaslMggZ/dqtEwb
	 hRErTyiQUz5pHmPuDum+htmzRmCPKf/Mso7q+d9UzW70+aY9931ZIXhWC9KeXqwYGKJ7M
	 L0Mud+emvseOjOmfFpuDfPkkwbxZq6xIkO6qnqCVOoSxYHIi0MG1Z1CbVHUhJQ00811YU
	 fdM/JfF+zNR7J11441iR+tU4Mj50ROw4swNhNGLR829GCYlwoVE9z4tbF0NaWl7x+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxeKe+Qd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E98606A683;
	Sun, 20 Dec 2026 00:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxeKe+Qd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620641F000D9;
	Sun, 20 Dec 2026 00:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727635;
	bh=kNlQDxyGvq0Yo2NAaMRaCkxAv67lQKUHNxWfVHN+e0k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CxeKe+QdlqhZGTa1jHdw8paIKIijX3MYUGwI0aS00uNXvI1DYnvaI4BqaWbpdW7lA
	 0irpKQi0fp9M8UYylH6hvHSRhAoUcb9c+0Ljtdkmkn+IGpluvsVIlbCI9bhLWs0cnj
	 +VuXMSZPAFkZPXG9JbHkNkf3EpSCQiWNmOWh68cRVRKaSR6SFyl4l2s97ZxvHhYwGA
	 DnG+hhq0hMi6PkC3JvLUARJ38AFfHW1CvsC01v9/r5P+Js6mJjRVz4hmTag/1yMOOG
	 lzLbmyaC5DDEJO90rDi+kvfJXLB0sghWjSZhKIekQ1MMhRJsiA6BfJnaB3fVDYAlZb
	 wkTtTL2hDteQg==
Subject:
 Re: [PATCH net-next 5/6] gve: add the send routines for mailbox messages
From: netdev-bot+sashiko@kernel.org
To: hramamurthy@google.com
Cc: netdev@vger.kernel.org, joshwash@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ziweixiao@google.com, willemb@google.com, jordanrhee@google.com,
 przemyslaw.kitszel@intel.com, maolson@google.com,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:47:13 +0000
Message-ID: <179772763398.3147.4204965742574345480@kernel.org>
In-Reply-To: <20261217222336.3587200-6-hramamurthy@google.com>
References: <20261217222336.3587200-6-hramamurthy@google.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Nothing separates unsolicited async events from replies to
  driver requests on the mailbox RX ring.
- [Low] The commit message says late responses for timed-out requests are
  always dropped.
- [Low] The commit message does not mention that gve_mbx_send_msg() now
  detects a device/mailbox reset by reading the RX queue_len register…
- [Low] gve_mbx_send_msg() always sets GVE_MBX_FLAG_BUF | GVE_MBX_FLAG_RD
  and fills addr_high/addr_low, even when msg_size is 0.
- [Low] GVE_MBX_MSG_POOL_SIZE (63 - 16 = 47) is meant to cap the number
  of requests in flight so that 16 RX buffers stay available for async…

--

gve: add the send routines for mailbox messages

This commit adds gve_mbx_send_msg_wait(), which sends a message over the
mailbox TX ring and waits for the response using a completion. A message
pool, sized to leave RX buffers free for async events, tracks the
outstanding requests. A cookie built from the slot index and a salt is
used to match responses in gve_mbx_process_resp_completion().

> diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
> index 81ec909e07504..4992dda93b26a 100644
> --- a/drivers/net/ethernet/google/gve/gve_mailbox.c
> +++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
> @@ -43,6 +43,217 @@ static void gve_mbx_prep_rx_desc(struct gve_mailbox *mailbox, u16 idx)

[ ... ]

> +static int gve_mbx_send_msg(struct gve_mailbox *mailbox, u32 opcode,
> +			    u16 msg_size, const void *msg, u16 cookie)
> +{

[ ... ]

> +	if (gve_mbx_reset_detected(mailbox)) {
> +		dev_err_ratelimited(&mailbox->pdev->dev,
> +				    "Mailbox reset detected, cannot send mbx msg\n");
> +		priv = READ_ONCE(mailbox->priv);
> +		if (priv && !gve_get_reset_in_progress(priv))
> +			gve_schedule_reset(priv);
> +		return -EIO;
> +	}

[Severity: Low]
This isn't a bug, but the commit message doesn't mention this new reset
trigger. gve_mbx_send_msg() now reads the RX queue_len register through
gve_mbx_reset_detected(). When it detects a reset, it schedules a full
driver reset with gve_schedule_reset() and then returns -EIO.

Before this patch, the mailbox code only scheduled a reset on a
GVE_MBX_STATUS_UNAVAILABLE_ERROR response. The commit message also doesn't
mention the new per-descriptor TX DMA buffers allocated in
gve_mbx_alloc_rings().

Could the commit message describe both of these?

[ ... ]

> +	send_desc->destination = cpu_to_le16(GVE_MBX_CONTROL_PLANE);
> +	send_desc->pfid_vfid = 0;
> +	send_desc->buf_len = cpu_to_le16(msg_size);
> +	send_desc->cmd_opcode = cpu_to_le32(opcode);
> +	send_desc->cmd_cookie = cpu_to_le16(cookie);
> +	send_desc->addr_high = cpu_to_le32(upper_32_bits(send_msg->pa));
> +	send_desc->addr_low = cpu_to_le32(lower_32_bits(send_msg->pa));
> +	send_desc->flags = cpu_to_le16(GVE_MBX_FLAG_BUF | GVE_MBX_FLAG_RD);

[Severity: Low]
Should GVE_MBX_FLAG_BUF | GVE_MBX_FLAG_RD be set when msg_size is 0?

gve_mbx_send_msg_wait() explicitly allows send_buf_size == 0 with a NULL
send_buf. In that case the descriptor still claims an attached buffer,
with buf_len set to 0 and addr_high/addr_low pointing at the TX buffer.

The comments in struct gve_mbx_desc say buf_len is "0 when no payload" and
that flags carries the extra payload indication.

The libie control queue uses the same flag layout. It only ORs in BUF|RD
when there is a payload:

    if (likely(msg->data_len))
        desc->qword0 |= cpu_to_le64(LIBIE_CTLQ_DESC_QWORD0(msg->data_len));

If the gve device follows the same convention, could every zero-payload
command be rejected or mishandled?

[ ... ]

> +	mbx_msg_pool->salt++;
> +	mbx_msg.sw_cookie =
> +		FIELD_PREP(GVE_MBX_COOKIE_SALT_M, mbx_msg_pool->salt) |
> +		FIELD_PREP(GVE_MBX_COOKIE_INDEX_M, idx);

[Severity: Low]
The commit message says:

  Since responses can arrive in any order, the salt and opcode
  are also checked so that a late response for a request that
  has already timed out is dropped.

Does this always hold? mbx_msg_pool->salt is a u16, but
GVE_MBX_COOKIE_SALT_M is GENMASK(15, 6). FIELD_PREP() therefore keeps only
10 bits, so the salt part of the cookie repeats every 1024 sends.

gve_mbx_alloc_msg_idx() returns the lowest free slot from
find_first_zero_bit(), so serialized callers keep reusing slot 0.

Suppose the device answers a request after the 60 second timeout. Suppose
also that the salt has advanced by a multiple of 1024 while a request with
the same opcode is outstanding in that slot. Then
gve_mbx_process_resp_completion() sees a matching sw_cookie and opcode:

    if (mbx_msg && mbx_msg->sw_cookie == cookie &&
        mbx_msg->opcode == opcode) {
        mbx_msg->status = retval;
        ...
        memcpy(mbx_msg->recv_buf, rx_buf->va, mbx_msg->resp_len);

Wouldn't the newer caller then receive the stale status and payload?

A 16-bit cookie with a 6-bit index can't avoid wraparound entirely. The
libie transaction manager accepts a smaller 8-bit window
(LIBIE_CTLQ_XN_COOKIE_M), so this may be an acceptable tradeoff.

Could the commit message say that late responses are only reliably dropped
within a 1024-request window?

[ ... ]

> +	timeout = msecs_to_jiffies(GVE_MBX_MSG_TIMEOUT_MSEC);
> +	if (!wait_for_completion_timeout(&mbx_msg.work, timeout)) {
> +		err = -ETIMEDOUT;
> +		goto err_lock_free_cookie;
> +	}
> +
> +	err = gve_mbx_status_to_errno(mbx_msg.status);
> +	if (!err && recv_buf)
> +		*resp_len = mbx_msg.resp_len;
> +
> +err_lock_free_cookie:
> +	spin_lock(&mailbox->lock);
> +
> +err_unmap_cookie:
> +	clear_bit(idx, mbx_msg_pool->map);
> +	mbx_msg_pool->msgs[idx] = NULL;

[Severity: Low]
Can freeing the slot on timeout eat into the async event RX reserve?

GVE_MBX_MSG_POOL_SIZE is 63 - 16 = 47. The struct gve_mbx_msg_pool comment
says "The pool size caps the number of requests in flight", which is what
keeps 16 RX buffers free for async events.

After a timeout the slot can be reused right away, but the device may
still answer the timed-out request later. Once one or more requests have
timed out, the device can have more than 47 requests whose replies each
use an RX buffer.

The TX ring size doesn't bound this either. TX DD is set when the device
consumes the message, not when it replies.

The mailbox task added later in the series cleans RX every 1ms, so this
should be rare in practice. The invariant described in the comment is
still not enforced, though.

[ ... ]

> @@ -115,6 +370,9 @@ static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
>  		if (retval != GVE_MBX_STATUS_PASSED)
>  			gve_mbx_process_err_resp(mailbox, retval, opcode);
>  
> +		rx_buf = &mailbox->rx_bufs[ntc];
> +		gve_mbx_process_resp_completion(mailbox, recv_desc, rx_buf);
> +

[Severity: Medium]
How are unsolicited async events from the device handled here?

gve_mbx_clean_rx_ring() passes every completed RX descriptor to
gve_mbx_process_resp_completion(). That function decodes an index from
cmd_cookie and only matches it against msg_pool.

A later commit, "gve: set up a mailbox task to clean messages from the mbx
queue", calls gve_mbx_clean_rx_ring() from gve_mbx_task() every 1ms. From
then on, each async event would hit one of these paths:

  - dropped with a "Received invalid cookie" error
  - dropped with a "Stale mailbox response" error
  - if its cookie and opcode happen to match an outstanding request,
    completing that request with the event's status and payload

These are the events GVE_MBX_EVENT_RX_RESERVE reserves buffers for. Is
that the intended behavior?

There doesn't seem to be any event dispatch elsewhere in the series.
Mailbox mode is currently disabled because gve_check_mailbox_mode()
returns false.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217222336.3587200-1-hramamurthy%40google.com
