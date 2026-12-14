Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275092;
	b=Z3l+DgFnoJkgrz/kLqe5sSOjBupAqNWolKFL6kDLtqBdVxtTBBYaEyALBzxifwdWYhRv
	 nn57xwxNJh0tS1Y/c8V368+V3LwKc+eV4nnE3dIhpzEixlf2Maxkvj/NJExD36FsTQ2gO
	 L3Ks2zc5fUpvwVRrah0H6HtNAZw+whw/zwFTx1BtRCmBsRYwxKYozYGWaBOy7HTe7RLo7
	 q5wMS5tApme0J0k1D8NJnYP0cVPJouH5uKe7GGvQBn82slxNuJF0ReoY8N+Tz5R4Vge4x
	 rmDOKuT/NGMVnL+xNspje9Sx1CLb0znogBgahxu5I4MSHjU/aO2qKUcsJuMrImL7d5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275092;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=wxvQDtI8KqTQLJUx0A+Joy2TL5qnS421bFx1eyT5HEd22cxxdoK+ChVsBQpPHFw042j0
	 tjfEYW9iL4W+d5rjAPIidwcmWo0D4h/zbwHB7rPNNF2JK4nAFetryFVWXXHbyGsSdhrc8
	 KjL8wRfbIGrUs5vd9tuw9k8OEvMQm/S5b0HqXXMN5GgpZEahq9xNHS+jADCKlItYnAZjQ
	 YXx2Ebe4h9wjRl2uxHDRB+Tte5T8TZ6RU8iJbXP/iuDiB1D0JGpuSFFPFwjEhvRnspbS6
	 zw3e03etGV8G2c1Z4FvI4iNxeTvrsxuYFeFTRV4Z6G+4G6GRZyPaIl20pAMT+bqqpFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="VdsgY/9R";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fkkSYzgN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69235606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69235606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VdsgY/9R;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fkkSYzgN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275091;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=VdsgY/9Rs+zj++zIKd7RUL+ABpCwKZNfPfD9OEuwLOH7nrnwDrGWkIqLpT4JvhvbD9PLQz
	34Dc8WZp4tqagf5iOZgKh3dNnIGfybpl5XXzQOYD6Xmm63zt4gVGcnj2H1A/QkurfsydZM
	1rhYVrGbyagH6SSxCis93PSu0dBxxAM=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-356-rIlR417BPjSSxw2pHPB6mA-1; Mon, 14 Dec 2026 19:04:48 +0000
X-MC-Unique: rIlR417BPjSSxw2pHPB6mA-1
X-Mimecast-MFC-AGG-ID: rIlR417BPjSSxw2pHPB6mA_1797275087
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so5305649eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275087; x=1797879887; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
        b=fkkSYzgNj38XA7XeNLBtQlTfrsqjTsSHijuMfAKATjFDnYtnK0wBWheupbpw6qczfG
         OAS0IvXhr4fH10pPyUwzXfaagyU+XyElDQfsR+bT3KhHgCF5vAfI45sA+JgsqWwaO3Eo
         zM0a11NE7pc8pxEqFwhBqydlg+NdUq2uo4C0mLro39GnzNDvSugmJ4Pj2pJ/p9koLr41
         r1cjgJycZ+uO+SVLIA7jjZCTa8BRjhKSb8vPQ1PINvbvn0B4TiZa5DdeP3Mm/VoOQ0Jk
         T1/HGAW04Jz8sMXjIsgjlDnZsBPejwMUZNkE+dMslisDt/MBXkgixQzmVNShSlC0QCPZ
         2ciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275087; x=1797879887;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
        b=cpsCILho9XkMktFH5X3I2RRQ0hz654BEaJpMyNFVZTVjngBsNQVgGpKyt73+FBK02b
         Qzi3j3ToOKf9wWuuuIe39mTRdFy+WUi+nDLJx7Y7FcZ1cJy2BRsZ2Fx8OWWUd0KKOrUH
         T0PlmSNe6GtkQsg/uMrEUTVqj/CEQXglmLe8KxhlOcM/TzqIlHlduY7GpjUPe6YhA8QU
         4mSYM41bwcRWYU9vsL2byn2/LEOVlM4PSnn7NP72xRusqBsgNqz4X4t/GCb2lo2QHKUa
         jXvUU0j2WPVhsvcVMMe9l0yPfLBDgdXuA62H9yYzQ+mrP5KUuzMbMSEWggxvdDqprmbl
         8a3Q==
