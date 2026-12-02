Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796245471;
	b=tYezBW7qc60wwgcuRr13iLKNlw0S2hPEgcVOklim2NAMsq9CW2GIv9lIUFK1pYDHqGrO
	 phdmiZ8SjzOOJsJZq31swIbE593SylnZpaliMvQ6tdJ4imwCRdLeROPWvAm3HxVoaFq++
	 sME6DiLYGLCwoSINEhisTqFXs9/ZT4uhCzPMCX20QmOtCXftUSxaEbsL+SUXcm8Av1USo
	 SNyrHkLTkaKWhzZ0bmEBpUpOz6OzdrjYsr/slhhYMQz+NSVAKDU2p2QqSNURarDSN15uy
	 83TvE++8W/uEm7gSLgatMOrzB6B9s1Q4bqdvZcxMbKH1OvzXdyCczOSye/z1MdaU0Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	b=jwRYBvrYBQSVpFMbj4SK5O5kqgkYvOl9mGXychIsMPGUqFuKNHN9M0qPPKx9Ju3gc1p7
	 TQYubGuGbl1unMoQZaCp3neD1ODt+Oe3bspSWdrHEqGVFhcyB+jw5K6wxu+YdzYhD5eaH
	 9eym5fwz/3eHDN7efAX9a3X+9/sYU6/uNJ4tdUT9TFMkAF89b274NOtQkYjXWIa9iYhD7
	 ZStCaskQkBj1WdLq2J1SdZFH4Lc+O0X3mF7bBbTHZ52qq9rfhWkvAfXYqZub5K6fdtMf1
	 ZRgP5KCmDSPKHsIBJ7cxqBZ5G9qb/Bs/subSC/FC774dEDeEM5xR69s4Ps0w2pJJP7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B4F606A6B0
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B4F606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b600fae14dso5318759b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=KQWhed07ruTx4G0w5UGpPXcOaOcVNi0fdaw0lUoqb5K/4iAuCGQmR/YSVTuxc/2bol
         G1Jj76Syx26wxEXzJarkOcSA2gH55DHRncHTGoTwquvFcZtI7/EiJ54RA59qGG3sQF1q
         00Eh6vUxbutyIKHqpHbLHBxX7PZ+ezvlVEtOfPYWp4jDKn8V6R55kPg9cbL/2HXVqEar
         jLDtQXXwtONSvAUOHC4b68R3kxNXMdM4+1CmqwwDn5rYRA/5wjfwfpZ+9Pi0Dy0dTZ/O
         fTnssliONRXwX52Fw0s+QMXRmK+YDyO90BY+ltn8JZiYq8Wd+uN9Skhd0BMlrodBSIva
         NFLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=fZvUmQIGHj/T6basQbumGhz395+LUZZG4ADfaWoRaIA=;
        b=dT+wcWQ6L1m0jQa3LxIvmVUojNCRcE+eB1SKSD31Tm6ihCYPgxnquk9aDFkkzjixJw
         crJeFQfE7vqgPYRdXe6VWbAwG2kNIH1DWZHzI6poWI7a+Y4dVV1G2ZIfb80lfSVjbE7c
         tQFhqk6HwQ019mKZ6lqC70WhR0JJBYgT/yYKOpUV5Z7SQYDpjznJpxJFn/8dwk/0h8Lp
         aJGRpWaBvJBowob3XG2KPB3HZl5XQBXdRFR33rkSphoMCw0eo11nxrimG8JO87vnsgdH
         L2kbopvLhWDO87mRxKUUKp0fQLogq0R/6wZfiIbNIOvmj9UF5ZccDCOWSYWxtohYFCeC
         Asxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=MwnvL670sKYj373CzZlHMU+G2mb0hnDBc+2fXHx+njQp/AaEWHgMkrtrLliz/xruni
         0/y62eBCaXU2PPWECvvy6g8oO5v8Mx1RtT9GK9fgggnYmCKG6fukcdEbVJIOSbFX3ph3
         CfH3ZXHQtjesrfSzP+kBSQLTreFXq5O0xTTc21JhrUWgY7SvZY77hkdJH/++1IGJyDXU
         BOgXfRW3i8CWxuo3LbpkaHOmUePQxrUiPggbcbA97oURe1k97nlTEfUp+9BhyLbD9djo
         rsXWc0+OHsci/hPZA529XlZ+CcI5yWIFbZYysFaKUFs7SfND5KNnXaqayXKSWQx6NB8a
         Bjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=Mk7Ub/noHQQuB2gq4lzgu6zoFn4FL7fwGw0b/GvF1eMgdp5KdvxmREpHytk5VyxIT+
         MBaqYtzY/AutWRZcZlAotIiuNUFyMCC+Eis5if9a0M38SCx117xobWruPadxhnj05gTX
         6H1oQr4Ntwxe8vvPbzh/lxJqtDg86GvI0GyyVg0wY1ZokO9/2knmSiVDC5i2AQiGVJUw
         Bj9tkbvD71NRyJs8PkCMJCNqeiU+mqBDF1pdf3ditYUSsWGmCwUSBTczHPRW103v+jzi
         FGkHOzFzBO+QYSAbN7IQHwh4eD8LL9bGv17V1WONe5VPNRSmUK8DBwasdcx1zGWirDSR
         0x/A==
X-Forwarded-Encrypted: i=1; AL+hErEL2fewCAME0iA2JsDOsSea4GkH744vpcLzzLedhcb8dMa45w/v9z5zQWiCaroLeAiQHSqUshgw030jebk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F85J08EG8cDDInzRZyKZO4eFFUbFdAt7Q71MK+IDvOtv4R9KB
	N/+A+x+z11+bN0qHfsCeUaWRosozFTzTTxeh01+xABmD8zfxtKlh5o7Wt4JWQ45GKFUc0/+XF18
	gVNhW50iRJ+XmHw0qMJ3YRrsPGEEkgGQn0f8+FAH9
X-Gm-Gg: AZFdTZcuMEkW1n87SsSzwPsrnYGyFJ4Y4bIVXU6mygF8ynxcar1yh1Un8eYr8ns0Kur
	nr2B6gP9jrwvEXL6qr8tb9IqUYXLbWaSOrfu3BGjOBNu51Bf4gZE/JmJYScwZb3USgceujEMZZk
	rIrD7OHOI7RMVQWL3ZALnoKL+R9WtxFPl1aCdO6MNDXP8V+U3kYQbyQuN3fD3+kvScOMD0mPI3M
	qDA93uw8mv7RQ691sCOrWIoMz+ymj4ttHieRTqmHPJBfWctEzG9m8aiQbBawQJaSqS0unjK1mRb
	h+CrhrJmYRIo9XyaktOdpmZBoTZkDaQ8F2+Goo64akGOh73l3IFornajnKQ+JP05eIo/KTRQMod
	9lfeSuWRkUcIUmIxR8RUNA5xbJJWcQQRHrGA4VXQ+BJJfDgK4nZVL1Dc51D+l1FLWsT0E
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com
