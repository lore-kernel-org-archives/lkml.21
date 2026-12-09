Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796775837;
	b=phJQipaQj7Nk3czOthRxbiL9nDDjPZR0j9JrvtLOHCIcXyE5Ggcle3mQLfw3lpiBhq1v
	 nCTeUOTtn6ie71niFTIhs72EJYfrx4v8QLOTzwQvaLG+oVz+TYpA6E6QStqrx7MI7Rnf5
	 MHfjKmG/n8or11fKNcLQN6dDi1FKYCnomS+Z0eeRY2sb28w5nVd5+fUgCw3PV1gVRSq/w
	 FoI6Jbl9ZhYX9kQ2wwwcb9R94wLjS9smwIRHB1VdfWamGEiDxIWcOS1CEa6OcpLaXiCAW
	 PkB8VdlJtQgxQ/ZRU8xaFC7EDD/9QX40xPo0N8A8OO+5oxrGbxqko6CbYIPr5gZsn1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
	b=Jyi7vDtYjDzuaKO5W35vHVYR+ZKJ2QFbGTM4P2+GKD7bOuIXrQAM3oZpptjf+WI97BmN
	 RaehEegtoyNj5QzjCkVIe8/DIw67DFaRzxvxY2dFK/0ZRFk5pjcxyXEis8PDRlXFICJPJ
	 sfmKhBg2X2k1wznvbOfOGV2/XaBizkZBZHB3hiJlN6XV1nuNyRFgSMq7Wlg1iTKf95A8w
	 gvEoMvNnqsO7bkZTGUisn1VX26wolcFjEonLcf08Hi8NhZRM2PYDKMb/NNFJLts66HNG+
	 B7nWtrDiii4LdtAq4NXPgbgKp+RxgDCMk2FAcgXHVhnqlMSytOTl37SF2mZR04ug37w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kIVGyFAB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FDD606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kIVGyFAB
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55725f83eeso39091566b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796775835; cv=none;
        d=google.com; s=arc-20260327;
        b=ZZ81un4QPcyUTH7ptA28KuxdMy2oTzbIE2zLWt2Ksx+lwnj9RaoTWYg8/Ba52U1XlS
         THti7JtjaMNfWTINwuObDDLw3uFQlugoTgeLmPBsUyM3vGcEKCqb24pwPg1dVGu6dNlN
         YZP246b1v6rA600HZGlhcCfHkdR3xLtGOersoB+qu7+Gju/AtiNUeyDQ/PF6+gcrBS0F
         41VZCVvmj9yOkX5mNjYBkrdtrjIqW3W/Z48FUOYaA+L+1asnAjgGWXm0PO07yu3SgdS2
         /gM1P+3hhr6m7AoJVM4DmDw99ZQTcBHndUpUaO+EZRLtkO5CfddnC+xzVWgJBABVU3pK
         ZddQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        fh=c9zWSfDkI9vxupjWZTSbTD1qcrpZZTRCGNlfrsilRtQ=;
        b=sWkRBeqNAPhQNQK8o/OG/Ok1qeztAYQRtUaWM7lpyySV/19YujZc7uAzfTa8aDgsX/
         yuR63wDHxvMD5CGdIjQxu0nZwOH5Usjv4/e1cTboHUyKuHg+hVPsy19F17kYtNt4iI/q
         /DNLn6TqRas23OoKL5RN1WYNMSb0XynAnrpbngsLs+MwvQJZXLPINapjm87GGcTPYQfw
         P5oWfEYb8nXPuVZ8b0zyIsUStOD3Frn8H+EbsLGXsNVJ4SaMB4Ow2LNEvCLDkP73t4FK
         gs2U8H9ayYwDlocumcKuQZH3/TYamX/fXDSzQ9ZDrEVIOfIf3g6/oJjNUn5mfRm9Ki0s
         OdCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796775835; x=1797380635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        b=kIVGyFABrMqE9Fb6Hm9ZOe/I31yyxICP9igkF4vl7EXZjgJe/QICxWCX8/aL45QShq
         rS6GOnVFKTi79YH71rtxu3gsiELkUUb+4K9DASWfugMQ1rDihzJd8t6YTQONq7AOEACd
         EsR8/Cujf09ilAmwpnYCgusFpc9ILTxkpuZKrJK+VoVREp2X9ZBlOjDimix5BKYtcjhP
         vgdqHbZq3XtplwA8Fv+8LANkEPr65hwg7w3sJumxcS2WJjTsu3KU2R02bCEfSduElKuh
         97nRiWpBfGJFp6sZ3BgiDh5AsbKD+ba+JjEYhipsj5cc3mjoXvzr0gxYf1EmN+xg5iv3
         afVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775835; x=1797380635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DnX8AdrSReRFmrWttDTipElc2lZ71Ur3z4XN6KpmXW8=;
        b=uaYh2srmHuKJJ2L/UTrQ5pl7WU2LJUI030KCuR0QsVbGyTNCxIyDWiExoEyypfYe5Z
         lvOBsRjTm0TaixyI7pWlC6yXgv4x+N9d0wz7AaH86ypw5OIh7SMjBXG+GY6BNLgB6c/B
         Th6hB2l2luvesBQxXVEAQls4pkVyqqtCcPdRznO6q0vjA17HHhJgbj5Bss8Y1/4KcQYR
         PG/amibFcKSUQV9izhjU82ML6itDgprSJiaKUVSpkiEcVwXZW0grkTCklOvKMLcwi88n
         +VU8xCV8T6mxGoijwx11cHncwPwiML7M90bkwitNC+NPj3XX31ADXfXMNZU3+uEVcN9I
         e+pQ==
