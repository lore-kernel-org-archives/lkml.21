Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372997;
	b=ZowERMLlYXAGHihucfLq5ucI+O/yb98pyCCjhZSXqM3ezgJ/+JbEKfneWNoTjWoiEXsn
	 9wphHF02a2Warl3ws7Zs8fwIBhL7wAQ+08RtImz3z9Z6zMYIPvoUK5IqsrNIrCUmuZm9w
	 LGrbLGGovXJZee0Q3vxnlufytLaFBA/Fx0s79NBCx+6rQPstRx1xogHRALrtsUZIyPbsL
	 0DFfM7i+hSOk8dAle+jHvdO/tBEfc1e2eI5o8Jyc1k345j7SRCQw8PQYnmodQkC6sr/Hs
	 ld3J1LI4v2Nix8AK/CHuqkgdebkS/4f6ci6GTtsy/4oXTpmNK7jwq9vsfmlhCrptjmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
	b=HjHzV2B6vsUoFMGVUX2yxMQ8Q9gGfjmpFxF8xaKcA7SmwLnp2hSnX8YP1b8I8hy+5qzc
	 Ctej2p9tMVeJQyEXHWaH3cquzP2JRQM8I5PCxh8slYltP4JPAga9PRYkwpuXNeFvwXez5
	 tkYgHwuu4oC8IJNq/1zzhbKrFgvpal43mKF4UObXqPbQYHiDAQIoI55amu6VzE7/LBNcb
	 zUZ0A4KPvtYn2zs+itxWWmi4NcdgTX72NMtXvPRI8a3WaZ/Uwf5RwY6wRgzUe0OsLadMH
	 CsDGLqy9oovu+RWFEY9t88hFt4cUFGCyK/grUzIj4pIdD2TnBOHRFERU/1TEoyDp0mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SJXTd8xH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23262606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23262606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SJXTd8xH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a32576da88so353831f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:29:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796372996; cv=none;
        d=google.com; s=arc-20260327;
        b=aBJMyYCrU0xhJ1FUMTa8fRP/WCBTAKRXIv8LkKi77D97pG+TJuj3vJD9m5VOsZpMSx
         J2NCgtM7YKKrLh0qpHVrUa9mOAa6wQcI8Dnc65JQrBIABB1cEOkS3COOsCwC+YPdC+r+
         bgEvR5fTwxp3seG7Un0trzZ2KrrrXtexB7H9HzUbdnzsO8X8rJuzM7Li2UbenEFXk3sq
         oxInNHkfYuMbZIBnR8/Qyu8IAR/P+ktaOgwQDHsUu/+SO7PjI64otihAN8NSkTBmx9Od
         VbLLoYCBI1Lzw7/HcV3I4F/OwoWF9ApMTM9BQOaAr72t2w26JdE1CkLiJbzEnFZjDYGH
         WHAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        fh=vaX6ReF0tudFvyjhqseb5G63HBg69ahqunCQPmYO60c=;
        b=nHM3es3v1BHNFLYw5XUGHt7iqGiqHL7kkWc8TS9AN/DoAmiQO/pMaMuUVbIIMZXJOw
         1rmWKT6O437C6vbc7a/JFl/UpfWjoE9f3wnuLpXOYSuf85WsDOGy044hnnStgpueJMFm
         D9EKY8lU5Ut1NRNeU7JHMAyasdo6C7bcIf0rXNeDJN6Dzh0IlVJQ+FGplUllGrsmMXGR
         lAAV81gXYYernsVxty0304Fr6aC40KFMTxosL55eCvvTRUFHOW9jZF+mQoMFcSwX9avj
         COVgEsJEweJ3tRVUkgZ4613J4TtovovvNwXbOmOPiTPaByW7u8DpQgAIyodTgtWY5CLi
         0R8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796372996; x=1796977796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        b=SJXTd8xHjmRtI7i+bG9xdF/y4MkvFfOb3iKgfX20oU8J5jUlzl4IFzGuRvXYd2kTdw
         XnSMosug8psLXq9HNy9atQKAkEZVs/rtzeX8G/okZDoCcoayIuvyYnvwg4Kd1tx8Vl4Q
         skXN655BZBSrqn8pfsHkex3hHzXf0Ybq1IARE7WB1LKeb7n8nACJfbJ42CP5R8zKug8S
         1STlYYnT3xp3APlji5QJ+XBnDI6PbmiCxbwoFh4m+97a0W3Ni9+e3+eHUu6IWbTmT0iH
         X2PeXWkeWElt9HfFZc2uSCFuzfxS+baRUfte12Obw/qZDMAZgPiSWdBSjTLh3PMIZqSy
         R9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372996; x=1796977796;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        b=2GXHzUecuxGjEVmAa+gbDlJSnw9XtIZ1FBwsOTz/YxC6M5wJcY/K4CjNknaE3zgr9w
         1cZcbKpI191oXyUlwvytA2eqJvjf8y7+6j/yRSHoZCcFwrp0HiW7+hOuDeIihfk2MUTY
         8/Og0KhUWOJ+fGzjqEB5UwkaUdcL5LSmjqzTlBIzqMjr27t53Yvs0K/XRAHj2v6zFJ3/
         EnKO6M03arG0M7KUOxv54S3jW+VzaC1B0obM44CpyQ+rIh0oPabinCWcABeiwol3qsse
         uotntxr6wBuhNN5ZiTNqo38kvchfbUk8WYq7QvNXkRBYsDDo9B8zia7i6KKc24vzepET
         vIRA==
