Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916717;
	b=dYdnMVC90hY4eIes0Mhns2rM898JDg2rcKgB92FWfofSHMx+wE1EYqu1mvRYK6kyoJ+S
	 xh8JwdUaXr5ZnCqip/k0t9aH7ukhlpknmS/RqQoPs/a1iVqzbc/RGZyGlDjk/oydpE1p2
	 6hEIh6E5aaFo8b4QGMUVmyFGdGMpYcgDrIR8D/V/Xq3eor2xIATQOKkHmb/dBnuE0IqSE
	 08cw0cmdislEkV3Jnyc8f+jaQqwUC6NscklKfrXyT/E5dXvAk02tJJo5xV5Cz/JRKwAED
	 owmesiIz5ylV7lf61XeHBbHr5iwcRFdK6qip3oS+QYk5f4XasIDujn4Q/lcakip9csQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=eEd4FND5BzzXhbx458Uvc0jpfi9oE0tgcYbWBsLV9Dc=;
	b=m5T3w1lJnW7CE6tovsHgtMTYiuv4kQyIR6GFdEavNePk/zyXUVc9KGuNQi1ZfyYYDGP5
	 Km6GLUAutGFoeunKIgrVjB9z62aaDRpNA1CCJ75b5xVz0/eB3WiU1NTD3Oc6Y+zMmIwZU
	 3iI1VYI3a91bHQ1RcTY+Oe7MdZN0nR7Hv7X7pORzpLafMGikUvSGzwMndu/6zOFh3iC10
	 1W3RyyNTobXzZKHuYuFOFZmXo6cRZ1CRS7gW9ExOgWaYO2Ktx9OiE8MTY9jYk6TAMiQqa
	 J4nH5dsczM7YirtR2BiGPnYFpRNghEHg+u0XuV0AXfAuC8/hNvKNP8JCzyhn2dN6scA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=NmC0csbu;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80711606A31D;
	Thu, 10 Dec 2026 15:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=NmC0csbu
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8jw2I3579661;
	Thu, 10 Dec 2026 07:31:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=e
	Ed4FND5BzzXhbx458Uvc0jpfi9oE0tgcYbWBsLV9Dc=; b=NmC0csbuAM5xfIcwo
	k//2OJW1EHktWXjkXXJV6ykBZTOHYPgVGCDmFudTzT9Q616J882utcw4V5QeCfTS
	qxxW0wUlwb6nDXggos4PtCrAzTKoMdo8KLQOxfxLDjJSr+Pp9VYsivlCbELpNsdJ
	CqQsJwY5nJqtExFiN7u8HVXJjwj/+O+IiZofuXDGLuRFF7Xy9245tlD4mLY6lZgm
	l2hwj8KvlZh/r7EAcqtmxeNmzUGzJq/cyi/Bdr2jFwTSIr3HcKv5giH/6TT8Plgx
	TwFdJQ2NCd2v5C1N3vOBwO+qFFnsiA7yG0SZW3/KDuivAphZUD7IseDXZeFcUDKp
	AOXuw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrujhhdf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:31:48 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:31:47 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:31:46 -0800
