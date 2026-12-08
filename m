Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693851;
	b=Iq220rBu0dwq+LthR2t1SNIIFrFYrlB/wj67bmcPbtkMiON8dnfTmEAxge4efhzs7aVr
	 Gy9+/XOEkn2uoktSFW0oBLnmSxxZikQLv0MkBKlQgkLaVaCwLFPoHNmNl39U/40J5hndQ
	 eLKPYIaUDGtCB9GzSqvmeIs+Q26VhIWGudQJitBGFee3lk+erAUHGDVglfV6xLi7b1Gow
	 tE/mSn3Au6oK6Ml9wefkyuxDE/lvmPcQLPgu6RYSxAX+R3MimEY0apPag6VRocs4fYCJe
	 uWSngUC7KHcAXmND6s1mVw2XuthUTkLRdWR5HCuQj9IdHGxMR46JoX4N/+uT+L94tOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693851;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=q0lyNSBZRc3UXkPyBSPnGBk1v6vPuM5DvCthac8O+vo=;
	b=pcjoe5E+82U85HilrX+ux8MDGcclI+c2xteV7oTXOkIdRDadVwJ2TngI9e9MK14bS4U7
	 gtaSlg05JjbyjE6AWIACGs/qaoJFYgY+QS+4Gw9AK03RluAN7EXmnRBu/LUtx0BgYrR93
	 84J9RjMCY2+FE02RBM287BVd6uMBIHCOHLV2loRnKqgD8jZKtIv2AToNU9hHzT1oWHwHj
	 NptXIKcKnHXxrma1V7Au3wlxaQIGYPQj5aVeGR1g3RkV7yeZg/hzqS6NM62PxYiejx7dU
	 xKFWNk1AyQWZ3EpmQ91lyt3DKbxoNIJX5Wzf2g3tWspJN/ZhHUPX/eZFlTElTzSVoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TglyTvft;
	arc=none smtp.remote-ip=91.218.175.139
Received: from mta0.migadu.com (out-139.mta0.migadu.com [91.218.175.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D37606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TglyTvft
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x/0XueIbo7YLIWqLz2mgB4dMHgY17VdTT5Oi9yuM/WE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693848; v=1; x=1797298648;
 b=TglyTvftvdhwBClYry12PturgO9TIEbd5qij1qufcl4sjqNn9ADSsIayaxEQAAIgPw5VyMK/
 yvykDI3RugRvgoGrkuCWuwoEKqU5FCLSJNeDPsCKgjZ7+3GVtlq0fiHNhUQtGQAI7L6Cvas9UZS
 dKvdrE/inHojdKS0vxrFMH+E=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 9412b28a1208dbab;
	Tue, 08 Dec 2026 01:37:28 +0000
X-Mizu-Trace-ID: 9412b28a1208dbab
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:37:17 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, tonghao@bamaicloud.com, razor@blackwall.org,
	shuah@kernel.org, jiangjiehua1@huawei.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] bonding: update slave array on link change
 for broadcast mode
Message-ID: <axdfTcwMVkUB6kMz@fedora>
References: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
 <179627939278.3146.9699110701797983880@kernel.org>
 <axEqwoKBn16RFXBz@fedora>
 <willemb.39b81eba20335@google.com>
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
In-Reply-To: <willemb.39b81eba20335@google.com>

On Mon, Dec 07, 2026 at 08:00:41PM -0500, Willem de Bruijn wrote:
> Hangbin Liu wrote:
> > On Thu, Dec 03, 2026 at 06:29:52AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> > > 
> > > Critical: 0 · High: 0 · Medium: 2 (2) · Low: 0 (2)
> > > 
> > > If you believe none of the issues are legitimate, please reply to each
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patchwork
> > > know by including "pw-bot: cr" as a separate line at the end of your reply
> > > (one such reply per series is enough).
> > > 
> > > - [Medium] In balance-rr, updelay is ignored for good after the bond has
> > >   been switched from broadcast mode.
> > 
> > This issue has been noted in the commit description.
> > 
> > > - [Medium] bonding: stale usable_slaves in bond_change_active_slave() on
> > >   LINK_BACK promotion
> > 
> > This is a valid concern. I'm think maybe we should remove usable arrays
> > for broadcast other than all these followup patches.
> 
> Is that sufficient. Notably, no need for the contentious revert patch 1?
> 
> Just keeping usable_slaves unused for broadcast and checking
> curr_active_slave in bond_miimon_inspect()

Yes, the new version I plan to post is drop the revert and just checking
curr_active_slave for broadcast and balance-rr in bond_miimon_inspect().
I'm working to update the selftest at present.

For broadcast mode, I'm also thinking remove the all_slaves for broadcast
mode, as the all_slaves is actually used by 802.3ad mode in ce7a381697cb
("net: bonding: add broadcast_neighbor option for 802.3ad"). This update
could be done later.

Thanks
Hangbin
---
pw-bot: cr
