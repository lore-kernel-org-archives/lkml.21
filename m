Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435179;
	b=ce8nQjSzCoYcn5LLrT18E0uSJx4ga1wgqJ+TO/GZqzW77mgdqVxW1ArOqt2VFN0KOfC9
	 sRtYZdxbzTtmE/M9JO69VGCA0ofeDKnvRnv/nonseHG2/IxPDN3nUGNN6x8nn6Jo32UZD
	 oCNvPzf5OYZjS2tKPBifVazSqbXQcsbc3/VLjMhN4y7GrwmXedIRBfUxKWIFnlNY+O4LL
	 y5AIV+H/HgNA9e4Sygd4jnwvOKR9iplQInThR2fRTK56OIGrCdEBzt0qB/xXSYdVRZwUQ
	 50uFb7Kuv2IcWcJcmKcRsfGgtl7cvYm2GyDRqIKTzlDpdz9u0B7JWFruZ625spDi47A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435179;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=Xt+ejS38XU63vWKePNvSxP7bvohAmU+x7Xisfxp9WlY=;
	b=kdCFGfVKzTx2a6Ru9F3LTfJiBI/bFnolaI4PNKYcJhVjI/JkpNYS+hdChI9+h1kJMh5A
	 To4CP7y1hkXq44CpO3623UvA6jBKgFmzLrvbGjCnJFt38n8NULeg1h1QaV/RbCB3gfXee
	 4pp30XoOAQ8EvQ3M0fy4CvuZbiP8GEErlDxQL/C7hGTqbYjESJalakdo1GkBQIWtgiD21
	 EJczWHmkEt9W1hX2EynHKj+N7eeDwQ7dpM9A5HaJ9elzry4oqH1KlW8qaDNE/Hlu6jERC
	 9B8c+7iFRZNfJ3t3vZ/WKVm6rA4bgch4Q0Jtk9K97ztQCSNWTif3MyeoJWmUvd4B1Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PF+hHKJ4;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="ZcHz8/k5";
	arc=none smtp.remote-ip=125.209.209.76
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4707C606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4707C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PF+hHKJ4;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ZcHz8/k5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435176;
	bh=Xt+ejS38XU63vWKePNvSxP7bvohAmU+x7Xisfxp9WlY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PF+hHKJ4/3lizgOie/rbsC8WN2SxLIeJ9em9mN5lSwWqG4r22a75EDH7wZgvqgxBk
	 cENGyBZwZ+ml7Qe3f4TJjKsqW2dfmdf9kcWMZORyUD+Szt8kKogIRMCA9z6nH6cFQ3
	 Q49mPcYymY7Dk8iDHE1EmnciN+vtMIyv8NRvoXZt4OpDPce8E38F4CHqjl18jJSg4P
	 vW4eqE0fW8LhCLfCYGTylIAGHt9z+ZL0MHjEvyQrqMpjzVxDYJ79scb8sbEqxggxVp
	 yaLxLdCBMdxTPxTaA8b79TF9kh/aKzhhPslXTG27VctkDXj6Xe/fnUJstpYkJrMrJ5
	 GFuvvBSzwRnPw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id ra69BfQPQhqpjsZN1i03RA
  for <linux-kernel@vger.kernel.org>;
  Sat, 05 Dec 2026 01:46:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435176; bh=Xt+ejS38XU63vWKePNvSxP7bvohAmU+x7Xisfxp9WlY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ZcHz8/k53jYdSImVA+5FdaVj6Ic0yvcP45kdIm0LCWo96lVq0Gc54quyuDZH276B5
	 iXNgKn+xVnKGMLsMnO01rNJ+Ondd9oq/+O8pGL52HMYR9zBxsP4tizjZEtTVFhQILV
	 sRZmnTTEWKLcmSN8OX+d7BgSt46DAyem6IEWKZ01cFOXWyifUjOAExdA+UsuWFe26z
	 hkszKMxi9RE00aRatODaKTX1AKqDDvw9kf8JYZGoPLtVt+lEGvPG1x5QRQBOFpkW+k
	 XfjYlp98JkfD+WtUY8AtfST5akgeF6sLkoWJHfxMDBi0hNfiaanr+dKZKniKMZ8eZY
	 PGmJSvOYd6RrQ==
X-Session-ID: JBlgtzLiTmSFzwzcBrQU1w
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:46:16 +0900
X-Works-Smtp-Source: sdnmFAMlFqJZ+HmrFqbZ+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id JBlgtzLiTmSFzwzcBrQU1w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:46:16 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Yangtao Li <frank.li@vivo.com>, Ozgun Kultekin <ozgunkultekin@gmail.com>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] hfsplus: validate attribute key name length on every read path
In-Reply-To: <2f67d1c3f7fa60161366a4d52cdd6b3eca9a90d8.camel@dubeyko.com>
References: <179636379461.1106205.12507366887678809732@skku.edu>
 <2f67d1c3f7fa60161366a4d52cdd6b3eca9a90d8.camel@dubeyko.com>
Message-ID: <179643157800.1720719.12188333346797756271@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 03:15:59PM -0800, Viacheslav Dubeyko wrote:
> I think hfs_bnode_read_key() should return an error (-EIO) for an
> invalid key, and hfs_brec_insert() and hfs_brec_update_parent() should
> propagate it.

Agreed. The exact v1 reproducer was clean in three runs on the v2 KASAN
kernel. My node-split test used valid keys, however, so it did not exercise a
corrupt first record after a split. I will add that case before v3.

In v3 I will make hfs_bnode_read_key() return an error, derive the offset from
the record index, and propagate -EIO through insertion and parent updates. I
will also remove the duplicate attribute-tree check from the validation
helper.
