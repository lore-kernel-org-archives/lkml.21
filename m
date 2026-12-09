Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799407;
	b=2N0EgV4eSx3x/8iL1pVNH2zrk35jvoVJTWLscPF+6KZROrHOtSJXxCqZEZJrNweL/IkG
	 wrOw2NWH4KRxzuR/E6+q1AzMm+irYIIzEf1RzsLlJF1SqtNdSo4Kt3aesUsBTUf+2F+RM
	 /GNZa3vmmtZVyUhk2hxUSQJhJtuyPLvre4rVpxOM04dG1HbAecZm1Fb4ugYmTbFYmhNnG
	 zPDBj+DIAdXwOb4IZ/W3rf1qzDpo769e3JAK1hx3Jnt6fQvAwIbfIOOve29Efay1M63N+
	 oiVMUbaotUcmrlyv+S2GPGujMl5nFUZQnVQaWZ3VSgVTbe8Ap1v5RsCcEO+ymcSEg9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799407;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zDQvw3JQ7WBDeBjsby4drci0xjZ0cqdfK11GFZfzX8U=;
	b=LiM9OzayIE/Oj/lQ0xQf9InI1c+6+wT87nMkGqpJBIVZi2tKWFE1WXl6rDe6UazYpAYu
	 t1QQzlZTewF0cSCi3yJ63pzY42l40q069il25189InlOvUvKhm6yfUVBmzR7Uor2Ak5cr
	 Z6SgUf5PNkaVK04HBVpssyEcgk+PVmwZiXLCiq3o1VLCHQ0ey16NrhydDE1qdadUoeT0c
	 dHL6onplfS5d7LDB+L0JIC+0hq1bcgISyG1u+R0qBhq7ZLvjfbd0l4BuxyVXWG/O0xWkd
	 9vH96Uclze+7v5oENL2n9osjph1IBCNQngt3+u0VLqxFrb0YbalEPKpFELsgGQQRktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbcaDoeo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6715606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbcaDoeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A675B1F00A1E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799406;
	bh=zDQvw3JQ7WBDeBjsby4drci0xjZ0cqdfK11GFZfzX8U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bbcaDoeoLFbvr+QAuPh/+IZ8OVQJ9HLMxFx0ZnQUBZO4fEyiyEBQyy/QQTidtqHjd
	 U4CXRqCXgb7G597n/9+hxT/5/1avM/BIQiCFMRHsKXzJMOCcLTWo3VUoBIgIcotFGn
	 EK7G6WPjcUMvMJgXXcVDmujeC+ZnIejZ+dxCFhL5f0oA50JtjaWNShC27UCja9BZ0I
	 8rFMetKNLwMUTlhvTHldC20l/7YiMWk3Mk7To5KL6HhBY3RPTjxOyL/Nt9OBPGzLIh
	 XH1MlMWyhHLZ746RaISc/W4zFeP2r9W7KNvweLYFymab5Ba+8YWidgB47+ophzPadM
	 q9FjNMACNu/iA==
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso333759f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:56:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEAKke0zyUJKIRUwNiMyJzQFErc/NiuZE/NLg3vMnLMaERBl7KJvbc4KiXSrVgo0z2KHv6sN+TnkJPrN0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW/PoKVS2liRqUiIHvpM/4VcmrHY02yUA1uuhiLSqCuRxRPyHG
	5ACXyd8oMjB+K54gWoi/ahFXii4vzKJUWlRpYlhFCSrSkOGdw5Kv7/fq6NPas1M8Vu3l986B6oo
	4y1+fyOfNS+R4SPra5Zn8ojSAzend9/w=
X-Received: by 2002:a5d:45c3:0:b0:4df:5f43:cdec with SMTP id
 ffacd0b85a97d-4e04888ddf9mr2356934f8f.55.1796799405112; Tue, 08 Dec 2026
 22:56:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org> <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio> <20261207201827.GA3027345-robh@kernel.org>
In-Reply-To: <20261207201827.GA3027345-robh@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 9 Dec 2026 14:56:32 +0800
X-Gmail-Original-Message-ID: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
X-Gm-Features: Aa3M54oVoCUMlh1sIkr4BSgZ87LrJL8CvXsTWlsNd69NvoWq0j00-fhZqWOA2-c
Message-ID: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
To: Rob Herring <robh@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rob and Drew,

Thanks for the review, and sorry for not explaining the rationale in
the commit message.

The proposed csky,c900-aclint-sswi compatible is intended to reflect
the vendor attribution for the XuanTie IP. XuanTie is the RISC-V
processor brand of C-SKY Microsystems Co., Ltd. C-SKY and T-Head are
now separate companies, and the XuanTie brand and C9xx processor IP
are under C-SKY. The relevant company information is available on the
XuanTie website [1] [2].

JEDEC JEP106AB also lists C-SKY Microsystems Co., Ltd. for
manufacturer ID 0x5b7. This is the basis for using the csky prefix.
See JEDEC JEP106AB [3].

The motivation is therefore vendor attribution; the patch does not
describe a hardware change. By marking thead,c900-aclint-sswi as
deprecated, I intended to prefer the C-SKY name for new device trees
while retaining support for existing DTBs.

References:
[1] https://www.xrvm.com/product/xuantie/C930
[2] https://www.xrvm.com/declaration
[3] https://www.jedec.org/standards-documents/docs/jep-106ab

Best Regards
  GUO Ren

On Tue, Dec 8, 2026 at 4:18=E2=80=AFAM Rob Herring <robh@kernel.org> wrote:
>
> On Sun, Nov 29, 2026 at 10:25:29PM -0800, Drew Fustini wrote:
> > On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> >
> > The commit message does not say why the thead compatible is deprecated.
> > It seems a bit unusual to change the compatible that upstream dts is
> > already using.
>
> I am waiting for that answer. Generally changing compatibles is not
> acceptible.
>
> Rob
