Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183611;
	b=5Flb/H1TNUbajlHphscwTU6fou6KM8Du4U0zbUwOIGM6R2RqpPi2Qi5GM/RmpoTybRW0
	 hXOzI23GqipR6ElLqI92GxzaoyPSYcAh8vhXVJZbWNhjgSOfiRvYjO5DQXI/k0Cr1rhcG
	 h1eWpOfkxKWnJmrSl4S1vQLC3v4BWnd6S85SnhSoCMaM6h5LJG5fNs0dFRNdedOQ9gC+f
	 pldDYUwVXy64yyvqBmW3JcA4AWB0VpKjZkrgir6vvCvuMiMwMuQzkAsFq7lF6bhO4Shu2
	 VCceDgJPtBV1jW6AXRszZ07HzFudoFgrJvSe6WTm/Rt01n4iRZU5gYw8smhbNdmKvAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=JYiFHRiAWmxYcMV0Q9m28vN9Es0Z/30FQQyOI6HExZXWLAPUIy+/NTjTcwMeYMsRdrdi
	 QAVN3HYWE4L6fqR/9wqcvWUeJGjstk2PDDhEJlVv86LMOdR+xzaJotxtPByNJA7IFcx6V
	 ntCxTch/NE+oemjuj/wGU8Psa28YHJzDgKeu67m5HJmb3dYKyy9kmNBgmZPB7ummLeq8f
	 ssBhGQhnvybUhtr2vYaZE7DyMfcMWfTvb2ULKD3pUjtj6Gsc9o74AP10tCSWoAMYpIG0H
	 OkYv+MJDj4qRSklMhXC5J6GjDVvNnZy6RRJBOmFV9E67r/ki6XefP1Qtphws6zh+NPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D50F606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D50F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so5228076a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=KgrLmKQBRO/Gf6/1uh/2UIhRZddh/QYDKtQ4+YklSzPf3zEMnaEvXMJQbmQCrDBcMl
         HaCPNe+MasOCXfoUVq1XET4aShrtNd3CyYh9ilXc66SWxub1zvvLydisstF9VDknmdYZ
         3YDrkQ/mPCjAF9PLkWNICDj+pHvxu85v7nJcLJyKH3q0M8kTqD3DwUmomEQ9POCcMo5U
         nFhVZmglQW9cnxXZy9gw2doZkAplEicV9X5DUF3hDQ3rCbA8z+ezBz3BWilCX83iBDGR
         lpgEFyaHuKYEhxkEFinfGwvajj158Ptqc8m4WfGMhWCZDvHElU5A5giKZoHiLhRAnJWw
         y10g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=l9ruw57r2v0+MqClMnG7WtFdbcS3c3AEwB1EASTbz3s=;
        b=hJ5fpPH7/HmMrBf7u6zGmxMAi1weVbQGdVb4cAWapRdnh0SHPSX+2clA2Chl4M+MC0
         kHJPcQwYK7Lf+bFKc+So8AFFlCMFB9KSAnxxivKxvgZecz9GlZV+K/7pHtPqR1hNkhnS
         aLiRiBxQndGj2oKyGGK4IU+MwxfDqGOChgNUj4GjMuP1m+WleTDUkCtRg5nD6RnrBUZF
         BcTJCvVFxPQVXI+97fn/bpArRG6wEwZcRS0sivYI5rXKFHuYllo+40EGiGldXucmRt73
         dHpyBlnet+1F8C3CH4nthi8sloaQxzM1xq00yyTKjHmxgjqs1vfq3tK5ox6bhl3nzQxz
         zIag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=OCKXGXGi0f0rXIpCHVdCLpM5KTYfgo+3pPStnDMbmeAAGyTbh3d4jCgi8TnHU6eNrz
         HXaTBCijlgjPJuNKpqktO9Vfn3QjHmpX7te3u1IPBDLV5bjrpBm8xgMC8rue4RRUPOYZ
         8t3hPsRDd4l5j00T9855UArCqKAHl0MSZLIQi+xSNyJklC7AqLtM2p+5oIJyluhb0csH
         kAgPfKGXyjlm/kW/NeuM+YW0+Crff0SqWTjfdDLNPqPbIhY1+LMbParjnA2FN0UoR8aV
         6uk+U5eilF5zuX3zZNbOk0VCGWDCjqI95HwwhDYuWtJfVA34pdUV6WTidovjTW56YLaA
         druA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=DT6gfynAFbX9wR3d6HKcQD6UDUKM1a5u6p2RkTRo4XuISSM3A3h+ahHs4SVQFsTf8x
         L+9VazzEhoVK1yRhLnw7n9NrxA9wWMcdoksnBoS5ijnCEfuZW52s1P6kxIM5zCPQB9Sz
         RH5xgoF5Z4vjtT7ldqi7UnfTUat6sPwTIb000jBBnDadwlCWisQ1QagQOpCZbWaB8RS+
         8FxSA0XvJ+fKmUln1ccXvq2m1h24iluPDMI5nbrqJb7T/ScIMImt1W8y45w3IR8/R56L
         LjQSMFzw9VwvQG6OF6FfDQllaJ91MXVZRxOVb4QaIgoXd8bzFrnlnSs9yASN/cqGORAR
         A/eQ==
X-Forwarded-Encrypted: i=1; AL+hErH66I5lZ0HtclBl1Tx7frRvrtAzeF4/RwKCfNdD54KAdZ3jf/wmzyuSC0TdyilfN92CGaV6mviQQIVfTh4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tDEtQg5WjMsL1BI/XxN+zr/QBDyRYRnA06Fi+dP65+Sos93He
	63XkECahNBmSMUBVPvbRcRRimcnoaCJbO8sZYbJDG1XzulZ2OJ/OP3FvKopJypakFEDeC+jI7um
	SNk7xxs8gyBTt0erRec8dHfT64UXUi2+msffM4a1E
X-Gm-Gg: AZFdTZdDyvS93r1j422reVhu5HLaVd0k+Sc/g9dKlRjZEn3gr6V8IjuuxHplZbauaN/
	p2ExBYqpTZd5Zl7FqGafiTm076yBgozaP1/m7J+hj+tgjEv7x/uOv9GjGFMEwXDE8ta5fUN2rXq
	xvcCeoAD5soPi83X6qLGoXVF9yIpXVnPSzusnTveb+uQJ1suz0rFloN8Rc9/S7APb2VJauZq0Up
	C6eC1S3vKNi8Y2Gn8uOVwl1SAyEvsf3D8IeVL4kx5uciTqslFysE7o6tIRw+RPFjScxnmuJUZtA
	BvA58lWySQjscrTdt09+nsTLAS+1790aZXGvTviD7twVJ6YcUit5hY9XTWeC6kiz2XhovE9UbNL
	pcAqVonjgtMEUClQRkdfbjyIea3cr06CdEjvs2K1aOKErWGLZVjV1GEHrdcIDd8RszBqJ
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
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

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
