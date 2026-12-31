Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729383;
	b=eHnMsHnpq6vAB3RPR3zpNfihY4RKSe9DlpPpffL77TWq6HOsomWMJUg0M6pI23BnbY1a
	 gK/vCd7PirZ8ForBkne0udBGolyOaXmDAU7ftZe/Wj3IcEw/I6yg4W15fxWUm9O+gWa1O
	 xzPHSzF87klRFdosX5hjz9rByzGh8BECe65lHu/YMx4t/SMzdPltaEqLTApqZEC2l4pqp
	 PlaGOD79yY2iKOLV2Epx3191yCPnByz7m+Tf3imU3fYeGvYSBhOeF8rzteWfX1Zubnw+6
	 TZu2t7EVxHzcIa6Y6VdD/hTPYym22NHoqPQljdb+kFJVumyShL0Bx0+1aZvru4mFU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729383;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
	b=3aH3/pmtUe/cE24E54fWsUqSBupLp6j26v6FK8BkuGCbVE/s4vElEBaWm9u03eaE4h2B
	 MioFwKYUliLM1YNWWkYw5X1Lc2zm0glD3OxCCco99WV3KVXpSH28N7tHSKmgQJwzZjcQY
	 3HA9smCrK5CpKVt8BGkVS7bAeJc1uw3CtCJWFA2+3qV40I62A10SEFZTJELIUhHObT9m0
	 Jnt8URjEqERJLD5oRNSnspZzWNcO5k4pYixpKzORe5U1AvKN9sIeka5WywY81GYggBqaL
	 H2mxb2SXoTvHNSUH0fZALaheJ730PUcKqgZm4zQsWmqGOimrRte3U6vfte2TAY5tROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eavvkWvT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bwWLzuyd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7BA606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eavvkWvT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bwWLzuyd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798729381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
	b=eavvkWvT7DBOUjaEl86U716n1hNicf+9zOCu6xEm78pgGuQKV5q5Y8jth80STeJOZpj5AE
	7eKzXwLBlgLl67DukJ//HTmqY2YtWXM0o7rKUhmGvc5sBLuGR0S5gTJdys/Fe8rSuBNpnl
	HOsn5hWHoFfFW9mmbeTfoa1oJZAA2UE=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-491-nnanFr1ROL2whMHX5CQnUw-1; Thu, 31 Dec 2026 15:02:59 +0000
X-MC-Unique: nnanFr1ROL2whMHX5CQnUw-1
X-Mimecast-MFC-AGG-ID: nnanFr1ROL2whMHX5CQnUw_1798729379
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso1602510185a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798729379; x=1799334179; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
        b=bwWLzuydOVLWMMGRYuB5/z0+oaCBkjSfzLZubRqM/vlIeHCEBtxBpWiv1IFMxmauND
         TSg434aF69MTZOMP0vLrncIkSMoC5bLOZ45CTm/CA4RrkRUlRXumZHo+bBPJAKKHF/5L
         ehZWk5ZuoTetQutxgERTY87R8Xl73RLYXUZiGFcX3ERTTwOIsOKXGCDd+MknepjVaLEm
         EV3igCbBMBMkdbKalXH1GK62dmqaNdmF9BDTo/G/GRmsI/j/DV2pRiS/UcbSmgolICDb
         zLf0DUOnXlv4MFE3NESWm2lKx+Cp3pMTP92pikUcHKWN9REO9Y62Yc78fQkNv7SxBQF0
         MOHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729379; x=1799334179;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
        b=NE8t+EhNjDf+P1MRmI3aJdrmawqAMM3pwqfZD0uFVrqwk+s9Tb2T0UksBnMAMhI6Rd
         Ph8FrKw4CS3pFP32JiYMtkB/S6yf33NGQu4P7TB3JtBK4g2S1zJd/gSbdwpjJTzFjcUt
         PnRk9HoL0kkyF+0x96ZYxds9s2CE2sIWkt+BS9LiCvU1JI/TpBYpkoxSrNKICoDK1MTJ
         3hD6BE5Ykhbeun/qJEoOqOyIuY88nsa4QmkH2n4QdixsjtcI0u7HS+GJ15wyWmGndF9F
         F2RWPKzwsdeBjAyWv6evwtq0ySL48FLR6+8fDaMWuzmMCNRD53gL3PnW2+HCpXs+fyBB
         mdmw==
