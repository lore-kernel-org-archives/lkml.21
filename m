Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825371;
	b=DmKvbAoWq+fBgvCl1LJamxnrti0riJfe/pr7PU+1JErlqaeviskXbafF7XP4z7p8EbFR
	 UZn4F1Yz5QaeFkZTsVgcVlHTPqf0Npko2kjYKEE6nYDc2d+z+BY1NhsgetX9yfwZBS4CO
	 QJoJwJxyhLpr28AR9Xea1j65fMyR4bCf2RedK9uGeieKQim+xXCr5CB2DkGXyBdhE7Axi
	 jf41WmJ8BetgGEFW0/QxoZZgMvLfXN+MQNsycg/INrpuFx5ViSzuEV3pasjbCqLhxZiX5
	 VuOoabhr0WjE0QVK3qPprvSLY2E+UKnacDYVPrJPZqqgytZw90h37M2W6s90GffQdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=MTpFGYT5N1WpRFD2FBapzobyuXjLhOxIxu7hrmvjxF0=;
	b=xJLW84QAIjSfQ5KmdJv6KWxOKb1FIL0VlP56KCzzZqYhDfOuF3f2xnpIfzzusvbhjrbz
	 QejIYFUFiaZHv+TXTfd7IPzqPbCXdJLb9ItjkvKQR+gl6ysvilctbKkEFYrlcvz++UTJG
	 SW6ZdBSVaoJa6b8Qngc2XkRUyMqFaQQWoQVaIQRMwWppe8mcVnbKZ8QLJ/lGfsZnvp23G
	 5/eHUlGsVhopVww3+r628y5m756h6oKx/R5Lhs3Eoegm8Lvd+T+IroVbqdRgPmSLNTe5W
	 hifxPNjNvpK+5TkeQVhg150SLtsS/m5XrGiNW+Tp3CK37k9dgC4q6Wkc/XwrSKUIiEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kL5qfC2n;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308CF606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 308CF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kL5qfC2n
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso34838345e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825368; x=1799430168; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MTpFGYT5N1WpRFD2FBapzobyuXjLhOxIxu7hrmvjxF0=;
        b=kL5qfC2nQexyGm2O4kG+X5BfzqaLf/S+3Kp7lN/J+mIIaWXQex8axDUU/VvLYgXW1P
         ZAEBpfo5m3DtDl594u7lZ72YZjsjIf8MI4baKogjNzTOgynBVC/g2VH1SYi+EB5SIlWs
         3mH58geDJwE5Td3NgCJzTuBWN7lolT2e858AbU2BjqjSPO1vv8BHxVau2Yx8ivFogOgW
         56iFdI/4BpHWr6EvvKBuZAe8R8kV53/7rccsyMc01Mjw9/MG8XCYYi6w2aOYkE7CGlZg
         TthjbYADaRYxDVhgAC9kgN42f4xNgIN+6s1NP7l1ah8QOsUu3CcZbPClG6Z4ygpkDpZs
         4qYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825368; x=1799430168;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTpFGYT5N1WpRFD2FBapzobyuXjLhOxIxu7hrmvjxF0=;
        b=s2cHiZAXFFlHWtrL584ScZCVwkLWHNwQQXf246vA8O6PQIRlGiljL8lZC/RzGVnSLu
         Be0Xb1kFlNE6SS7rOKsWahMWT080YD/tWDSmjqZR9igUEMlQcowx7EWdAnHkRisHVdtt
         twmu13rh7eFnS7fU6oONVP3PaET1tD6CEUD56bSbnkwSiUDgekjHUAj9v8yKiqAw0/AR
         dxJPHyjeDLFEmhWiSlR+nEn4D6pwCsrq1X9sJKjYwTfhG8wiqT7nx/64YTQe99JwUZeM
         m0yyeXhLkrf/OcUMs0sAt4bEaVK/HKDWADkWRyttQgmQdoyAKZYkUlLBUneI1rTvlgVN
         6RKQ==
X-Forwarded-Encrypted: i=1; AL+hErFvoDI2FJD8poGOpIp4N5h7voYTDGzgabE8rjcrBTbJJBS4ebQiwIYYh/iFqAVVnF6JHAMeaF0wigP61fc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEymHIa4FSEFlpGfTBtWv98NknEC3DajnT1etVFIl5QglKZzB5h
	bOGU+WbXjizHOBkYllPB2H0+NNuZPWEAryuDvaw81tkFX5rLTPcnOFxR