X-Forwarded-Encrypted: i=1; AL+hErEEWTHnQ9YAUPf9BH8hc3mfWLL6d2w9iwKTO/28iiucyDNi78WZ9WrAXfobie9VBTgEQcpECtEP6BedVNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q9XfSu4Pz/b/TeqMJK22P+IkJHF+Rk/T0QGDLveHJTGRK8a0S
	KKP/l/Bd4twD4D9XR6Mvdgbo1eA+OXc/PpE2FkdEilRA6MsDAmRGQ9EUKFH9Cnm3ZKUgO0S4eoP
	LIEK+3EB0NQhnhxqCt7tsIGcArLATVJBYRLb8hr6lZMSVperCcgkHA0GzOh3ZCsyRCw==
X-Gm-Gg: AZFdTZeXwgwUQ3rL8q09G8Wi4x14+SWFr3uLzd/xqsgFoYqkQS9iutfVMvE/rFRgrw9
	dlPZ+Y0+fzO4HJdlzNZzmvXZB+16w6aQwvj0GBRSqXSG8I36qAzhftOflVxYCC1p7w+hxfYLY6K
	6oYy0CulRsxweKmC++ZXdr4TOSNKNTQ8ubwme8vtmmDJiHtP9wEd/jxRutLKr/IW9A+E3HN73hV
	xYeLf01a0Zqs8pg//aHlbhG18V1dZXluBXSPWabduvXdAZsSwAhqgCwH4aAT4yX1o3pMeJlFRfy
	l29fpMURjkqUKWsmZ2fdmQ6zHL26n9QZBHXQO1k7N2Uhrj1m2lXaM6vAEGMxEQs3bPAkLUuaXPA
	IBzBQcm6JrY11ejLHjFv7HnXdtlzdA8pyXHssqfduP0ph911ISVzraQ6y2l+Ky//KoeJCfxsIIY
	MgTMA7WUV+BMPlkw/WOm99x7JX6ygq46ERvIE+8jwBVlwIf25UuoI85V07/5k4SNkpDMXa+KIbf
	4Nj4S6qew==
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520043eec.12.1797275086491;
        Mon, 14 Dec 2026 11:04:46 -0800 (PST)
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520008eec.12.1797275085742;
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm30280495eec.17.2026.12.14.11.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Message-ID: <691caaea93878178f90805465a34c10e5f0d9538.camel@redhat.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: =?UTF-8?Q?=C5=81ukasz?= Sobala <lsobala1@gmail.com>, Tobias Laas
	 <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Bart
 Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason
 Gunthorpe <jgg@ziepe.ca>,  Joerg Roedel <joro@8bytes.org>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel
 <cassel@kernel.org>,  Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Date: Mon, 14 Dec 2026 14:04:41 -0500
In-Reply-To: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	 <20261211230317.809355-1-lsobala1@gmail.com>
	 <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 19:20 +0100, =C5=81ukasz Sobala wrote:
> Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell
> when
> integrated graphics is enabled
>=20
> Hi Tobias, Baolu,
>=20
> (This refers to Baolu's suggestion:
> https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.in=
tel.com/
> )
>=20
> Since the early return is being reworked for v5, one more case could
> go into it. Some Haswell CPUs have integrated graphics but VT-d fused
> off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I
> can
> tell it would still log "Disabling IOMMU superpages". The same goes
> for intel_iommu=3Doff.
>=20
> iommu_detected is set before PCI enumeration, and only if there is a
> DMAR table and remapping is enabled, so this might do:
>=20
> if (!iommu_detected || !intel_iommu_superpage)
> return;
>=20
> This is from reading the code (with help from an AI assistant,
> Claude); I haven't tested it on such a machine yet (but I can).
> It is only cosmetic, so feel free to skip it.
>=20
> Best,
> =C5=81ukasz
>=20
> On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com>
> wrote:
> >=20
> > On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > > Since booting with intel_iommu=3Don,sp_off avoids the problem,
> > > disable
> > > superpages early during boot with a PCI class fixup when a
> > > Haswell
> > > integrated graphics device is present
> >=20
> > Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2
> > 8086:0a16,
> > Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6
> > plus
> > this patch, booted without sp_off. This is the AHCI case I reported
> > in
> > https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ih=
buFLbxAJBQ@mail.gmail.com/
> >=20
> > The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> > superpages"). There were no DMAR faults or ATA errors using the fio
> > reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> > write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes
> > on
> > this machine caused fault reason 0x0c on 00:1f.2, ATA link resets
> > and
> > ext4 corruption.
> >=20
> > Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
> >=20
> > Best,
> > =C5=81ukasz

Hi =C5=81ukasz, Tobias,

+1 to the iommu_detected check. On distributions that ship with VT-d
off by default (CONFIG_INTEL_IOMMU_DEFAULT_ON=3Dn, e.g. RHEL), the
message would otherwise be logged on every Haswell system with the
iGPU enabled even though the IOMMU is not in use, which could be
misleading when triaging unrelated issues. From detect_intel_iommu(),
iommu_detected is only set when dmar_required() is true, so the check
covers the default-off, intel_iommu=3Doff and fused-off cases.

Regards,
Laurence

