Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006057;
	b=CUvvQx12Iy0ct6e0bH7mP7DZTetmZFIJ1/nHWgufyZig4clmhXCbaz94yymVOOFKxjkm
	 0gJe5KTTqOC4Xi2U53cXx2ocPlVq1r+0SU+zPQUU0wIFKZCLYX4WTSYEe/I/9bTduUMYK
	 Y65KL3hA/VNJJkDFv+bjPS6BGdwOAsBFs9GR7mxPYv7dvfq4/lCBPOThR74hKAk0fMSD/
	 Cl3lbcihUaPcwJBtXU1LQX+23NC4zjUpH+MI0ZLv4TSrka3QjXAGKrEkDjkjUKbRGot5O
	 y1rGDrLCJgD31T8ZL2vBcgSLTrabXOZtvCtw89/QEcb0YMZfrkdr4nSBoBo/7GYrfVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:X-Amp-Original-Verdict:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AQg91k6MOiQxPYR1oUxiFsJFP9n7sZi7tkorvrHJm8I=;
	b=dQWZilRUE4JenWZ7lCAKsikU+mg1d4FdyF+DJcTgVkfrKubmJuU9Hjzrl/7vLTmYNn0j
	 qjMSYYIRYd8+V2xc3OEpUOL95PVJtOiiE0e8BfvOxrhc6fTTMIpdeWwsn9VYZg8OZyTY6
	 EDTxWc7IvmxmEsxiLz6bX0axoxC4hOEUQV3aL9lWdl0JFDRuaxiSsqGhM9+yOJZoB7cEY
	 3QCVgIuDjHKBInlsHQVSj2al/UNCzjouqdSiq1kqjx3KZbgYzwV9vqFChqgkGcVw/M0yT
	 BcNB8QkY6Xn0SyKfvsbDoavAdKBvhSqWj2xy75XIq2qN2vxwiZztqIJpX2C5QGlfeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=U0K7SR4q;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFF8606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=U0K7SR4q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797006066; x=1828542066;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AQg91k6MOiQxPYR1oUxiFsJFP9n7sZi7tkorvrHJm8I=;
  b=U0K7SR4qeNxTzTZvRVQUdTfCNGTDbAJpI1OepWi0hF3t0pTU377YVwuz
   p3vuNxMXxMsrMKvumjw1Kya+FOZvhAAfl/xxYPFiQn5EkzmPU0xmjYLjk
   frC7YXGPKGkO98tPPHQmTlCPLT31+g3Lps+yOrr3jV0yp07/9p7iMKBUL
   SShFB1PtjQiXV0XJW/txUnZ8TfFZE4m7gnkT2XHfVbchIJ5QHRNHAsQFi
   ME1KSC/8MT7FNv/XBDSfjOqOIQtbI+/Iir0VvlgsmNiKaTdUhFyc3blnH
   SkrT93Cl65Ri2ngFUAn0eHPPRHTfT8phNlDwjl/+s1IJjr3vjJw3wtYiS
   Q==;
X-CSE-ConnectionGUID: NaWAaAbiQQWcKO7nsXNHiA==
X-CSE-MsgGUID: 6/kci0bERTqetyY+8ksciQ==
X-IronPort-AV: E=Sophos;i="6.29,93,1794898800"; 
   d="asc'?scan'208";a="78771234"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 09:21:05 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 11 Dec 2026 09:20:55 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex04.mchp-main.com (10.10.85.152)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 09:20:54 -0700
Date: Fri, 11 Dec 2026 16:20:45 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Paul Walmsley <pjw@kernel.org>
CC: Pengpeng Hou <pengpeng@iscas.ac.cn>, Conor Dooley <conor@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Samuel
 Holland <samuel.holland@sifive.com>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] cache: sifive_ccache: create debugfs after driver
 registration
Message-ID: <20261211-uptake-drearily-8b8a51b368e0@wendy>
References: <20261203034051.61193-1-pengpeng@iscas.ac.cn>
 <a7bf96f9-5314-e73f-df0f-290a8e5badc8@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="tOBkF11ODO0IO7q2"
Content-Disposition: inline
In-Reply-To: <a7bf96f9-5314-e73f-df0f-290a8e5badc8@kernel.org>

--tOBkF11ODO0IO7q2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 05:56:47PM -0700, Paul Walmsley wrote:
> On Thu, 3 Dec 2026, Pengpeng Hou wrote:
>=20
> > sifive_ccache_init() creates the debugfs injection file before
> > registering the driver. If registration fails, the error path unmaps the
> > controller but leaves the file behind. Create the file only after
> > registration succeeds. This avoids adding a conditional remove path;
> > the existing guard on setup is unchanged.
> >=20
> > Fixes: c90847bcbfb6 ("cache: sifive_ccache: Partially convert to a plat=
form driver")
> > Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
>=20
> Thanks, queued for v7.5.

Cool, suits me. I realised after I sent my PR to Arnd that I had missed
this.

Thanks,
Conor.

--tOBkF11ODO0IO7q2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxwi3QAKCRB4tDGHoIJi
0ojlAP90HYVKl8dOsSGS6vYI4ICVoSVoHZq9EOdhjZ+6+flFQwEAgn/DD/h/iRNQ
p8hSwwXb9RwiKnFSyl5muXM+L2qVIAk=
=Pl3h
-----END PGP SIGNATURE-----

--tOBkF11ODO0IO7q2--