Received: from nitinsj-apex-workbox (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 6CFEA3F705B;
	Thu, 10 Dec 2026 07:31:42 -0800 (PST)
Date: Thu, 10 Dec 2026 21:02:01 +0530
From: Nitin Shetty J <nshettyj@marvell.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <rkudurumalla@marvell.com>, <sgoutham@marvell.com>,
        <rkannoth@marvell.com>, <gakula@marvell.com>, <sbhatta@marvell.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>
Subject: Re: [PATCH net v5] octeontx2-af: Fix BPID leaks in NIX backpressure
 enable/disable
Message-ID: <axrF8b8NRwAo7XaB@nitinsj-apex-workbox>
References: <20261207035221.1170815-1-nshettyj@marvell.com>
 <179684248784.3148.9738214999043774611@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179684248784.3148.9738214999043774611@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX5deKd6YvCpHG
 MCk45MXYLhBYpehzpAdo3S6iXxaSywarHYm4ObZjgL127xacWNZJlVC50jXCuazWRWEaEcJoNgf
 sDNT46LRgC352DqDCu4sSDSe3WiuwWY75cFcMC4/lBAtjtwlsTpLE5Dr7PjECHtO6EWt7eo6cPV
 mEKroY354iXL9xB8/ocXw5/aVSh3liPjHC55wAw4XSiMKjpQW7pbwmOrTO7q4hdUsxOXh40BEjP
 gevkhUQVPuSYjMrOAxmaMXzwC8RAfjGUImsYmCJ2kZQjyqzmCfF/JhPdcksAv6BW0WDBua78nRr
 H+LfFbNlLROCkG485kyO+/opxX9p/gqEyCiRZgJkYPyQK3FqEunxeRJB91J4sfwrjW+j1zKd4Lt
 LmfrEFr1+cnOb7HBiP/ek+Dgaa7ClAmK5qv1sUGOFymxLHOe9l8vcQcGq1ehiY9KWfxCfouuioR
 T6Ah0WsA0My1lFYDytg==
X-Proofpoint-ORIG-GUID: 4_Mipc0vC4JqqTV2d6R98pEo_LYl3jMG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX8MXlwvbGHs4r
 NOiwbe9wkh4fKgRL66fbYB0BNL0Gh72/fUwTb0CWT8mkzCGKMMQ1TQYzuy9odUi5hnZDZ9893yd
 cvnH9SHZ87AAL8f1al5cIlERw6EC1NU=
X-Authority-Analysis: v=2.4 cv=Y+RtIReN c=1 sm=1 tr=0 ts=6b1ac5e4 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=EAYMVhzMl8SCOHhVQcBL:22 a=9R54UkLUAAAA:8
 a=M5GUcnROAAAA:8 a=VwQbUJbxAAAA:8 a=im_HtcWf8W9ZOaPj5CAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=YTcpBFlVQWkNscrzJ_Dz:22 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: 4_Mipc0vC4JqqTV2d6R98pEo_LYl3jMG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On 2026-12-10 at 00:24:47, netdev-bot+sashiko@kernel.org (netdev-bot+sashiko@kernel.org) wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] An LBK VF can still leak LBK BPIDs by sending repeated
