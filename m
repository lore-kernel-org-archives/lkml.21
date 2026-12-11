Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969452;
	b=TBiQ37W5zNe224213mnubG+hBj6lPO9d3ot9VU24QQpZhJsduZkU23r5hQ3mjeL+zKAJ
	 piMUgyqhR+wJx32+5yNzvS6BRMIFBLDD82ycEMUxiDcNPThRRIQX2gf7MiK/dc/GpTeQs
	 Ee7ClnLDR/SFkw4LYhoVepW16L5ZxIoyFYqMU/Ik0n4NdaGNt5dau3liCXd/sIYc6bnKU
	 5IXczHEUwrJfjequ6kxtizJqvGOTx9EZRIaCdsLmPrfHKaCe+SXPfWf1WzwKcfMzuY8pW
	 8W3bNygeu1B13UvNPt3cAM2zdvVxqP8s4Y0D7rEMI7LGpvkMMp1maCsY3ZqJ5Ezd4pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969452;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gZ4oFk6bNbMVp28sLeCzl4t/xHp/0GTE2WhgiLrGnKY=;
	b=KvXEfH82nJhdBtN9J0Xd+1Jso+KIVlPk0aBI+zIqwScd0KfC/PvLX/eBon1VCSe3H4qd
	 /59p89MqtBOSInlFFTB2YQWIWQ24GuEKsSg30tECGkr9ZBBQfb8T95H0NnfKCnKDH0+jn
	 r3aXJNhMkVvd9gyqWcnewCuTsqXbbHu/+ML+5gpCvKI8tg7WfxLPRxx3meqU/MW1a27c8
	 RkGOzgd7shEpIKcijxiS7OPSbA7HdN7JJJFeHmlxAzQRFQJc8ZhLSpuqExr7Ww7oGDT3u
	 foSyUcb0Xo+sszrKLuV8DP6PWPCgo5gvCPzlSZ/MypnFXULs71zk14DxTPzvHufcf1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="r/yltGWi";
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12090606A68D;
	Fri, 11 Dec 2026 06:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12090606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=r/yltGWi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796969445; x=1797228645;
	bh=gZ4oFk6bNbMVp28sLeCzl4t/xHp/0GTE2WhgiLrGnKY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=r/yltGWi1TAa477CNBF7eD2eEGIzXdc9nYHJlgUxuwAEQp5dJny84CY0F4bzxu5jv
	 xj8iGsPqjh8A6xD9KIoDGn+s1LzOMhYMmwDcoyMVj2TTm41eJVCoj1RY8oJuMjP7Sj
	 KIV1qW/h8YbLOIPOuyVS3I5reQAFs2yeRBFwl+C3Bx32N0MvwdAkhxuQfBEjP7eIUF
	 H/ZYM34ZFu1Qv7nNsaz7V78CEKmpH13vk9HanmTSx/x81aPm306vsROyIgtsCsm4gQ
	 257M8gWJx1Fer8oheC5Spsg+GFnzRUq9SxbETwrGN2X8PsA+C+AX884KpnjcBTBEgM
	 qsQR+DJ4URS+w==
Date: Fri, 11 Dec 2026 06:10:41 +0000
To: Luca Weiss <luca.weiss@fairphone.com>
From: hexlabsecurity@proton.me
Cc: David Heidelberg <david@ixit.cz>, linux-kernel@vger.kernel.org, Robert Dolca <robert.dolca@intel.com>, netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev, Samuel Ortiz <sameo@linux.intel.com>, Kang Chen <void0red@gmail.com>
Subject: Re: [PATCH] nfc: fdp: reject an oversized device-reported packet length
Message-ID: <GQ9msGIN-qbHP9-U2Sr5DzHCz9oXLJxa3bq91dAsow29UVTGv2jnAxIEkY6rYjyAeU-LzZ-EUcSm0jjJhuKE7Pb2wJGyf5q1deGOBzOxjFs=@proton.me>
In-Reply-To: <DMWJOF3M99U0.3G5IY77AS4CWQ@fairphone.com>
References: <20260615-b4-disp-f42dce2d-v1-1-186ff3dcbf37@proton.me> <DMWJOF3M99U0.3G5IY77AS4CWQ@fairphone.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 57b347970813d7a15bdfb5b02077edbc0358d594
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
Content-Transfer-Encoding: quoted-printable

On Mon Nov 16, 2026, Luca Weiss wrote:
> Would've been nice if they would have shared it back then...

Thanks for the link, I had not seen it. Agreed, nine years is a long time f=
or a fix to sit in one vendor tree.

Bryam