X-Gm-Gg: AZFdTZeBoQ/B0cdBFKzHEJQP873WuAU648dyWhAlmHuXrZYmKIjFwVq8yNOrdttoCqe
	Vr+MorMzZy37xFg/zALvDRF30nHselbRR6eoEni/jVC+GpxcECwLM2J/Qwh1xZOz8XawdM3uidt
	7IxBdckUqhf+T/cmUk2A7IGaF950ji1TkUagmBhMsKXDjAsPi2j0Ux84V+UMXMw6UC85+a+0wAb
	cn5Q5zCuXb4EkQ4cBdKnunnKhti7EiNpSngCj4AJNBP7A/CM8FX61wuLYtBhr8kp3I747FihWNt
	fKte03MDQlGho1X//PDathgucq6nWbTimiyrJqs0Eote2ynkdEl8efHpJV/1IkS5B2TR+rU0Hhz
	4McINvbuDC28+kYcX+1pMe5mAN+Y/IoPQkMJTH29o+hE6McI2FARi+/oeTfg7Rmsq3ruwDGDhZp
	SEtmZSP6WWR5+xPOJ/m80sbh71zi967sfg5LNSg8wqBV0/8iGGZzAL+L+bFghwBMvo1M2oU49bQ
	WXzl/vayEsq3u/LzgXsDlx1wZVW0z9OfLswbmf784dqTFiuY0UHZxnIVPDCtP01hj13wgcH0qAT
	qC6FBeQDFoqld8QLt/XLn8n/om8TESo1pvi9+/eWIKvbL74KIDXVg5PsqSXkWhZ2eEArSdcmAcY
	=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr564535975e9.22.1798825368298;
        Fri, 01 Jan 2027 09:42:48 -0800 (PST)
Received: from smtpclient.apple ([149.71.7.112])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1040933235e9.4.2027.01.01.09.42.47
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 01 Jan 2027 09:42:47 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: nfs: use i_size to decide EOF for direct reads
From: Mark Klarzynski <mark.klarzynski@gmail.com>
In-Reply-To: <KL1PR0302MB5202FCD4F8E5876259770EA88622A@KL1PR0302MB5202.apcprd03.prod.outlook.com>
Date: Fri, 1 Jan 2027 17:42:37 +0000
Cc: Trond Myklebust <trondmy@kernel.org>,
 Anna Schumaker <anna@kernel.org>,
 "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <EE92BADD-EB10-430B-BE9B-94A6A695CB2A@gmail.com>
References: <KL1PR0302MB5202FCD4F8E5876259770EA88622A@KL1PR0302MB5202.apcprd03.prod.outlook.com>
To: Quan Quan6 Wang <wangquan6@lenovo.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Quan,

I came across the same issue with O_DIRECT reads of sparse files using =
striped pNFS Flex Files layouts with NFSv3 data servers and had also =
been working on a patch.

As a result, I already have a test rig set up to reproduce this, along =
with a number of test cases covering reads within and across holes and =
around EOF, using both pread() and native AIO.  I also have server-side =
support for UNCACHEABLE_FILE_DATA (attribute 87), so I'd be interested =
in testing this with that enabled too, given that the client can select =
O_DIRECT without the application explicitly requesting it.

I'd be happy to run these against your patch and share the results in =
the NY if that would be helpful to the group.



During testing I also came across a separate issue involving a pending =
LAYOUTCOMMIT following a truncate, which can cause the file to be =
extended again. I have a reproducer and a draft patch for that too, =
which I was planning to share separately.


Thanks,


Mark
NetApp

