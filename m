Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367350;
	b=Z40sMn24hOuCNbWCTMPwjD9Q+48gjw/yDqrnElNi9tmhTQxOrpdKLBSurOgKZ0jClAcv
	 ntBrh/OnHV408aGLMNQr6VzgJ8SE4yCxRJPTJYzeUlBabiz9bPQQlQ4qp53xroYz/7t25
	 QEKBn7OEovERpWxAuACHGusCDGmeIu355ppHoCZN5gZcGa18mpZIGQPG/F0uxpM3glvRP
	 2Hc1K+xCinX+thcfNUF3nkFYEkIQpSUgd9qW+Iy6SzkZJYMDRq5LrLFBnjZJtSvsnz3bT
	 Jmint89JyI9j7YKZtpZ1x7TF7Gp7F5CDo+7qr0yL4iSCThXx41pEn7WAg3JTlz349aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367350;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=HrpoJ+PdmFp57l4gUZ4BAkePClmA1Y5OT+Bixh5M5fE=;
	b=po0CEd6U2poK+2FevWcI+YpPjNWFOEf9j14Q077c/nZltpcYZFAIGrAMbOtuTKl+O668
	 eBSO0VUB6UZceFSupqrIWZTQx7ZTacYowEPz3A2ZSp8zVEWYnLcyc7KlKHOBpQdqBtL/3
	 EHRt9cP98qOs5PBR+nDKMHJg1bhW4y0fvVzy0pSVseDr/UV6ghtGxDITHl1PqgqkCuQi6
	 OnWfX5k4e7qUYq3dCF1a5kpZetN9OiCcydoA3T2VluM0Lj5g1t4K9/H/1lWyUaB5LzV+e
	 RnlwnzGNFoh/HyAXfJoAki+kvrz1I61fOAfPPiKtFqWmxSLLYTCTo0MjCD4cqhPil2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mucse.com;
	spf=pass smtp.mailfrom=mucse.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D2D606A322;
	Fri,  4 Dec 2026 06:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mucse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mucse.com
X-QQ-mid: esmtpgz12t1796367273tf7e5ad64
X-QQ-Originating-IP: jpqWvo+kukvERRKRjyoWlg0JhTzNY3rIY74CaecwjKk=
Received: from localhost ( [203.174.112.180])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:54:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18337267679205872299
EX-QQ-RecipientCnt: 11
Date: Fri, 4 Dec 2026 14:54:31 +0800
From: Yibo Dong <dong100@mucse.com>
To: willemb@google.com
Cc: netdev-bot+sashiko@kernel.org, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, yaojun@mucse.com
Subject: Re: [PATCH net-next v3 5/5] net: rnpgbe: Add hardware and queue
 statistics
Message-ID: <A264DE3BF326ED9C+20261204065431.GA1961921@nic-Precision-5820-Tower>
References: <DB48C65C5764A9FD+20261124060623.411536-1-dong100@mucse.com>
 <179558856602.3135.7505371780005583025@kernel.org>
 <F283E54B74613F72+20261125073614.GC752553@nic-Precision-5820-Tower>
 <willemb.1db2b1b74ff94@google.com>
 <F0B13519B379C604+20261203055054.GA838474@nic-Precision-5820-Tower>
 <willemb.2dc2ab51f64c6@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <willemb.2dc2ab51f64c6@google.com>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: NHqegnStOZOA8HNGpVr0vsG0EjCKcPoqCK8Xwfy+rDUV3jigozsRGsqo
	SRJ6kl3DtBmc4iguPBQuECkXfHeZdcNBQDtOJlr64IHRP7B51DfUK2Bgnm2AnHOc7e0pN8R
	m4TpgxzuqHgpx36kUf1QaWakZ6IeMNFHPcAXYl2La4ejv5fhJMTC8dDhFLriFCaqHtBYpOI
	A+AXig6mD1kYr5yWjQaO4Xri25RvO6fZm3Y71IOmF9SHQvkgHXz0RIZlygsKbajdrd/bSeW
	FDxiZjR0q32hDOASkPIuMkGxMsLnnRYQwacVv5SCcX3Csz4yVaKvb/oXrsWO4rPfvBPey3y
	NrRn5va9OyvfBjVIk7aF6MiBbHMVCF+G0l8lO1ED5FVCbZ1s+siPPKl2yP3uGoVjMCx55ox
	RfNe2E2AFkbrdEvvFJEeSddtNiQd3wJwsygJUDhZnrCTHeYeuAoPXwWjHBf3REJXrR+j/Ck
	q/bF92sklAR5H6VhSpgfwepvDC/EKH4SwtK2f2EhQLfee2ZdOgC3E/XdR+MKDhqbnrP6a3b
	88nx0u9flSjym3WNoenuzH4Yts0RS2nC5nQCnsCneeBcEglJFCP+pKVMGggludCYWHsY9jY
	2si3XQ/yQK6IURBsLpuVhsSlP/t+3H8grGXNVPYLU/4xYaHwlJFo7EgkEVE/kkJcMdBLy1f
	EMgMl4dUDAxHn7bJ38qirgb9y3z0fFxVDtsovCk7wc6DlyObeOmgIAff2/Osh0alKtYbyWg
	RnjH/S7awh0PyvgBTuQiavMk4sG8qGvCRIQScNik0kESOZD5E4pnTlU5oZ8yIA+5/xoitxk
	dEgxYbzEo8TjzFz37HWEgz96iY5gNTcLmctqHpGBze9qO/pB2k2QAcMHEzMb5wo1XXkLOxA
	eCq0E/PYD1FaYgsm1dqYYt0TbuA7ZJtHiXdozkopF+m67GmUQt0NtJ6M9/g9qYqvgr/phce
	OLpzyoYnRLExhG2NefQIT+jWVGSCSxmt1OGzbybjnHxhUkFIuXxIenjccCa2wNXI8PJ76rW
	FjCPlPJSqmWHPqaXA3J6LGSnUINrx/HPkmEvKkqM7L2GBwJB2ls1vTReL+Ay2uqjGSTQVpH
	DUiTu5XpLCS4DDtSH4LVwVkEb7wyAfAwrT+Q4PBghzN
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

