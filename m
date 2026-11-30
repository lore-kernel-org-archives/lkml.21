Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006790;
	b=jxiOAuGQjlgoGEPhQK01UaY1xpEXjEQjKAhWdIfe6VpaRHrnKVSI89uvArddk6QPNEjW
	 VHJ+rohGh1GYhgivwua2myJl/zNHweM4A2BTarfS8+1o3RvYcnwpNHAGvXShOLhuhMr2N
	 Ag4DOSxurzp2ufkknLbbUGk4/Y8vGTdK8vj4FHODDnukQQ+A0HtTXmcC9sYLrkdna6/d7
	 uzyhcg9d49h/enctfkMN+QSGCQyezYgcLrTt0kqwgzfMG6oYZQq0TycW2VFAIIm6Bj3XB
	 V7C6/TfbmmyhuUIyuAyMRepY4jfM+TLMakDaDay+XY4dNjRxVTIx+kMsWWufPU5hn0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006790;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GIAyKKTEq6c5f/nkoeAc5pKLvIDzs6UGwEK/8tYBsmM=;
	b=A8PAYkdVYFtSr2sEcgbmS5chid1QhzBfak+pSwiScoaPDFtW6T4nhe8bVFFXXgyUF1GV
	 y61d5QVoEV1NGzUWECPyhK9PiOFzebKZyZhSeQjCEmAis7Clt57GsW0GQcchQYCGbtYgk
	 e4csaZGqOewxAAaMRRIf++4GrWqBJPlHKw7pb5nP2SFtlr4/9QaDQaMNkOaf0p8b/VyP8
	 Nk23QE+oJJuet/F3oRlhz8BN1v4t8xVANJVG1aEHsCb+5HHOZ6aHAPIYfvLDIkl1RmLBS
	 870TqDS0MVAkQJZ/vOXQwLZiDzuLuJmQB4riSWhqP7OUdQSktAAXN+//w/Kzj1pzGaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=pEsjCfpo;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588B0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=pEsjCfpo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eATPelP3H6W1NCLJhXtHo1pZu6/Tyc/lZGZhHIEKmZc=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796006787; v=1; x=1796611587;
 b=pEsjCfponnqZb2XdDFwnV6XbHUvLI/tbAq1YRkQRSUUBp5yeDp+XoIigKbTEyXE1V6W0qsgT
 25MSgwefrm5q5jTvElTYP1hVVU7L0WfLL3JhhpO5SLVgp3ksmyoo0LUfnEBqYPWTXm5FBE79pKk
 RHjY1uRdo7az1MM6fevtjQYALwHgXFcDxfw5lO/SvpRcPcIAxfQbmXab7gXmF3ZQEuPtYhMGI7Z
 v9H7lwePeq51RIEtoFw7KxMukGyJtWdPjmlyDCGQqPyIKK9AL2/oD7n5A77ot9W7CLJVr0THYgj
 m50IMYfE7zIWSIQ/Qn7CSHvyp2I5S7I4uvqe3jqayc/CA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4cf9736dc596535f;
	Mon, 30 Nov 2026 02:46:26 +0000
X-Mizu-Trace-ID: 4cf9736dc596535f
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 10:46:18 +0800
From: Weijie Yuan <wy@wyuan.org>
To: =?utf-8?B?572X5qWa5oiQ?= <luochucheng@vivo.com>
Cc: Dongliang Mu <dzm91@hust.edu.cn>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?5Zue5aSNOiBbUEFUQw==?= =?utf-8?Q?H?= v3 1/2]
 docs/zh_CN: remove translator-related headers
Message-ID: <awzjeoKV9YCqn9l1@wyuan.org>
References: <cover.1792745468.git.wy@wyuan.org>
 <57bf0bce03cb0257532dc6c44dbba4b77e4f2b25.1792745468.git.wy@wyuan.org>
 <f7e6aa9d-e47a-4480-a003-038f1c57631a@hust.edu.cn>
 <at2WxoK-VN-Zfhkb@wyuan.org>
 <awlxbcfzMM0GdpA4@wyuan.org>
 <KL1PR06MB6792538851AEA109F2C6B571DC4E2@KL1PR06MB6792.apcprd06.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <KL1PR06MB6792538851AEA109F2C6B571DC4E2@KL1PR06MB6792.apcprd06.prod.outlook.com>