>   NIX_BP_ENABLE / NIX_CPT_BP_ENABLE requests on a channel that is…
> - [Medium] nix_bp_chan_disable() decides which LBK BPID to release by
>   reading NIX_AF_RX_CHANX_CFG[8:0] without checking whether BP_ENA (bit…
> - [Medium] FLR reclaim is the fallback this patch relies on for LBK
>   BPIDs.
> - [Low] The subject 'octeontx2-af: Fix BPID leaks in NIX backpressure
>   enable/disable' undersells what the patch does, and the patch combines…
> 
> --
> 
> octeontx2-af: Fix BPID leaks in NIX backpressure enable/disable
> 
> This patch reworks nix_bp_enable() and nix_bp_disable() so that LBK
> BPIDs are allocated once per programmed channel, allocated up front with
> rollback on failure, and released on disable only when owned by the
> requesting pcifunc. It also adds channel range validation, snapshots the
> mailbox request fields with READ_ONCE(), and replaces the u16 channel
> loop that could wrap.
> 
> > octeontx2-af: Fix BPID leaks in NIX backpressure enable/disable
> 
> [Severity: Low]
> This isn't a bug, but the subject only talks about BPID leaks. Besides
> the leak, the patch also:
> 
>   - fixes an out-of-bounds __clear_bit() in nix_bp_disable() for a
>     register BPID below free_pool_base, such as the reset value 0
>   - fixes a mailbox handler infinite loop when the u16 chan wrapped
>     past 0xFFFF
>   - adds channel range validation that rejects requests which used to
>     succeed
>   - adds error checking for the NIX block lookup in nix_bp_enable()
> 
> Could these be split into separate patches, each with its own subject
> and Fixes tag, so they can be reviewed and backported independently?
> 
sure will split into separate 4 patch as above.

> > diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> > index 199723d5ec947..0b5f4c1d03155 100644
> > --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> > +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> 
> [ ... ]
> 
> > @@ -599,18 +600,61 @@ static u16 nix_get_channel(u16 chan, bool cpt_link)
> >  	return cpt_link ? chan | BIT(11) : chan;
> >  }
> >  
> > +static void nix_bp_free_lbk_bpid(struct rvu *rvu, struct nix_bp *bp,
> > +				 u16 bpid, u16 pcifunc)
> > +{
> > +	int idx;
> > +
> > +	/* Skip channels never enabled (reset value 0) or not using an LBK bpid */
> > +	if (bpid < bp->free_pool_base ||
> > +	    bpid >= bp->free_pool_base + bp->bpids.max)
> > +		return;
> > +
> > +	idx = bpid - bp->free_pool_base;
> > +
> > +	/* Only release the bpid if it is owned by this function. */
> > +	mutex_lock(&rvu->rsrc_lock);
> > +	if (bp->fn_map[idx] == pcifunc) {
> > +		rvu_free_rsrc(&bp->bpids, idx);
> > +		bp->fn_map[idx] = 0;
> > +		bp->ref_cnt[idx] = 0;
> > +	}
> > +	mutex_unlock(&rvu->rsrc_lock);
> > +}
> > +
> > +static void nix_bp_chan_disable(struct rvu *rvu, struct nix_bp *bp,
> > +				int blkaddr, u16 chan, bool cpt_link,
> > +				int type, u16 pcifunc)
> > +{
> > +	u16 chan_v = nix_get_channel(chan, cpt_link);
> > +	u64 cfg;
> > +
> > +	cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
> > +	rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
> > +		    cfg & ~BIT_ULL(16));
> > +
> > +	if (type != NIX_INTF_TYPE_LBK)
> > +		return;
> > +
> > +	nix_bp_free_lbk_bpid(rvu, bp, cfg & GENMASK_ULL(8, 0), pcifunc);
> 
> [Severity: Medium]
> Can this free a BPID that the channel no longer holds? The write above
> clears only BIT(16) and leaves the old BPID in cfg[8:0]. The release
> here then runs without checking whether BIT(16) was set in cfg.
> 
> nix_bp_free_lbk_bpid() checks only the pool range and fn_map[idx] ==
> pcifunc. It has no way to tell whether this channel still owns the
> BPID.
> 
> Take an LBK VF A that has a link channel and a CPT channel
> (chan | BIT(11)):
> 
>   NIX_BP_ENABLE        link reg = P | ENA, pool index 0 allocated
>   NIX_BP_DISABLE       link reg = P (ENA clear), P freed
>   NIX_CPT_BP_ENABLE    rvu_alloc_rsrc() returns index 0 again,
>                        CPT reg = P | ENA, fn_map[0] = A
>   NIX_BP_DISABLE       link reg still reads P, ownership check
>                        passes, P is freed
>   LBK VF B enables BP  B is given P
> 
> After this sequence, A's CPT channel and B's channel are both armed with
> P. The allocator records P as held only by B.
> 
> Redundant disables happen in normal use: otx2_init_hw_resources() calls
> otx2_nix_cpt_config_bp(pf, false) unconditionally.
> 
> Would it make sense to release the BPID only when cfg & BIT_ULL(16) is
> set, or to clear cfg[8:0] on disable, or both?
> 
sure will fix it in next version.

