Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817352;
	b=XQWcO1e7o4htq2qSQrU6ZpV6P4tgbpPd048nAIb9y5Z7lzTZYGdQ7hE3EdUXKtn8Z981
	 kYXb71LG6pJiFC9LXEjyGyaG5xkQlI8FeQEk+sWOVPtqs62LMqUm8oyP5lRqh0L/NEwMW
	 Suy8cYm7OmMR7B2+m/yzIqfRgiOCxa11mDUH3ORB0cHid+MiH+/OFdtUiLs3svOA00G/Y
	 Y2mHFJKvxuEMCxx+uJDOwTYmA6OZljohA0LJNsTV69kTP4iHyvRlu2+EVaLXAxkSoxqpe
	 SHjnXYC5yfoDe/w1jZ51MoMZB0mJhb5bVHaSk0xCTxwcZMBHuOLWYOSfJ6w0o4Aw2Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817352;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Content-Type:To:Subject:
	 From:Mime-Version:References:X-Lms-Return-Path:In-Reply-To:
	 Content-Transfer-Encoding:Date:Message-Id:Cc;
	bh=5OGO6aH6cAUzy4SZn7pS43P4Cu2NXZQ5sv2/3NSHxWY=;
	b=sOOtV2lvReNA1iYEiL+jumOn4PQd+Pf8KaDlkIajGf1naS6wq8Il4zDzYlm4RfJQrT2S
	 GOpHItLdJvusz/FZMOtXi5WkF0jdcbGN6tU6IUvJjr1QgtRo7dLNkbqv3uMoBCbNMFKvy
	 IVavMSLw94grTleUd5Kf3WpaDUXgJqeuZKeMUprbXUoaP1NE7y+lkLlW9yIrTJdpcsf/8
	 z5mrBp9/tapkfd38n4bYauMQt6f6Y6bomUCn0MwBu7F0YD09QNmGg+RDxGtpftNcaxqXY
	 4Q9NOiH8krC11DiiGIr9Okm5suf79cbms1q203Dz/MYJlmlHIQbkCRdcS3+dIjvJvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7433D606A31A;
	Mon, 21 Dec 2026 01:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7433D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436606|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0357543-0.00047968-0.963766;FP=11975770821003594738|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=15;RT=15;SR=0;TI=SMTPD_---.kSKh8w2_1797817340;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kSKh8w2_1797817340 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:42:21 +0800
Content-Type: text/plain; charset=UTF-8
To: "Willem de Bruijn" <willemb@google.com>
Subject: Re: [PATCH net-next] net: net_test: align frag_list member buffers in gso_test
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217065700.3594950-1-wangxiaolei01@kaihong.com>
	<willemb.2585ae1eb5831@google.com>
X-Lms-Return-Path: <lba+16b2883fa+bc9883+google.com+wangxiaolei01@kaihong.com>
In-Reply-To: <willemb.2585ae1eb5831@google.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 09:42:17 +0800
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.e5f2fb9b.9b43.4f90.b928.b57a08163060@feishu.cn>
Cc: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>, 
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>, 
	<almasrymina@google.com>, <josef@bacik.io>, <arnd@arndb.de>, 
	<wang.zhan@smartx.com>, <nilayvaish@google.com>, <daniel@iogearbox.net>, 
	<fw@strlen.de>, <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>

Hi Willem,

Thanks for the review. =C2=A0 v2 on net-next to follow.

> From: "Willem de Bruijn"<willemb@google.com>
> Date:=C2=A0 Sun, Dec 20, 2026, 10:08
> Subject:=C2=A0 Re: [PATCH net-next] net: net_test: align frag_list member=
 buffers in gso_test
> To: "Xiaolei Wang"<wangxiaolei01@kaihong.com>, <davem@davemloft.net>, <ed=
umazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google=
.com>, <horms@kernel.org>, <almasrymina@google.com>, <josef@bacik.io>, <arn=
d@arndb.de>, <wang.zhan@smartx.com>, <nilayvaish@google.com>, <daniel@iogea=
rbox.net>, <fw@strlen.de>
> Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
> Xiaolei Wang wrote:
> > where frag_size is the member's logical length. =C2=A0The non-uniform l=
ayout
>=C2=A0
> Oddly truncated first sentence? Or continuation from the subject line.
> Please reword when respinning.
There is indeed an issue with this part; I will revise the text in the next=
 version.
