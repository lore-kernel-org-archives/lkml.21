Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668272;
	b=s+2Cca+llDVN1etMR5pwjiBdP/XIK/ZVVLt435w5CXRri/w5GEqkpRQT5jO9vCQp29h4
	 h7gjBPI8vufADpO1VvgoWsfO1f54XxA2IEb9qh8c9/XovrKQMypB8JQxd8AQntLQ4pwJi
	 3YefU1F/PRhDdjuWU2+GhEjj4pjtjdV/se/MKKePB0LsZWSJK97T7JuIYAgwZwqNJ3HFN
	 Ht9dB0H7hLSQ/iMsaPcjqctZ+gVBgNmgkSacvWAkhL2RrCphGb5fOOgkfmyMBx/5iNV+e
	 pn9aX0c/aXi+p9KaCUQrweylOqWSCzJniBjEZSFGyS+BAJBrERVSGI8d7LghITjaTMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668272;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3bmiU++mfv8LgThfRXw9OPwlfud4K1j/19s5cp20h3M=;
	b=yP0ckVPbWWZZt9AwQf9WiiFz03AOgrsI7UCEPWklcaBu3J0fQt47OPvJdruHHWIxXowM
	 ktXGHZaXz0VYzjBd5TXyx/FEaVd+qkMNxWxqWCYL2SzYLSe6iQKMWJ7Tc/hgTEE4DHRAF
	 QWZitsikhpaZBt5edXbN48sZ867ZeI1nBcBs9hwsXkM3BROJu6lGA7qMxDjzAuBZQoTsE
	 GgfpSp/OVAyyv3wqje+w/gC+YvmX4NA8OT9QNvg71FDzsCRjKLmzVeyM3kzD1UqO4f78+
	 ZctiS7A4rE/K6kMaVc0gigVq/yPE+Xfw7Ls4ywv4O6SuhV71FBdFwVpPQVkmgN47E5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=bsYWO2Fe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TlxBaMto;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22490606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=bsYWO2Fe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TlxBaMto
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 76CAD1D002BF
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:31:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 13:31:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796668265;
	 x=1796754665; bh=3bmiU++mfv8LgThfRXw9OPwlfud4K1j/19s5cp20h3M=; b=
	bsYWO2Fe2YmjfZk2gJwf0Qr+y4T6jTs48txKAXu/RMTHbjKp7RzirJHlvYK9tyjJ
	pne3uNnQBU6KeGr05k0AClOtuWzn1BxjGOeuPwzysQRpajlCrJAdVIOHaNVyYDkr
	V6QwF1yXOVLYhbU3Ts9BGiexVafXA9SUFPe8EAsIWOJMpji6FxKpGvFiJ1LhWlSe
	FH/1X6ekGR4GrVozOTW2be8iVR/o5pRAZlGHjHHL0Da6dyZW3BgYb0b8oHa65Y1n
	9zAOmyQHqB+/2023zYdfvtckEHbhRW00+S10/Uxsb3C4ipqWxs9Yz6YioylgW9jr
	+42UF6Un/5NN5zMx9JCSYQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796668265; x=
	1796754665; bh=3bmiU++mfv8LgThfRXw9OPwlfud4K1j/19s5cp20h3M=; b=T
	lxBaMtoVJ3wmPG7DYgJqWnCBaB3uzkT5ymmsm+JTVweh4EEignqQ3HwTVa2hhxp6
	npCRcVo+AiIp3sgYBvNXuMz7sOVYZYOzB4gDoz8vWE1keJ/JQ0Dcoq0xXLUbpiaS
	dw7AFEnYfxcxCfV9FPTDgb2sQYUVf8oHqe95tV2MjSJ4xKDnEHqqDk4itNeKPsqg
	R+YWgiifej49fzG/C1I5N/meLIpbF57gmBzo5Eb9GDtQl9LdxQzX7IzTBgUhkPOK
	+J84Y7SuRtD5pB6v+a6xXKtDiDlW6DABNWBJx24GpN1WjeZhPvQijJ3wUXVCzu0N
	QZt88+L7PiwFzLX7pABxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796668265; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:U6gAK7gHBKYX+PHqUx1Dc4tNynUbaFAc7K05g9eVQpfXJqB
	po/5LPS8nH3JtbOpet7DJGCvpj92KsYqI67HSP+cYz7wNbCgwY2hRiWUKS68qytD
	Xkz3MamtPDdkJ1q1n9XszY3OnAVPNg8pKPvTST9fGqcoqFlcdY/3lBdCXtEm7SGI
	SPwOSrmTxQb0H1W90so9EELfs+0bKFUfhu0FY4p/fnAK23lDVGxAc8d4LtOfvMFA
	n7odnYmx98h1yVR7BLbD3PRJGB9/GrR6DeqTwnrj7019clDIC1bn1AL+Tl5CBeG/
	XwfMfipyw74allMszGdqqfj0J6tqC0oSOhtBeZA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/79zXVR9+9GtQ4DdocGVApJVjT5xMECryqxFba1i9Zs=:CVWeA/beAAubKKpO92yTczGND1UmYgBzT4z9kpqJHwg=;
