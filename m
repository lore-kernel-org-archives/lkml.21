Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389673;
	b=UZJ5JkwKb8BWfRxh3m6Q4dCPtJkA7jNEwQpaQHyMuCEyZzJM/FNJtbPA1hxZZxkI0fUy
	 mK6KCTOEzEvr4INiYBBzXNHpfSWWR6vMoZAuF7+1K+nolhab/mpsDfr0NrK9iTdJxrecq
	 8r+ySuLCV1P1KB79oNvMJ9fM+16/gJ6uSNGPHY9/iT5WZtyPgNSR1+lQjl6+eJjV4ptjV
	 BO8i1hkaJcgPaszmflJObl2lCi8PkGAhFAJpomHTK9e6r/lCnGX2nCRmYo76+VYGMcwdf
	 mCVWpdrSOyC+YpPBfMJKcJg6GQCnIuHWVNmUTOfK+B6cCre7sixtduTx6ek0CFCZv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389673;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=22ZnphVuo1okVRcAUe9zq/bBaNsc0sI8Qrc3EvFB7Y0=;
	b=cpUetor43cE1rsLj/KPJndK9JJk3NrLfUd860eZ9znjSen+pmo/KEUXFLqiDbSeWObbT
	 MXThSFABYlAlqp5hL7Flv8SDCqSw+jbv7BP2QFwpjIRJpghNANML7Ln+/riAEx6IkpMUI
	 IAIbRbk2oUEqZVxXgEneWyg+/TKSEeP/JDvKdNM1e9D1jt7eXNG09etqy2hIROp/e/jI/
	 SbuXjM5qnD3C2UjB6DNIoJyqqH9UFJ6g/FZCbnUFXqZbKFN5q8KSIsf/LUqRy6rUr31VL
	 PsDsD8a/yLUt7sVbUYEAifm7P1s2x6Q8XuhDHKjL5eHr1JGRabfHcOtX55sJqsZv9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mLXBeJ4H;
	arc=none smtp.remote-ip=95.215.58.242
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3114606A689
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3114606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mLXBeJ4H
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=22ZnphVuo1okVRcAUe9zq/bBaNsc0sI8Qrc3EvFB7Y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796389670; v=1; x=1796994470;
 b=mLXBeJ4HbxNOBYr0hhaF07U5evLADY0yOVF/GBXDxafXOlq1RcKHVhuntLNw03OnCuLhgj0d
 +xGPjT4b9RJqk8B5SNRE3midvMuGbIjF+nFrl30PJyjgFsSebV8vb5d6nnDIOrdUI1Z8yRaD4wJ
 3r5J54R/AW2l1XFIhdiOFYhk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c071d3c1c3d3024;
	Fri, 04 Dec 2026 13:07:50 +0000
X-Mizu-Trace-ID: 1c071d3c1c3d3024
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 13:07:19 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <375954c09225a65cd54ba5eb50de6a9eef66cadd@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next v18 2/3] wifi: rtw88: support channel switch in
 AP mode
To: "Mehmet Fide" <mehmet.fide@gmail.com>, "Ping-Ke Shih"
 <pkshih@realtek.com>
Cc: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 mehmet.fide@screeningeagle.com
In-Reply-To: <20261204092347.2233531-3-mehmet.fide@gmail.com>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com>
 <20261204092347.2233531-3-mehmet.fide@gmail.com>

December 4, 2026 at 10:23 AM, "Mehmet Fide" <mehmet.fide@gmail.com> wrote=
:
>=20
>=20From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
>=20The firmware repeats the beacon of the first reserved page, so the
> driver has to count a channel switch down itself. Do it in a delayed
> work that downloads the page once per beacon interval, set
> WIPHY_FLAG_HAS_CHANNEL_SWITCH, and calibrate after the channel change.
> An AP refuses a switch while a second interface is up.
>=20
>=20Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
>=20

Looks=20good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
