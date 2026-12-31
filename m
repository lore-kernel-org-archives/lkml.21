Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798691823;
	b=RijcMVP7FWgZldFJS7GgJq0d9wlqg3Amw0ZdmAA78vKTvZhvGROVdOWLxe2fos0iHKVk
	 JRfQo6lYUJU20xgXSlVH698Ci3MOErjkVyYGZHbDnUt3718Lhxa+2KxyBEVXQzigZYy5M
	 0HYOxYIi1hagjtY81is23WkOAtyNZJNSJ8PVBifjntfxqy0QHgmoxb/nNmjKitk99HGrT
	 APBTHQitkJ9GEChfXM30Dv71FxtT1UIHXZrsdURLBzq3X3toFelsSKIDx6JF5G4Qn3xHu
	 FU8KEQHYTlKgPtieyy9d07omlnDqxJrB43eiSYPNHEL7pm1cyKTLldwDQCFu4RRMzrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691823;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:
	 Content-Transfer-Encoding;
	bh=QUB7IK9YwlIYvTQ5zxyCtr4zUW92pE1w2gFqvE9TJAQ=;
	b=Ilnsf8x43dpUdyqwPMy2IvElf199/GFKoEM6JrRHslr8vYgE/UsvyYmOIsFugh9t8o8m
	 Ag1iZd1FW+24XBFechiOF1f9RnKhWrIGQjyFeidvY+4MR4VCavMp27cl+tk9+Svn87sJ9
	 2HB7cWSFxLgWGpLvF7E8ePHh1d5aI1KQRmCrHQ941UPbLAqjUM6K2onQd8O0ZITyUMmzE
	 XfW3D1ZMc+dJmuo5n5Ivc1dfbSyTmvnBTuwtWxQmS+6L/KZPIQhWTwBAxqL1ft5reYSTC
	 wSfQqWNtMpWgBbcITh/IvqHH04o2iXnzQuvffoR4yFMT4vvcwf7gfWKHnoqN95XdfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=fail reason="signature verification failed" header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=SFGOf+Dn;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82DD606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=SFGOf+Dn
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 76D4740E0239;
	Thu, 31 Dec 2026 04:37:00 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=fail (4096-bit key)
	reason="fail (body has been altered)" header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id JcbtBLzY1C11; Thu, 31 Dec 2026 04:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798691817; bh=85TEgi+lr+/RQMp7BtYrtQHzuEaFxxxntH3Mw0ARVy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SFGOf+DnQiIql0WE+AHhQnodi+PQjKxTBpaQysu9UOYQ4bdK0q+syBkfRLypHJes/
	 tqGbrdWpxiu4lHJqXVaylB4SLgt5kiL5RcCpADn/Uv6YmsFDr/Q7SpCZUB07MCbDNW
	 /wLFxIQGjkLzJcYvbx/lqU5eMZhlYolMnkEjCpKuItFgj84LBL3zmlCVPbWPERcwAr
	 TpbAvrfS+adjYO+rL9s7fhkTCzjkK20gWYxKlDobMtwL9Awe4VJlwC1PFIIPm3h4FZ
	 cRvDbh6kHrvMCQetmbtx0RaqrLhQ/cyVHK7r31cfGKiCNu7rY7IbvCbKzaYq5V51E1
	 aSE0R7XEWj/qd4xfX4qbCU7or+lGESoeJAW4/WN61elIY94WrDCAZoEE2lSwDG4qb8
	 eKLNsDXE454DPOqzHeKiTrarZChVEmC9TyshZJdROXjKCXeTagKK4IE+gZQItDXz9B
	 dSwhRNg1pJLAxPEBUjNaFZWCU2NiMNviTvbfPOZxB+oOR33VJdfZWbG5rliS4Hous6
	 E7BilG79gz21thmYTJCk2z1VnaO2Fa8BT+bJoYAniB2Nh+PBOHjzJU4B7SRUab18lx
	 gLQsI6C66HWLo91QkgY5S2BwwHf5GEQxNz4aHy1G38mxyN3x1xUJTtEMYIpn5a33tW
	 VmRmXfW/3TyWhU0boEHy4cWo=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A173E40E00C2;
	Thu, 31 Dec 2026 04:36:45 +0000 (UTC)
Date: Wed, 30 Dec 2026 20:36:42 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Ahmed S. Darwish" <darwi@linutronix.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Christian Ludloff <ludloff@gmail.com>,
	John Ogness <john.ogness@linutronix.de>, x86@kernel.org,
	x86-cpuid@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v1 01/11] x86/cpuid: Parse CPUID(0x80000000)
Message-ID: <20261231043642.GGazXb2kT6QNt1B9h3@fat_crate.local>
References: <20261218020328.438216-1-darwi@linutronix.de>
 <20261218020328.438216-2-darwi@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218020328.438216-2-darwi@linutronix.de>
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 03:03:18AM +0100, Ahmed S. Darwish wrote:
> +static void cpuid_read_0x80000000(const struct cpuid_parse_entry *e, c=
onst struct cpuid_output *output)
> +{
> +	struct leaf_0x80000000_0 *el0 =3D (struct leaf_0x80000000_0 *)output-=
>regs;
> +
> +	cpuid_read_subleaf(e->leaf, e->subleaf, el0);
> +
> +	/*
> +	 * Protect against Intel 32-bit CPUs lacking an extended CPUID range.=
  A

Andy's "pre-AMD64" formulation here=C2=B9 is more precise. Fixed.

=C2=B9 https://lore.kernel.org/all/d4fcfd91-cc92-4b3c-9dd2-56ecd754cecc@c=
itrix.com

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