X-Forwarded-Encrypted: i=1; AL+hErFRJQB/D55RaTuhle/p3jCe5KcKyE0wLIQ6gHV/q+/uHCApt8AD3U6a8jYyoHWkvUkQs+fNoPzU45yVzU8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bJiFVco5a4s1mWNxdYJ54Mn/CxK8zmI0Ep6xF6oFCw0vHXwuS
	LZKFiZoGcr8Cevn+dEuUxUgM03mHIdH+3vKTMZ4Yi2gme41X2DaAw9AFfGLaazLUJ89jUOeliR2
	dfEIJaEoal3E/5PH689cueufdkCToL6soiwO0xcAI
X-Gm-Gg: AZFdTZc6jnaWP/xSD7AMwVWAoW0DlWK4yaplNpvgdabDVp2wKOzQivw/jZ3kcNXOI+z
	7wcHhrTucrfupQUO9X7ju8velpemZnZD0+8vL6xk/ekS8g3K+XQE7WyJj4FVxkxm9yt4P6WlKXF
	deS5LYuHEaMuySIzTBoDUcjfNyEm9ld1seNKzM8dVyr3c3iv+2Kg9WZugoftBApynUQ/NUp5Qi1
	LLn0pG8zyyME61Zr0sgrilb8uusK601JFOoEOhTVESQ+qaLPKe+7TqZjQ7xJ57RDlhexKoQyTD7
	bI/QG9CM4+hUav7NQx8OjN+Bt6NfLDYG8FzDrTo6N3cKCaIKg2VdnnvvsrzKy3EdTaJqzbLcYZt
	nVAHawsZb6KoFwq5WT7pa4eE4WqvpaRjBEjO7inYyDqM+Kg55yO1JlurgZUSg1iQbVQJBdLmrmQ
	pWBErNcmTu8rcka3+JD9yvkGA90mJGYYwpmKpmicm2R5AJ
X-Received: by 2002:a05:6000:460c:b0:48e:7470:9e98 with SMTP id
 ffacd0b85a97d-4d1e9b1fabamr2357141f8f.39.1796372995193; Fri, 04 Dec 2026
 00:29:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
 <20261117-tyr-remap-2mb-v1-2-2a8efd4c8180@google.com> <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>
 <axJqZlh1WdkVO-Ua@8bytes.org>
In-Reply-To: <axJqZlh1WdkVO-Ua@8bytes.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 09:29:41 +0100
X-Gm-Features: Aa3M54peI9wz7WQ8SL-_S4Tz5QzJBBkA5i_3cwcoU-WN5C4BZzWt2kJbV5_s2oc
Message-ID: <CAH5fLghurmUZSi85PKg8Jf3x+yjcMX+tiumrmxbm6tA3VYYRbw@mail.gmail.com>
Subject: Re: [PATCH 2/4] rust: iommu: pgtable: add iova_to_phys
To: Joerg Roedel <joro@8bytes.org>
Cc: Will Deacon <will@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Robin Murphy <robin.murphy@arm.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev, 
	Deborah Brouwer <deborah.brouwer@collabora.com>, Sami Tolvanen <samitolvanen@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:23=E2=80=AFAM Joerg Roedel <joro@8bytes.org> wrote=
:
>
> Hi Alice,
>
> On Thu, Nov 19, 2026 at 05:23:22PM +0100, Alice Ryhl wrote:
> > Joerg, Will, any objections to merging this through drm-rust-next?
>
> No objections.
>
> Acked-by: Joerg Roedel <joerg.roedel@amd.com>

Thanks!
