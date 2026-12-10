Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923315;
	b=TuRBWvOoW1ialzPjK3gtX4zac+kmtDGz0djpIskJkv1MXYOStuv9qUbaNm19VK1TpEFZ
	 RdHmF7j/TMEUHehkAYs/m3ks7WmikVCmCNdoB6NwyPh384cenM61PFbbewpODJN465zpQ
	 mOh7TrcD3X0pAawk5wfq9syHqEjvBR8BS1acqdXzk4sWl5cQLDCrLJ/EOZ0QgaL9GY9Re
	 4qRFFYGV+Ukq3cpcu9vhPDZ/stJFN8uwrLAuxAgi927ysSTnW4wZ7/sny/i9pLNPmz8tl
	 5SV1AeKXJX9tZednLgSBjkI9gwqShHB9v1Kj3BfxxHhxrYpkp82ipw12r+u0iMQYF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
	b=WUltBOI5ZjextvWXiy4GFiX5MseB1Dn/HjjK27WiTTL8kO/Rut8UqImTYTL3pDgy8bZq
	 dRWXZ3q/qjDlaDA2PX9aBxB3PDPUnbgH2V2fS/xtpdIQIHaZdK5OP9DTrZ5BUWbs2LPmk
	 AswqHa2YXpWpc1mLdlhg5jTXf2+B6B7HZnftu+Wp75TR6vpZB0a3gPA2G8aZRM1FNlzT3
	 WxfFsoDKMCp9ZHsIt/RUVyfCudZT9EZJBwOzlrjJzUuYlbTdZDSxTioJVvjhEHvo3toGF
	 n0zQq3fPj/6qfd4sJ+CjLkTGyCx6H9KuUGwj57sgSDaYVuBca8xFQBf/bkOcx7UFPfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHgmCAYL;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553F4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHgmCAYL
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so193927c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923314; x=1797528114; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
        b=JHgmCAYLQZJV7/kxND3pdjeDNfK4+tcm95jcz0xjEn3MJaxOAEEpa1QNvAnp0ckN1Y
         XwGId1ry61VnBn0Esa/vTzRfMxGoyOIJvcCRkRsz3O+D3tfT6FdqK7FMe+4SHmOStMn7
         bgjcm4Pd/kR7hmGeMgruE4IVKAQ835RDgwt5ZP4FkKcreshcwUx4wIZhboS2h+HZ3YKK
         FtXzUapy0Wk7tNpX3ujLpEluBiGR4qur7a4zYolVDqn+81tdFKRB6FvGiHE2XlAKSEoU
         l0EfL5U4djqoJXXD533vgMRyTrjV6+th8daeTpLLzi9WSG/tfUZ/wt/zhvR00ykQJWpc
         H0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923314; x=1797528114;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
        b=uB5c1XTbDxLijm1ToAmpJEJfO61TTa1ioX2QxUkgz9NF4lSw4DH6K/Pdc1EDuNQNdm
         6tGKBSHE9kgJJ/76+3yz19AVCA/WnbIlaRr6ONw5TK2JWWf9Wzqp4F9C/qJ8hYLkIuk9
         ybCJouyKzcyavytaDQ9pVWuJRYjOsJJcKi7g4S8g6kYKcAyLI21Amz+5saGswQi4TivA
         Ztg883ytWPugnc6DgAY9h1RYvt/dEcyemTGSE3cqsv31UfEwUHlTgGHVZDtq0+q59BCN
         SGATXb4fEUu6pcU2A4ZQsmQ8aNFht4MeC2iaoQqnWNFyZ93VilToBmdWoz3VMROoaqRr
         jYuw==
X-Forwarded-Encrypted: i=1; AL+hErH12B7FdV6oPfjNxa2ULxsN7JXZ6564W2Kd/mKj5w1gje0r63e/q7aqXRnWGZIrv/G/kneBgSHtf6+Es4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gF6yn5xuf+uzfYZSMOKcRx2YBdyTOpIPKKCT9xC9Q2Rr6HH2X
	9nq9W1xb20ZbTQg8eL11hNSHLh/v2JAulxRPWZCNtM7EzUSEHIBcnyjX
X-Gm-Gg: AZFdTZdy039zu0Qq/a7jbwOVJvpCzjK87eXHTwZmaWAARQLJG03NMGGc/d80kbYYOXI
	pdr4zuXG3anKSSLoCDAQBAPSPjz0ggDWAbLoAkAbD3lpzgtggnPfNGqanpTFK1rBeEit4CgxJoR
	UORgttpxukFZw3TmHg3WWeLWZpqbgqLN6nq7ynYrf9zAd/NMYCTQ2cE6DMnuYOlEEjQmqyGn3ps
	F3okTLVjrulKoiaVk/+JyGDEZoKXAPzWbtW7LVhdOWdMUaJn+m856Q2t8M3+2EthONDVSwfn3cT
	3tglCe3+9pIfimmggssyhFnw1LUlPri5tTQF3X/e9kKmnGXMx9QjDlGJPu/9NugRD97OvQp/pSa
	3wgb2AOb6eVGw9YbZtemxD0vB4eEDEur2b5USxwAHG8TodFhjSP5rkuqb2zDTiZRnMYG+4Fbpq7
	CZyUnoIkvh+ZGNE02qBMM8Cq7p3NCHdwXG53rbe2+HVljJhSBcLQYFGY5/3QkKyrYpNHn19eEvI
	tUklk+5Yh4dn0SKr3TWUNcfh54GFqiuh+Iu1l7y8Iwwa1n10DmM8VUrqWtBr3NMPmoZsWDI3XHX
	beaRh3cjGxdILkWtrbokgiuBzHw7ZSlJw6Sg+wbB/Em22X+E2vOZnYA4aCbiNM8+fERIEMI3
X-Received: by 2002:a05:7300:e58b:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389bc32fbaamr9411548eec.7.1796923314331;
        Thu, 10 Dec 2026 09:21:54 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:305c:93fb:9fea:a2cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm20989003eec.1.2026.12.10.09.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:21:51 -0800 (PST)
Date: Thu, 10 Dec 2026 09:21:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Laxman Dewangan <ldewangan@nvidia.com>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Lee Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>, 
	Heiko Stuebner <heiko@sntech.de>, Herve Codina <herve.codina@bootlin.com>, 
	Christophe Leroy <chleroy@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Nikita Shubin <nikita.shubin@maquefel.me>, 
	Bartosz Golaszewski <brgl@kernel.org>, Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
	linux-sound@vger.kernel.org, patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/12] pinctrl: Fix firmware node reference count
 underflows
Message-ID: <axrfZ_L2D4grDnEI@google.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>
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
In-Reply-To: <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>

Hi Linus,

On Thu, Dec 10, 2026 at 03:23:42PM +0100, Linus Walleij wrote:
> Hi Dmitry,
> 
> thanks for your patches, much appreciated!
> 
> On Sat, Dec 5, 2026 at 7:39 AM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> 
> > Dmitry Torokhov (12):
> >       pinctrl: devicetree: Factor out dt_find_controller() helper
> >       pinctrl: devicetree: Do not re-claim hogs for sibling devices
> >       pinctrl: Add optional fwnode to struct pinctrl_desc
> 
> Applied these.
> 
> After this point the patches do not apply to my "devel" branch,
> and needs a non-trivial rebase (maybe other patches fixed
> similar issues?)

Is your "devel" not published to linux-next? I just rebased the stack on
top of the latest and it applied cleanly...

Thanks.

-- 
Dmitry