On Mon, Nov 30, 2026 at 02:20:59AM +0000, 罗楚成 wrote:
> It's OK

Thanks for the follow-up and confirmation!

> ________________________________
> 发件人: Weijie Yuan <wy@wyuan.org>
> 发送时间: 2026年11月27日 20:02
> 收件人: Dongliang Mu <dzm91@hust.edu.cn>
> 抄送: Alex Shi <alexs@kernel.org>; Yanteng Si <si.yanteng@linux.dev>; Jonathan Corbet <corbet@lwn.net>; Shuah Khan <skhan@linuxfoundation.org>; Randy Dunlap <rdunlap@infradead.org>; linux-doc@vger.kernel.org <linux-doc@vger.kernel.org>; linux-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>; 罗楚成 <luochucheng@vivo.com>
> 主题: Re: [PATCH v3 1/2] docs/zh_CN: remove translator-related headers
> 
> On Sun, Oct 25, 2026 at 01:42:39PM +0800, Weijie Yuan wrote:
> >
> > +cc Chucheng Luo <luochucheng@vivo.com>
> >
> > Dongliang Mu <dzm91@hust.edu.cn> writes:
> >
> > >
> > > On 10/23/26 4:58 PM, Weijie Yuan wrote:
> > > > The headers related to translators and proofreaders appear multiple
> > > > times in our directory. Their information is duplicated with that in the
> > > > commit logs, making it difficult to maintain over an extended period
> > > > of time, as there have been multiple instances of requests to update the
> > > > email address.
> > > >
> > > > Remove the translator and proofreader credit fields from the headers.
> > > >
> > > > Suggested-by: Jonathan Corbet <corbet@lwn.net>
> > > > Signed-off-by: Weijie Yuan <wy@wyuan.org>
> > > > ---
> >
> > [...]
> >
> > > > diff --git a/Documentation/translations/zh_CN/filesystems/debugfs.rst b/Documentation/translations/zh_CN/filesystems/debugfs.rst
> > > > index 4981a82dd651..e74fabca3bc2 100644
> > > > --- a/Documentation/translations/zh_CN/filesystems/debugfs.rst
> > > > +++ b/Documentation/translations/zh_CN/filesystems/debugfs.rst
> > > > @@ -8,17 +8,6 @@
> > > >   Debugfs
> > > >   =======
> > > > -译者
> > > > -::
> > > > -
> > > > - 中文版维护者： 罗楚成 Chucheng Luo <luochucheng@vivo.com>
> > > > - 中文版翻译者： 罗楚成 Chucheng Luo <luochucheng@vivo.com>
> > > > - 中文版校译者:  罗楚成 Chucheng Luo <luochucheng@vivo.com>
> > > > -
> > > > -
> > > > -
> > > > -版权所有2020 罗楚成 <luochucheng@vivo.com>
> > >
> > >
> > > 版权所有2020 罗楚成 <luochucheng@vivo.com> in debugfs.rst
> > > (Documentation/translations/zh_CN/filesystems/debugfs.rst:20)
> > >
> > > I am wondering if it is suitable to directly delete these copyright
> > > information. @Jon, how do you think about this part?
> > >
> > > Dongliang Mu
> >
> > Ah so sorry, I do have some memory here, but I forgot to mention it
> > later.
> >
> > Excerpt from the content of GPLv2:
> >
> > ... 1. You may copy and distribute verbatim copies of the Program's
> > source code as you receive it, in any medium, provided that you
> > conspicuously and appropriately publish on each copy an appropriate
> > copyright notice and disclaimer of warranty; keep intact all the notices
> > that refer to this License and to the absence of any warranty; and give
> > any other recipients of the Program a copy of this License along with
> > the Program.
> >
> > So maybe better not to delete this line? I dunno..
> >
> > Thanks for pointing this out!
> 
> I'm going to rebase this series on top of Chinese-docs-7.5 tag for Alex
> to apply, so if we do not know whether it is suitable to delete that
> "Copyright Chucheng Luo 2022..", I might tend to be more cautious and
> prefer to keep this text intact to avoid any potential disputes, pending
> further clarification.
> 
> Any ideas? I'll wait until next week and reroll.
> 
> Thanks.
