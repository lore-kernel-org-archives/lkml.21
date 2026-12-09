Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807594;
	b=Ce2q3zvRWgcCzyHf0YJLk2Nh/yuS26q43wPaSWcqNY9r3hKJeFlPc8rpvDn8EATAckAy
	 0yrtMHgHkUPwHtc4eF6gsVAsAStR3w/BsBB3AnxiY5s4pRBrp4XnM1yyzPlvMAtz47o7s
	 7dHKPZz1aLx4IwBBQfMXp7UZ+jNAdP5ekwEdElTfVzs/WmLocUotugzPjXYClXN92JQhF
	 j6Z3Tpb9UUNNKW+oPVBwpzPpXp+DTxbCUswgan01UCd6WkdO97W5ofhroinYdUqQCZpHu
	 QkxFh3ykGD5NpZIRQcuHGncz8VY7HxWfMZ2po7m9xG1mUnDcYULfNWLK6luMJTKxmGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
	b=KfL9ly9qEIrdZg37S67HfR/9asIGTqsqPz0Mzf24loP9Pcebj8sdhW2dyFDgQqsioZO1
	 E58eeg+pOHi7bVbD+xvtullaoo7QXQm1zRhM1fk3mQ8LcMQnMAcKpD96aC62uMg5WFwFq
	 VXAyjIKsUlMsZgYs/zjRZOv6malV+OCaoVAQMHX6RKZeJ9fbaRVHV8zk9g4p/WhdCaCx9
	 fBUIZVP6Oy6YE++QGIlM7K4PBl8MJi8Dt5hgsFd5IE5cJykU7Qcx0IC2gyVzfF7IgadJK
	 LCNEWoLM4goWf9gjqj9LuatufXGy95Jk0GZZm97CMnZn+WCNfLQibdS4a6XU3ENSI8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BBvOtEbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4550F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4550F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BBvOtEbh
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso771772a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807592; cv=none;
        d=google.com; s=arc-20260327;
        b=YLFAx5R6dWFZXunHkxtPoiZhFUZYVhwKFqR2K8wzKcrF5UxlG0f1fcAtrWAePlWgd+
         e5zghEHyH6OcWU8f5ngM/HhOQywQkqVu9EIx8eEHC1B7fqb7iM3zuELY3ivOPPSjii+x
         6IEDDGxC36pbGbytZBRSNfPKDikGn39+SSTOD2BPYr5xqgEKhGitbQXsA+GEjx+G4Hv2
         3nGpvleaz38HLRl0dXiwDs4+xc7J5Bs4wUv95YqKL1LPwhlSZPbQDH7NPCFSslw9pZc4
         6joyfQpsBSChAVQpc0TNyfS6318bbjRR4YC+BveR9vBohS7uora93V7DDlToHZRbQWSO
         Klug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
        fh=fo1CLCV0+bkntkSm5fjO0zcmnTeKyHM+keUghwE1dvg=;
        b=GEVjhvwkDgHjKOTCYgZRUQxybPVa7HoJLOOHI9nF1yelaJ3qQh0AR+yO51oBu0PDUP
         RwYPjUIisGUb6ZnkCL6NShndJvZCRRUIjqeRBem4f92VZttwzbrBXGw86ZIDtL75oYnR
         MpY6HsA1JpfmnsFkY6dJMqasUXzHD8HA/V7bppvB+BhPK2JZHsvxH/0TyN5WzULLxTuA
         bwGuxyCDyqG9UCqxbPi4CIMA7gX8aUi6NkI4jqCskeasC+EU+FZzHnIOVasvVgyqt7Aa
         5WHglFqEpsu1pjZR0xIyuBkCy3BHi/GY+kgytHScaxNLWcG1kFk+j+jgGJbbXHdgt9c4
         7c6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796807592; x=1797412392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
        b=BBvOtEbhRFJjsnjCyxas7MHxXaSpRsjBXYWhp6Ny4KG+KXgvz1h8pCAz7hhJPcip+k
         rf26a7b02nRG+62w/Qb1TAzE+yiud+AjmL+Ypz6icB9RMB7P4ntWvGWjX6lzN4+we4AK
         LZycFnDX12UH2HRfQeqWYPsFCot/aO4o4Fduk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807592; x=1797412392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
        b=W7zEd4+d1BXDcFlgSidUleBsLN3iAdJclLtG2i+pyZ82crSyxQL2Ai6nqsr9oaHdxs
         gCRG5dRKVorRXju1aoUqjBe2437tSPV3++E7r/3g4l8pOTYhcmNq3dwoaM1NcJOQcj9I
         y06b9s/vF3/osXE13AfeRZi+S6PNsJ89QFZ3Pg2vrQtiPIEoDUNYMltO+lJyCNrDtfLv
         gpwRcnPE6NYe9a7ADZPQ5NsSg0tzX74D2BuwxGVdtAShRvzFTxihu36dz0cLbV5J7ppv
         mPmp+ZN0M51ZR1YxDE7Vfk70xSGHzKOc6Oj/Uljz/+6PXVlEyrt39vvA4kM3Cxjg1cjq
         3dfg==