X-Forwarded-Encrypted: i=1; AL+hErHWXJfVKeyIUg99oYlInlzfpKRo63VewX7+Lvcm3cQPlyJzlYrdH+uQsvD704/CEmidZNUzwudRYojVRvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pjr+RDOy4RE8V7BZuNiAwtZEJeauil6jmkD7cUf5FegJGw5WH
	z05oEksPxPRBdxzmsl06HSuZ049U4Pn66T6IsKcrTyhIHlqMCR1Nw+ncX/DKLlQeswSDoM3b7jL
	X9ZR8kR1Y5F3KSHs/Fq6A0K7rvQlv1MFTnQtgHWhYbQ==
X-Gm-Gg: AZFdTZdGchyF8LbJzHJ0Hdx8EzcWuEOCRn43KQrRgQUQYVRm9rU4F3poD+uYwit0k9A
	zN3JLaeNObOA7vDn7iyIVQKFxoYCFrRDm8kSBQO9Tzy+Vuvc23wzj/ZlZQcz7aROyl5cvEclPa5
	aOK/3UnIdNUvGQub3N2jgxnRrCX8Sfz/aZR1pJFFOy1KHjf/lB4zKTLWykWedPZiUfmkddihlBY
	LyLE0EjYvKPg9OIqA9iSI+6AcBn4F30bbEa2OD4vigBnaJGeA4ixrouPh3RLMHWmATXs2amYc9W
	ytTuPwzlmlQyOB1aW9RfAQgScGO1QYwnVus84ES/B2TNApn/+XqL05cBD69SszJ+unRgXzx0X+u
	lW/SCgh8r1l+S9U9jbnZ7EySx0xIU0wPyLFCQ1/5xiL+vlz4DqrLc8BYK6Vqvo3VecRHiQUsX0Z
	yl8KKjIbUWpOYW0z0q2cux82snKHI=
X-Received: by 2002:a17:907:3f96:b0:c55:7047:b951 with SMTP id
 a640c23a62f3a-c55960f9ee3mr81253166b.27.1796775835230; Tue, 08 Dec 2026
 16:23:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-3-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-3-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:23:43 +0100
X-Gm-Features: Aa3M54rtk_ZSOEowwtYt__I1ca5_rb8h1vVqM0Q8xQmEP7k7UB3mUrqSMQyu9ho
Message-ID: <CAOJNxRJT-+Mh3z-Fwddi-gzM8iqZ0peZgUOdNCro=g07MbrO8g@mail.gmail.com>
Subject: Re: [PATCH 3/8] libceph: don't carry a sparse read's chunk into the
 next message on msgr1
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> Nothing clears it when the message
> is revoked or the connection faults in the middle of such a piece: the
> next sparse reply on the connection is read into it first, after the
> state has been reset and the extent array it may point into freed (by
> finish_request() or osd_fault(), or by get_reply() once "libceph: reset
> the sparse read state when a reply starts" moves the reset there).

Reproduced, and it is worse than the cover letter says.  With slow
replies on ms_mode=legacy, base + patches 5 and 6 (3 and 4 missing)
gave:

  libceph: ... data len 10080 != extent len 0
  libceph: ... failed to allocate 268435456 extents (+ a WARNING in
           the kmalloc_large path in mm/slub.c)

and 3 KASAN reports across 2 runs that are *writes* into freed memory,
of 5041, 5882 and 5912 bytes:

  BUG: KASAN: slab-use-after-free in _copy_to_iter+0x96a/0x1950
  Write of size 5041 at addr ffff88813e37cc4f by task kworker/4:1/163
  Workqueue: ceph-msgr ceph_con_workfn [libceph]
   _copy_to_iter
   skb_copy_datagram_iter
   tcp_recvmsg_locked
   tcp_recvmsg
   sock_recvmsg
   ceph_tcp_recvmsg [libceph]
   read_partial_message_chunk [libceph]
   read_partial_sparse_msg_data [libceph]
   read_partial_message [libceph]
   ceph_con_workfn [libceph]
  Allocated by:
   __kmalloc_noprof
   osd_sparse_read [libceph]
   read_partial_sparse_msg_data [libceph]
  Freed by:
   kfree
   ceph_init_sparse_read [libceph]
   ceph_con_in_msg_alloc [libceph]
   read_partial_message [libceph]

That is a half-read extent array: the stale in_sr_kvec points into the
sr_extent array that get_reply() -> ceph_init_sparse_read() freed for
the next reply, and the socket data of that reply is copied straight
into the freed slab object.  So the cover letter's "No write into freed
memory was seen" doesn't hold; with a large extent count it is a write
of several KiB of reply data into freed memory.  Could you say so in
the commit message?  It makes the stable case much stronger.

With this patch (base + patches 3, 5 and 6) none of it was seen: 4499
and 4515 reads, no invalid extent map or data length, no failed
allocation, no KASAN.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