X-ME-Sender: <xms:afsWa1z_Imp6BwUqmqpFU5UWArKDLM25qth9plFCgKQP4b_9yVx0lA>
    <xme:afsWaye5W-kOThBGnkuwkrqdjdQt9tPQVDnTO7Obo9hikQGDddE1L47b4EfBKQX1f
    KDpZHrrniCrsUdkYcRUm5VHiX7JuYElJkrqrvnHw4s1N3G0kAQH>
X-ME-Received: <xmr:afsWaz1YEj75zczVs1XbrdtMMdYS5bNcwmh_iNELqDtWKQujSuVMM2ucj6_AlQ>
X-ME-Proxy-Cause: dmFkZTGFFulGdRE2SyyoALiLw+jhAEqeGhc33KnbROu9p1VPL7VB8NpR/cqGQPKSoVYqYj
    QZ6hOFOJbiafLWkQGQvS4in3nIID8eedEs5i3sAzMGJws9Gx2mikwPRVnEn30oOEn4q0Np
    Muy9S7JzZoCRM/sbW6auY4nbgIsacG/nHxaweD20FC0w8/lVSuOoOvOMmkhOYUZAyPAhCF
    JzrZw1WfUj0uJ8VrPlLnRFZ89RYVSQPI9y0Xtnv/x6ongZapjtLNzOhZOLhzINaxKWdBiq
    V+7OkS/26PlbPWeUJrZQuLICyHauHq9alBb0R5T0/z7xMEG7wOD5JwHm6EyPO2nbp2uMm8
    M9uVPUlXcN51q0sHhz+PrHnOQnbJu9qFGKy4YBFgUObqhqRDuCUHq1YhnpGGKltu+NsZer
    bkcuPirtnRpTV0FpY4C6HsCHKITVtUrkKU5aGe9kBBi24SU80HvqXcZvV8tXJq/XbizNuO
    Msm7VFa2CeqxtFmN218DjyLLW++bPaQlys6ZAmwZzRqEUzBeYXCjHuyv5ImQuQnnHS3Yk/
    ws2Sjk0LYj2bRgB0vD7+2bbwadvjZAwPcUwDAvWxVoHPcQ6muQHSWvVQyuO7XzZiRYVq3J
    sirjtVoWSZBvgrSkOZysqSSaUlkNwAjoaIHl3KmX9x9SDTxv1Ni8GukPBdbg
X-ME-Proxy: <xmx:afsWaztnGz2bXev4VmfqjQHZreRTDLvVCMwklpH8zSDVcgFhXcoc-w>
    <xmx:afsWa3_bj16FbrmpFeNRr594mdmHBgyd5vSIcZDCiJESGEk5kr0WoQ>
    <xmx:afsWa_Q1msMnNeQmb7MGip5kF2fUwRi8tWUbyuw1EDGvU4SWMf1CCw>
    <xmx:afsWa1DNDPjhkM4w7nCb8D8hZoaHkVRsMsX5bUJBl9jTa8j2ZJLwxA>
    <xmx:afsWa-HSxlFCP2zJOUp3ijFT_MHWzFWkCtoGmbyIUscgLmYT9fhGUDZQ>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:31:03 -0500 (EST)
Date: Mon, 7 Dec 2026 11:31:01 -0700
From: Alex Williamson <alex@shazbot.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Omar Elghoul <oelghoul@linux.ibm.com>, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, hca@linux.ibm.com,
 gor@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
 schnelle@linux.ibm.com, mjrosato@linux.ibm.com, alifm@linux.ibm.com,
 farman@linux.ibm.com, gbayer@linux.ibm.com, pasic@linux.ibm.com,
 frankja@linux.ibm.com, imbrenda@linux.ibm.com, alex@shazbot.org
Subject: Re: [PATCH v13 0/5] vfio-pci/zdev: Improved zPCI Function
 Measurement Support
Message-ID: <20261207113101.5fea5af8@shazbot.org>
In-Reply-To: <46664fb9-aa14-4270-ae01-4433943f178d-agordeev@linux.ibm.com>
References: <20261111162758.9792-1-oelghoul@linux.ibm.com>
	<05ba9f68-58b7-4629-9a9b-cb87fcd7eb99-agordeev@linux.ibm.com>
	<b4b317e3-6e77-4729-8c11-2882e9898afd@linux.ibm.com>
	<74f1980f-5e0c-4e3c-bfc2-031844cfd6d7-agordeev@linux.ibm.com>
	<46664fb9-aa14-4270-ae01-4433943f178d-agordeev@linux.ibm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 09:53:55 +0100
Alexander Gordeev <agordeev@linux.ibm.com> wrote:

> On Fri, Dec 04, 2026 at 04:22:46PM +0100, Alexander Gordeev wrote:
> > On Fri, Dec 04, 2026 at 09:54:34AM -0500, Omar Elghoul wrote:  
> > > Polite ping, seems like this fell off the radar :) Thanks!  
> > 
> > The series is on the branch below and in -next starting from
> > next-20261119.  
> 
> Hi Alex,
> 
> Are we on track for getting this series upstream via s390 tree?

Yes, you're clear to merge it.  No conflicts currently in my branch and
I have your project branch should anything arise.  Thanks,

Alex
