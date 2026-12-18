Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552117;
	b=EYkO5A6brtutI0mmWMiU4yTtIa66lrAvK2GocTE1wzCc8ntilbZxslfUtKahn8IQv4KO
	 /9cZM0GSkTqAFLDRyFwXpHgI6ZYCZaHVpGLUBOETBWd+ZoqzuHOoWKRYeJmioMsKq4iTw
	 GCuhxmhQae2AT0i2pHTp5NsdfSITv2LBj/N2y7k13y1sOUlSRf313X7DwkFCJORyLj5xY
	 04969kLRF9SwoaiTaPsnLFJy061NtoabOWO+A0aI+4b//60qO73h1XRZXR8C9Nrtj3s9h
	 x5KlEGX++hhWy7oKbjgtogEDc2w0CVjYxsT1KP7uUnGCTz77r5CfqeNvw6uooynOe7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552117;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7op9CxD5WHZ9F9yOyfS0UbN1obUlCmzb+Vgi4JQqhA0=;
	b=fi24RGFkTGdkwXLmXU3F9cOKTvayFTxQKqEVqOISkOjrYDxrW0eppC0u9RXB0EEgsbq5
	 iUibHjIckmXoDgfYZ1tku6pswqSSS/mE9FZSZOcVEBA0e+ubkC6m4r2iq+MqSRRWUjdIu
	 0SIXuVUGUNqDDVrtCtgOHuR2cuk0prbOhum9okdwzjqkljdryF8fXcfsgH/AhhicvhnOP
	 UKyI2sjeHqgkwSa8X5v10IEhW+BY/8gIbssQCAwULqaFe+r1ZUv7zW/Xpi/kibnGDzUhc
	 RVk8s0yTW25DKCxIPZnoumYrNxkKIiWtr2YKVWMaPKmQ1a4JvZiTCzNYqtjJ5+ALkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cux3AJ/Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD7E606A691;
	Fri, 18 Dec 2026 00:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cux3AJ/Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DC91F000DB;
	Fri, 18 Dec 2026 00:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552117;
	bh=7op9CxD5WHZ9F9yOyfS0UbN1obUlCmzb+Vgi4JQqhA0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cux3AJ/ZHP3TaX/lZ0WoXlEXnq3/C3XFnZNB2O8D4eF4cAGhM9bAYpSxcluoc3fzN
	 JzjrOTh+zYr85E8nCbkXuWvZuFDT8GjC11RYDe49TK9iVcJfOCXtUfh2FXHtGtPv3e
	 F+xiUOfp997WhBTeVXlD+qtHawj4G2+UUiWnvzUBfBPyIvuTFXev9ek746WFIjqmi+
	 rNDZJn8KQNvUiO6uCVEuDG620U4uP3KW+2/cvf49b3S8uX2ixIcBajY0J4uqJIj6im
	 KIkf8IHcBg31LxzL3FGomWhqfZge07srLI3QV4LA94L7VSEUMY1Gcun8SXkrVaqUkR
	 QxFkYN6h+Si1A==
Subject: Re: [PATCH net-next 6/6] netxen_nic: batch RX free-list removal under
 rds_ring lock
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Fri, 18 Dec 2026 00:01:56 +0000
Message-ID: <179755211645.3147.12669578325401866975@kernel.org>
In-Reply-To: <20261215085913.21936-7-GermanAizek@yandex.ru>
References: <20261215085913.21936-7-GermanAizek@yandex.ru>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message presents this as an RX hot-path optimisation
  backed by an A/B table, but the table does not support that.
- [Low] The commit author is 'Herman Semenoff <germanaizek0@gmail.com>',
  but the only Signed-off-by is 'Herman Semenoff…
- [Low] In netxen_post_rx_buffers_locked(), the posted buffers are not
  really detached from the free list.
- [Low] The patch makes the exported netxen_post_rx_buffers() a thin
  wrapper around netxen_post_rx_buffers_locked().
- [Low] netxen_nic: data race between list_cut_before() and
  list_empty_careful()

--

netxen_nic: batch RX free-list removal under rds_ring lock

