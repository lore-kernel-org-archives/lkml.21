Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571360;
	b=Ckw5pET579iXdf4ChAkNTc4JBUJv9EiFxDsKKDNK8rVtod+BADA4jj25dZSBKWObIci2
	 FV2lvr8AOvWMqHVAhmCrKlXr8ErG752ZAr3pyqCeTBhjBnXRBtf/EwzJ2Mfvezozlnzgq
	 C6ga6DO/FMCi2WbSq0Db17j6DB7wxKHbJm/++BTT1RKlitYQH0LRf7yr06neyTUV0TAJ6
	 bI1nv+VkyYEkkXhBA2/zireBychlu3NSXmCzUl8fxlWZqsh8M9Wyoxrr/FPN8lYqfNpbD
	 s/NusM79fdGkJx0vUtxKO3vPUxCW05ldgiEJPYMfqwAk5DfaWIGCiN1KcmwyQf0Ut7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ED514Mb1S4U1dfT35jOVugtvvlVia/daGUP/BK3D3g8=;
	b=eNG7eGkE7X+1BZu1DaI3sgT87xpverg2Flb30h4ApNL278MUKE5nL8iBCIoSYAuO1fKi
	 ss5iMgoSfMQfe/lM9wDxsgRXxBe8o/VvwPkCnVLPuD9aY7hJJ8Ly9PKAiKLfkfZFFvq5P
	 GbOW/JFT7yEzEiOr34nLHnDSOvOboGQ4jO7fq0Q/hl6cgQWZryZkgXme4d7J7iACmElk+
	 tSign8Yv+7NZprEYb2tgPRXzg421zMfrQu8muPryh9SJ+OxuHU+Y7yXhT5XtgmIgDE/wy
	 1FElBzs3dUI8o1GkVXrgemprveE1bv6TiGV0ebnDVC277O1bmbg8q4fSb67ky4tY0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEkUu10a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7186C606A31D;
	Fri, 18 Dec 2026 05:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEkUu10a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0591F000D9;
	Fri, 18 Dec 2026 05:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571360;
	bh=ED514Mb1S4U1dfT35jOVugtvvlVia/daGUP/BK3D3g8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LEkUu10a8shjhpdh03uL4DUrYT/5oylwFCoOqpNyjZq99BYadNXp+iNrKDUNwg5Ny
	 QxwZhBu7N2P7SQgYpNvZnOro2aQo3z3Hmn8rng/KZBjsmqAvVlD5nKQCr+ySp0mhMB
	 zGBFX5Utg5haEUpeqWm/jpNckpwLt3VRFTMV5m43AQesbEGqptqWpAZQRIEINwxtZ0
	 Fai0wl03cyFNMiepdtJUFhzGm7R9570lTaEOJYW6cyhuboTGeqT/SJWRyYpA30YkHY
	 joUQGwR9OMTs9h46zaSFEmJImnmh5o8X/IOiggkVM4Ps9dkEUr1ojzqyi38hYaIYPF
	 zYYyGaltT/3rA==
Date: Thu, 17 Dec 2026 21:22:36 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: Mark Brown <broonie@kernel.org>,
	Arnaldo Carvalho de Melo <arnaldo.melo@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Matt Turner <mattst88@gmail.com>
Subject: Re: linux-next: manual merge of the alpha-magnus tree with the perf
 tree
Message-ID: <ayTDHLoEC3JLZ6ZH@google.com>
References: <ayPvdAOy6NUdTAgv@sirena.org.uk>
 <CA+=Fv5QPSpbJjJ1zVrj_3XOHZ52Zc8wMgP_tCPF_gaXV8bhvbw@mail.gmail.com>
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
In-Reply-To: <CA+=Fv5QPSpbJjJ1zVrj_3XOHZ52Zc8wMgP_tCPF_gaXV8bhvbw@mail.gmail.com>

On Thu, Dec 17, 2026 at 06:08:13PM +0100, Magnus Lindholm wrote:
> Hi Mark,
> 
> On Thu, Dec 17, 2026 at 3:19 PM Mark Brown <broonie@kernel.org> wrote:
> >
> > Hi all,
> >
> > Today's linux-next merge of the alpha-magnus tree got a conflict in:
> >
> >   tools/perf/check-headers.sh
> >
> > between commit:
> >
> >   916894832f20b ("perf regs: Add alpha support")
> >
> > from the perf tree and commit:
> >
> >   d2e9d78b903df ("perf alpha: Decode ProfileMe raw samples")
> >
> > from the alpha-magnus tree.
> >
> > I fixed it up (see below) and can carry the fix as necessary. This
> > is now fixed as far as linux-next is concerned, but any non trivial
> > conflicts should be mentioned to your upstream maintainer when your tree
> > is submitted for merging.  You may also want to consider cooperating
> > with the maintainer of the conflicting tree to minimise any particularly
> > complex conflicts.
> >
> > diff --cc tools/perf/check-headers.sh
> > index 5e4db2a693769,de66bb1487549..0000000000000
> > --- a/tools/perf/check-headers.sh
> > +++ b/tools/perf/check-headers.sh
> > @@@ -37,7 -36,7 +37,8 @@@ declare -a FILES=
> >     "arch/x86/include/asm/msr-index.h"
> >     "arch/x86/lib/x86-opcode-map.txt"
> >     "arch/x86/tools/gen-insn-attr-x86.awk"
> > +   "arch/alpha/include/uapi/asm/perf_event.h"
> >  +  "arch/alpha/include/uapi/asm/perf_regs.h"
> >     "arch/arm/include/uapi/asm/perf_regs.h"
> >     "arch/arm64/include/uapi/asm/perf_regs.h"
> >     "arch/loongarch/include/uapi/asm/perf_regs.h"
> 
> Thanks for resolving this. Keeping both headers is correct.

Looks good to me, thanks!
Namhyung

