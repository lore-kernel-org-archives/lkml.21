Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012797;
	b=aFyme4StUbAzQBjSThjPeBeM14zGbV6Ibd5z/q7auk4Z3GnzS/MeVAKOvMYD1fbUPFNk
	 OmFeKiJ9qHBSCqU7Aq/oQiX6LrU98gcDdE6uijxJhdPRA4sbcQPr74C9rqn78Vo22nIP3
	 oDG0SGre7i4u1zSk6RdLhePoLQklUKyg+456HgCDfgnGwkF2myrGGJbUrzYE4XhU9fMIo
	 WtVhr5jxMsEyT+QvD1I88xXe/SmC+5sifi6qJfvky1EEtGAbLioEbBxtv9ZtcPMaG6Yzo
	 Z4LrQqnviHRZaKqVZIP+OLGDnBbTVE15ItWOAJMYAruywZVFQsP4xpv9vIcoi7KGxFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
	b=kAm9sxptuUsZ0OlUXALG8V+dCZNsCEsAojyJ23Jlf2stBO8VpgFMjGjqHNnRxRv+vmMs
	 gJl7FTMQdb8aAx1JUt/uBP34M65V3OErxs1QfqptNoiWP6LyN6U1W4XH7H6DRH5I0r2hu
	 g7m5JqymRi//pVSizpuT7CcatJxhJ+8ACOxkh5cDxqmjRAraFLHme4EX2TBh6mmYtpCaX
	 nps6ltCvItfo4HiuXii6rYhKpcJQx7oaRrZNES/obHHe0GXvLTYSRSPPOsb49UswX0V+8
	 paYo4fr8YHW0gsAaFqy/xDp3YzhBLwqo0oaP2pT1bLXNe3+xRQu06++zEapB06bqfjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fPGfAM+M;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A9E606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A9E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fPGfAM+M
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04f61282dso7348965ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797012797; x=1797617597; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=fPGfAM+MUhfY6YVYXKKQ/qB7GPqMXEJ53rskCclX+nTV7tARU0x1gtf4lnh4VSMmjp
         0Hlb7s3u5uRiseQL4VixQE8un63REya6dqHCDcQankBKKeNl2TYZ6YsDn5LUc1l3i6V9
         5yBNrnXdIHokjst6eo38JGSWy7msiquF5OW5Tj1k2tBkk3vO5LUQD6d5cJnOx8EoyJHQ
         YuySD2W3mTkInAqsnPEEfMSPd3qs8B1UK9LPnzoN97SWjv6/iQ7BDmoGqoCo1uFltRop
         6xgk/HunLgXRbznwpe6yjUfqxwvDkoymM3/MRIPjKEQpT7EWlfsK5MmErywn90gri7TT
         SpdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012797; x=1797617597;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=rFoS5Uwj2IMt+tkutIBI8i94OloGsrNyVpjAewrE9Fg3Ap6Hw10JetqICS6EZx6nPm
         y/AbtQw+tIeB3NHzCU8we9RgJtqXrZWNsIjKFZjFxnH5qzawhRC79HZHccpmE0Y2qf7M
         oxGqplZ5QN8IGzHzamaMwJyAvw/pWXAIG20oi7CNog3qQAUlxdTwI3gwgOpg3pj2ilFD
         g+b8ecq6GAr1edPBGx5ZP5sRw0KbPFFFwAH8rfP8sAsk7fl0XR4NcdlvFlBj5xY3K0ap
         NBc5u8pjPLz0esLi38U765sR4I/fKk5H4r9XZMf3Ng9WBVvQhcifD4/NHa3KGl10qejn
         1wAw==
