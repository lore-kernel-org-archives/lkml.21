Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678260;
	b=KRZF3EpsM+2GpCvZATJ0Ohi1HvEgE0qKM+LxSI4DUWaHTCAVuPUXAgxz4X3wwXqfJd7o
	 Sw1VVxnep8tKGgX9Yldt4W17B4e6GPKI5wG2CkfWR6GKHLT8zW8a/xTQaNA7TWNhF71n/
	 YdY54ZrWSmcDJBGFCgTvs4+M0/pzcwkfN33gu/386AaUH1WuOSbgGVEgwVHU+27rBtvBw
	 cmVTNhk1QP9M+0AAEdYZCMB7YKqZA+EpREHKoVX6mP0p9OQMjGtM85h1PanWHeFVfXEvd
	 J6oCVyhIL5jvYMCPD9rSw1yn3zcO9qrvoITHzHWGjbrHT+3McIDfd7a4Jns5Ni0/pEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
	b=R/CSlnkcCK0+A24Dw1Oq1ccCloYrPMFBWB/tFVdfoHtb/WR+1QRp1kcFUvADDJiuJMWD
	 OX7KlHJ35RnPxJWlRy1IWEPNRRrAwBa+I1Ky27fA5d+Nm/mKc95jcTqfMUUUDImUo2ywI
	 MU9o+rgHVGuwIHp12y4kaCVQJD1UZ0kA20789sG50Bqq6zKm5aYIRgrKhOX5EV1kLIAmY
	 TAWYgFO+6KkgW7zYnPmwyIGA9fvuRPExRXcDNdrHkIQDXnITzcGKKvZPgpJiEg6i0ej+s
	 gfKMR7cL1V8ED2/GzIRAgffj08uhKPU9tEAqhCVYfkry6IIt6PIhKcMAUKdhiFZRtjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=Uzj2wssc;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816C6606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=Uzj2wssc
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3216905f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1796678259; x=1797283059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
        b=Uzj2wsscUcmxADkbKupzcKihc9fwIHdRg9vI8O7E9n97xhLHpOk6Gi1IRrsrFEmAXm
         WqaigZXsHYRPdzIOmBo2BY7nfikhX92t56ohRrNtzzBSjz0YtVYKRb01eP6PXae5mXEG
         cbn4mSS0pvLHHMgeABo4oiGLi1IRNNnEMfFvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678259; x=1797283059;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
        b=P7th4BxVRH0d5pSr3XfF/ncsfz78UM2fjMx2WRZ2UEGbJFVnRSWSzOUKGKTuTddvTx
         qMgFZUtvifcaQqVpbIXFq2c2z6eo4Zq+OPE9iFdCXDJFHEq4Aijna0WIfILF9/UKaONn
         rXIBn3ZmZDYpEznqfiP+w1V9U0gNucO02zMxqiHVCmutHs4m2/PuuSCXiIQxaskqho8N
         tJ2HKsRIihu9EDVtiZOjvt8b0y9rgmU49vBaOZOB5ZKpVq4j/eFhqpVMzosGgnGDGTMP
         aHzhkaP0cAC6RXCu8502wX/XC8us5ziXT0fEA3cZN2mANVK1RR670pz+zg92951tzH51
         mZDw==
X-Forwarded-Encrypted: i=1; AL+hErHKvFREHB6lFIyA68SwtnVBSDXKHqvEnIcGYLiLX6SldRJu7ltIt7m7kqnM3ds+PVRYK1eGueqxUhR1N4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG10TU99Ys3YUR76aL6UkVe8zdhzrgrtKpBVqxbu/dS7yM+6fm
	L54E8qC7ly/FSAslLULYpigVlhxs3AOouU2d6PTYkcez0DIE7jecfrSYH+zidh7Fa+E=