X-Forwarded-Encrypted: i=1; AL+hErFpXkXzjxWuDcAPmliyTdodVsU5AbGJ86OTWCNcFXQlMhW3YerJJIAfytQ1Zi8aE8v0olHLZYzTIKlaiEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmSH2b+kxMtAVSkM4C+kSzHU4pPfyBMimz8POV6w+ZDk+PKhVs
	GLirpBJM/8O17n/YYiUBqjS07da/5eKR/BFxDYRWoMwfgiDtg37enqVANx8U5jkH9erBAftzmfp
	OFZCe4CixTjhSsLjowAbVp+eTi6X56B007mSjjXHzWLgE8iTC45QqMz9EMUSmUBqKdg==
X-Gm-Gg: AZFdTZdvkb4OynzfPXulnPwnzEFeFP9VRSt8hzDgolAc9uuRlftDRlr7TgZVAuhdYEQ
	G45t8H9ck6xcmk0kgFEDhjY85w+09ZH1UHFrWMYAK/X4WAW5xAYTYmY8D4BbJhvuUoiKX8WwgBY
	r6Br707myonbAdPhf6MiTVQXbyhymajnzPdho/plLD53Tbil47hPRhjgaVtAE25GG8TY08fwcHf
	eTwDY+mPPUPbzeO2F5f3i3XDx63nCyIiTA/Nglrs4mooxRfQWzpPyOfXMSKQv6FftFY1Q+i4F7z
	nCHPDPCyLqu4z9IPVt4oN/Scpbk34yklu9fRBcRHHBdPov+f/qlAb0lcro/YNvo1itAV8nfj6+J
	WMSJvxAthbVWWxje3KyZxyxPxtXUgYjlYq8u4jblOlPuIdPaEvP3R6CMpnjK+pAKjh9W1tBL6bk
	21EbkyZkEUSfSuXLgvlnAWkeX+vK6acTUWgDYVmO0srPYAIbjseNyF4Wl01BxbUD8xU+EJnHaGf
	ACQdi1Qfctkx8caVRn7RUhGhDSIVU9POoN3c79oku6zLVBCBMCnQhYm72c=
X-Received: by 2002:a05:620a:1988:b0:96d:5a08:ae58 with SMTP id af79cd13be357-96d5a08afcbmr538260485a.4.1798729378573;
        Thu, 31 Dec 2026 07:02:58 -0800 (PST)
X-Received: by 2002:a05:620a:1988:b0:96d:5a08:ae58 with SMTP id af79cd13be357-96d5a08afcbmr538253185a.4.1798729378021;
        Thu, 31 Dec 2026 07:02:58 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm2825865085a.13.2026.12.31.07.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:02:56 -0800 (PST)
Message-ID: <f11c6c863a15207a80efd60a5685ec46ea4aafbe.camel@redhat.com>
Subject: Re: [PATCH v3] scsi: st: validate EOM sense residual against
 transfer blocks
From: Laurence Oberman <loberman@redhat.com>
To: Junlin Li <junlin_0118@163.com>, jmeneghi@redhat.com, 
	James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Thu, 31 Dec 2026 10:02:55 -0500
In-Reply-To: <20261231093134.2932018-1-junlin_0118@163.com>
References: <20261231093134.2932018-1-junlin_0118@163.com>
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