> On 28 Dec 2026, at 07:39, Quan Quan6 Wang <wangquan6@lenovo.com> =
wrote:
>=20
> =46rom 9d796c463bafd456cb992c954c7ca2477035d8a3 Mon Sep 17 00:00:00 =
2001
> From: wangquan6 mailto:wangquan6@lenovo.com
> Date: Mon, 28 Dec 2026 05:53:03 +0000
> Subject: [PATCH] nfs: use i_size to decide EOF for direct reads
>=20
> Buffered NFS reads determine EOF from i_size in filemap_read(): a =
short
> read or an EOF flagged by a data server is handled as a hole and
> zero-filled as long as the offset is below the client's view of the
> file size (RFC 8881 section 13.10).
>=20
> O_DIRECT reads only trust the eof flag of the READ reply, so a pNFS =
data
> server whose backing file lags behind the metadata server's i_size =
makes
> the direct read return 0 (EOF) early, e.g. a 20K sparse file is =
reported
> as 4K when read with bs=3D4096 iflag=3Ddirect.
>=20
> Make nfs_direct_read_completion() apply the same i_size based rule:
> when a data server reply reports EOF below i_size, treat the missing
> bytes as a hole, zero-fill the user buffer, count the bytes up to =
i_size
> as read and do not truncate the request.
>=20
> Also make nfs_readpage_result() use hdr->mds_offset instead of
> hdr->args.offset so that good_bytes is computed in file offset space:
> pNFS layout drivers may have translated args.offset to a data server
> offset (dense file layout).
> ---
> fs/nfs/direct.c | 46 ++++++++++++++++++++++++++++++++++++++++++++--
> fs/nfs/read.c   |  7 ++++++-
> 2 files changed, 50 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
> index 48d8971..1060147 100644
> --- a/fs/nfs/direct.c
> +++ b/fs/nfs/direct.c
> @@ -277,6 +277,11 @@ static void nfs_direct_read_completion(struct =
nfs_pgio_header *hdr)
> {
> unsigned long bytes =3D 0;
> struct nfs_direct_req *dreq =3D hdr->dreq;
> + struct inode *inode =3D dreq->inode;
> + unsigned int data_end =3D hdr->good_bytes;
> + loff_t isize =3D i_size_read(inode);
> + bool hole =3D false;
> + struct nfs_page *req;
>=20
> spin_lock(&dreq->lock);
> if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
> @@ -284,15 +289,52 @@ static void nfs_direct_read_completion(struct =
nfs_pgio_header *hdr)
> goto out_put;
> }
>=20
> + /*
> + * A pNFS data server may report EOF for a range that is still inside
> + * the client's view of the file size (RFC 8881 section 13.10).  Just
> + * like the buffered read path, use i_size to decide where the file
> + * really ends: treat the missing bytes as a hole, zero-fill them and
> + * keep counting them as read instead of truncating the request.
> + */
> + if (hdr->ds_clp && test_bit(NFS_IOHDR_EOF, &hdr->flags) &&
> +    hdr->io_start + data_end < isize) {
> + loff_t end =3D 0;
> +
> + list_for_each_entry(req, &hdr->pages, wb_list)
> + end +=3D req->wb_bytes;
> + if (end > isize - hdr->io_start)
> + end =3D isize - hdr->io_start;
> + hdr->good_bytes =3D (unsigned int)end;
> + clear_bit(NFS_IOHDR_EOF, &hdr->flags);
> + if (dreq->max_count > isize - dreq->io_start)
> + dreq->max_count =3D isize - dreq->io_start;
> + hole =3D true;
> + }
> +
> nfs_direct_count_bytes(dreq, hdr);
> spin_unlock(&dreq->lock);
>=20
> nfs_update_delegated_atime(dreq->inode);
>=20
> while (!list_empty(&hdr->pages)) {
> - struct nfs_page *req =3D nfs_list_entry(hdr->pages.next);
> - struct page *page =3D req->wb_page;
> + struct page *page;
>=20
> + req =3D nfs_list_entry(hdr->pages.next);
> + page =3D req->wb_page;
> +
> + if (hole) {
> + unsigned int start =3D bytes;
> + unsigned int end =3D bytes + req->wb_bytes;
> +
> + if (start < data_end)
> + start =3D data_end;
> + if (end > hdr->good_bytes)
> + end =3D hdr->good_bytes;
> + if (start < end)
> + zero_user_segment(page,
> + req->wb_pgbase + start - bytes,
> + req->wb_pgbase + end - bytes);
> + }
> if (!PageCompound(page) && bytes < hdr->good_bytes &&
>    (dreq->flags =3D=3D NFS_ODIRECT_SHOULD_DIRTY))
> set_page_dirty(page);
> diff --git a/fs/nfs/read.c b/fs/nfs/read.c
> index 2b70bd2..b298aa1 100644
> --- a/fs/nfs/read.c
> +++ b/fs/nfs/read.c
> @@ -294,7 +294,12 @@ static void nfs_readpage_result(struct rpc_task =
*task,
> struct nfs_pgio_header *hdr)
> {
> if (hdr->res.eof) {
> - loff_t pos =3D hdr->args.offset + hdr->res.count;
> + /*
> + * mds_offset is always a file offset, while args.offset may
> + * have been translated to a data server offset by the pNFS
> + * layout driver (e.g. dense file layout).
> + */
> + loff_t pos =3D hdr->mds_offset + hdr->res.count;
> unsigned int new =3D pos - hdr->io_start;
>=20
> if (hdr->good_bytes > new) {
> --=20
> 2.53.0
>=20

