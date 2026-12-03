Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262775;
	b=1BxL4LjVDE5Fqe7X0y6naDBbUTG43j988S6nU8SIEcLd5wKSmZNHjapCvJfo9+dSD9x9
	 gnhGYr7EIQ9xTwXk8pTiuii0toZUuxpo1iqb0X9w19d/P59QUyoSnETeAoxAMLBYY2329
	 OeqhmZG+8X1Dqh6QK55PP1aNSkC2GwyrQaNGAD3Jquge9f/kFoXb/FkKksvGf2qrRuqVt
	 GYJcaOVrbvY2tSM5Pde/qBB2nV20ywEREADi6PSzvLoqgiiZUTyMPu4+lCG9Wc7fCyo1j
	 ejHrlBx3G7ENc+YEzA0dD/NWpYoklfifvl5UBzD8aNBDl/Tn/Qnq9W/Am48Gc6prDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262775;
	h=DMARC-Filter:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 X-HE-Tag:X-HE-Meta;
	bh=uxSgsP5EcCK7unH0pbh3R9V8cyQdWGFQj2jAMhxvsE0=;
	b=XAWh++1liSepjFEaOXjjQ8U951ylrRmPra44zDVvHLEvWiHPCidPRqEYtrSMibLeTlB8
	 lxqtX9GoIAooDD9ACp/BZ5NT/1XXcsD9W2yFcIC5IsYMb5CDoKiXYZlw/7YvZRz4CYl8c
	 Ifd2sXoDfufFW1RQLKqFeFaxWcvnf5064d6ceWb0DOourbKYC/Yv9ZcQCdxgctYUxDgNw
	 uGEeu2Kju9XBP1ozsShdqs0fiAVahdBSNwEQAuHNtJdMmABB0uEU0ncYu+g5WPuG8Eec9
	 8wpKEbyZyGpZ5EUjXOrWs98/3ygKCjXpXYMFz0338+pF2TouE1lg0AhICNdFDGGQbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=perches.com;
	spf=pass smtp.mailfrom=perches.com;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EA3606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EA3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=perches.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=perches.com
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1A1E9A80D7;
	Thu,  3 Dec 2026 01:52:48 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: joe@perches.com) by omf16.hostedemail.com (Postfix) with ESMTPA id 2EDB62000E;
	Thu,  3 Dec 2026 01:52:46 +0000 (UTC)
Message-ID: <f287d3c36f2c31a34e226d54618f5372c8487afa.camel@perches.com>
Subject: Re: [PATCH 02/10] checkpatch: cache SPDX license checks and gate on
 SPDX_LICENSE_TAG
From: Joe Perches <joe@perches.com>
To: Bart Van Assche <bvanassche@acm.org>, Andy Whitcroft <apw@canonical.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Date: Wed, 02 Dec 2026 17:52:45 -0800
In-Reply-To: <ee6d6089a67e532ff262e858a6ca507dbdbc1a24.1796165270.git.bvanassche@acm.org>
References: <cover.1796165270.git.bvanassche@acm.org>
	 <ee6d6089a67e532ff262e858a6ca507dbdbc1a24.1796165270.git.bvanassche@acm.org>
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
X-Stat-Signature: zepj9c484chpsmbmzeg57eo8n1rn7mss
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 2EDB62000E
X-Session-Marker: 6A6F6540706572636865732E636F6D
X-Session-ID: U2FsdGVkX1/u/5ariCNN2mys9Z3dRGg3Q9GOti3thp4=
X-HE-Tag: 1796262766-510782
X-HE-Meta: U2FsdGVkX18E/e/5dIr1dcTkBKN/OP/UQJLXvMtpvT9UdGatRRxcBRIT0MZBPJiCyoxhHUKcNXiyHwQsbn1CsscbgH+JDbXp0xGptdoQpr+V5L0boH9JcMzSDTUOctVbBM/iQQv7jkrfZdyc9ugsPgUKSftfqFf54ACtWWtsInW1OCJHlWV1qfpqnfR45xn8JPyzQqfgjxJs9X2BydcFLVckJw/wa1EKJ+B4Rw/sylC2sUfasrVEQjYPz9361g7au5nzbdg6AfLVwcSciO7TECphqjhy2Sl8o3nq1lXCgTCO+LjPS79mD3VFtEa2XJBo++hmd7MzRetwizgNVqEkMxCpRcy8zRst

On Tue, 2026-12-01 at 14:53 -0800, Bart Van Assche wrote:
> Memoize is_SPDX_License_valid() results in %spdx_license_cache keyed by

memoize is a word?  Maybe cache or remember.


> license string, and gate the call site in process() on
> show_type("SPDX_LICENSE_TAG").
>=20
> Avoid launching a new Python interpreter for scripts/spdxcheck.py (~140 m=
s
> per call) when checking repeated license expressions across multiple file=
s
> or when SPDX_LICENSE_TAG warnings are ignored.
>=20
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> ---
>  scripts/checkpatch.pl | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
>=20
> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
> index 543fd002ee29..3602e79fc091 100755
> --- a/scripts/checkpatch.pl
> +++ b/scripts/checkpatch.p;
> @@ -1323,15 +1323,19 @@ sub is_maintained_obsolete {
>  	return $maintained_status{$filename} =3D~ /obsolete/i;
>  }
> =20
> +my %spdx_license_cache =3D ();
> +
>  sub is_SPDX_License_valid {
>  	my ($license) =3D @_;
> =20
>  	return 1 if (!$tree || which("python3") eq "" || !(-x "$root/scripts/sp=
dxcheck.py") || !(-e "$gitroot"));
> =20
> -	my $root_path =3D abs_path($root);
> -	my $status =3D `cd "$root_path"; echo "$license" | scripts/spdxcheck.py=
 -`;
> -	return 0 if ($status ne "");
> -	return 1;
> +	if (!exists($spdx_license_cache{$license})) {
> +		my $root_path =3D abs_path($root);
> +		my $status =3D `cd "$root_path"; echo "$license" | scripts/spdxcheck.p=
y -`;
> +		$spdx_license_cache{$license} =3D ($status ne "") ? 0 : 1;
> +	}
> +	return $spdx_license_cache{$license};
>  }

This bit is useful

> =20
>  my $camelcase_seeded =3D 0;
> @@ -3996,7 +4000,8 @@ sub process {
>  					     "Missing or malformed SPDX-License-Identifier tag in line $che=
cklicenseline\n" . $herecurr);
>  				} elsif ($rawline =3D~ /(SPDX-License-Identifier: .*)/) {
>  					my $spdx_license =3D $1;
> -					if (!is_SPDX_License_valid($spdx_license)) {
> +					if (show_type("SPDX_LICENSE_TAG") &&

I'd rather not add a bunch of show_type calls to tests

> +					    !is_SPDX_License_valid($spdx_license)) {
>  						WARN("SPDX_LICENSE_TAG",
>  						     "'$spdx_license' is not supported in LICENSES/...\n" . $herec=
urr);
>  					}