> > +}
> > +
> >  static int nix_bp_disable(struct rvu *rvu,
> >  			  struct nix_bp_cfg_req *req,
> >  			  struct msg_rsp *rsp, bool cpt_link)
> 
> [ ... ]
> 
> > @@ -629,26 +673,19 @@ static int nix_bp_disable(struct rvu *rvu,
> >  		return err;
> >  
> >  	bp = &nix_hw->bp;
> > -	chan_base = pfvf->rx_chan_base + req->chan_base;
> > -	for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
> > -		chan_v = nix_get_channel(chan, cpt_link);
> > -		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
> > -		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
> > -			    cfg & ~BIT_ULL(16));
> >  
> > -		if (type == NIX_INTF_TYPE_LBK) {
> > -			bpid = cfg & GENMASK(8, 0);
> > -			mutex_lock(&rvu->rsrc_lock);
> > -			rvu_free_rsrc(&bp->bpids, bpid - bp->free_pool_base);
> > -			for (bpid = 0; bpid < bp->bpids.max; bpid++) {
> > -				if (bp->fn_map[bpid] == pcifunc) {
> > -					bp->fn_map[bpid] = 0;
> > -					bp->ref_cnt[bpid] = 0;
> > -				}
> > -			}
> > -			mutex_unlock(&rvu->rsrc_lock);
> > -		}
> 
> [Severity: Medium]
> The commit message counts on FLR to reclaim any LBK BPIDs that are not
> released here ("so FLR could no longer reclaim the rest"). Does that
> reclaim still run if the VF detaches its NIX LF before the FLR?
> 
> rvu_nix_flr_free_bpids() returns early when nix_get_struct_ptrs()
> fails:
> 
> rvu_nix.c:rvu_nix_flr_free_bpids() {
> 	...
> 	err = nix_get_struct_ptrs(rvu, pcifunc, &nix_hw, &blkaddr);
> 	if (err)
> 		return;
> 	...
> }
> 
> nix_get_struct_ptrs() returns NIX_AF_ERR_AF_LF_INVALID when
> !pfvf->nixlf. rvu_update_rsrc_map() clears that flag on detach:
> 
> 	pfvf->nixlf = attach ? true : false;
> 
> nix_bp_disable() fails the same way once nixlf is false.
> 
> So if an LBK VF enables BP and then sends detach_resources before FLR,
> its BPIDs stay allocated, with fn_map pointing at that VF, until the AF
> driver is reloaded.
> 
> There is a second gap. Neither FLR nor NIX LF teardown clears BIT(16) in
> NIX_AF_RX_CHANX_CFG. A BPID freed by rvu_nix_flr_free_bpids() can
> therefore stay armed on the old channel and later be given to another
> function. Is that intended?
> 
> > +	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
> > +	if (type == NIX_INTF_TYPE_CGX) {
> 
> [ ... ]
> 
> > @@ -771,37 +821,57 @@ static int nix_bp_enable(struct rvu *rvu,
> 
> [ ... ]
> 
> > +	chan_base = pfvf->rx_chan_base + req_base;
> > +
> > +	/* Get all bpids first so a failure leaves the channels untouched */
> > +	for (i = 0; i < req_cnt; i++) {
> > +		bpid = rvu_nix_get_bpid(rvu, pcifunc, type, req_base, req_cnt,
> > +					bpid_per_chan, i);
> >  		if (bpid < 0) {
> 
> [ ... ]
> 
> > +	for (i = 0; i < req_cnt; i++) {
> > +		chan = chan_base + i;
> > +		bpid = bpids[i];
> >  		chan_v = nix_get_channel(chan, cpt_link);
> >  
> >  		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
> >  		cfg &= ~GENMASK_ULL(8, 0);
> >  		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
> >  			    cfg | (bpid & GENMASK_ULL(8, 0)) | BIT_ULL(16));
> 
Both points are existing issues in the detach/FLR path and are not introduced
by this series. I will drop the FLR reclaim reference from the commit message
in v6, so it no longer depends on FLR. This needs a separate fix in the
teardown path.

> [Severity: High]
> Does this still leak an LBK BPID when NIX_BP_ENABLE or
> NIX_CPT_BP_ENABLE is sent again for a channel that is already enabled?
> 
> For NIX_INTF_TYPE_LBK, rvu_nix_get_bpid() always takes a fresh bit from
> the pool:
> 
> 	bpid = rvu_alloc_rsrc(&bp->bpids);
> 	...
> 	bp->fn_map[bpid] = pcifunc;
> 	bp->ref_cnt[bpid]++;
> 
> The write here then masks off the BPID already programmed in cfg[8:0]
> and never releases it.
> 
> nix_bp_chan_disable() now frees only the BPID it reads back from the
> register. The overwritten BPID therefore stays allocated and owned by
> the VF, and only rvu_nix_flr_free_bpids() can reclaim it.
> 
> A VF that keeps sending enable with chan_base = 0 and chan_cnt = 1 can
> drain the LBK free pool (bpids.max = max_bpids - free_pool_base) until
> rvu_alloc_rsrc() returns -ENOSPC. Every LBK function on the NIX block
> shares that pool, so the other LBK VFs would then fail BP enable with
> NIX_AF_ERR_INVALID_BPID.
> 
> Backpressure on the re-enabled channel also stops working. Auras and
> CQs set up with the BPID from the earlier response still assert the old
> BPID, but the channel now listens on the new one.
> 
> The commit message says "every NIX_BP_ENABLE request leaked one BPID".
> Isn't the same leak still reachable through repeated enables?
> 
> Could nix_bp_enable() check BIT(16) and cfg[8:0] first? If they hold an
> LBK pool BPID owned by pcifunc, it could reuse or release that BPID, or
> reject the request.
> 
> >  	}
> > -	rsp->chan_cnt = req->chan_cnt;
> > +	rsp->chan_cnt = req_cnt;
> >  
> >  	return 0;
> >  }
> 
This is an existing issue and is not introduced by this patch. will fix this
in separate patch.
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207035221.1170815-1-nshettyj%40marvell.com