X-Gm-Gg: AZFdTZfoKg1iRMmdjLijmJlcfvPC6JOwypHMEiiWTSpp0rUe5I1htDW5IVGxE4ZzKRH
	GpS6Nr/dMem5MSvqfNHDqxW9AEWh4tqvUZ8NDCBigCBNR3JoOb/YBm5YL7IHGbJXpnxRCk5a1OW
	hXI1lH54yyL6QK5vopKAHYvhRFWo8A2gOgAeefIFA5/pqmHgLEDO4Wtn+zKoTvXyv1YCH4aLGFX
	o3sH4XnZoFOVKq7XxK8APGmkhq1R8cWGE6I3AdbZjvFcZ8b4ungTjfuR6UHhHG95a4bJ1UAAScF
	QCHYJklRc2PtdbHSRwFHqS6FgeOLdcoPAefQh9sZeItrdVurtgwuMIE9YE7QUqz2WQjx9wzDyZV
	DJJpV4LtInXDPtU8HFl09rJkVxukQ32tVOT9T1psL1YsHeUzdw88KV2D/1oSMdEcbBchsNehCdi
	dClyL2HjOpXqBUe0BN/JCPyQo+hV1lJa1A1az56YD0jikGl5bEoU/UikckDACoOBgZ+uuwzGQ+V
	G4MbqrkoA9bSWf6EwtkSkU7lfAkByXjZZ2FERjC9Fhc+zYtI9p4V6dOn5NmKujVp/Z1yYugZ0RN
	18TFn+tVpF869gdyBErU38o/lnTZZCQujsOobme2MLmYhTvPyouKSVpfmyzoYECkvrldK4Nsetd
	ieUYqOMnY1XVANO1/AMGX/+cYZsdqHOzjHmSLIu62ro8=
X-Received: by 2002:a05:6000:29ca:b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4d1ea1d5f47mr17887915f8f.33.1796678258794;
        Mon, 07 Dec 2026 13:17:38 -0800 (PST)
Received: from [192.168.1.182] ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dc5e609a9csm4866170f8f.58.2026.12.07.13.17.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:17:38 -0800 (PST)
Message-ID: <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
Date: Mon, 7 Dec 2026 21:17:43 +0000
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
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Dominique Martinet <asmadeus@codewreck.org>
Cc: David Howells <dhowells@redhat.com>, Pierre Barre <pierre@barre.sh>,
 ericvh@kernel.org, lucho@ionkov.net, linux_oss@crudebyte.com,
 v9fs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
Content-Language: en-US
From: Michael Mulqueen <mike@method-b.uk>
In-Reply-To: <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Thorsten and Dominique,

On Mon, 7 Dec 2026 at 11:23, Thorsten Leemhuis wrote:

> Michael, Dominique below mentioned that it was helpful if you could
> post the forwarded patch from David (and I guess ideally with a
> tested-by). Could you do that maybe?

Thanks for the nudge, I got part way through digging into this more
thoroughly, it all got rather more complicated and then I got busy with
other things.

I have found another facet of this bug that leads to an unrecoverable
hang - it has existed since v6.8 and still does in mainline. I can't
come up with a real world workload that would trigger this hang, but I
presume you'll still want to fix since any local user with write
permissions could use it as a DoS on the mount. Is it OK to post
details and a reproducer for this on the public list? David's patch
does not resolve the preexisting hang. The good news is that Pierre's
v2 patch seems to solve the hang as well as the corruption - possibly
worth reconsidering that approach?

I've found two ways that David's patch can oops (original and my
minimal rebase):

1. NULL pointer dereference in v9fs_vfs_getattr_dotl() - every stat on
   cache=loose, only on unmount on other modes.
2. NULL folio in netfs write collection - occurs in same conditions as
   the hang I mentioned

The 1st oops is simple enough to fix. Would it still be helpful for me
to submit David's patch with the rebase and a fix for the 1st oops? I'm
not sure where to start with fixing the hang or the 2nd oops.

On Wed, 18 Nov 2026 at 13:45, Dominique Martinet wrote:

> I expect this isn't making more noise because applications
> generally don't stat what they're doing but also that cache modes aren't
> default so probably aren't used all that much...

Agreed. The project I'm working on is a development sandbox, and it
turns out that all sorts of dev tooling makes assumptions that break
without the behaviour that cache=mmap unlocks, so I'm probably stressing
the lightly trodden paths.  But for the record, this can be triggered
in more realistic ways, my reproducer only does it that way to make
it simple and reliably reproducible. You can trigger this bug with a
mount-side O_APPEND writer process and a mount-side tail -f (polling as
it does by default on 9p). SQLite can trigger this as a single process
because it stats itself a lot.

Cheers,
Mike