X-Gm-Message-State: AB4q+uH2vrVxiqfJEBbdDF3yak3J/TX5mrjDXc7+00Bqv5ZDGaY60fMN
	T4ZKHThM1zQIQnEOzhPwGwXliTXbamp3EO8Uu4hQ3l5vTZ0uoXETlKyuvvXt2b97dbuaF/v3BGx
	GrwG2eds3rqVX0YM0kXfzcLmpOW3oOSpHIiYTNtlOuw==
X-Gm-Gg: AZFdTZdzm9z+e+6NBSKe+LDVgnMssRIq7fwDGVD0GhnLWINZOAY7fC9h28bpAfBE/aZ
	2CZhwLdHIXk0TODnH5LU4+AN3B0dM2dTY2yfc2iZi3UaOGOJ/0HFn9saz6fv/zlVxQj8uq0a/zD
	qCkkgZ9T4yc6D/gwFH90sIOQOrUvgjR1VJdJGOlaGqdevjm2jbtyyhl7j/Md5OzouOiO8NZYcj/
	Fi8rP5o3LFVFEsj1fF43URMWitDSMM8jV4DFEWV5QHgeviehaghoHS2rpyaSHV35JtNp37uP2ZX
	Bt0L+KHoJLa/WevYHKgNNGv7ETpTf1i8IbB0XZFIBR9Ryz94jXJa7yqQx1GcLHq9sIZY/rhLJki
	bTiUNpcgSZwmHIr8nIsljKZ9FTyigAh81pFR/Ms6vtIO7tUb6Bb25uiLQAh4kvlHWurkfS8MFE7
	gZy/TrpEo6ifwIOSZWKgnY5cFIWwOPUNbtsXuanfeK1WpU6+4ef4+R7ZA=
X-Received: by 2002:a05:6402:3510:b0:6ba:7eb0:a289 with SMTP id
 4fb4d7f45d1cf-6be65dfbdacmr1016003a12.12.1796807591718; Wed, 09 Dec 2026
 01:13:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209075017.932393-1-piyus@iiitd.ac.in>
In-Reply-To: <20261209075017.932393-1-piyus@iiitd.ac.in>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Wed, 9 Dec 2026 14:42:58 +0530
X-Gm-Features: Aa3M54qMMgHeDs4SSFn6KWwFP5EAqI0O7EPGZxdLDqRSGZrZalPUDVJ-m-XG6-Q
Message-ID: <CADq=QSwQy-9Ex6FptpbJkJHGsbbvNrCGH8i1Xsv0+DfGzP5KQA@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: f_ncm: keep each NTB within the skb it was
 allocated in
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	Jim Baxter <jim_baxter@mentor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Another patch that fixes this problem is already there on lore.
Withdrawing this patch.

https://lore.kernel.org/all/20261129133609.403044-1-dreams200260@gmail.com/