On Thu, 2026-12-31 at 17:31 +0800, Junlin Li wrote:
> In st_write(), when WRITE(6) returns SENSE_EOM with remainder_valid
> set, cmdstatp->uremainder64 is cast to int and multiplied by
> STp->block_size without checking it against blks.
>=20
> In variable-block mode (STp->block_size =3D=3D 0), blks =3D=3D transfer =
=3D=3D
> do_count. A buggy or malicious target returning uremainder64 > blks
> makes undone exceed do_count and enter the fixed-block EOT retry
> branch. That branch passes negative (transfer - undone) to
> move_buffer_data() (OOB memmove()) and divides by STp->block_size =3D=3D
> 0.
> In fixed-block mode, large residuals can overflow int or byte counts.
>=20
> Check uremainder64 > blks inside the SENSE_EOM block and route
> out-of-range residuals straight to the ST_EOM_ERROR / -EIO lost-data
> path. Also restore count with count +=3D do_count instead of
> subtracting
> do_count a second time in the ST_EOM_ERROR branch, matching the non-
> EOM
> error path. Subtracting twice underflows size_t count on single-chunk
> writes and overwrites -EIO with positive (total - count) on multi-
> chunk
> writes.
>=20
> Found by LLM-assisted static analysis.
> Compile-tested with W=3D1 on x86_64; not tested on real tape hardware.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
> v2 -> v3:
> - Restore count with count +=3D do_count instead of subtracting
> do_count
> =C2=A0 a second time in the ST_EOM_ERROR branch, matching the non-EOM
> error
> =C2=A0 path (reported by Sashiko AI review).
>=20
> v1 -> v2:
> - Move the uremainder64 > blks check inside the SENSE_EOM block and
> route
> =C2=A0 out-of-range residuals to the ST_EOM_ERROR / -EIO path instead of
> =C2=A0 skipping SENSE_EOM handling (reported by Sashiko AI review).
>=20
> v2:
> https://lore.kernel.org/r/20261231091004.2926086-1-junlin_0118@163.com
> v1:
> https://lore.kernel.org/r/20261230140348.2653192-1-junlin_0118@163.com
> =C2=A0drivers/scsi/st.c | 13 ++++++++-----
> =C2=A01 file changed, 8 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
> index e9d41e3cc2dd..441230b1c2ef 100644
> --- a/drivers/scsi/st.c
> +++ b/drivers/scsi/st.c
> @@ -1827,16 +1827,19 @@ st_write(struct file *filp, const char __user
> *buf, size_t count, loff_t * ppos)
> =C2=A0			DEBC_printk(STp, "Error on write:\n");
> =C2=A0			if (cmdstatp->have_sense && (cmdstatp->flags
> & SENSE_EOM)) {
> =C2=A0				scode =3D cmdstatp-
> >sense_hdr.sense_key;
> -				if (cmdstatp->remainder_valid)
> +				if (cmdstatp->remainder_valid &&
> +				=C2=A0=C2=A0=C2=A0 cmdstatp->uremainder64 > blks)
> +					undone =3D -1;
> +				else if (cmdstatp->remainder_valid)
> =C2=A0					undone =3D (int)cmdstatp-
> >uremainder64;
> =C2=A0				else if (STp->block_size =3D=3D 0 &&
> =C2=A0					 scode =3D=3D VOLUME_OVERFLOW)
> =C2=A0					undone =3D transfer;
> =C2=A0				else
> =C2=A0					undone =3D 0;
> -				if (STp->block_size !=3D 0)
> +				if (undone >=3D 0 && STp->block_size
> !=3D 0)
> =C2=A0					undone *=3D STp->block_size;
> -				if (undone <=3D do_count) {
> +				if (undone >=3D 0 && undone <=3D
> do_count) {
> =C2=A0					/* Only data from this write
> is not written */
> =C2=A0					count +=3D undone;
> =C2=A0					b_point -=3D undone;
> @@ -1857,7 +1860,7 @@ st_write(struct file *filp, const char __user
> *buf, size_t count, loff_t * ppos)
> =C2=A0				} else {
> =C2=A0					/* EOT within data buffered
> earlier (possible only
> =C2=A0					=C2=A0=C2=A0 in fixed block mode
> without direct i/o) */
> -					if (!retry_eot && !cmdstatp-
> >deferred &&
> +					if (undone >=3D 0 &&
> !retry_eot && !cmdstatp->deferred &&
> =C2=A0					=C2=A0=C2=A0=C2=A0 (scode =3D=3D NO_SENSE ||
> scode =3D=3D RECOVERED_ERROR)) {
> =C2=A0						move_buffer_data(STp
> ->buffer, transfer - undone);
> =C2=A0						retry_eot =3D 1;
> @@ -1875,7 +1878,7 @@ st_write(struct file *filp, const char __user
> *buf, size_t count, loff_t * ppos)
> =C2=A0					else {
> =C2=A0						/* Either error
> within data buffered by driver or
> =C2=A0						=C2=A0=C2=A0 failed retry */
> -						count -=3D do_count;
> +						count +=3D do_count;
> =C2=A0						blks =3D do_count =3D 0;
> =C2=A0						STps->eof =3D
> ST_EOM_ERROR;
> =C2=A0						STps->drv_block =3D (-
> 1); /* Too cautious? */
>=20
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3


Hi Junlin,

Thanks for the patch. Unlike the earlier EOM cleanup, this fixes a real
problem.

Initial testing of v3 looks good. Using scsi_debug on 7.4 in fixed
block mode, with a volume overflow inside previously buffered data, I
can reproduce the count problem. Without the patch, a 48K write returns
16384 although none of that write reached the tape. With v3 it returns
-EIO as it should.

The check of the residual against blks looks correct from review, but I
have not exercised it in testing.

I want to finish regression testing on a real LTO-5 drive, including
writing to the real end of tape, before I Ack this. No need for a new
version in the meantime.

I had AI assistance (Claude) with the review and the test script.

Regards,
Laurence