>=C2=A0
> > uses 1 and 2 byte members, so build_skb() ends up with skb->end =3D=3D =
1 and
> > skb_shinfo() pointing at page + 1. =C2=A0The skb_shared_info is then no=
t
> > naturally aligned.
> >=C2=A0
> > That is normally harmless, since build_skb() only does a memset() and a=
n
> > atomic_set() on it, both plain accesses. =C2=A0But with SG enabled
> > skb_segment() clones such a frag_list member, and __skb_clone() does
> > atomic_inc(&skb_shinfo(skb)->dataref). =C2=A0On arm64 the LSE atomic ne=
eds a
> > 4-byte aligned address:
> >=C2=A0
> > =C2=A0 =C2=A0 Unable to handle kernel paging request at virtual address
> > =C2=A0 =C2=A0 ESR =3D 0x96000021
> > =C2=A0 =C2=A0 FSC =3D 0x21: alignment fault
> > =C2=A0 =C2=A0 pc : __skb_clone+0x4f0/0x6e0
> > =C2=A0 =C2=A0 Call trace:
> > =C2=A0 =C2=A0 =C2=A0__skb_clone
> > =C2=A0 =C2=A0 =C2=A0skb_clone
> > =C2=A0 =C2=A0 =C2=A0skb_segment
> > =C2=A0 =C2=A0 =C2=A0gso_test_func
> >=C2=A0
> > Request an aligned data area, keeping the logical length unchanged:
>=C2=A0
> Dangling colon after unchanged: text removed?
I will remove the colon and reorganize the content.
>=C2=A0
> > Tested on arm64 and qemu x86_64: all gso_test_func
> > cases pass, no oops on arm64.
> >=C2=A0
> > Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list =
coverage")
>=C2=A0
> When respinning, keep in net-next and can then drop the Fixes tag, thanks=
.
Will drop the Fixes tag
>=C2=A0
> > Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> > ---
> > =C2=A0net/core/net_test.c | 2 +-
> > =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
> >=C2=A0
> > diff --git a/net/core/net_test.c b/net/core/net_test.c
> > index 80b41a2b6d7f..6985c110ef02 100644
> > --- a/net/core/net_test.c
> > +++ b/net/core/net_test.c
> > @@ -429,7 +429,7 @@ static void gso_test_func(struct kunit *test)
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0page =3D alloc_page(GFP_KER=
NEL);
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_ASSERT_NOT_NULL(test,=
 page);
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0frag_skb =3D build_skb(page=
_address(page),
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 frag_size + shinfo_size);
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SKB_DATA_ALIGN(frag_size) + shinfo_s=
ize);
>=C2=A0
> The head skb build_skb() call at line 391 has the exact same alignment bu=
g:
> sizeof(hdr) is 9 (including NUL), so sizeof(hdr) + tcase->linear_len is 9=
,
> 17, 1009, 1509, 2009, or 2010, leaving skb_shinfo(skb) misaligned on ever=
y
> head skb in gso_test_func().
>=C2=A0
> Please fix both in the same patch.
>=C2=A0
> Because both sites allocate a full page via alloc_page(GFP_KERNEL), passi=
ng
> PAGE_SIZE directly =E2=80=94 build_skb(page_address(page), PAGE_SIZE), ma=
tching the
> other build_skb() calls in net/core/net_test.c =E2=80=94 aligns skb_shinf=
o() for both
> sites, reflects the real page allocation in truesize, and lets you remove=
 the
> local shinfo_size variable. (Alternatively, use SKB_HEAD_ALIGN() at both
> sites.)
Thank you very much for this suggestion; I will address it in version 2.

Thanks
Xiaolei

>=C2=A0
> pw-bot: cr
>=C2=A0