Apologies for the noise.

Best,
Piyus

On Wed, Dec 9, 2026 at 1:20=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> ncm_wrap_ntb() allocates an NTB with alloc_skb(fixed_in_len), the size
> the host sets with SET_NTB_INPUT_SIZE (2048 to 16384).  Whether the
> next datagram fits is checked only while an NTB is open, and against
> the current fixed_in_len, so after the host raises the size the open
> NTB takes datagrams until its skb overflows.  The first datagram of an
> NTB is not checked at all and overflows when the gadget's MTU has been
> raised past the skb's size, 3776 bytes for an input size of 2048.
> skb_put() catches it:
>
>   skbuff: skb_over_panic: ... len:4558 put:1514 ... end:0xec0 dev:usb0
>   kernel BUG at net/core/skbuff.c:215!
>    skb_put (net/core/skbuff.c:2661)
>    ncm_wrap_ntb (drivers/usb/gadget/function/f_ncm.c:1110)
>    eth_start_xmit (drivers/usb/gadget/function/u_ether.c:546)
>    dev_hard_start_xmit (net/core/dev.c:4086)
>    sch_direct_xmit (net/sched/sch_generic.c:411)
>
> A USB host can panic the gadget this way on its own with the default
> MTU; the cdc_ncm host driver does it when rx_max is switched between
> 2048 and 16384 while the gadget is sending full-size frames.
>
> Drop a datagram that does not fit in an empty NTB, as the driver did
> before an NTB could hold several datagrams, and send the open NTB when
> the next datagram would not fit in its skb.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested with KASAN on d70570cf8003, gadget and host in one VM over
> dummy_hcd.  Before, skb_over_panic in 2 of 2 runs with the cdc_ncm host
> switching rx_max, 3 of 4 with a usbfs host raising the size (the TX
> timer can send the open NTB first), 5 of 5 with a first datagram larger
> than the skb.  After, 0 of 2, 0 of 20 and 0 of 20: the NTB opened at
> 2048 goes out with two datagrams, the big frame is counted in
> tx_dropped.  Ping, UDP and NTBs of up to 10 datagrams work as before.
> Reproducer available on request.
>
>  drivers/usb/gadget/function/f_ncm.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/fun=
ction/f_ncm.c
> index 5b28b871b0f3..edcfd99fbaa9 100644
> --- a/drivers/usb/gadget/function/f_ncm.c
> +++ b/drivers/usb/gadget/function/f_ncm.c
> @@ -1030,17 +1030,27 @@ static struct sk_buff *ncm_wrap_ntb(struct gether=
 *port,
>                         put_unaligned_le32(crc, crc_pos);
>                 }
>
> +               /* A datagram that does not fit in an empty NTB is droppe=
d. */
> +               if (opts->nth_size + div + rem + skb->len + opts->ndp_siz=
e +
> +                   ndp_align + (2 * dgram_idx_len) > max_size) {
> +                       ncm->netdev->stats.tx_dropped++;
> +                       dev_kfree_skb_any(skb);
> +                       return NULL;
> +               }
> +
>                 /* If the new skb is too big for the current NCM NTB then
>                  * set the current stored skb to be sent now and clear it
>                  * ready for new data.
>                  * NOTE: Assume maximum align for speed of calculation.
> +                * The host may have raised fixed_in_len since the curren=
t
> +                * NTB was allocated, so check its buffer size as well.
>                  */
>                 if (ncm->skb_tx_data
>                     && (ncm->ndp_dgram_count >=3D TX_MAX_NUM_DPE
>                     || (ncm->skb_tx_data->len +
>                     div + rem + skb->len +
>                     ncm->skb_tx_ndp->len + ndp_align + (2 * dgram_idx_len=
))
> -                   > max_size)) {
> +                   > min(max_size, skb_end_offset(ncm->skb_tx_data)))) {
>                         skb2 =3D package_for_tx(ncm);
>                         if (!skb2)
>                                 goto err;
> --
> 2.34.1
>