This commit changes netxen_post_rx_buffers_locked() to walk the RX free
list with list_for_each_entry(). It detaches all posted buffers at once
instead of calling list_del() for each one. It also turns
netxen_post_rx_buffers() into a wrapper around the locked helper, and
converts a list_for_each()+list_entry() loop in netxen_process_rcv_ring().

> Iterate with list_for_each_entry() instead, hoist constant cpu_to_le32()
> and ring-mask calculations out of the loop, and detach all posted entries
> at once via INIT_LIST_HEAD() (or list_cut_before() on partial fill).

[ ... ]

>   Test (eth2 -> 192.168.5.1)    Before (P1-P5)       After (P1-P6)
>   ------------------------------ -------------------- --------------------
>   ping -c 40 -i 0.1 min/avg      0.408/0.513 ms       0.380/0.507 ms
>   iperf3 TX 1 stream (run1/run2) 661 / 725 Mbps       671 / 749 Mbps
>   iperf3 RX 1 stream (run1/run2) 607 / 423 Mbps       632 / 604 Mbps
>   iperf3 TX 4 streams (run1)     909 Mbps             914 Mbps
>   iperf3 RX 4 streams (run2)     664 Mbps             667 Mbps
>
> Full series (10s): Stock TX4 904 Mbps (391 retr) -> P1-P6 934 Mbps
> (2 retr), RX4 655 (P1-P4) -> 673 Mbps, ping mdev 0.050 -> 0.037 ms.

[Severity: Low]
Do these numbers support calling this an RX hot-path optimization?

In the Before column, one tree gives RX 1 stream results of 607 and
423 Mbps, a swing of about 30%. The previous commit in the series,
"netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass",
reports RX1 615 Mbps for that same P1-P5 tree.

Every After delta is inside that spread: RX1 632/604, TX4 909->914,
RX4 664->667, ping avg 0.513->0.507 ms.

The ring-mask hoist also produces the same expression as before, because
get_next_index() in netxen_nic.h is already a mask operation:

#define get_next_index(index, length)	\
	(((index) + 1) & ((length) - 1))

The "Full series (10s)" line covers all six patches and is almost the same
as the one in the previous commit. It says nothing about this RX free-list
change. The P1-P5 and P1-P6 labels also won't mean anything once the series
is in git history.

Could this be described as a cleanup with minor micro-optimizations
instead? Or could the claim be backed by repeatable RX measurements?

> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
This isn't a bug, but the Signed-off-by address does not match the author
address (germanaizek0@gmail.com), and checkpatch.pl reports
FROM_SIGN_OFF_MISMATCH.

The other commits in the series have the same mismatch. Examples are
"netxen_nic: use RX-only NAPI poll for secondary MSI-X rings" and
"netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass".

> diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> index 3779bf38c66db..d848d57df9fca 100644
> --- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> +++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c

[ ... ]

> @@ -1805,101 +1801,77 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)

[ ... ]

