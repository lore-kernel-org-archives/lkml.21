Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.60.221
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796727633;
	b=1MEIcJsx49502rEwCg5xJmrS7XxPEEN3gpGTtbYxSMoK+lOEyUsJVo8YjIAf1o5Lpg3p
	 1TR45w4sAYXgZom3QoofzqGGCObfRzqt2/WEGhr1p3p/yCFhf8UkHpUqWCeSMbBN69P4g
	 2Jxm2XdCU+ykq+DGjScYyftix37OCN6BL5FqaS2Bhp56kNoKfkU0W17SuK9owsy4Lw6XS
	 T3qozdujDdVeGGcD9BNepn4Gqou9IL+5/Xc8DxdMbwgUxSo7JHJHKmerNQP/bTF0ILfGR
	 gpNUMz3UPcBbO7tezCH3xlZWauovxRtlnITFqn/G+qr+CeZFIHIFdhnUqyE1vmtwsRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727633;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
	b=5l5tt/EvaMOIz4SA58sokvsAFfjK0wwwrmpPi5WcaFb/JnKjMVNC75DZ5QWBT/3OYuze
	 vENNmpfUSiDSobUWJXJ1FlbIhdYTQnjYJ381o5R7xMLZ8fNt2ARG+uB/fegOPyKACR6Xq
	 FYo+aEKAd++pfddXWsoLOv4BA8NsRJLHeFV5OxZon6f8S036P36qaWgrzXgpFArvbrjcg
	 QLqfofHp8tMo2AbXmE+yz84Thmj7Kt8OGkT1aCDNMMGEZyEMTldrGempMjcDjcKcAH7Pk
	 uxB7h+tFQ+2sGeGWuYFX/13/gtgMpbhmZOegb43JhJj5mT5I4VmXu0ge3tl/d9tWwoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lycorp.co.jp;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=DSlNirfW;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=EqpfECff;
	arc=fail smtp.remote-ip=116.50.60.221