X-Forwarded-Encrypted: i=1; AL+hErFMy3vPQ4UwLxlPThMQV3GXIlD8ytcg5KcAhkUTBbmQQMQQ1s2no5WPuAlO+/cdec2ZArHaqUYniavi8UU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkmAJlAKXT3wB0lVjP6jYZWWPuoXMEonDr5HYKJUlt6K+Yo2+9
	n9AOGmqEJbIvqV91dypL5nbzIh3EQQuph1S9svLx2x73s6E+Hw6p2jlrixG3zUrCog==
X-Gm-Gg: AZFdTZdu3DqHA9uiC6drFA41PW+nl7xVmDTGYtYxJ6dgJXcVCXWtbGjfAGuDQ6btqaV
	7EW+IT60pTErvhPykH0F4hAFFDalTo32L7eDe5tXU/VYRhmQ45CdeN5mJ6s4eXSUmwZKGNw6QkB
	O1+ZFirPAw/qZ/7eu1y9unmH71UlLOiSd70IEQds8BnzOYbI9Bn41zk12y1DP2APJBZr7hnzuk1
	BOwqZVQAZlCx2pwcfpP/knR6iKjGbnmJgs8juAIQW6CD31krixVZ5vuGsEjE52L55CZA9KddwIu
	KOCZ+oOEtRu/t9j287jyFDLhP6MOzQSnFhFhXUJiYQHZ7zIUWcEBQ0D5Zkwx7SY1vZnll1PUmhx
	dr2w2i6NvAF4FoiqAlCHSCzxDDlj15togAsh2RMe9ihUtxwEqfFD5na/Qm/OtfTQnyobVbmAzbZ
	FnGc1ngIdOHuf2+rCuBj8Soc4nqaoww6notMWlK4evcz5ZZoYVbqm9aWh6tbZeGBAuVZ5TV5N1T
	epcnnUo0Cl42OIFnCgTYIOscpiPacfhF5GlijAAOkd07PW0K1IdRVJo+/kOVy7imovQVHjvMvYF
	UV8S7hI69na+xvyFLlilN8g6WYGmTO1uYtZdLQZkCiFenrJh0K/8aPnUB3Ix0+EQmJQ97yKFpSl
	zAakWsgMNHg==
X-Received: by 2002:a17:903:2b0c:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f47bc42876mr39937765ad.45.1797012796141;
        Fri, 11 Dec 2026 10:13:16 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm23776465ad.5.2026.12.11.10.13.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:13:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:13:14 -0800
Message-Id: <DNI3VD8KKTYH.OUB0S41QAKTU@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-riscv@lists.infradead.org>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Jacob Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Josh Hilke" <jrhilke@google.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Mike Rapoport" <rppt@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Parav Pandit" <parav@nvidia.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Paul Walmsley" <pjw@kernel.org>, "Pranjal
 Shrivastava" <praan@google.com>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>,
 "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@infradead.org>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org>
In-Reply-To: <axwgO_o0CmKt5Tiu@infradead.org>

On Fri Dec 11, 2026 at 8:09 AM PST, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
>> >> it, since that's how drivers like vfio-pci are expected to preserve
>> >
>> > The main concert is adding it without a real user, which is a complete
>> > no-go.  But even with a user like vfio-pci (which should have been par=
t
>> > of the series) this looks dangerous enough to not be exported globally=
.
>>=20
>> Why do you say it is dangerous? What's so bad with modules being able to
>> register with live update?
>
> That you can now persist arbitrary state for every piece of loadable
> code.  This includes every bit of malware.

For this series, I'll drop this patch in v2 and make the test driver
built-in instead, as drivers/pci/liveupdate_test.c behind a new
CONFIG_PCI_LIVEUPDATE_TEST option, so the selftests won't need any new
exports.

This patch is also part of the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports. Is your
preference to use EXPORT_SYMBOL_FOR_MODULES() there?

On the concern itself, couldn't a malicious module that is already
loaded corrupt the next kernel with or without Live Update, e.g. by
modifying the kexec image in memory? And that is a broader attack
surface since it affects normal kexec (withou Live Update) as well.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com=
/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@g=
oogle.com/
