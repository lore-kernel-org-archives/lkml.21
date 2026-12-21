Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797885258;
	b=iTDzxvi0qgjZ1AD13EVmS6Tif3UNg7RQqttIX8vU/Noaab+nMBgPRzwEqXu1922+oZsS
	 8oW0Yk2h0FgXnzvGTAbTQ2ixWsec7J/QUS0AK0YexDtszZ5/SVxW4g7usDyi2Y9hYVs77
	 hb31wgscs6NoL3HoTDT8YqL39Z9pb8iTBOSRQYljBfsyChAsGT59DnWFA9Dwt2Jd69uu4
	 l0WwMc7NA8aSLtyb7wLMCXw2XC/PxlziPkKaFeYKIXRBnniXWNf7k2IW5a60j0wm6R0ke
	 UxdZrIH9fY8acshc75qsWS0XO1vxk5Qs0sRYlF0g8iNw4gSpyVjlx3xgHMyGLwf5x0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885258;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
	b=xlsxHZnLJYmC1c6cGub58sq1c1vQ7oxw11KKb8kf0CmRgwB0t/tYTAcCV2og23ahvHhw
	 a8vGlRAlBZB3SOip0NOQyH0gjhg6Fpe7JmCmkE0Jpafdw99SUuJBhhDycXlxp0IR5r8c5
	 bfkIXXjMlZkxvcVXhSkRUujlFKx10Rkf5bDRWVRBnInzFMkmwgTTBWAyEktrGhRWJ0637
	 N0RJH9vKWnomRCyvSBQKunMPIjJHNielpxGDwVMYV2p1+6gfyRWsqnx1LA7lPyYLTiY+q
	 E1+eXggJsoe900gNHUkI+CEFj8L6w1ffQSwnH7oMRfYDzEEFGQ/4a9d1Gis69zILvEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RRTrW6mZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=f6qAOnHE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA1A606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RRTrW6mZ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=f6qAOnHE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797885256;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
	b=RRTrW6mZ6otq1c2QVcwVTwuNZefELYQkSRgOvEXGO+WBTN94nOJJiD2uzb3J12sYdDs1Fl
	razqzSbzM4SyPC7rmrBRU6ufTy9rA4QqgzwZiNAcYix993pD4NjddQdiyT5/A4OoQejKst
	SAnjCsSG5EOjPwAAbMPa5PpdDwqHnMg=
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com
 [74.125.82.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-AzurgWchNqCCrWrzUiREVA-1; Mon, 21 Dec 2026 20:34:14 +0000
X-MC-Unique: AzurgWchNqCCrWrzUiREVA-1
X-Mimecast-MFC-AGG-ID: AzurgWchNqCCrWrzUiREVA_1797885254
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso106820c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797885254; cv=none;
        d=google.com; s=arc-20260327;
        b=RVT2gWzybz6geWtJAhrraPWLNo0Bg7w6y0xssvDxu5JUnNx0zszVqkCc/ApMe+LMb4
         3BCB4g2vjkvjP2kpxKTGeXql7v1UOtxZ9g/wKIB00d5U+uWFCT6CEyMe7anH4TenMSPz
         fD9n7sdJzyw38Tnz/zAy1+lo83UGRCkQQEoc/mxMpUJQO0n4p6svSDXhRy9YF76XCjzs
         0JFyYTfXDbMhQ2PIZ2v6fYEF/h093dUc8WjyG103U0n0k4b5wV5lRpfL+uD9aWvojkjL
         kxpILDq4MXj70OJo6+yw7s7fexGkWVYSFnbrutUG98gL2E2SidYLGK0HsSQtMRYQtJVW
         Wj8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
        fh=IlG36H5vOwZZ3lJbtWeColi2lbNRiVh6KAGJoCYSFfA=;
        b=YANUxAkCiMpKiobdeRKMYz76iGNZ4gINScm4RxtW6jrnKRyvYOBh5LmLE0psDGVOB9
         X2L2AU92RU3ZWU8pBMv5i6e0L9KVK9//IX05kuW6oxQ5/i4TetUX8s09r7baJuJJ2WC9
         s1IKaJsEKkw0aQhW1JGjSVdQ+4uxAO+YvKqBT9IX9CD9q8Su4KMVV0UGRCN6wnOxIBZx
         00wUPhU59t9xfjhOkPCtGOF0nB5VHA50gswZ3ZcYNl3mk2NO32dVt4KVNAsVVQ0GpA6s
         ZyqvsTdeYPwESctsedh3S7U3qEJsJuNriP9zbKuSGTSZxk9zTgAzvhvhC1hZ2tFb7nuD
         9hXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797885253; x=1798490053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
        b=f6qAOnHEnVQduNJ3SOr/ae+V6ZahJXIPpIqLcOzeQzIw2MRoJIWcHiXZl2vnIgIi9o
         PrTqAaSPmsrSvUkFehv66WDedpDGGTBLjSISOwYP8wyVOERFf7xW7yWLObG7FI60Vqc/
         R6K2BnbESyEELGibsnkN4bvqOmtU7KU7aPLyQywHhnBmsMY8GZLmOWafH9MWns8SCDpq
         i0qxNAcoHh0l00BY8FR6FI6jb7XX3ofTIythW+n7+EE+El+Zh9uvl3EAxNTAaXcI1CID
         sa3YMpsPaU3K5w+wNyKgCoKvmQGAIusvgF8Fi+3am7ONigz8dUJuNQNwppMmStdagEPn
         c+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885254; x=1798490054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=146cXmHiZaDW/vUcCsoHwLz5neBkgiBAyPyvMjJ8kwM=;
        b=07L5caMpjRBN3PQA25N0Na4dWqAMWFUUvrobbNbCFMwvgMkkUDw6rWCnklvztzfTyR
         YAC+y4mLQQiRe1hepOdcMV7IEQWvzY/CxRP/1JMWEEppOhqr1THdjO/WR4xhCleLu5q8
         61HWVfxINlHH4lqz/ZbnaqrE9MV6e55uiAYN63pVJKApermNKXcXMWpOOwo8diSN1aT/
         Hhv9FBgVjYGKeE1q3lb86wFbJILlivsekSx5RGwsVFevfVowsjACQ/02vDzV4a2qUnPJ
         WHLP9bWPxtKXm/D1qcTIEAf6VguIKlbfNYHq3LUMzrWYaibTVHjg72nVkty1tyactexR
         Ha5g==
X-Forwarded-Encrypted: i=1; AL+hErH1n6022EBFwV4fDAtOfbxIBPDkzBbRScyp3WXrHzbmszCQkfEQ6DM/0feqwyf/dplM5xJgUE4Gx6wpoYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4xjW5BsolIwkoxZ0HnzeLVKPjaaT+GsM2IPthoIykTcAdzL2E
	XjcJWVC+dNUTZspgbvpuh8G7QRy1Mni4XCaa3+TAqGkK9nzfZvecrEsUPIYFTWnMdXn1I17DyzS
	Ou37ghgUJJ6l/pMaVv6sMVbwpLpCKaraSpTbRliExwwFJPzlfbHfGSbC+534sElqJhmARzAyKUx
	6wxdq9/UEcl/43eZBOPn3hOohxtw+Obe2TItKwvSfu
X-Gm-Gg: AZFdTZf8wvnc2xrZvE/oqJ6pxehWpCRjDbP1d6W0m6cr+k/1/CG9zl3Rcs5Vxgcrc+W
	Edyr+k1bA8pYbgVLDZA34OPzuD5qFeMwz5IvXX0Atg1j4I5vV4JVbiMpaJRx2OPdpZJM0Eno3c0
	nsJzvYL0IcTxc7hMaINm3k8Dan0fmeNZf5oKM6ymum6cMhBxB6x5tt8rM/y2BuFxTqHstLny3e3
	gY9EFTNBaoVprbLImwtpYJFOAI=
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1c1506ba29fmr7794199c88.21.1797885253562;
        Mon, 21 Dec 2026 12:34:13 -0800 (PST)
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1c1506ba29fmr7794166c88.21.1797885253036; Mon, 21 Dec 2026
 12:34:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayk9fVtuh6G5pFE-@sirena.org.uk>
In-Reply-To: <ayk9fVtuh6G5pFE-@sirena.org.uk>
From: David Airlie <airlied@redhat.com>
Date: Tue, 22 Dec 2026 06:34:00 +1000
X-Gm-Features: Aa3M54prFSw20gjstvTku4oDJK9QuHuZJCoE4BjndP1BEOouov5ohMGEHjDgotc
Message-ID: <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
Subject: Re: linux-next: build failure after merge of the drm-tip tree
To: Mark Brown <broonie@kernel.org>
Cc: Matthew Auld <matthew.auld@intel.com>, 
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Danilo Krummrich <dakr@kernel.org>, 
	DRI <dri-devel@lists.freedesktop.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 12:54=E2=80=AFAM Mark Brown <broonie@kernel.org> wr=
ote:
>
> Hi all,
>
> After merging the drm-tip tree, today's linux-next build (x86_64
> allmodconfig) failed like this:

I don't think this problem is in drm-tip, but we get a silent merge
conflict when merging into Linus tree which has to be solved on his
end.

Dave.

>
> /tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4664:13: error=
: redefinition of 'amdgpu_vm_flush_entities'
>  4664 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
>       |             ^
> /tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4637:13: note:=
 previous definition is here
>  4637 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
>       |             ^
>
> Caused by commit
>
>    573316d8720c7 (Merge remote-tracking branch 'drm/drm-next' into drm-ti=
p)
>
> duplicating code from
>
>    1d54c8ddb6669 (drm/amdgpu: wait for queued user submissions at suspend=
)
>
> which is itself a cherry pick of
>
>    cf687ae9c658a (drm/amdgpu: wait for queued user submissions at suspend=
)
>
> both of which appear in history.  I have used the tree from
> next-20261218 instead.
