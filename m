Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866000;
	b=gWzyntfugsvPM1Y9HElbrwl1xtMWl07doajiWQtQdanDEAboVMcAuBL4ET+mASz8dNxh
	 062Zax5Z/LzMSfeVnOxUOF2zUaJtXy5dJzXeYxJdcmAM8k01I1G1wJcu1rsFUogMhFpIP
	 Q6+VwNq/wRzZvkZ0Bc8GAT/5jlCzP3k0z5lty73IbN9X3u4teEgLZ/LA6IEWdmT2eiaSu
	 duz6XCg2Tx0Q7eDQggq86p5uEAdNrK/xCPcxJZqpsCslvG56dycN/vIsp6fewE4uDg6B+
	 HmaEhnX7Oa7m/3B//Th3rNQ2qqgeuWLqXJrcDJniGKGbT0Kn1onywMjjBgbO8mBDKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=l2q0I3GdUMSg401C294OM8R2gW7s9Bo7rI2ot9ewegg=;
	b=o33PoJhDDSPD+TDywTAM7ZkXCrYcAPV6AmyFvUmRnvrWisBIoxDlsdqQtCFmyCIN1UnO
	 54RiT63iZlLCUAWxAf5aScCncYxW5eODd+cJkWkg5cd5VzxAe+aOBZfbEquj2AmTXBTMz
	 sVR155ojFu3L634Jqo60y+x0SQIXilnSRq7HQmfU54XzuG9DUphggv1qQwFfCk/DrxKAg
	 tCJGEBS0y7ANjokCosfAEFmuSnWbrSbmElc3vMRXATRbe0mU14OOEahXns1ftSSbplHbf
	 NSMsvbRHKrc3r+GxirbvCkdawdAx8lFgHUGTmlR6LUUXT4lEaj/uNB2rQvaqfnsXJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KnJki9fI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF903606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 04:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF903606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KnJki9fI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so60563205e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 20:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798865998; x=1799470798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2q0I3GdUMSg401C294OM8R2gW7s9Bo7rI2ot9ewegg=;
        b=KnJki9fIvZ8sGq2VklRv+hUFOF5SybYSK7rjqij+QG6YWK1rcTXplipy6gLec4kbNS
         mqK/Uwlc3LDcbAkXHnA+iE5avnFJr0orvMU3MFRKmzM/XjuCa0QhLmM5ELzQG2tI7fR5
         zBpHOmuKsMjjY2buL4jyH1cmIJHMgc5fIxZVH3qu+nlbHtMxelO/C4mJ+SKMa4iy9MTr
         7ESbzIpNJ9ivSsQPRuYMI7HAUjLetQOfhb0T4mDTdQs1X8Id3EnQuk5lyH0zfCz7Qs4d
         7a6h5Xl9XUXMxDVU3mZWyNT+wHvW/U68BLBl8d0Q1MCoet99YgnkUp+vF+L2LofYNJnb
         EWKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798865998; x=1799470798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2q0I3GdUMSg401C294OM8R2gW7s9Bo7rI2ot9ewegg=;
        b=fHLB3S5bCLDlj96/x2XYfJNi6zSbDfAppzT6e2dDur6ZKbIBBp5gM6b2jULuQziKqj
         SJHak0EPmnquT3CUYOIZ9o/62k1r0C1KS5xznTvdLeRt4W888hO7DLTdOJIy1vRnQsvs
         FIGJaPd2MBnYyhub3yxnrKBvtzhB4bcNDGYVIWS7PqFAuyQvJGGC+iVcbhoH9Sop8S3Q
         OWvf2W3F0lTzZhOzdNXskXDjMqm0h/jvsqvdhj3uYGVCCfnKILGpAUXwipc8lY9YYEiI
         +4vve4YW+ZCEK7DKLgqI3MesyEWFPCI4ZzD9eCLeJQcdHU3HplE0gTEPjav3q4MVaB1i
         vW4g==
X-Forwarded-Encrypted: i=1; AL+hErGT/DlBMBSvRs3SzDPdi05oO/rpqJjcjt8Zi0CimNvyZmVsRO7ahGXJwOdNGJyjvZfguUlAMwLn/U2OuG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsOGcTZezJk4TWmfshUak5khnHtt1NRNhxTBlsT3yBkMz2j4Lm
	xuJiZsukYvGHQll3gKe8p8zfeKLpp1JZVx6PnHwsHEXEB4Rg4ejHKfQ//qLQ8xZx1ok=
