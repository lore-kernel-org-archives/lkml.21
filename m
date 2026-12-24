Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102155;
	b=RoBtIDQWo6z1I+9AKO8HXiV7VfN/l2rnNF3J+3UH0SF8ZD0niBSrPbhn5veXDFGQoFre
	 SgxzBOr+oG6lfsPW0Y0eF+uB9eISdKFKrqSh1A7v/VkSM2k9CpQcti6jA6DuhBCRLkMXV
	 fBJV492u3oHXpxV8njqCQKPX55c4opf7yLLBuYCU4aaUFRbbnaPcUmxsdzlPkOJOec8SB
	 43JZOei9zGlmtLEitXqUeMJum9hQB/e77inJm1/NVVhTAJpUrQJc10lZKuABnooN6BBnX
	 nq2u4IeReAHkpOIHGTiEe3YmtXjzOzE/33Q8P0kCOTYOybxiGxxD0PvbjQ08j6M0e4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=vnjpgcluO4Db97oZpaeOR1Vjequ7zCqnL/XXY7iOK+6a2JpF5kK/e6HM0a50NnsYhjBg
	 Rur7NNxfERsSybrqWsz+3HvTU2JLfoBtEWBR6IQEVcqUMA5TRBcWkjUMFJd7UDGMTMWa7
	 BN8msL1wAoHAh4afa/IVb7EIG4zmzC3I+ACHb5S3JnBltQGk/zvZEpmVuSQ5UoGyHsNcp
	 Y6ysCs6we873kwnAEFY4wQaf5kXGQftuhoNxOJ968SZEqHv2fmFOd73p9tE1oNzGNyvyJ
	 rvkGR4zh2o0hNdP7f4Bi89Sc41bxhEyk5uJVnA6moDgJdaeDHoobCAzVHXRd1+0MiJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ezzUkkWa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XkNJoGvF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83626606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83626606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ezzUkkWa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XkNJoGvF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798102153;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=ezzUkkWajwOwcV8cLsJZxL3SISuyVpJQ5VS0GhziQaZNO6BYgK+1eMYC09iD6pZOATQKd3
	ybCu7t895yLPj1FqidyZNe5ix5IHf8PV24xWQkJyW376qNPWUwH7wtMp+VDwV8TfPmmELM
	6A9OX87WbmD1uOCRz6wegD/PcahUm6Y=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-77-hJjQeLxJPLCx_WFMdpracg-1; Thu, 24 Dec 2026 08:49:11 +0000
X-MC-Unique: hJjQeLxJPLCx_WFMdpracg-1
X-Mimecast-MFC-AGG-ID: hJjQeLxJPLCx_WFMdpracg_1798102150
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4f13c7a5a3bso1404680f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798102150; x=1798706950; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
        b=XkNJoGvFjeh5o/2PbiGKFPy/GQ2kz+QLX8tDAwtcU6KkkTvGsdgbF3tkILJ+UK3Hpg
         q6G8/9U9G1UPSlyUpKNHEBzwdvd1miqwC7WTmQppxe+YjSo4dP1ahTNuHXXVVQBrUDUc
         19O2n6k0BCoX+/w24SGSHUZCTqr2SmnUVPjJKQQSMf7TET2TKXnB9BeHRSG01CXYd8C8
         AgAiV9LpD8woZYe5y+6eixGiAjl4gbkrkVlGq7er32medDM7MKPGrE86ftfOkmDENinV
         kyd6um6aIYAAq/F5NhpUEov+Z2gNZyGS0uevTdyW//Yio3BawDp4wQnbIz15z4LqCGXu
         Jz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102150; x=1798706950;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
        b=1lqgec5roTBxjjJX+asXsO9MalUDg8RvQwYtD0z00/31Q7+Ly7PMwXhI15NvZf8ox1
         Q24s3L3g8+uOOju2SFFfE6/AfxFTSOFTUOiukwotxltyLsro0mddESwxYSHemPxGuVUO
         AvHnnxcFrZKpJRV0VW2yiIkguNeyXipPjISeG3ZU48lLjl7FXMQQ3Qbx0IUsd16GQmwI
         YCYqTeYEif4/n4U3A8tGbpxX7WfG7OqUe61MvSVZdJVR9pHuao/P9qHG0pZ9GvRToB0I
         L1TmrZkJI0+LDN9EBuLFR2ilexlIDRFdfjr+lvKYkuUqIal2zbMngUJ84m+MTySwYfHV
         N67A==
X-Forwarded-Encrypted: i=1; AL+hErEdCtsyxLdOH8se+oywTIOMi5gdGhKfRlc06oBS0R5d71G4ifdEfsWHqIsPhXU5chr9XggOA2c5RdNjwSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7xAKnyhUn1WXHVF+jQcYzvTZah6VjYfNrMYEhnmMryscPTyjy
	f/waCfKCuLe/KBJjcU8IWgNWuCG3H203r9pBgXz4N6SIfPUMj1niM7hnj1VSjU6bKFy07YJex9V
	jE1pLZFX/UDypkyyny/QTsDrjqiOPdRRrRbfLGoAxcQarklAlNASPCk/FYHcL5L/w2dqoqT0ORg
	==
X-Gm-Gg: AZFdTZd6kXbTFjnma05BIlY8jHqfOZW2m0YWM+T67zXZ0RbV/Ewg0c1AgYEcydCBoBH
	SfZ1AceEIzlsYw5V7OFXg4BiFw9UXem+VowP7WTwmvD3F3hcKIOkBSkl9Npc+n2Hpsjk10+yuf8
	Aw8ruVTw+5WXkj28YpGgsDU5rMj1DNBa92OuodgkAD8jqIbdHEJ8hHfe9OSzbK6cK1r5db4MiZ1
	YgNEIgm/Hq3lEvRPtFs3A8Qy54Jpoa9Y7MxVZkRX7yQzM+/Xvzscra/QMoEpoz0l4xOCjDQ6lLn
	M9EAUVsuaarI02Igsjd79mL32liacBXSY6sWdOhrV1K6mtKnyI/QlWoc48/td5FCmjyZ5JGp59K
	aUkfuAkdR1MMkSsZm3rCzzAXxjrq1WZDHa15yjAIzqP0DDlHXElCN1Q==
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152789f8f.2.1798102150175;
        Thu, 24 Dec 2026 00:49:10 -0800 (PST)
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152760f8f.2.1798102149623;
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm9937266f8f.35.2026.12.24.00.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Date: Thu, 24 Dec 2026 03:49:06 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: xmei5@asu.edu, jasowangio@gmail.com, eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	co%2Bf9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Message-ID: <20261224034811-mutt-send-email-mst@kernel.org>
References: <20261223190548.3010183-1-xmei5@asu.edu>
 <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
In-Reply-To: <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>

On Thu, Dec 24, 2026 at 07:05:49AM +0000, Jiaming Fan wrote:
> dup MST's patch:
> 
> https://lore.kernel.org/all/dfcede18b8d54519bf586b8e5099e89ec63bf014%2E1792668082%2Egit%2Emst%40redhat%2Ecom/


Hmm good point. Patches 4 / 5 in that series got stuck but I think I should
just repost this one separately.



> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byte
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian = true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> > 	iphdr = (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >  	inner_l3min = virtio_l3min(inner_isv6);
> >  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
> > 
> > -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
> >  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
> >  	outer_th = le16_to_cpu(vhdr->outer_th_offset);
> >  	if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >
> >
