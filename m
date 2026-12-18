Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619416;
	b=xesvXk9sK8yP8JbJmzc2w53HkTTMmi/mjZOtTbR/nlUuR/b+8+8XK6LTeXhpJ3Ou+kCr
	 Fs6a0/r3DctY2y/GwZyqV14Hpigy7X+sZkFX3WF0iVKCVuCN39KyV4MqCQY34g/h7NR3/
	 HvAvUlVxMGu4uTfnkonkSZbgbNDoHX5tuqslKLp2amWHjqKLaK85rq9vTop0op4PcoxTo
	 92UYOHyYKncA65J3+0SiLJFRhi27rcNl0RAw4NjEZBiV7EEtFnKbOwTiNS2pjYrLLRnZ8
	 YtbV6YUiFQp+6d3KMGmGsuDHtdiATlMwre4a+d3Pl8IP64fxMB4agmFpmeQ8MFM+E1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kf6x2I7FkW4Ftb13VdXyVnoZ0zb5+k47wT0eR971s+0=;
	b=PlxoRy+m1QTSxSpuC2GV0jOUMa7SKw2/CZ43lYAjaXL/P3QCZ1SGVpQ/RlsP0tBfBXZE
	 quBNOtQJE08K8ivvJbuBf5uB75DSv4Bd1H3iaItYhw4bq4KabbO7J4WzS9TyhSD+brPMp
	 zPtmqVKDR8iyiih2P8J2XxUS8fcSVdcM2ZtvfT8M1ONWBnxidGsmUwmCxfr1yVRUVQu6Z
	 k86Zn+JKj52E2o64oL+Gl2HKYFaLIXV5MAXE6BNDBHIYtpti1ZiNTj7p4fD0qbppiOQMt
	 +cJdzyYClTQTzx4rZ5T9x97kPzh2ATr5QDAwHwm+56zvS0aSkKkKqvXglORhtxZlvHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=X9itRgp7;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75917606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75917606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=X9itRgp7
Received: from macsyma.thunk.org (pool-173-48-114-195.bstnma.fios.verizon.net [173.48.114.195])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BIIhQKC001053
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 13:43:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797619409; bh=kf6x2I7FkW4Ftb13VdXyVnoZ0zb5+k47wT0eR971s+0=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=X9itRgp7dcEHJc+0J2M4vEmYmeict6fquKHYRej3SVplepPGty+yKXlMty/CIG5HU
	 v6dfO4PwNwww+BkSacPS5tEdJMkMKOtNTAMqW6lTYcg8BMzMeIbemvIhGWPatQMCbb
	 ZNVqVqHdqxdfDIaAuv/RZc9Uq+RJeQc8mznPgOlML2vv6y4rJnjffgZBXZKfSIg6li
	 QIEHj7/KFXzzyuuUBI8WyTllgxRpu2DvloWvTGx0JbxOyxlRg9wFB50rboWlqd2kMN
	 jbVsYj5v+lB9lbupWnpb4miSoWfanvrD851HzZHYPdu8XuZVjyQ5A/2PAmt7xcaDVd
	 HdZphfeXW7dMg==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id BB3A92DEDA04; Fri, 18 Dec 2026 13:43:26 -0500 (EST)
Date: Fri, 18 Dec 2026 13:43:26 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: David Laight <david.laight.linux@gmail.com>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: Re: fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344
 bytes is larger than 1280 bytes
Message-ID: <ayV9SUwDaoC6GpPU@mit.edu>
References: <20261218154953.H56q2FIE-lkp@intel.com>
 <20261218094657.15a6a86f@pumpkin>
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
In-Reply-To: <20261218094657.15a6a86f@pumpkin>

On Fri, Dec 18, 2026 at 09:46:57AM -0500, David Laight wrote:
> On Fri, 18 Dec 2026 15:56:55 +0800
> kernel test robot <lkp@intel.com> wrote:
> 
> > All warnings (new ones prefixed by >>):
> > 
> >    fs/ext4/namei-test.c: In function 'test_namei_dx_index_level_growth_and_fallback':
> > >> fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344 bytes is larger than 1280 bytes [-Wframe-larger-than=]  
> >     1796 | }
> >          | ^
> 
> It is something to do with stack bloat added by the kxSAN options.
> A normal x86-64 has a frame of 576 bytes, allmodconfig 1576.
> Marking all the functions noinline makes no difference so it must be
> somewhere in the function itself.]

I'd argue that stake frame sizes for KUnit test functions is
especially pointless.  It's not like there will be any production code
stacked on top of Kunit functions, and if the stack overflows the
stack, the test will crash / fail, and we can deal with it then.
Static warnings with KUnit tests don't add any value.

It might be that the frame-larger-than warning shouldn't be built on a
allyesconfig, but one that has the KUNIT configs disabled?  Or we can
just ignore any warnings from fs/{ext4,jbd2}/*-test.c.

							- Ted