On Thu, Dec 03, 2026 at 11:55:41PM -0500, willemb@google.com wrote:
> Yibo Dong wrote:
> > On Wed, Dec 02, 2026 at 11:04:19PM -0500, willemb@google.com wrote:
> > > Yibo Dong wrote:
> > > > On Wed, Nov 25, 2026 at 06:36:06AM +0000,
> > netdev-bot+sashiko@kernel.org
> > > > wrote:
> > > > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > > > issue(s) to consider.
> > > > >
> > > > > Critical: 0 · High: 0 · Medium: 1 · Low: 0
> > > > >
> > > > > If you believe none of the issues are legitimate, please reply to
> > each
> > > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > > If any of them are legitimate and you plan to respin, please let
> > > > patchwork
> > > > > know by including "pw-bot: cr" as a separate line at the end of your
> > > > reply
> > > > > (one such reply per series is enough).
> > > > >
> > > > > - [Medium] After this patch the driver reports two RX totals that
> > > > >   disagree.
> > > > >
> > > > > --
> > > > >
> > > > > net: rnpgbe: Add hardware and queue statistics
> > > > >
> > > > > This commit adds hardware RX CRC-error and multicast counters to
> > > > > ndo_get_stats64, accumulated from the service task. It also reports
> > > > > per-queue RX/TX packet and byte counters through netdev queue
> > stats, and
> > > > > exposes per-queue TX DMA mapping failures through ethtool
> > statistics.
> > > > >
> > > > > > diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> > > > b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> > > > > > index b7b0c45a0f664..fe320c4f389ba 100644
> > > > > > --- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> > > > > > +++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> > > > >
> > > > > [ ... ]
> > > > >
> > > > > > @@ -615,6 +620,8 @@ static int rnpgbe_clean_rx_irq(struct
> > > > mucse_q_vector *q_vector,
> > > > > >
> > > > > >  		/* probably a little skewed due to removing CRC */
> > > > > >  		total_rx_bytes += skb->len;
> > > > > > +		delivered_bytes += skb->len;
> > > > > > +		delivered_packets++;
> > > > > >  		rnpgbe_process_skb_fields(rx_ring, skb);
> > > > > >  		rx_desc->wb.cmd = 0;
> > > > > >  		napi_gro_receive(&q_vector->napi, skb);
> > > > > > @@ -626,6 +633,8 @@ static int rnpgbe_clean_rx_irq(struct
> > > > mucse_q_vector *q_vector,
> > > > > >  	u64_stats_update_begin(&rx_ring->stats->syncp);
> > > > > >  	rx_ring->stats->packets += total_rx_packets;
> > > > > >  	rx_ring->stats->bytes += total_rx_bytes;
> > > > > > +	rx_ring->stats->delivered_packets += delivered_packets;
> > > > > > +	rx_ring->stats->delivered_bytes += delivered_bytes;
> > > > > >  	rx_ring->stats->length_errors += total_rx_length_errors;
> > > > > >  	atomic64_add(total_rx_dropped, &rx_ring->stats->dropped);
> > > > > >  	u64_stats_update_end(&rx_ring->stats->syncp);
> > > > >
> > > > > [ ... ]
> > > > >
> > > > > > diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c
> > > > b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c
> > > > > > new file mode 100644
> > > > > > index 0000000000000..efd2284fd93af
> > > > > > --- /dev/null
> > > > > > +++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c
> > > > >
> > > > > [ ... ]
> > > > >
> > > > > > +static void rnpgbe_get_queue_stats_rx(struct net_device *netdev,
> > > > int idx,
> > > > > > +				      struct netdev_queue_stats_rx *stats)
> > > > > > +{
> > > > > > +	struct mucse *mucse = netdev_priv(netdev);
> > > > > > +	const struct mucse_queue_stats *queue;
> > > > > > +	unsigned int start;
> > > > > > +
> > > > > > +	queue = &mucse->rx_stats[idx];
> > > > > > +	do {
> > > > > > +		start = u64_stats_fetch_begin(&queue->syncp);
> > > > > > +		stats->packets = queue->delivered_packets;
> > > > > > +		stats->bytes = queue->delivered_bytes;
> > > > > > +	} while (u64_stats_fetch_retry(&queue->syncp, start));
> > > > >
> > > > > [Severity: Medium]
> > > > > Can this leave the qstat RX totals permanently out of step with
> > the rtnl
> > > > > RX totals?
> > > > >
> > > > > rnpgbe_get_stats64() adds rx_stats[i].packets and
> > rx_stats[i].bytes into
> > > > > rx_packets and rx_bytes. In rnpgbe_clean_rx_irq(), the driver-drop
> > paths
> > > > > increase those counters but leave delivered_packets and
> > delivered_bytes
> > > > > alone. One example is the skb == NULL path at EOP:
> > > > >
> > > > > 	if (!skb) {
> > > > > 		atomic64_inc(&rx_ring->stats->skb_alloc_failures);
> > > > > 		...
> > > > > 			total_rx_bytes += size;
> > > > > 			total_rx_packets++;
> > > > > 			total_rx_dropped++;
> > > > >
> > > > > The MUCSE_RX_DROP_RESOURCE EOP path and the rnpgbe_cleanup_headers()
> > > > > failure path with size >= ETH_HLEN behave the same way.
> > > > >
> > > > > This callback reports only delivered_* as qstat rx-packets and
> > rx-bytes.
> > > > > rnpgbe_get_base_stats() uses the same callback through
> > > > > netdev_stat_queue_sum() for the inactive queues. So after the first
> > > > > driver RX drop, the rtnl totals stay higher than the qstat totals.
> > An
> > > > > skb allocation failure under memory pressure is enough to cause that
> > > > > drop. Nothing resets these counters, so the gap never closes.
> > > > >
> > > > > The generic selftest expects the two sets of totals to match:
> > > > >
> > > > > tools/testing/selftests/drivers/net/stats.py:pkt_byte_sum()
> > > > >     # Compare stats, rtnl stats and qstats must match,
> > > > >     ...
> > > > >         if stat_cmp(rtstat, qstat) > 0:
> > > > >             raise KsftFailEx("Qstats are lower, fetched later")
> > > > >
> > > > > The commit message says the split is intentional. Even so, could
> > both
> > > > > interfaces report the same packet and byte counters? One option is
> > to
> > > > > use packets and bytes here. Another is to keep driver drops out of
> > the
> > > > > rtnl rx_packets and rx_bytes totals.
> > > > >
> > > > After checking the documented semantics, I think these counters can
> > > > legitimately differ when the driver drops a good received packet.
> > >
> > > > include/uapi/linux/if_link.h defines rx_packets as including good
> > packets
> > > > received by the host but subsequently dropped, even within the driver.
> > > > In contrast, Documentation/netlink/specs/netdev.yaml defines qstats
> > > > rx-packets as packets successfully received and passed to the stack.
> > > > The corresponding byte counters follow the same distinction.
> > >
> > > > The pkt_byte_sum selftest can consequently fail after such a drop.
> > > > Changing either set of counters solely to satisfy that equality would
> > > > conflict with its documented semantics.
> > >
> > > tools/testing/selftests/drivers/net/stats.py:90-125 (pkt_byte_sum)
> > > explicitly tests RTNL and qstats rx_packets/rx_bytes to match. And, no
> > > other in-tree driver maintains separate
> > delivered_packets/delivered_bytes
> > > counters. For example, fbnic and mpnic report the same underlying
> > > per-queue counter to both APIs.
> > I understand that both drivers expose the same underlying counters
> > through rtnl and qstats. However, their accounting for a good packet
> > dropped because skb allocation failed appears to differ: fbnic
> > excludes it from the packet and byte counters, while mpnic includes
> > it.
> 
> > For rnpgbe, should both APIs include such packets, or should both
> > exclude them, with drops still reported separately?
> 
> Exclude them from both, and continue reporting them in rx_dropped and
> rx-alloc-fail.
> 
> That follows the newer qstats definition ("received and passed to the
> stack"), matches fbnic (see also commit 613e9e8dcb7e ("eth: fbnic: fix
> accounting of XDP packets"), which aligned both APIs on the qstats
> definition) as well as other SW-counted drivers like gve and mlx5, and
> also lets you simplify rnpgbe_clean_rx_irq() by removing the extra
> drop_bytes and drop-path packet/byte accounting.
Understood. I will exclude these packets from both rtnl and qstats,
while continuing to report the drops in rx_dropped and the
allocation failures in rx-alloc-fail.

I will include these changes in the next revision.
---
pw-bot: cr