> +	list_for_each_entry(buffer, head, list) {
>  		if (!buffer->skb) {
>  			if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
>  				break;
>  		}
>  
>  		count++;
> -		list_del(&buffer->list);

[ ... ]

>  	if (count) {
> +		if (list_entry_is_head(buffer, head, list)) {
> +			INIT_LIST_HEAD(head);
> +		} else {
> +			LIST_HEAD(done);
> +
> +			list_cut_before(&done, head, &buffer->list);
> +		}

[Severity: Low]
Can this race with the lockless checks of rds_ring->free_list done by
the other SDS ring pollers?

netxen_napi_add() registers one NAPI instance per SDS ring:
netxen_nic_poll() for ring 0 and netxen_nic_rx_poll() for the rest.
All of them run netxen_process_rcv_ring() against the shared
adapter->recv_ctx.rds_rings[]. A poller whose own free_list[ring] is
empty calls list_empty_careful(&rds_ring->free_list) without holding
rds_ring->lock. netxen_post_rx_buffers_nodb() does the same check
before its spin_trylock().

On a partial refill, list_cut_before() updates head->next with a plain
store. The list_del() this replaces went through __list_del(), which
writes head->next with WRITE_ONCE(). The INIT_LIST_HEAD() branch used
on a full refill also uses WRITE_ONCE().

So this branch adds a new unmarked writer to rds_ring->free_list.next.
It races with the smp_load_acquire() and READ_ONCE() in
list_empty_careful(). KCSAN should report it under ordinary
multi-queue RX traffic once an skb allocation or DMA mapping fails
partway through a refill.

The comment above list_empty_careful() also limits lockless use to the
case where list_del_init() is the only concurrent modification. The
list_splice_tail_init() in netxen_merge_rx_buffers() already breaks
that rule, because __list_splice() stores head->next and head->prev
without marking.

That part comes from the earlier patch in this series that started
checking the list before taking the lock. This patch adds another
unmarked writer on top of it, so open-coding the cut with WRITE_ONCE()
would not be enough by itself.

The practical effect seems limited to a stale result. At worst a
poller skips an opportunistic refill until the next poll.

Would it be better to drop the lockless list_empty_careful() checks and
rely on spin_trylock()? Or could pending buffers be tracked in a
separate counter or flag accessed with READ_ONCE()/WRITE_ONCE()?

[Severity: Low]
Does this leave the posted buffers with list pointers into a dead stack
frame?

On a partial fill, list_cut_before() links the posted chain onto done,
which is a LIST_HEAD scoped to this block. When the block ends, the first
posted entry's ->prev and the last posted entry's ->next still point at
that stack slot.

On a full fill, INIT_LIST_HEAD(head) leaves the outer pointers of the
posted entries pointing at the live rds_ring->free_list.

Before this patch, list_del() set these pointers to LIST_POISON1/2, and
CONFIG_DEBUG_LIST checked each removal.

Right now, the only path that relinks a posted buffer is list_add_tail()
in netxen_process_rcv_ring(), which overwrites both pointers. The driver
has no list_del() or list_move() on rx buffers. A later list_del() or
list_move() of an in-flight buffer would write through the stale
pointers without hitting an oops on poison.

Would it be cleaner to detach directly, for example:

	head->next = &buffer->list;
	buffer->list.prev = head;

or to poison the endpoints of the posted chain?

>  		rds_ring->producer = producer;
>  		NXWRIO(adapter, rds_ring->crb_rcv_producer,

[ ... ]

> -static void
> -netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
> -			      struct nx_host_rds_ring *rds_ring)
> +void
> +netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
> +		       struct nx_host_rds_ring *rds_ring)
>  {

[ ... ]

> +	netxen_ctx_msg msg = 0;
>  
> -	if (count) {
> -		rds_ring->producer = producer;
> -		NXWRIO(adapter, rds_ring->crb_rcv_producer,
> -				(producer - 1) & (rds_ring->num_desc - 1));
> +	if (netxen_post_rx_buffers_locked(adapter, rds_ring) &&
> +	    NX_IS_REVISION_P2(adapter->ahw.revision_id)) {

[Severity: Low]
This isn't a bug, but netxen_post_rx_buffers() now calls
netxen_post_rx_buffers_locked() without holding rds_ring->lock. Does the
_locked suffix still describe how the helper is used?

The other two callers hold the lock. netxen_process_rcv_ring() takes
spin_lock(&rds_ring->lock), and netxen_post_rx_buffers_nodb() takes it
with spin_trylock(). The only caller of netxen_post_rx_buffers() is
netxen_nic_attach(), which does not take the lock.

This is safe today because netxen_nic_attach() runs before
netxen_nic_request_irq() and before NAPI is enabled. All of its callers
(netxen_nic_open(), netxen_nic_reset_context(), netxen_attach_work() and
netxen_nic_attach_late_func()) reach it on first open, or after
netxen_nic_detach() has freed the IRQs and deleted NAPI.

The helper has no lockdep_assert_held(). If one were added later because
of the name, it would fire on the attach path.

Would it make sense to take the lock in the wrapper, or to rename the
helper to something like __netxen_post_rx_buffers()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215085913.21936-1-GermanAizek%40yandex.ru