X-Gm-Gg: AZFdTZeDk9EirgSEu+jU8dsWHt9YuOHfqUV+OS5GHWXnKYAZBhRDhaWoecY5VBoGxDV
	eXQsRy10rwu+h7RMIZzUj5c8uvQyasSSwrPjMgcHX8DyE8A/VFsUQI5kSIaEfivxeEBHhQbM7kf
	kfM42LKCweInuXzbgtnB/idgp8NS7UQQ3Q3jmOrP3zO8MTvlr0ACDfaXOl3wJMXpW6fS+VL0uTX
	ssjeIghle44lf1eCTi0V+pADHOnzB9RAjvIskYd0bgBS0BT4XHmBBw7krRk5MaNbML9cgljiWrE
	8EnDaz2yfMRupS6iRVZuemt8CfIITVFtsbuo88WDuw1cqwYuceCevg5wM/zam40et6rmB0RcUJ2
	S3pzP7qCM5cNk/uV/vF2bCMCy/eQgDi6y2pvl99ubUJisxjSHvYBRuunkApo8EhXFZlt4UCZG2W
	POfv2sPV//eZCuSeHi3MH08L6JU2BH1K/EnKkKJy0mAblk1RGLIhD5rwZBHbTJE1lBuZaMippO0
	h0KeJ5T6HICQ3r2l9YdlGb1Ro08BAyfMdB9XyDDudpjevw2uN8tHMsimlXt59njZGTWNBePrZRD
	VUpEcJgnLnnBVQjsump4m9Lh/VBnUaLggNHtN79Yo1vs0C0CK6SeXKxjOQ0UI5YLymxF28sicnk
	SAc4Ktg==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr545397605e9.34.1798865998242;
        Fri, 01 Jan 2027 20:59:58 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1094002495e9.6.2027.01.01.20.59.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 20:59:57 -0800 (PST)
Message-ID: <b1eb2cc0-4a27-4729-85a6-a2605f72d7a1@clyso.com>
Date: Sat, 2 Jan 2027 05:59:52 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] ceph: writeback and page cache fixes
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Rebased to the testing branch and Drop patch 1, which has already fixed in the 
testing.

Thanks
- Xiubo

On 12/19/26 8:53 AM, Xiubo Li via B4 Relay wrote:
> These were found while reviewing "ceph: don't let a mapped write
> overwrite other clients' writes", in code that series does not change,
> and are independent of it:
> 
> Patch 1: fsync() (without datasync) returned 0 after a failed
> writeback, and so did an fsync() restarted after a signal.
> 
> Patch 2: writing a folio of an older snap context from write_begin or
> page_mkwrite oopsed on a NULL wbc when the OSD request could not be
> allocated.
> 
> Patch 3: an AIO O_DIRECT read into a shared mapping of a ceph file
> dirtied the folio in the messenger worker, waiting for a folio lock that
> writeback held until a reply on the same connection: the connection
> hung.
> 
> Patch 4: a folio faulted or read around while the file was in MIX (no
> Fc) stayed cached after the client got Fc and Fb, and a store or
> write() into it wrote the stale rest of the folio over other clients'
> writes.
> 
> Each was reproduced on testing and checked with the fix, on a vstart
> cluster with KASAN + lockdep and release kernels; see the patches.
> 
> Not fixed here: when the client loses Fc, writepages_finish() and the
> invalidation for the revoke drop a folio pinned for DMA (an O_DIRECT
> read into a shared mapping), and what is read into it after that is
> lost.  Keeping it in the page cache makes the client never ack the Fc
> revoke while the pin lasts (__ceph_caps_used() counts any cached page
> as Fc in use), so other clients wait for it.  Nor does patch 4 cover
> data read without Fc from the local cache (fsc): netfs reads it without
> asking ceph, so it is not marked.
> 
> Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
> ---
> Xiubo Li (4):
>        ceph: don't lose the writeback error in fsync()
>        ceph: don't pass a NULL wbc to folio_redirty_for_writepage()
>        ceph: don't dirty the pages of an AIO direct read in the messenger worker
>        ceph: drop a folio read without Fc before a store dirties it
> 
>   fs/ceph/addr.c  | 135 ++++++++++++++++++++++++++++++++++++++++++++++++++------
>   fs/ceph/caps.c  |  20 ++++++---
>   fs/ceph/file.c  |  84 ++++++++++++++++++++++++++++++++---
>   fs/ceph/super.c |   7 +++
>   fs/ceph/super.h |   5 +++
>   5 files changed, 226 insertions(+), 25 deletions(-)
> ---
> base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
> change-id: 20261217-ceph-writeback-fixes-0e22ff2f1c4f
> 
> Best regards,
> --
> Xiubo Li <xiubo.li@clyso.com>
> 
> 