Received: from cluster-r.mailcontrol.com (unknown [116.50.60.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9D9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=DSlNirfW;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=EqpfECff
Received: (from mailcontrol@localhost)
	by rly01r.srv.mailcontrol.com (MailControl) with ESMTP id 6B8B0NeC4005009
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 11:00:23 GMT
Received: from rly01r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8B0FSv4004154
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 11:00:22 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly01r.srv.mailcontrol.com (MailControl) id 6B8B0Fm44004151
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 11:00:15 GMT
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by [10.82.0.111] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8B0DFN4004004
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 11:00:15 +0000 (UTC)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso40655205ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:00:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727613; cv=none;
        d=google.com; s=arc-20260327;
        b=SSO2iAcLfSPkIYqmxQDCOAIxt6muqN+tJM9UpzhJVdzlSkEwSKLjtTsUT7DWMQRspv
         Bn3mjH2YHhc49q+kEe1hMWDIV4cg48Pk6vNrebYyjYB/COMUYclgW66TCj9xeOvoHXIT
         Pv+XZBA85CWgVsPybjEFtcL8VfEdcl9ulsiraANp1/co0+BUYuj8mluoMypcMNjrmSWb
         aekPouix2vzlKZqp0exQwTUTm/7J5uLus0iKrnCp52H/YEzbdtaqSTC3WwYTVingO6SH
         9J0oc86cxRsEByt32xPMR9+abk2O3bcIozB1wQb7f1S5zoifN6RAFkbPW/YaLPdodqzp
         +tnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        fh=jPhNZ80ULXUtqP8qxPRRDtyXywuy+uMutiI14rmptVA=;
        b=Zdvy8gkn3MJpafjahOqws/CTSCZW6hZjY+xMP+7CFA/BJRhSeRrLrEgZeb3ChPHlcG
         2VnB7xZxBn1LkeL9xHe7Fk7VLlLxXTKTkmA0QMxWRrUCb83MPqCc0VY7AUnd2jpsLInD
         kR/TksH1jG0s0y+n5ej8hXMZ8WaLjdQgI2fOZZDv3a2MAmCv3y3GfPQp4EUQpfo0x44x
         6RU/kpBVcALmn7RyyV3ZM0kn9sfTNffvvGIK4HT8yX0kj8Q/CHgq5QmKlw7TrSDSVaDP
         cxvQnj3Pu3e92OaFxAEAPj+Cls0jJxKYdmp2UOb6bibwlObccZTM4flzUMq36CmEgPLM
         WM9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796727613; x=1797332413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        b=DSlNirfWLD+lq8kjEh9uZd6FV2pOd3MVkkbvFqU/27urUpYCiegaNYwuKS/97DiKnE
         xtc6wCUe98D+UC0xQnFdGnZbRlvvoDz/EMPK/G4X0/WpCi5feAnKeiUCfOaoA256VFfH
         qSFb+blbMwMu191kUkGqtlYcKt5HLbBPzf7joYEnlRAou4SH7VnufYnCRqOuGjix/vXe
         vE4eJ5NXbXy9de8z7vgU9Vow2B86nlCCpE/cIcLO1nN3h+ZoMhTSRoqJGADx6Jf7Xgqz
         3Srlfkwst2tse+26C0MW9Rn3Bxl3tMIKTw/FcjiLitUN+4nAtKQkN3K9Eah4gOLhYXEU
         S64g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727613; x=1797332413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        b=XIF+Wa+HxsH2oi3u6y6lhBGDzALrmERBX9AZleMX38y8MIm2Uz4PblmjRzFmStzwDZ
         JoxPLFTNj0OHyBcKHPwONXkKr9lZmNykwOQEZkjWLYi59BSlPPV2xb6p6Qd4Tl8wof+u
         8e6Q6rawU9xzKn7vVKzz7Y8JBYqxByGMPY8gQmotfnaPE3ShkeUb1fHlyQYOr/Xa299g
         OcV5HWD6XBwTPlqOJ6/ZG+rBr75/TIe9rc0sdZ/SzttuH9HEMBxiDeP0zlXlh6TcX3p3
         Da6TSeLJu/WQV54vIkCLVqu311Dn5GCAz34Psp3JBP0pEyVjOp0wzIP8ueNplLDPABIW
         z6jQ==
X-Forwarded-Encrypted: i=1; AL+hErEYnKtpU2Rw9qmFybz+p13q5eZSfZrD07sktt2TfNZrGXinwNQQ5crm6XvvS/Om3IKI8YAjkgK9ksExs7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGp4n+IHbwkWalOyOZjUYuzzWpNoaQZ2DIGsDMUubSj0OmlvLN
	VX0ZPOZc1lT/IQIRDh92GNlRfYjEpzlh89C8QYvEhz7D/WXw8gdhNPjmBL9ofr+m9HAdjLXgsK+
	ahy61KTgmqqxB4cR9TBWqQacDdDHAUTxnPXC23xVrGO2WABHEpe4dLzVzU+l3Ft0jQ8gszA3DJe
	SCSPkDSho4M47Xb5focMI8GMN1l/2I715MjX6PbZWRXUMjx/VEAj9aDdLJlQwhzQfb410=
X-Gm-Gg: AZFdTZdQuKdg7bBVNBBRAEa+24LvzMWuW/+0ozZpQ1K1gLFGcoYjnbJmnSxDcLDeeI9
	ocZeCaxqZGaIwnf1ruMHac63tTR9FiKN9GZ7Uk4tgJ4LIRI0LS22Rg2oK2n1two+G3cLsToDTo5
	bIOtG1O/c8wIapMgaB0atwVpP5Pl9XSqAvGdqui1aFNikbOUsYjbbbGpXlj8s=
X-Received: by 2002:a17:903:4586:b0:2e8:422e:19c5 with SMTP id d9443c01a7336-2f1ba173430mr126349985ad.55.1796727613286;
        Tue, 08 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:903:4586:b0:2e8:422e:19c5 with SMTP id
 d9443c01a7336-2f1ba173430mr126348705ad.55.1796727611656; Tue, 08 Dec 2026
 03:00:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
 <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de>
 <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com> <20261208102506.GA3525@lst.de>
In-Reply-To: <20261208102506.GA3525@lst.de>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Tue, 8 Dec 2026 19:59:59 +0900
X-Gm-Features: Aa3M54o6HO1Ina_a1ZYCYFtKZap6nBvNPqeLAVnhDMgrFEjQtWQXOXOSJb8vOZs
Message-ID: <CAHAfc0fPBTTb=ysRQn77CKWh2u84QtMz=h2rMJQ4KotQCj=hEQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
        mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjcyNzYyMjpGUEtleTEucHJpdjp32rwLBuj5+9znPFV3QCqJGrohHqVjxjeFQIO7EeHBM3InrZN+ZCnmDclDNMBaa2waKqQFFBiCbJO4YlW30s6o6pvHPa5yXYNsNfse9RcT3c26kbYHBSSlYhSAlcycMqNliy6onk0qZHN0i5JgdKKm3hQdGZRmxe3d6gX27J8Mdbw7qjLp+gZHPoHEsG5DTPBzPMY9O2dufFaGIBmo5OjtYrUO73Iv+1OQPSk4Q4vkrfFVv0BtZXRFlGyNqX8DlDSiTjsS1INUHSMpaAl4UJsgGK8D0+mofPwcXgd9rZlonzntQ6Tj+q6J8fHp5rEEl4jLY0K/HSQ3VKND9WXeDGvw
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.199
X-Mailcontrol-Refers-To: 6B8B0FSv4004154
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=; b=EqpfECffEgx2NP2mYdJdcMEyPJXkEPhxqaEXFHMmfWOBV/owcse/AuJQVuRZu29MSeRO0FsN+y5VudV2yvZFBmd5vVM4kqYdQKhF/tsaUg2Mm9PM6rLA98ncfDGOmnZqHwW/PebGlGRv53M/7j1xN3eYqrpGqVKJ92WlB8PD3OEYcU/SO9S5RJT5y3d6WwTmmTVLk1d4BAcn1lKGUBMqA7nSaIKp5jRK9yJOpfuO5vcGfnWhzVZVTMLCt0zOlKGS4NRSiMhWM1Al8SdMo1IrLCZyQ8eFnO7/SglJE4in5FZAJJf0d76b2bGouxqVsYDuDCpmcW00J4tQd6jmcTAEMw==

2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 19:25 Christoph Hellwig <hch@=
lst.de>:
>
> On Tue, Dec 08, 2026 at 07:09:42PM +0900, Kenta Akagi wrote:
> > 2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 18:16 Christoph Hellwig <=
hch@lst.de>:
> > ...
> > > Can we please calculate the NVMET_TCP_MAX_MDTS based off
> > > NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> > > the same value based on your commit message?
> > >
> >
> > Got it, so you mean something like this:
> > +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> > +{
> > + int page_shift =3D NVME_CAP_MPSMIN(ctrl->cap) + 12;
> > + return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
> > +}
> >
> > Or would something like this be preferable?
> > +#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
> > 12)  /* 4 MiB with CAP.MPSMIN =3D=3D 0 */
>
> Yes.

Thanks, understood that the latter is preferred. I'll update 1/2 and
this one and send v3.

>
> > I'll also add a comment.
>
> Thanks!
